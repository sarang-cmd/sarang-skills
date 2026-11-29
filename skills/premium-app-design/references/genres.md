# The five genres

Contents: [Quiet](#quiet) · [Character](#character) · [Atmosphere](#atmosphere) · [Data](#data) · [Loud](#loud)

Each section gives: who it's for, the rules, the stand-out move, reference apps, and how to translate the rules into concrete design decisions. Follow the rules of ONE genre. Revenue figures cited for reference apps are third-party estimates (AppMonkey, Nov 2026) and only there to show the approach works.

---

## Quiet

**Open it to: get something done.** Productivity, planners, finance, travel, utilities.
**Reference apps:** Structured (~$1.3M/mo), Flighty (~$1.1M/mo).

### Rules
1. **Neutral background, one accent colour.** Everything else is grey or ink. The accent marks only what matters *now*.
2. **The type does the work.** No decoration. Weight and size create the hierarchy.
3. **Big numbers, small labels.** The thing the user came for is the biggest thing on screen.
4. **Lots of space.** Space is what makes calm feel expensive.

### Stand out: one signature moment
Calm everywhere, then one moment people screenshot. Flighty is a calm list until a flight goes live and takes over the lock screen and Dynamic Island. Structured is plain until you see the whole day as one colourful timeline.

### Translating to decisions
- Palette: off-white or near-black background, ink text, one saturated accent used sparingly (current item, primary action, a single status).
- Type: one family, 2 to 3 weights; sizes jump decisively between hero number and labels.
- Layout: generous padding (24 to 32), few borders, separate with space not lines.
- Pick the signature moment early (live activity, timeline view, a state change that takes over the screen) and let it be the only loud thing.

---

## Character

**Open it to: come back every day.** Wellness, habits, learning, companions, kids.
**Reference apps:** Duolingo (~$33M/mo), Finch (~$3.7M/mo), Tolan (~$1.4M/mo).

### Rules
1. **A character with real emotions.** Happy, proud, worried, sad. It reacts to what the user did.
2. **Rounded shapes.** People prefer curves to sharp corners; a character is curves with a face.
3. **Bold colours you own.** One loud brand colour, used the same way everywhere.
4. **Big celebrations.** When the user does something right, the screen throws a party.

### Stand out: give the character a job and a story
A mascot in the corner is decoration. A character that *needs the user* is a product. Finch's bird grows when you take care of yourself; Duolingo's owl reacts to your streak; in Tolan the character is the whole conversation. **Test: if you deleted it, the app should stop working.**

### Translating to decisions
- Define the character's emotional states (at least happy, proud, worried, sad) and what user behaviour triggers each.
- Large radii everywhere; no sharp corners.
- One brand colour as a full-bleed background for key moments (streak, win).
- Design the celebration screen first; it is the core loop's reward.
- Notifications are in the character's voice, specific and a little cheeky.

---

## Atmosphere

**Open it to: step into a mood.** Sleep, meditation, focus, mood.
**Reference apps:** Calm (~$12M/mo), Opal (~$6.6M/mo; Apple Design Award 2025).

### Rules
1. **Full-screen imagery or 3D.** The picture is the interface (a lake, a glowing stone).
2. **Dark or soft colour, slow motion.** Nothing snaps; everything fades and breathes.
3. **Very little text.** If it needs a paragraph, it belongs in settings.
4. **Sound is part of the design.** The screen changes how you feel before you tap anything.

### Stand out: one material nobody else owns
Opal built its brand around one gem: on the home screen, in the score, in the ads. One object, everywhere.

### Translating to decisions
- Choose the single hero material/object/scene and reuse it across home, score, empty state, ads.
- Dark or low-contrast soft palettes; text is sparse, light weight, high legibility over imagery.
- Long, eased fades (400 to 800 ms+); no snappy bounces.
- Specify an audio/haptic layer in design.md even if not built yet (ambient bed, tap sound, haptic on completion).

---

## Data

**Open it to: see their life as numbers.** Fitness, health, sleep tracking, money tracking.
**Reference app:** Bevel (~$730K/mo).

### Rules
1. **One hero number per screen.** Not twelve equal stats. One score, huge.
2. **Colour means something.** Green is good, red is a warning. Never decoration.
3. **Rings and gauges, not tables.** A ring is readable in one glance.
4. **Numbers that roll.** Animated counts make it feel alive.

### Stand out: tell people what the number means
Bevel pairs every score with a plain-English coach. A number is data; "You slept badly, take it easy today" is a product.

### Translating to decisions
- Each screen: one hero metric (ring/gauge) with secondary metrics visibly smaller.
- Define a semantic colour scale (good / okay / warning) and never use those colours otherwise.
- Always add an interpretation line under or beside the score, in plain human language with a suggested action.
- Count-up animation on first reveal of a number; respect reduced-motion settings.

---

## Loud

**Open it to: express their taste.** Social, events, dating, creators.
**Reference app:** Partiful (~$1.9M/mo, free app, revenue largely from paid look upgrades).

### Rules
1. **Huge, expressive type.** Headlines you could put on a poster.
2. **User content is the design.** Their photos, words, colours.
3. **Themes and effects to choose.** Every pick is a reason to share and a reason to pay.
4. **Copy with personality.** Write like the friend who sends the invite.

### Stand out: chaos on top, a strict grid underneath
It looks chaotic but is controlled: the layout is strict and only the skin is loud. Then let people make it theirs. Design is what the product sells.

### Translating to decisions
- Build a rigid layout grid and component structure first; make the *skin* (fonts, colour fields, effects, backgrounds) swappable.
- Offer a small set of distinct themes/fonts as the user's choice moment; consider which are premium.
- Let user-provided content (photo, title, colour) drive the screen's look.
- Voice: informal, funny, specific.
