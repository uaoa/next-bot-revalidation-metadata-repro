#!/bin/bash
# Run after `npm run build && npm start` (port 3191).
BROWSER='Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36'
BOT='facebookexternalhit/1.1 (+http://www.facebook.com/externalhit_uatext.php)'
shell() { curl -s -A "$BROWSER" http://localhost:3191/ | grep -o '</main>.\{0,25\}' | head -1; }

echo "browser, build-time shell:      $(shell)"
sleep 3   # revalidate is 2s, let the shell go stale
curl -s -o /dev/null -A "$BOT" -H 'RSC: 1' 'http://localhost:3191/?_rsc'
sleep 1   # background revalidation
echo "browser, after bot revalidation: $(shell)"
