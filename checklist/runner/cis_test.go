package runner

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"testing"
	"time"

	"checklist/catalog"
)

// TestRunRecordsCISReferences checks that a report names the platform's
// benchmark and gives each check the recommendations its control cites there.
func TestRunRecordsCISReferences(t *testing.T) {
	if _, err := exec.LookPath("bash"); err != nil {
		t.Skip("bash not found")
	}
	root := t.TempDir()
	write := func(rel, body string) {
		path := filepath.Join(root, rel)
		if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(path, []byte(body), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	write(catalog.FileName, `version: 1
platforms:
  ubuntu: {kind: linux, name: Ubuntu}
  suse: {kind: linux, name: SUSE}
benchmarks:
  cis_ubuntu: {title: CIS Ubuntu Linux 24.04 LTS Benchmark v1.0.0, platforms: [ubuntu]}
controls:
  - {key: linux.a.cited, title: Cited, ids: {ubuntu: 1, suse: 1}, cis: {cis_ubuntu: [1.6.1, 1.6.2]}}
  - {key: linux.a.uncited, title: Uncited, ids: {ubuntu: 2}}
`)
	pass := "#!/bin/bash\necho \"PASS: fine\"\nexit 0\n"
	write("ubuntu/1.sh", pass)
	write("ubuntu/2.sh", pass)
	write("suse/1.sh", pass)
	cat, err := catalog.Load(root)
	if err != nil {
		t.Fatal(err)
	}

	rep, err := Run(context.Background(), cat, Options{Platform: "ubuntu", Jobs: 1, Timeout: time.Minute})
	if err != nil {
		t.Fatal(err)
	}
	if rep.Platform.Benchmark != "CIS Ubuntu Linux 24.04 LTS Benchmark v1.0.0" {
		t.Errorf("benchmark = %q", rep.Platform.Benchmark)
	}
	if c := rep.Checks[0]; !slices.Equal(c.CIS, []string{"1.6.1", "1.6.2"}) {
		t.Errorf("%s: cis = %v", c.Key, c.CIS)
	}
	if c := rep.Checks[1]; c.CIS != nil {
		t.Errorf("%s: cis = %v, want none", c.Key, c.CIS)
	}

	rep, err = Run(context.Background(), cat, Options{Platform: "suse", Jobs: 1, Timeout: time.Minute})
	if err != nil {
		t.Fatal(err)
	}
	if rep.Platform.Benchmark != "" || rep.Checks[0].CIS != nil {
		t.Errorf("suse cites no benchmark: %q %v", rep.Platform.Benchmark, rep.Checks[0].CIS)
	}
}
