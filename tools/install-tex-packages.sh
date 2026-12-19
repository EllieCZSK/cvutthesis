#!/bin/sh
# Installs the TeX packages listed in tex-packages.txt, for TeX Live or MiKTeX (Linux/macOS).
#
# Usage (from the project folder):
#   sh tools/install-tex-packages.sh
#   sh tools/install-tex-packages.sh --dry-run
# A system-wide TeX Live may need sudo (or `tlmgr init-usertree` + `tlmgr --usermode`).

set -u
dry_run=""
[ "${1:-}" = "--dry-run" ] && dry_run="--dry-run"

# Runs tlmgr and shows its output. tlmgr can stop ("Terminating") and still exit with 0,
# so its output is checked too.
run_tlmgr() {
	log=$(mktemp)
	{ tlmgr "$@"; echo $? > "$log.status"; } 2>&1 | tee "$log"
	status=$(cat "$log.status")
	if grep -q 'tlmgr itself needs to be updated' "$log"; then
		echo "Update tlmgr first:  tlmgr update --self   (a run without --dry-run does it for you)" >&2
		rm -f "$log" "$log.status"
		exit 1
	fi
	! grep -q Terminating "$log" && [ "$status" -eq 0 ]
	ok=$?
	rm -f "$log" "$log.status"
	return $ok
}

packages=$(sed -e 's/#.*$//' -e 's/[[:space:]]*$//' -e '/^[[:space:]]*$/d' "$(dirname "$0")/tex-packages.txt")
failed=""

if command -v tlmgr >/dev/null 2>&1; then
	echo "TeX Live found. Packages to check: $(echo "$packages" | wc -l | tr -d ' ')"
	[ -z "$dry_run" ] && run_tlmgr update --self
	# Fast path: one call; tlmgr skips packages that are already installed
	# shellcheck disable=SC2086
	if run_tlmgr install $dry_run $packages; then echo "Done."; exit 0; fi
	# Slow path: one by one, so a single failure does not block the rest
	echo "Batch install reported errors; retrying one by one." >&2
	for p in $packages; do
		# shellcheck disable=SC2086
		run_tlmgr install $dry_run "$p" || failed="$failed $p"
	done
elif command -v miktex >/dev/null 2>&1; then
	# MiKTeX has no TeX Live collections; it also installs missing packages on
	# first use if "install missing packages on-the-fly" is enabled.
	packages=$(echo "$packages" | grep -v '^collection-')
	echo "MiKTeX found. Packages to check: $(echo "$packages" | wc -l | tr -d ' ')"
	if [ -n "$dry_run" ]; then echo "$packages" | sed 's/^/would install: /'; exit 0; fi
	miktex packages update-package-database
	for p in $packages; do
		out=$(miktex packages install "$p" 2>&1) || echo "$out" | grep -q 'already installed' || failed="$failed $p"
	done
else
	echo "Neither tlmgr (TeX Live) nor miktex (MiKTeX) is on PATH. Install one of them, then open a new terminal." >&2
	exit 1
fi

if [ -n "$failed" ]; then
	echo "Failed to install:$failed" >&2
	echo "If tlmgr says it needs to be updated, run: tlmgr update --self" >&2
	echo "Some packages may have a different name in your distribution; search for the missing .sty file." >&2
	exit 1
fi
echo "All packages installed."
