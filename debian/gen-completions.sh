#!/bin/sh
# Generate minikube's shell completions into a package root.
#
# Usage: gen-completions.sh <minikube-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. Upstream generates them with cobra.
set -eu

MINIKUBE=$1
ROOT=$2

# minikube creates ~/.minikube (or $MINIKUBE_HOME) and reads ~/.docker on
# every run: keep all of that out of the builder's home.
FAKE_HOME=$(mktemp -d)
trap 'rm -rf "$FAKE_HOME"' EXIT
run() {
    HOME="$FAKE_HOME" MINIKUBE_HOME="$FAKE_HOME" XDG_CONFIG_HOME="$FAKE_HOME/.config" \
        XDG_CACHE_HOME="$FAKE_HOME/.cache" MINIKUBE_WANTUPDATENOTIFICATION=false \
        "$MINIKUBE" "$@" 2>/dev/null
}

BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
# vendor_completions.d, not /usr/share/fish/completions: Ubuntu's fish-common
# ships its own minikube.fish there, and vendor completions take precedence.
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

run completion bash > "$BASH_DIR/minikube"
run completion zsh > "$ZSH_DIR/_minikube"
run completion fish > "$FISH_DIR/minikube.fish"

# Fail loudly if cobra's output format changes.
grep -q '__start_minikube minikube' "$BASH_DIR/minikube"
grep -q '^#compdef minikube' "$ZSH_DIR/_minikube"
grep -q '^complete -c minikube ' "$FISH_DIR/minikube.fish"

chmod 644 "$BASH_DIR/minikube" "$ZSH_DIR/_minikube" "$FISH_DIR/minikube.fish"
