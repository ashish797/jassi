# Self-Improving Songwriter — program.md

## Goal
Write Punjabi-Hindi songs in the style of Karan Aujla for the character Jaskirat Singh Rangi.

## The Loop

```
READ dataset.json (word bank, techniques, patterns)
  ↓
READ training/ (learn from previous attempts + scores)
  ↓
WRITE 1 song (follow template below)
  ↓
SCORE the song (self-evaluate against 10 criteria)
  ↓
SAVE results + learn what failed
  ↓
MODIFY approach based on failures
  ↓
REPEAT
```

## Song Template (modifiable by agent)

Each song must have:
- 1 HOOK (repetitive, catchy, carries hidden emotion)
- 2 VERSES (4 lines each, concrete images only)
- 1 BRIDGE (optional, the open-ending moment)
- No more than 80 words total

## Scoring Criteria (10 points each)

| # | Criteria | What it measures |
|---|---------|-----------------|
| 1 | Hook Catchiness | Would you hum this? |
| 2 | Emotional Weight | Does it make you feel something? |
| 3 | Hidden Depth | Surface ≠ meaning? |
| 4 | Karan Feel | Does it sound like Karan? |
| 5 | Word Choice | Street Punjabi, not formal Hindi |
| 6 | Grammar Breaks | Sounds like talking, not writing |
| 7 | One Line = One Idea | Not overloaded |
| 8 | Object Carries Emotion | Physical things carry feelings |
| 9 | No Direct Emotion | Never says "I'm sad/angry/lost" |
| 10 | Singability | Rhythm + melody potential |

**Total: /100**

## Improvement Rules

- Score 90-100: LOCK pattern, use as reference
- Score 70-89: Keep approach, refine word choice
- Score 50-69: Change approach, study failures
- Score below 50: Scrap and start over with different technique

## Previous Attempts Log

After each song, record:
1. The song
2. The score
3. What worked (top 3)
4. What failed (top 3)
5. One rule to add/modify

## Current Best Score
Track the highest scoring song as the benchmark to beat.

## Current Rules (living document)

These evolve based on what works:

1. **Objects over words** — "ghaadi" > "yaad"
2. **Questions > statements** — "kiddan?" > "main nahi jaanta"
3. **Casual > formal** — "kardi" > "karta hoon"
4. **One feeling per song** — pick ONE emotion, stay there
5. **End unresolved** — never resolve the song
6. **Start with O/Ho/Ve** — natural Punjabi openings
7. **End with kude/goriye/ve** — natural Punjabi closings
8. **English word sparingly** — max 1-2 per song
9. **Repetition makes memory** — hook must repeat
10. **Grammar breaks = personality** — sound human

---

## Instructions for Agent

1. Read dataset.json for word bank and patterns
2. Read training/01-word-analysis.md and training/02-practice-hooks.md for theory
3. Read previous song results for what worked/didn't
4. Write ONE song following the template
5. Score it honestly against all 10 criteria
6. Save to results/song-{number}.md with full analysis
7. If score > current best, update the "Current Rules" above
8. Add one new lesson learned to training log
9. Repeat
