# AI usage

I used AI on this project. This is what I used it for and what I changed.

## Mock data
- Tool: Claude
- What it did: generated the 1,000 activity items in lib/data/data.json.
- What I changed: added fields contactlessPayments, onlinePayments, mobileNumber in customer

## Palette
- Tool: Claude
- What it did: suggested colours, compared options and checked contrast
- What I decided or changed: adjusted the chips colours in light mode bacause they where hard to see and faint

## Tests
- Tool: Claude
- What it did: drafted app tests in /test and the the golden test on status chip packages/wm_ui/test/status_chip_golden_test.dart
- What I changed: adjusted the result difference percent from 0.01 to 0.03 because the test in github CI drew the pixels diffrently from my Macbook (device used for development)

## Planning and review (Claude)
- Turned the brief into a time plan and a checklist for each component. This included technical suggestions, such as image encryption implementation, a golden test on the status chip and performance tests 
- Reviewed the finished repo on 16 Dec: ran the tests and the app and checked contrast

## Everything else
I wrote the app code, components and README myself, without AI.