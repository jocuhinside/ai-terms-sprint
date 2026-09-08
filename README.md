# AI Terms Sprint — اردو + English

Single-file, mobile-first bilingual quiz app (`index.html`) with Alien ID login and wallet-ready flows.

## Run locally

```bash
cd /home/jocoundhindside/projects/ai-terms-sprint
python3 -m http.server 8001
# Open http://localhost:8001
```

## GitHub Pages deployment (no build step)

This project is static and deploys directly from repo root.

- **Repository URL format:** `https://github.com/<your-username>/ai-terms-sprint`
- **Pages URL format:** `https://<your-username>.github.io/ai-terms-sprint/`

Enable in GitHub UI:

1. Open your repo on GitHub.
2. Go to **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Select branch **main** and folder **/(root)**.
5. Save, wait for deployment, then open the Pages URL.

## Claude Code release signing key

This repo pins Anthropic's Claude Code release signing key at
`security/claude-code-release-key.asc` (fingerprint
`31DD DE24 DDFA B679 F42D 7BD2 BAA9 29FF 1A7E CACE`, uid
`Anthropic Claude Code Release Signing <security@anthropic.com>`) so
contributors can verify a Claude Code release manifest without trusting
whatever key `downloads.claude.ai` serves at fetch time. See
[`security/README.md`](security/README.md) for usage.
