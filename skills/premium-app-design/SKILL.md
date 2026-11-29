---
name: premium-app-design
description: Design and build app screens (mobile or web) that look premium instead of generic AI output, using a "pick one genre, follow its rules, own one signature moment" system drawn from top-earning apps (Duolingo, Finch, Calm, Opal, Flighty, Structured, Bevel, Partiful). Use whenever the user is designing or building an app, UI screen, onboarding, dashboard, widget, paywall, or landing page and cares about it looking good, premium, polished or distinctive; asks why their app "looks cheap", "looks AI-generated" or "looks vibe-coded"; wants a design language, design system, style guide or design.md; or wants UI feedback or a design critique. Trigger even if they never say "genre" or "premium". Do NOT use for pure backend or logic work with no UI.
---

# Premium App Design

## The idea

Ask an AI for "an app" with no direction and you get the average of every app it has seen: a gradient from the calm apps, emoji from the cute ones, three equal stat cards from dashboards. That is a bit of everything, so it is nothing. The colour (often indigo or purple) is a symptom; the real problem is **no point of view**. People judge a page's look in about 50 ms, before reading a word.

Premium apps fix this the same way every time:

1. They **pick one genre** and follow its rules.
2. They add **one signature thing** nobody else in their category owns.
3. They apply **five universal rules** (below) to every screen.
4. They write all of it down once, then check every screen against it.

Your job is to do the same. Don't start building screens until a genre is chosen and a `design.md` exists (or the user already has one).

## Workflow

### 1. Understand the app
Get a one-line description of the app, what the user *does* in it, and any brand inputs (colour, character, voice). If something is missing, ask at most one short question, or state a clear assumption and proceed. Don't interrogate.

### 2. Pick ONE genre
Pick by **what the user does**, not what you or the user find prettier.

| Genre | The user opens it to... | Typical categories | Reference apps |
|---|---|---|---|
| **Quiet** | get something done | productivity, planners, finance, travel, utilities | Structured, Flighty |
| **Character** | come back every day | wellness, habits, learning, companions, kids | Duolingo, Finch, Tolan |
| **Atmosphere** | step into a mood | sleep, meditation, focus, mood | Calm, Opal |
| **Data** | see their life as numbers | fitness, health, sleep tracking, money tracking | Bevel |
| **Loud** | express their taste | social, events, dating, creators | Partiful |

Tie-breakers: if they open it to finish a task, it's Quiet, even if they love mascots. If it lives or dies on a daily habit, it's Character. **Never mix two genres**; mixing is how you land back at the average. If the user insists on a hybrid, name one primary genre and keep the other to a single small accent, and tell them why.

Say which genre you chose and the one-sentence reason. Then read that genre's section in `references/genres.md`.

### 3. Find the gap and the signature moment
Every genre has a rule for standing out (Quiet: one screenshot-worthy moment; Character: give the character a job and a story; Atmosphere: one material nobody owns; Data: explain what the number means; Loud: chaos on top, strict grid underneath). Decide the user's signature: a colour, a material, a character, or a moment. Test: if you deleted it, the app would feel generic.

If AppMonkey tools are available (`search_apps`, `get_app_screenshots`, etc.), you can ground this in real competitor screens. See `references/research-workflow.md`. Otherwise, reason from the genre's reference apps and what the user tells you.

### 4. Write `design.md`
Use the template in `references/design-md-template.md`. It captures genre, the gap, colour tokens, type scale, spacing scale, radius, motion, icon style, voice (with sample lines), and how the empty screen, error and win look. Save it as a file for the user. If one already exists, read it and follow it instead of making a new one.

### 5. Build screens
For every screen: read `design.md` first, give the screen **one job**, build it, then run the cheap test below against it and fix anything that breaks the system. Don't skip the fix pass.

### 6. Design the non-obvious surfaces
Design the empty state, error state and "win" state for real, not as grey boxes. If the product is a tracker or habit tool, consider the widget and notification before the app itself (see "Widgets and notifications").

## The five rules every premium app shares

These hold in every genre.

1. **One job per screen.** Each screen answers one question or asks for one action. If you need a second headline, you need a second screen. Name the hero element before you build.
2. **One system.** One font family, one icon set, one spacing scale (4 / 8 / 16 / 24 / 32), one corner radius, used everywhere with no exceptions. Define these as tokens (CSS variables, theme object, etc.) and reference only the tokens.
3. **Motion that settles.** Use springs, not linear slides: things overshoot slightly and settle. Nothing pops in from nowhere. (CSS: a `cubic-bezier` with slight overshoot or a spring library; SwiftUI: `.spring`.) In Atmosphere apps, go slower: fade and breathe.
4. **Copy like a person.** Short, warm, specific. Write the line a friend would say, not what a form would say. "Access denied" becomes "You set this rule yesterday. Past you was right."
5. **Design the moments AI skips.** The empty screen, the error, the win. Cheap apps show a grey box; premium apps show personality there.

## Default AI tells to avoid

Strip these out unless the chosen genre explicitly calls for them:

- Purple/indigo-to-pink gradient headers "just because"
- "Welcome back! 👋" style greetings with emoji standing in for icons or design
- Three equal stat cards in a row (violates one hero number / one job)
- Several accent colours with no meaning
- Mixed icon styles, radii, or font families
- Generic grey skeleton boxes as the empty state
- System-sounding copy ("Something went wrong", "No data available")
- Linear or instant transitions
- A mascot or emoji bolted on in a corner with no role (decoration, not character)

## Widgets and notifications

For trackers, habit apps and utilities, the app is increasingly just the settings. Build in this order: **1. widget, 2. notification, 3. app.**

- **Widget:** you get about two seconds and a few centimetres. One number, one action, readable at a glance.
- **Notification:** often the most important screen. Bad: "Don't forget to log today!" Good is specific, well-timed and human, like "You've been on Instagram for fifteen minutes. Let's cool down." Write 3 to 5 candidate lines in the app's voice whenever you design one.

## The cheap test

Run this before calling any screen done, and report which items fail and what you changed:

- [ ] One genre picked, and I can say why it fits what the user does
- [ ] One background, one accent; every other colour has a meaning
- [ ] One font family, one icon set, one spacing scale, one radius
- [ ] The screen has one job and one hero element
- [ ] No emoji doing a designer's job; no gradient "just because"
- [ ] Motion settles (springs); nothing pops in from nowhere
- [ ] Empty screen, error and win are designed, not default
- [ ] Every line of copy sounds like a person
- [ ] There's one signature moment people would screenshot
- [ ] If the character / material / moment were deleted, the app would feel generic (that means it's doing its job)

## Giving feedback on an existing design

When critiquing a user's existing screens rather than building: identify which genre it is trying to be (or that it has none), run the cheap test, list the failing items in priority order, and propose the single highest-impact change first (usually: pick a genre, collapse to one hero element, or fix the system tokens).

## Reference files

- `references/genres.md`: the rules and stand-out move for each of the five genres, plus reference apps. **Read the section for the chosen genre before designing.**
- `references/design-md-template.md`: the template for the `design.md` file.
- `references/research-workflow.md`: optional competitor research with the AppMonkey MCP, with the exact prompt sequence.
