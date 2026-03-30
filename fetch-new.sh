#!/bin/bash
# Karan Aujla Song Fetcher v2

DIR="/data/.openclaw/founderclaw/ceo/results/karan-aujla-lyrics"
TRACKER="$DIR/downloaded.txt"
LYRICS_DIR="$DIR/lyrics"
mkdir -p "$LYRICS_DIR"

# New songs to fetch
NEW_SONGS="2am 48rhymes 57 77magnitude 80degrees addisunni antidote askaboutme atpeace barbar boligunsup boyfriend chugondo courtside daytona deal dilfookde dontlike facts gameover guilty haanhaigeaa herethere him idkhow imadomythiiing ink itaintlegal itzahustle kokavscoca lautana letemplay mexico mfgabhru nanana ontop ontop2 oouuu povpointofview ppopculture redlight sharab sheonit sifarsafar sikandertitletrack tellme theyknow unreachable velly wavy whothey whtb ydg ykwim youreutho"

DOWNLOADED=0
for slug in $NEW_SONGS; do
    if [ $DOWNLOADED -ge 20 ]; then break; fi
    
    # Skip if already downloaded
    if grep -qi "^${slug}$" "$TRACKER" 2>/dev/null; then continue; fi
    
    echo "[fetch] $slug"
    CONTAINER=1 ~/.agents/skills/browse/dist/browse goto "https://www.azlyrics.com/lyrics/karanaujla/${slug}.html" 2>/dev/null
    sleep 1.5
    PAGE=$(CONTAINER=1 ~/.agents/skills/browse/dist/browse text 2>/dev/null)
    
    if echo "$PAGE" | grep -q "Page Not Found\|Welcome to AZLyrics"; then
        echo "[skip] 404: $slug"
        continue
    fi
    
    LYRICS=$(echo "$PAGE" | sed -n '/Ouça músicas/,$ !p' | head -60 | tail -n +5)
    if [ ${#LYRICS} -lt 50 ]; then
        echo "[skip] no lyrics: $slug"
        continue
    fi
    
    echo "## $slug" > "$LYRICS_DIR/${slug}.md"
    echo "" >> "$LYRICS_DIR/${slug}.md"
    echo "$LYRICS" >> "$LYRICS_DIR/${slug}.md"
    echo "$slug" >> "$TRACKER"
    DOWNLOADED=$((DOWNLOADED + 1))
    echo "[saved] $slug ($DOWNLOADED/20)"
done

echo "[done] Downloaded $DOWNLOADED new songs"
echo "[total] $(wc -l < "$TRACKER") songs tracked"
