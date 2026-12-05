# Staying steady in the round

**The idea:** in a live screen, talking through your thinking is the test. "Here's what I'm trying next" scores better than correct code written in silence. You don't need to feel calm. You need a loop to follow.

## The build loop

```
1 RESTATE ──► 2 EXAMPLE ──► 3 PLAN ──► 4 CODE ──► 5 TEST ──► 6 EDGES
   │                                    ▲            │
   └── stuck anywhere? go back one ─────┘◄───────────┘
```

1. **Restate.** "So I'm taking ___ and returning ___." Ask one question. ("Can the list be empty?")
2. **Example.** Work one small input to its output by hand, out loud or in a comment.
3. **Plan.** "I'll loop over… keep a map of… then sort by…" Two or three steps, before you type.
4. **Code.** The simplest version that works first. Say each step as you write it.
5. **Test.** Run the example from step 2. Read the output out loud.
6. **Edges.** Empty input. Duplicates. Ties. Bad data. Name one, even if you don't code it.

## The debug loop

```
COMPARE ──► GUESS ──► CONFIRM ──► FIX ──► RE-RUN ──► SWEEP
expected     "I think    one print   smallest   --check    same bug
vs actual    it's ___"   or a        change               anywhere
                         breakpoint                        else?
```

- **Compare** before you open code. Which lines are wrong? Which are right? The right lines tell you where the bug isn't.
- **Guess out loud**, even if you're unsure. A wrong guess you test is still progress.
- **Confirm** with one targeted `print()` or `breakpoint()`, not ten.
- **Sweep.** One bug usually has a sibling. Look for the same mistake nearby.

## When your mind goes blank

These are normal things engineers say. Use them word for word.

| Moment | Say |
|--------|-----|
| Blank right after the prompt | "Let me restate it to make sure I've got it." |
| Don't know where to start | "Let me do one example by hand first." |
| Forgot syntax | "I don't remember the exact syntax for ___. Can I look it up, or should I write it how I think it goes?" |
| Code isn't working | "Let me add a print and see what ___ actually is." |
| Long silence mid-thought | "I'm deciding between ___ and ___." (half a sentence is enough) |
| You realize you're wrong | "Actually, that breaks when ___. Let me change it." Catching your own bug counts in your favor. |
| Out of time | "This works for ___. Next I'd handle ___." |

## What's usually scored

- **Basic skills:** loops, dicts/maps, arrays, types, async, reading someone else's code.
- **Thought process:** can they follow you? Do you test? Do you notice edge cases?
- **Not scored:** typing speed, remembering every method name, a perfect first draft.
