# Architecture Decisions

## Why Single-File HTML

- Zero build pipeline means zero bundler surprises during a live demo.
- Static hosting on Vercel/Netlify works out of the box.
- Fast cold load and low operational complexity.

## Why Vanilla JS Instead of React

- No hydration/runtime overhead.
- Tiny footprint and immediate interactivity.
- Straightforward state transitions for 5-screen UI.

## Why Inline CSS (No Tailwind CDN)

- Full control over design and micro-interactions.
- No dependency on CDN class generation behavior.
- Better reliability and predictable render output.

## State Management Pattern

All mutable values live in one global `state` object:

- `currentQuestion`, `score`, `answers`
- `timerId`, `sessionId`, `isTransitioning`
- `user`, `paymentTx`, `rewardTx`, `lang`

This prevents scope bugs (`NaN` scores), timer leaks, and listener duplication.

## Dual-Mode Alien SDK

- **Real mode**: uses `window.Alien` when SDK exists.
- **Stub mode**: realistic auth/payment/reward simulation when SDK is unavailable.
- UI remains visually identical across both modes for demo consistency.

## RTL Strategy

- RTL is applied on `.textual` content wrappers only.
- Layout containers (`.app`, progress/timer rows) are forced LTR to avoid flex inversion bugs.
- Quiz options use language-aware padding so check indicators remain intuitive in both languages.

## Accessibility-First Choices

- Progress bar ARIA values, timer live region, result assertive announcements.
- Keyboard support for answers (1-4 keys and Enter/Space).
- Focus handoff after screen transitions.

## Cost to Run

- **$0 hosting** on Vercel or Netlify free tier.
- No backend required for demo mode.
- Real wallet payouts can be introduced when Alien SDK/API is fully enabled.
