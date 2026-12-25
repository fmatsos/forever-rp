# get.sh id...: from the client, one after the other, waiting when the site asks for it
for i in "$@"; do [ -s f/$i ] && continue; for t in 1 2 3 4 5; do curl -s -m 90 -o f/$i "https://wago.tools/api/casc/$i?product=wowf&download"; [ -s f/$i ] && ! head -c 12 f/$i | grep -q "error code" && break; rm -f f/$i; sleep 25; done; sleep .35; done
