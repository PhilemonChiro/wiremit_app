# Wiremit Flutter practical

A dashboard, a flow to add a card to Apple or Google Wallet, and an identity check with a document and a liveness check. Everything is mocked, there is no backend.

## Run it

Flutter 3.47.1 (stable).

```bash
git clone https://github.com/PhilemonChiro/wiremit_app.git
cd wiremit_app
flutter pub get
flutter run
```

Tests:

```bash
flutter analyze
flutter test
cd packages/wm_ui && flutter test
```

## Try the different paths

The debug switches only show in debug builds.

- **Dashboard failure:** Profile tab, turn on "Debug: dashboard fails to load". Turn it off there to recover.
- **Liveness failure:** on the liveness step, use the debug menu in the top bar to fail a check or time out.
- **Wallet success:** any 6 digits, and tick the terms.
- **Wrong code three times:** enter 000000 three times.
- **Card not eligible:** set "eligibleForWallet": false in lib/data/data.json, then do a full restart.

## How it is built

Each feature has its own folder with models, controllers and views. Shared code is in lib/core, and the components and tokens are in packages/wm_ui.

- **Repository:** screens never read the JSON. DataRepository loads it with a delay and can be told to fail.
- **DTO to model:** the JSON is mapped once, so the rest of the app uses proper types. 1,000 items are parsed in an isolate to keep the skeleton smooth.
- **Riverpod notifiers:** each flow is a set of steps held in one notifier. Leaving a flow disposes it, which stops its timers and resets it.
- **Money is kept in cents** and only formatted when shown.

## Privacy

- Photos are encrypted with AES-256-GCM before they are written. The key is in secure storage (Keychain on iOS).
- The camera's and file picker's own unencrypted copies are deleted straight after reading.
- Photos and key are deleted when you submit or leave the flow. If the app is killed halfway, they are deleted the next time the flow opens.
- The card number is masked. Face ID, fingerprint or passcode shows it for 30 seconds, and it hides when the app goes to the background.
- Card data is never logged.

## Performance

Measured in profile mode on an iPhone XS Max (2018), iOS 18.7.9.

- **Startup:** first frame in about 82 ms. The data loads after that, behind a skeleton.
- **Activity list:** only the rows near the screen are built. In a scripted scroll, none of the 817 frames went over the 16.7 ms budget for 60 fps. The slowest took about 6 ms to build and 6 ms to draw.
- **What I improved:** all four tabs were built at startup, even the ones nobody had opened. Now only the open tab is built. The work after Flutter starts dropped from 22 ms to 13 ms, and the first frame from 94 ms to 82 ms (middle of five launches each).

![Activity list in DevTools](docs/devtools.png)

## Packages

| Package | What it does | Why I chose it | Cost to remove |
|---|---|---|---|
| flutter_riverpod | State management | Easy to test, and cleans up when a screen closes | High, every controller uses it |
| camera | Preview and photos | Flutter's own plugin | Medium, one controller and the preview |
| permission_handler | Camera permission and opening Settings | Tells "denied" from "permanently denied" | Low, one controller |
| file_picker | Upload a JPG, PNG or PDF | Image pickers don't do PDF | Low, one method |
| local_auth | Face ID, fingerprint or passcode | Flutter's own plugin | Low, one controller |
| flutter_secure_storage | Photo key and the hide balance choice | Uses the phone's own secure storage | Low, three files |
| cryptography | AES-GCM | Writing my own encryption would be a mistake | Low, one file |
| cupertino_icons | Outlined icons | Matches the outlined style in the brief | Medium, used on most screens |

## UX rationale

**Principles**
- **Progressive disclosure:** the camera is explained first, and the phone only asks after you tap Continue.
- **Hick's law:** the identity check is split into steps with one main decision each.
- **Fitts's law:** main buttons are full width and 52 high, touch targets are at least 48.
- **Jakob's law:** the wallet buttons are the official ones people already know.
- **Nielsen, help people recover:** errors say what to do next. Liveness failed tells you to find good light or take off your glasses.

**Trust**
- The app says why it needs the camera, and that photos are encrypted, before asking.
- If the dashboard can't load, the first thing it says is "Your money is safe".
- Wallet guidelines: Apple's "Add to Apple Wallet guidelines" and Google's "Google Wallet brand guidelines". I used the official artwork and wording.

**Palette**
- Green is for actions and success, everything else stays neutral. It is Wiremit's colour, but the logo's bright green was too light behind white text (about 2.7:1), so I went darker to 5.4:1.
- Calculated the contrast for each text and background pair. The lowest in light is about 4.8, and in dark about 5.4. AA needs 4.5.

![Light and dark palette with contrast](docs/palette.png)

**Apps I look up to**
- **Pinterest:** each picture's space is filled with a colour before it loads, so the page doesn't jump around. My skeletons do the same job, they hold the space until the data is ready.
- **X:** when new posts come in, it shows a small button instead of moving what you are reading. I like that it doesn't take over the screen. My failed refresh works the same way, a small message and the old balance stays.
- **Spotify:** the small player stays at the bottom while you move around, so you never lose your place. It feels friendly because the music never stops for the app.

**One thing I changed from the wireframes**
- The balance card. Plain grey looked disabled and plain green looked flat, so I added fine lines like the ones on a banknote.

**Form against function**
- A failed refresh shows a small message and keeps the old balance. A full error page is clearer, but it would worry people.
- The lines on the balance card fade out behind the text. They look better across the whole card, but the balance has to be easy to read.


## Testing

- Tested on: iPhone XS Max, iOS 18.7.9, and the iPhone simulator. I have not tested on Android.
- The OTP code input is mocked so that any 6 digits pass except 000000. Three wrong codes end the flow, and asking for a new code doesn't reset the tries

## Assumptions

- A new code does not reset the three attempts.
- Identity stops at "in review", because there is no backend to approve it.
- The liveness check uses 4 of the 5 poses each time.

## Not finished, and what I would do next

- **Test on Android.** I would do this first. The fingerprint and app switcher setup is in the code, but I have not run it. I would go through both flows on an emulator and a real phone, and check permissions, the back button and large text.
- **Remember wallet and identity status after a restart.** They are only kept in memory for now. I would save them the same way as the theme, but only finished results, so a flow someone left halfway starts again. In a real app the server and the wallet would have the final say.
- **Card limits.** The button only shows a "coming soon" message for now. I would add daily and monthly limits, and ask for Face ID before raising one but not before lowering it. The server would have to enforce them.

## More about this project

- [Decisions log](DECISIONS.md)
- [How I used AI](AI_USAGE.md)