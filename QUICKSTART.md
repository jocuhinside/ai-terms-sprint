# Deploy in 60 Seconds

## Local
python3 -m http.server 8001
# Visit http://localhost:8001

## Vercel
npx vercel --prod

## Netlify
npx netlify-cli deploy --prod --dir=.

## Connect Your Alien App
1. Go to https://dev.alien.org/
2. Register your app, get slug + ID
3. Open index.html, lines near the top config block
4. Replace APP_SLUG and APP_ID
5. Set STUB_MODE to false
6. Redeploy
