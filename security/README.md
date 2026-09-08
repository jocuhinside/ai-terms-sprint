# Claude Code release signing key

`claude-code-release-key.asc` is Anthropic's published GPG public key used to
sign each Claude Code release manifest (`manifest.json` / `manifest.json.sig`
under `https://downloads.claude.ai/claude-code-releases/<version>/`). It is
pinned here, rather than fetched fresh on every use, so a compromise of
`downloads.claude.ai` can't silently swap in a different signing key.

- **Fingerprint:** `31DD DE24 DDFA B679 F42D 7BD2 BAA9 29FF 1A7E CACE`
- **UID:** `Anthropic Claude Code Release Signing <security@anthropic.com>`
- **Source:** `https://downloads.claude.ai/keys/claude-code.asc`
- **Docs:** https://code.claude.com/docs/en/setup#binary-integrity-and-code-signing

## Verify a release

```bash
security/verify-claude-code.sh <version>
# e.g. security/verify-claude-code.sh 2.1.89
```

The script imports the pinned key into a scratch GNUPGHOME, checks its
fingerprint against the value above, downloads that version's
`manifest.json` and `manifest.json.sig`, and verifies the detached
signature. A `Good signature` line confirms the manifest — and therefore
every binary checksum it lists — was signed by Anthropic's release key.

## Rotating the pinned key

If Anthropic rotates the release signing key, re-download it and update the
fingerprint in this file, in `README.md`, and in `verify-claude-code.sh`:

```bash
curl -fsSL https://downloads.claude.ai/keys/claude-code.asc \
  -o security/claude-code-release-key.asc
gpg --show-keys security/claude-code-release-key.asc
```
