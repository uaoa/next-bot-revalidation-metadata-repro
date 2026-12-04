# Reproduction: HTML-limited bot revalidation drops the metadata outlet boundary

Next.js 16.5.0 (same code on canary), `cacheComponents: true`, default `htmlLimitedBots`.

```bash
npm install
npm run build
npm start          # port 3191
./check.sh         # in another terminal
```

Output:

```
browser, build-time shell:      </main><!--$--><!--/$--><!--/&--
browser, after bot revalidation: </main><!--/&--><script>requestA
```

1. The page shell revalidates every 2 s (`cacheLife({ revalidate: 2 })`).
2. After it goes stale, a navigation (RSC) request with `facebookexternalhit` UA triggers the background revalidation.
3. The regenerated shell is rendered with blocking metadata: no `<Suspense name="Next.MetadataOutlet">`, so no `<!--$--><!--/$-->` after `</main>`.
4. Browsers now get that shell, while their RSC payload still has the outlet Suspense, so hydration fails with React #418 (`Hydration failed because the server rendered HTML didn't match the client`) on every load until a browser request regenerates the shell.
