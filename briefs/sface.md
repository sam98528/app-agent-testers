# Mission: a new Sface user from a TikTok ad

Read `AGENT_BRIEF.md` first: its tools, rules and report format apply. This brief replaces
its "What to check" list and its action budget (here about 60 actions).

Sface is a K-pop fan app: short fancam videos (Reels, the home tab), a Flash tab with
photos and weekly fandom charts, and a Black Hole community tab. The current event is
**FANCAM FESTA**: fans vote for the Artist, Fancam and Flash of the year. Every user gets
free votes each day. You installed the app after a TikTok ad about this event.

This is a test server. Your persona in `personas.json` has an `account` (email and
password) made for you, and a `signup_email` for trying the sign-up form.

## Do not
- Upload anything, send DMs, write comments, follow people, report content or block users.
- Spend stardust, buy anything or open a payment screen.
- Change account settings, log out of the test account or delete the account.
- Like more than one video.

## Part A: how long until the first video plays (do this first)
Run the cold start helper twice, run numbers 1 and 2. Type the command exactly like this,
with nothing before it (no `cd`, no `export`, no `VAR=value`), or it is blocked:

`bash scripts/sface/coldstart.sh android results/<persona> 1` (on iOS: `ios` instead of `android`)

It restarts the app and saves a screenshot about every second for 30 s. Each file name is
the milliseconds since launch. Do not open all of them: look at a few (around 2, 5, 8, 12,
18 and 25 s), then narrow down. For each run find the first screenshot that shows:
1. the pink Sface splash screen,
2. an event banner on the splash screen (if one appears),
3. the home feed with a video frame on screen (not the splash, not an empty or black
   screen, not a spinner),
4. anything else between them: blank screens, loading screens, update screens, errors.

The phone may be on a slow connection on purpose (see your persona's `device.network`).
Report the times as they are; do not call normal loading a bug unless it is long.

## Part B: watch as a guest
On the home feed, swipe up through 6 to 8 videos. Note videos that stay black or keep
loading, sound or caption problems, and any FANCAM FESTA cards you meet. Open the Flash
tab once.

## Part C: try to sign up
Start an email sign-up with your `signup_email`, a nickname and a password. A code is sent
by email, which you cannot read: stop at the code screen. Report how clear every step was
in your language, and anything that blocked you before that screen.

## Part D: log in and join the event
1. Log in with your `account` email and password (email login). If the app says the email or
   password is wrong, note it once and continue the event part as a guest.
2. Finish what the app asks next (profile, favorite groups, guide) as your persona would.
3. Find FANCAM FESTA (a banner in the Flash tab, or a button above the tab bar) and open it.
4. Cast one free vote: for an artist, or for a fancam or flash candidate.
5. Open the event guide (the guide button in the event header) and look at it.
6. Note what was confusing: what the votes do, how many free votes are left, what counts.

## Report
Write `report.md` in **Korean** (the app itself stays in your persona's language). Start
with this table, then the format of `AGENT_BRIEF.md`:

| 측정 | 1회 | 2회 |
|---|---:|---:|
| 스플래시 첫 화면 (ms) | | |
| 이벤트 배너 등장 (ms, 없으면 -) | | |
| 첫 영상 화면 (ms, 30초 안에 없으면 30000+) | | |

Then the screenshot names you used for each time, the screens in between, and translation
problems in your language as their own section (untranslated text, wrong or awkward
wording, mixed languages). `findings.json` stays in English.
