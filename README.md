# 🎤 JASSI — Self-Improving Songwriter

AI agent that learns Karan Aujla's style and writes songs for character Jaskirat Singh Rangi (Bamial → Lyari → Singer).

## System

```
Jaskirat — Singer
Origin: Bamial, Pathankot
25 years: Lyari, Karachi
Style: Karan Aujla × Diljit
Motto: "Dard bata mat — dard dikha, ek image, baaki listener"
```

## Autoresearch Loop

### Learner (10 min)
- Reads 10 Karan Aujla songs per cycle
- Analyzes: emotion, technique, hook, word patterns
- Writes detailed notes per song
- Creates summary after each 10-song batch
- Updates dataset.json with findings

### Writer (5 min)
- Reads latest learnings + dataset
- Writes 1 Jaskirat song (Karan Aujla style)
- Scores /100 against 10 criteria
- Saves with analysis: what worked, what failed
- Adds one new rule per cycle

### Fetcher (40 min)
- Downloads 20 new Karan Aujla songs per cycle
- Tracks downloaded songs to avoid duplicates

## File Structure

```
├── README.md
├── dataset.json              # Word bank, techniques, analyzed songs
├── fetch-new.sh              # Lyrics download script
├── top20.md                  # Top 20 songs analysis
├── extended-lyrics.md        # Extended lyrics collection
├── lyrics/                   # Downloaded raw lyrics
├── training/                 # Learning documents
│   ├── 01-word-analysis.md   # Karan's words, hooks, patterns
│   ├── 02-practice-hooks.md  # Practice hooks + scores
│   └── analyzed/             # Per-song analysis files
└── autoresearch/
    ├── program.md            # Agent instructions
    └── results/              # Written songs + scores
```

## Scoring

Each song scored /100 on:
1. Hook Catchiness
2. Emotional Weight
3. Hidden Depth
4. Karan Feel
5. Word Choice (street Punjabi)
6. Grammar Breaks
7. One Line = One Idea
8. Object Carries Emotion
9. No Direct Emotion
10. Singability

## Rules (living — evolves with learning)

1. Objects over words
2. Questions > statements
3. Casual > formal
4. One feeling per song
5. End unresolved
6. Start with O/Ho/Ve
7. End with kude/goriye/ve
8. English word sparingly
9. Repetition makes memory
10. Grammar breaks = personality
