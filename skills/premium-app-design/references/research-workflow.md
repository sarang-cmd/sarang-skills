# Optional: ground the design in real competitor apps (AppMonkey)

Use this when the user wants to base their design language on apps already winning in their category and the **AppMonkey MCP** is connected. It exposes tools such as `search_apps`, `get_app`, `get_app_screenshots`, `find_competitors` and `app_reviews`, with revenue estimates and real screens for 2.3M+ apps.

Check your tool list first (use `tool_search` for "appmonkey" if tools are deferred). If it isn't connected, don't pretend: tell the user they can add it under **Settings → Connectors** (from appmonkey.io), and meanwhile continue with the genre reference apps in `genres.md`.

The point is to build a design language **from patterns, without copying anyone**: extract what they share, find what none of them own, then add the user's own colour, character and voice.

## Five steps

1. **Find who's winning.** Top-earning apps in the user's category, with estimated monthly revenue, downloads and growth.
2. **Pull their real screens.** Store screenshots and in-app screens for the top ~5, grouped by screen type: onboarding, home, the main action, the paywall, the win.
3. **Name the genre, pull the rules.** Which of Quiet / Character / Atmosphere / Data / Loud are they in? Extract shared background and accent colours (hex), type (families, sizes, weights), spacing, corner radius, motion, icon style, and how the copy talks. Show each rule on a real screen.
4. **Find the gap.** What is every one of them doing the same way? Then name the one thing none of them own (a colour, a material, a character, a signature moment) that the user could take.
5. **Add the user.** Their colour, character, voice. Write it all into `design.md` using `design-md-template.md`.

## The prompts (adapt the bracketed parts)

1. Find who's winning
> Using AppMonkey, who are the top-earning apps in [category, e.g. Health & Fitness]? Show the top 10 with estimated revenue per month, downloads and how fast they're growing.

2. Pull their real screens
> Pull the App Store screenshots and in-app screens for the top 5. Group them by screen type: onboarding, home, the main action, the paywall, the win.

3. Name the genre, pull the rules
> Which design genre are these apps in: Quiet, Character, Atmosphere, Data or Loud? Then pull out the rules they share: background and accent colours (with hex), type (families, sizes, weights), spacing, corner radius, motion, icon style and how the copy talks. Show each rule on a real screen.

4. Find the gap
> What is every one of them doing the same way? List it. Then tell me the one thing none of them own (a colour, a material, a character, a signature moment) that I could take.

5. Add the user, write the file
> My app is [one line]. Our colour is [colour], our character is [character or none], our voice is [3 words]. Write my design language into design.md: genre, the gap we own, colour tokens, type scale, spacing scale, radius, motion rules, icon style, voice with 5 example lines, and how the empty screen, the error and the win look.

Every screen after that:
> Read design.md first. Build the [screen]. One job on this screen. Then check it against design.md and fix anything that breaks it.

## Notes

- Revenue numbers are estimates; present them as such.
- Don't recreate a competitor's screens or branding. Extract principles (the system), then differentiate via the gap.
