# Debugging Guide — Known Tripups

## 1) Urdu RTL breaks flexbox layout
- **Symptoms:** Progress/timer alignment flips unexpectedly.
- **Root cause:** Global `dir=rtl` applied to layout containers.
- **Fix:** Apply RTL only to text wrappers; keep layout containers LTR.

## 2) `process.env` in browser
- **Symptoms:** `ReferenceError: process is not defined`.
- **Root cause:** Node-style env access in frontend-only app.
- **Fix:** Use `ALIEN_CONFIG`, `PAYMENT_CONFIG`, `APP_CONFIG` constants.

## 3) Timer keeps running after quiz
- **Symptoms:** Negative timer or post-quiz interval errors.
- **Root cause:** Missing `clearInterval` on completion/reset.
- **Fix:** Store `state.timerId`, clear in `finishQuiz()` and reset paths.

## 4) Score scope / NaN
- **Symptoms:** Score becomes `NaN` or resets incorrectly.
- **Root cause:** Local-scoped score variable.
- **Fix:** Keep all mutable state in global `state` object.

## 5) Confetti CDN fails
- **Symptoms:** `confetti is not a function`.
- **Root cause:** Missing/wrong script URL or load order.
- **Fix:** Use jsDelivr URL and guard with `typeof confetti === 'function'`.

## 6) Missing mobile viewport
- **Symptoms:** Tiny unreadable UI on mobile.
- **Root cause:** Missing/incorrect `<meta name="viewport">`.
- **Fix:** Include exact viewport meta with `user-scalable=no`.

## 7) First-load transition flicker
- **Symptoms:** Initial element jump/flash.
- **Root cause:** Transitions firing before first paint stabilizes.
- **Fix:** `.no-transition` class removed after DOMContentLoaded + short delay.

## 8) Vercel “No Framework Detected” build failure
- **Symptoms:** Deploy attempts build and fails.
- **Root cause:** Vercel expects framework build command by default.
- **Fix:** `vercel.json` with empty `buildCommand` and static rewrite.

## 9) Manual fixes overwritten
- **Symptoms:** Working patches disappear after new generation.
- **Root cause:** Full-file regeneration without checkpoint.
- **Fix:** Commit each known-good checkpoint to git.

## 10) Tailwind CDN class gaps
- **Symptoms:** Some utility classes silently don’t render.
- **Root cause:** CDN limitations/runtime mismatch.
- **Fix:** Use explicit inline CSS only.

## 11) Event listener accumulation
- **Symptoms:** Multiple answer submissions on repeat plays.
- **Root cause:** Re-registering listeners per render.
- **Fix:** Register once and use event delegation.

## 12) Session ID collisions
- **Symptoms:** Duplicate session IDs across runs.
- **Root cause:** `Math.random()` low entropy pattern.
- **Fix:** Generate via `crypto.getRandomValues`.

## 13) Double-click answer race
- **Symptoms:** Two answers register during animation.
- **Root cause:** No transition guard.
- **Fix:** Use `state.isTransitioning` lock around answer handling.
