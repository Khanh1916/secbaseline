// Package drift compares two reports: which checks changed verdict and which
// inventory lines appeared or disappeared.
package drift

import (
	"fmt"
	"io"
	"slices"
	"strings"

	"checklist/runner"
)

// Side identifies one of the two compared reports.
type Side struct {
	Platform  string  `json:"platform"`
	Subject   string  `json:"subject"`
	StartedAt string  `json:"started_at"`
	Score     float64 `json:"score"`
	HasScore  bool    `json:"has_score"` // false when no check passed or failed; Score is then 0
}

type CheckChange struct {
	Key     string `json:"key"`
	ID      string `json:"id"`
	Title   string `json:"title"`
	From    string `json:"from"`
	To      string `json:"to"`
	Message string `json:"message,omitempty"`
}

type InventoryChange struct {
	Key     string   `json:"key"`
	Title   string   `json:"title"`
	Added   []string `json:"added,omitempty"`
	Removed []string `json:"removed,omitempty"`
	Note    string   `json:"note,omitempty"`
}

type Result struct {
	Old         Side              `json:"old"`
	New         Side              `json:"new"`
	ScoreDelta  float64           `json:"score_delta"` // 0 unless HasDelta
	Regressions []CheckChange     `json:"regressions"`
	Fixed       []CheckChange     `json:"fixed"`
	Changed     []CheckChange     `json:"changed"` // transitions into or out of error, waived or not applicable; added, removed
	Inventory   []InventoryChange `json:"inventory"`
	// NotRun counts checks in only one report because the other report's
	// selection (--only, policy profile) left them out. They are not changes.
	NotRun int `json:"not_run"`
}

// HasDrift reports whether anything got worse or the inventory changed.
func (r *Result) HasDrift() bool {
	return len(r.Regressions)+len(r.Changed)+len(r.Inventory) > 0
}

// HasDelta reports whether ScoreDelta means something: both reports have a
// score and ran the same checks. A score over a subset (--only, policy profile)
// does not compare with one over every check.
func (r *Result) HasDelta() bool { return r.Old.HasScore && r.New.HasScore && r.NotRun == 0 }

// Comparable reports whether the scores of two reports cover the same checks:
// no check is in only one of them because the other run's selection left it
// out. Reports of the same scope stay comparable when the catalog changes.
func Comparable(a, b *runner.Report) bool {
	var r Result
	r.compareChecks(a, b)
	return r.NotRun == 0
}

// Subject is the device hostname for network reports and the host name otherwise.
func Subject(rep *runner.Report) string { return rep.Subject() }

func side(rep *runner.Report) Side {
	return Side{Platform: rep.Platform.Key, Subject: Subject(rep), StartedAt: rep.StartedAt.Format("2006-01-02 15:04 MST"),
		Score: rep.Summary.Score, HasScore: rep.Summary.HasScore()}
}

// Compare matches checks and collectors by key. The two reports may come from
// different hosts, e.g. a golden baseline and a production server. A check in
// only one report is a change (added to or removed from the catalog) unless the
// other report did not select it, e.g. a --only run after a full one.
func Compare(old, cur *runner.Report) *Result {
	r := &Result{Old: side(old), New: side(cur)}
	r.compareChecks(old, cur)
	if r.HasDelta() {
		r.ScoreDelta = round1(cur.Summary.Score - old.Summary.Score)
	}

	prevInv := map[string]runner.CollectorResult{}
	for _, c := range old.Collectors {
		prevInv[c.Key] = c
	}
	for _, c := range cur.Collectors {
		prev, ok := prevInv[c.Key]
		if !ok || prev.Status != runner.StatusOK || c.Status != runner.StatusOK {
			if ok && prev.Status != c.Status {
				r.Inventory = append(r.Inventory, InventoryChange{Key: c.Key, Title: c.Title, Note: fmt.Sprintf("status %s -> %s", prev.Status, c.Status)})
			}
			continue
		}
		added, removed := lineDiff(prev.Output, c.Output)
		if len(added)+len(removed) > 0 {
			r.Inventory = append(r.Inventory, InventoryChange{Key: c.Key, Title: c.Title, Added: added, Removed: removed})
		}
	}
	return r
}

