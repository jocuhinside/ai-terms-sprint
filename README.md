# AI Terms Sprint — اردو + English

Bot-resistant, bilingual AI engineering quiz powered by Alien ID proof-of-humanity and Alien Wallet micropayments.

![Screenshot Placeholder](./screenshot-placeholder.png)

## Quick Start (Local)

```bash
cd /home/jocoundhindside/projects/ai-terms-sprint
python3 -m http.server 8001
# Open http://localhost:8001
```

## Deploy

### Vercel

```bash
cd /home/jocoundhindside/projects/ai-terms-sprint && npx vercel --prod
```

### Netlify

```bash
cd /home/jocoundhindside/projects/ai-terms-sprint && npx netlify-cli deploy --prod --dir=.
```

## Architecture at a Glance

- **Single-file app (`index.html`)** for instant load, zero build failures, and dead-simple demo reliability.
- **Vanilla JS + inline CSS** for high performance and no framework/runtime overhead.
- **Five-screen state machine**: HOME → QUIZ → FEEDBACK → RESULT + LOADING transitions.
- **Alien dual-mode integration**: real SDK path when available, seamless stub fallback for hackathon demos.

## Alien Integration

At the top of `index.html`, replace:

- `ALIEN_CONFIG.APP_SLUG`
- `ALIEN_CONFIG.APP_ID`

Then switch:

- `PAYMENT_CONFIG.STUB_MODE` → `false`
- `PAYMENT_CONFIG.REWARD_STUB` → `false`

`APP_SECRET` is intentionally **not** used in frontend code.

## Quiz Content (8 Hard Questions)

The quiz focuses on practical AI production topics:

1. Throughput vs user-perceived latency
2. 429 handling with exponential backoff + jitter
3. Context window budgeting
4. Batching + concurrency for throughput
5. RAG hallucination root causes
6. Eval distribution mismatch in production
7. TTFT optimization architecture
8. High-stakes legal chatbot evaluation strategy

## Bilingual System (English + Urdu)

- All static text uses `data-en` and `data-ur` attributes.
- Language toggle updates text and ARIA messaging instantly.
- RTL is applied to **text containers only** to avoid flex/progress layout breakage.
- Urdu font is preloaded with fallback stack for robust rendering.

## License

MIT

## Credits

Built with Claude Opus 4.6 via Cline.
