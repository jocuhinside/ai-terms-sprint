#!/usr/bin/env bash
# Verifies a Claude Code release manifest against Anthropic's pinned
# release signing key (security/claude-code-release-key.asc) instead of
# trusting whatever key downloads.claude.ai happens to serve at run time.
#
# Usage: security/verify-claude-code.sh <version>
# Example: security/verify-claude-code.sh 2.1.89

set -euo pipefail

VERSION="${1:?Usage: $0 <version>}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PINNED_KEY="$SCRIPT_DIR/claude-code-release-key.asc"
EXPECTED_FPR="31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE"
REPO="https://downloads.claude.ai/claude-code-releases"

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

export GNUPGHOME="$WORKDIR/gnupg"
mkdir -m 700 "$GNUPGHOME"

gpg --batch --quiet --import "$PINNED_KEY"

FPR="$(gpg --batch --with-colons --fingerprint security@anthropic.com \
  | awk -F: '/^fpr:/ { print $10; exit }')"

if [[ "$FPR" != "$EXPECTED_FPR" ]]; then
  echo "error: pinned key fingerprint mismatch (got $FPR, expected $EXPECTED_FPR)" >&2
  exit 1
fi

curl -fsSL "$REPO/$VERSION/manifest.json" -o "$WORKDIR/manifest.json"
curl -fsSL "$REPO/$VERSION/manifest.json.sig" -o "$WORKDIR/manifest.json.sig"

gpg --batch --verify "$WORKDIR/manifest.json.sig" "$WORKDIR/manifest.json"

echo "OK: manifest.json for Claude Code $VERSION is signed by the pinned Anthropic release key."