// compareChecks fills in the verdict changes and NotRun.
func (r *Result) compareChecks(old, cur *runner.Report) {
	before := map[string]runner.CheckResult{}
	for _, c := range old.Checks {
		before[c.Key] = c
	}
	seen := map[string]bool{}
	for _, c := range cur.Checks {
		seen[c.Key] = true
		ch := CheckChange{Key: c.Key, ID: c.ID, Title: c.Title, To: c.Status, Message: firstNonEmpty(c.Message, c.Error)}
		prev, ok := before[c.Key]
		if !ok && !old.Selects(c.Key) {
			r.NotRun++
			continue
		}
		if !ok {
			ch.From = "absent"
			r.Changed = append(r.Changed, ch)
			continue
		}
		ch.From = prev.Status
		switch {
		case prev.Status == c.Status:
		case prev.Status == runner.StatusPass && c.Status == runner.StatusFail:
			r.Regressions = append(r.Regressions, ch)
		case prev.Status == runner.StatusFail && c.Status == runner.StatusPass:
			r.Fixed = append(r.Fixed, ch)
		default:
			r.Changed = append(r.Changed, ch)
		}
	}
	for _, c := range old.Checks {
		switch {
		case seen[c.Key]:
		case !cur.Selects(c.Key):
			r.NotRun++
		default:
			r.Changed = append(r.Changed, CheckChange{Key: c.Key, ID: c.ID, Title: c.Title, From: c.Status, To: "absent"})
		}
	}
}

// lineDiff returns the lines only in b (added) and only in a (removed),
// treating each output as a multiset of lines. Collector output is sorted, so
// order carries no meaning.
func lineDiff(a, b string) (added, removed []string) {
	count := map[string]int{}
	for _, l := range lines(a) {
		count[l]++
	}
	for _, l := range lines(b) {
		if count[l] > 0 {
			count[l]--
		} else {
			added = append(added, l)
		}
	}
	for _, l := range lines(a) {
		if count[l] > 0 {
			count[l]--
			removed = append(removed, l)
		}
	}
	return added, removed
}

func lines(s string) []string {
	var out []string
	for _, l := range strings.Split(strings.ReplaceAll(s, "\r\n", "\n"), "\n") {
		if l = strings.TrimRight(l, " \t"); strings.TrimSpace(l) != "" {
			out = append(out, l)
		}
	}
	return out
}

// WriteText prints a human-readable summary of r.
func WriteText(w io.Writer, r *Result) {
	fmt.Fprintf(w, "%s %s (%s)  ->  %s %s (%s)\n", r.Old.Platform, r.Old.Subject, r.Old.StartedAt, r.New.Platform, r.New.Subject, r.New.StartedAt)
	switch {
	case r.HasDelta():
		fmt.Fprintf(w, "Score: %.1f%% -> %.1f%% (%+.1f)\n", r.Old.Score, r.New.Score, r.ScoreDelta)
	case r.Old.HasScore && r.New.HasScore:
		fmt.Fprintf(w, "Score: %.1f%% -> %.1f%% (no change computed: the reports ran different checks)\n", r.Old.Score, r.New.Score)
	default:
		fmt.Fprintf(w, "Score: %s -> %s\n", scoreText(r.Old), scoreText(r.New))
	}
	section := func(title string, cs []CheckChange) {
		if len(cs) == 0 {
			return
		}
		fmt.Fprintf(w, "\n%s (%d)\n", title, len(cs))
		for _, c := range cs {
			fmt.Fprintf(w, "  %-6s %-6s -> %-6s %s  %s\n", c.ID, c.From, c.To, c.Key, c.Title)
			if c.Message != "" {
				fmt.Fprintf(w, "         %s\n", c.Message)
			}
		}
	}
	section("Regressions", r.Regressions)
	section("Fixed", r.Fixed)
	section("Other changes", r.Changed)
	if len(r.Inventory) > 0 {
		fmt.Fprintf(w, "\nInventory changes (%d)\n", len(r.Inventory))
		for _, c := range r.Inventory {
			fmt.Fprintf(w, "  %s  %s\n", c.Key, c.Title)
			if c.Note != "" {
				fmt.Fprintf(w, "    %s\n", c.Note)
			}
			for _, l := range c.Added {
				fmt.Fprintf(w, "    + %s\n", l)
			}
			for _, l := range c.Removed {
				fmt.Fprintf(w, "    - %s\n", l)
			}
		}
	}
	if len(r.Regressions)+len(r.Fixed)+len(r.Changed)+len(r.Inventory) == 0 {
		fmt.Fprintln(w, "\nNo changes.")
	}
	if r.NotRun > 0 {
		fmt.Fprintf(w, "\n%s not compared: run in only one report (--only or policy profile).\n", checks(r.NotRun))
	}
}

func checks(n int) string {
	if n == 1 {
		return "1 check"
	}
	return fmt.Sprintf("%d checks", n)
}

func scoreText(s Side) string {
	if !s.HasScore {
		return "n/a"
	}
	return fmt.Sprintf("%.1f%%", s.Score)
}

func firstNonEmpty(s ...string) string {
	if i := slices.IndexFunc(s, func(x string) bool { return x != "" }); i >= 0 {
		return s[i]
	}
	return ""
}

func round1(f float64) float64 {
	if f < 0 {
		return -round1(-f)
	}
	return float64(int(f*10+0.5)) / 10
}
