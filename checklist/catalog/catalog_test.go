package catalog

import (
	"path/filepath"
	"testing"

	"gopkg.in/yaml.v3"
)

func TestCISReferences(t *testing.T) {
	c, err := Load(filepath.Join("..", ".."))
	if err != nil {
		t.Fatal(err)
	}
	var root Item
	for _, it := range c.Controls {
		if it.Key == "linux.ssh.ssh_root_login_disabled" {
			root = it
		}
	}
	for platform, want := range map[string]string{"redhat": "cis_rhel9", "rocky": "cis_rhel9", "ubuntu": "cis_ubuntu2404", "suse": "", "iosxe": ""} {
		if got := c.BenchmarkFor(platform); got != want {
			t.Errorf("BenchmarkFor(%s) = %q, want %q", platform, got, want)
		}
	}
	if got := c.CISFor(root, "oraclelinux"); len(got) != 1 || got[0] != "5.1.20" {
		t.Errorf("CIS references of %s on oraclelinux = %v", root.Key, got)
	}
	if got := c.CISFor(root, "suse"); got != nil {
		t.Errorf("suse cites no benchmark, got %v", got)
	}
}

func TestRefsKeepNumbersAsWritten(t *testing.T) {
	var v struct {
		CIS map[string]Refs `yaml:"cis"`
	}
	src := "cis: {a: 1.10, b: [9.1.1, 9.2.1], c: 3.3}\n"
	if err := yaml.Unmarshal([]byte(src), &v); err != nil {
		t.Fatal(err)
	}
	if a := v.CIS["a"]; len(a) != 1 || a[0] != "1.10" {
		t.Errorf("a = %v, want [1.10]", a)
	}
	if b := v.CIS["b"]; len(b) != 2 || b[1] != "9.2.1" {
		t.Errorf("b = %v", b)
	}
	if c := v.CIS["c"]; len(c) != 1 || c[0] != "3.3" {
		t.Errorf("c = %v", c)
	}
}

func TestLoadRepositoryCatalog(t *testing.T) {
	c, err := Load(filepath.Join("..", ".."))
	if err != nil {
		t.Fatal(err)
	}
	if got := len(c.ControlsFor("redhat")); got != 138 {
		t.Errorf("redhat controls = %d, want 138", got)
	}
	if got := len(c.ControlsFor("ubuntu")); got != 137 {
		t.Errorf("ubuntu controls = %d, want 137", got)
	}
	if got := len(c.ControlsFor("iosxe")); got != 22 {
		t.Errorf("iosxe controls = %d, want 22", got)
	}
	if got := len(c.CollectorsFor("oraclelinux")); got != 10 {
		t.Errorf("oraclelinux collectors = %d, want 10", got)
	}
	if p := c.ScriptPath("windows", 4001); filepath.Base(p) != "4001.ps1" {
		t.Errorf("windows script path = %s", p)
	}
}

func TestSection(t *testing.T) {
	if s := (Item{Key: "linux.ssh.ssh_root_login_disabled"}).Section(); s != "ssh" {
		t.Errorf("section = %q", s)
	}
	if s := (Item{Key: "network.hostname"}).Section(); s != "network" {
		t.Errorf("section = %q", s)
	}
}
