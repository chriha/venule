# Builds Venule and installs it as ven. "make help" lists what there is.
# macOS ships GNU Make 3.81, so nothing here may need a newer one.

# The Blood release that Venule is written for.
BLOOD_VERSION = 0.0.23
BLOOD = $(shell command -v blood 2>/dev/null || echo "$$HOME/.blood/bin/blood")

# ven goes to $(PREFIX)/bin. To change that: make install PREFIX="$HOME"
PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin

.PHONY: build install uninstall test clean help blood

build: blood ## build out/ven, the same as make alone
	@mkdir -p out
	"$(BLOOD)" pkg fetch
	"$(BLOOD)" build venule.main -o out/ven

# The new ven is moved into place in one step, so an open editor keeps running
# on the old one, and a build that fails leaves the installed one alone.
install: build ## build, then put ven into ~/.local/bin
	@out/ven --version >/dev/null
	@mkdir -p "$(BINDIR)"
	@cp out/ven "$(BINDIR)/.ven.new"
	@mv -f "$(BINDIR)/.ven.new" "$(BINDIR)/ven"
	@echo "installed $(BINDIR)/ven"

uninstall: ## remove the installed ven, but not your settings
	rm -f "$(BINDIR)/ven"

test: blood ## check the code and run the tests
	"$(BLOOD)" pkg fetch
	"$(BLOOD)" check
	"$(BLOOD)" test

clean: ## remove the built out/ven
	rm -f out/ven

help: ## show this list
	@awk -F ':.*## ' '/^[a-z]+:.*## / { printf "make %-10s %s\n", $$1, $$2 }' Makefile

blood:
	@found=$$("$(BLOOD)" --version 2>/dev/null | awk '{ print $$2; exit }'); \
	if [ "$$found" != "$(BLOOD_VERSION)" ]; then \
		echo "Venule needs Blood $(BLOOD_VERSION), but $(BLOOD) is $${found:-missing}. The README says how to install it." >&2; \
		exit 1; \
	fi
