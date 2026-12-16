# Decisions

I logged the first two on 12 Dec, then fell behind. I filled in the rest on 16 Dec, using my commit history for the dates.

**12 Dec**
- Tokens live in packages/wm_ui/lib/src/tokens, one file per kind, exported via tokens.dart.
- Colours use a ThemeExtension (WmColors) because ColorScheme has no options for success/warning or chip backgrounds.
- Poppins is bundled inside wm_ui, so the components look the same wherever they are used.
- Green because it is Wiremit's own colour. The bright green in the logo is too light for white button text (about 2.7:1), so I went darker to reach 5.4:1. Dark mode uses a brighter green with dark text instead.

**13 Dec**
- Used the official Apple and Google wallet button images instead of drawing my own.
- Riverpod for state. Pages watch a provider, the logic stays in the controllers.
- Chip and skeleton colours were too faint on light mode, made them stronger.
- Moved the components off the dashboard into their own gallery page.

**14 Dec**
- Wallet and identity status live in one app state, so flows A and B update the dashboard directly.
- Built all the identity screens first with no logic, then wired them up after.
- The dashboard shows only the 5 latest items. It is for a quick look, See all has the rest.

**15 Dec**
- Liveness picks 4 of the 5 checks in a random order for near real life simulation.
- With no camera, the flow shows a placeholder so it still works on a simulator.
- The OTP code input is mocked so that any 6 digits pass except 000000. Three wrong codes end the flow, and asking for a new code doesn't reset the tries

**16 Dec**
- A failed refresh keeps the old data. Swapping someone's balance for an error page would only worry them.
- The balance starts hidden until the saved choice is read, so it never flashes.
- Dropped IndexedStack. It built all four tabs at startup, now only the open one is built.
- Turned off Riverpod's automatic retry. The customer decides with "Try again".
- The theme follows the phone until the customer picks light or dark, then it remembers.
- The golden test covers the status chip, because it uses every status colour in both themes.
- The golden test failed on CI but passed on my Mac. Linux draws the chips 2.64% differently, so I raised the limit from 1% to 3%. A changed chip background is still caught.
- Tested at 200% text on a 360 wide screen and several rows ran off the edge. They now wrap or scroll. The card face stops at 130% so it keeps the shape of a real card.
- The wireframe has a plain grey balance card. In the app it looked disabled, even though it is the most important thing on the screen. I tried plain green, but it looked flat. So I added fine lines like the ones on a banknote.
