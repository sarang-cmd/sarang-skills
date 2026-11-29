# design.md template

Write the user's design language into a single file named `design.md`. Every later screen reads it first. Fill every section with concrete values (hex codes, px sizes, ms durations), not adjectives. If the user gave inputs (brand colour, character, voice), use them exactly; otherwise choose and flag them as assumptions.

```markdown
# [App name] design language

## App in one line
[What it is, who it's for, what the user does in it.]

## Genre
**[Quiet | Character | Atmosphere | Data | Loud]**
Why: [one sentence tying the genre to what the user does]

## The gap we own
[What every competitor does the same way, and the one thing none of them own that we take: a colour, a material, a character, or a signature moment.]

## Signature moment
[The single moment/object/character people would screenshot, and where it appears.]

## Colour tokens
- background: #______
- surface: #______
- ink (primary text): #______
- ink-muted: #______
- accent: #______  (used only for: ______)
- semantic: good #______ · warning #______ · error #______ (only if the genre needs them)
Rule: every colour other than background/surface/ink/accent has a stated meaning.

## Type scale
- Family: ______ (single family)
- Hero: __px / weight __
- Title: __px / weight __
- Body: __px / weight __
- Label: __px / weight __

## Spacing scale
4 / 8 / 16 / 24 / 32 (use nothing else)

## Radius
One value: __px (pills/circles allowed only for ______)

## Motion
- Easing: spring (stiffness __, damping __) or cubic-bezier(__)
- Durations: small __ms · large __ms
- Rules: things overshoot slightly and settle; nothing pops in from nowhere; honour reduced-motion.

## Icon style
[One set, one stroke weight/fill style.]

## Voice
Three words: ______, ______, ______
Five example lines:
1. [welcome / home]
2. [notification]
3. [empty state]
4. [error]
5. [win / celebration]

## Key states
- Empty screen: [what it looks and says]
- Error: [what it looks and says]
- Win: [what it looks and says]

## Per-screen rule
Each screen has ONE job and ONE hero element. Name them in the screen's spec before building.
```

## Using it

- Prompt to self at the start of every screen: "Read design.md first. Build the [screen]. One job on this screen. Then check it against design.md and fix anything that breaks it."
- If a requested screen needs something the file doesn't define (a new colour, a new radius), extend `design.md` first, then build. Don't improvise in the screen.
