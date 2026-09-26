# CLAUDE.md

Single-file static app: all markup, CSS, and JS live in `index.html`. No build step, no dependencies.

## Run

```bash
python3 -m http.server 8001   # or: npm start
# http://localhost:8001
```

## Config (top of the `<script>` block in `index.html`)

- `ALIEN_CONFIG.APP_SLUG` / `APP_ID` — from https://dev.alien.org/. `APP_ID` is a placeholder until registered.
- `PAYMENT_CONFIG.STUB_MODE` / `REWARD_STUB` — `true` simulates auth, entry payment, and reward payout. Flip to `false` only once real credentials are set; real login opens an OAuth popup to `alien.org` and waits for an `ALIEN_AUTH_SUCCESS` postMessage.
- The SDK auto-falls back to stub mode if `window.Alien` isn't loaded.

## Conventions

- Keep it single-file vanilla JS; no frameworks, no CDN CSS.
- All mutable state goes in the global `state` object (see `ARCHITECTURE.md`).
- Bilingual text uses `data-en` / `data-ur` attributes; RTL applies to `.textual` wrappers only, layout containers stay LTR.
- Preserve ARIA live regions and 1–4 / Enter / Space keyboard handling.

## Deploy

Static from repo root: GitHub Pages (main, `/`), `npx vercel --prod`, or `npx netlify-cli deploy --prod --dir=.`.
