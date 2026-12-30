# ReStock --- Build Plan

The coding steps for version 1, in order. This file says **what to build
next**; `version_1.md` says **when it is done**. The rules stay in the
files each step names; if this file differs from them, stop and ask.

Barcode scanning and PDF export are version 1.1 (`version_1_1.md`). Do
not build them here.

Status on 2026-12-30: the login without Google is built (see "First test
build"). No other screen is built.

## How to use it

0.  While "First test build" below is not done, take its first part that
    is not **Done**. Rule 2 does not apply to it.
1.  Take the first step that is not **Done**. Read only the files and
    screens it names, and open each screen in Figma before building it
    (links: `design/DESIGN_CHANGES.md`, "Where the design is").
2.  Build one step at a time. Do not start the next until every
    box of the step is ticked in `version_1.md`. Only these six may
    wait, because they need a later screen: 4-8 and 5-2 are ticked in
    step 6; 5-3 in step 7; 5-5, 6-1 and 6-2 in step 10.
3.  When a step is done, set its status here to Done with the date, and
    set its entries in `DESIGN_CHANGES.md` to Built.
4.  A button can lead to a screen or action from a later step (for
    example Archive on Edit Product, or Erase now on X4). Draw the button
    now and connect it in the step that builds the other part. Until
    then, tapping it does nothing.
5.  The owner commits. Never commit or push.
6.  If a step needs a screen or state that is not in Figma, stop and ask
    the owner. Never make up the look.
7.  A step's **Small points** are known gaps. Settle them in that step,
    and write the answer into the file that holds the rule. Where it says
    "ask the owner", ask before building that part.

Short names below: **Flow** is `design/RESTOCK_SCREEN_FLOW.md`,
**Design** is `design/DESIGN.md`. The other files are in `plans/`.

## Rules for every step

-   Colours, text styles, spacing and radius come from the theme file,
    never typed in a screen (Design §1--7).
-   Icons come only from Lucide, through `lucide_icons_flutter`. The one
    exception is Google's logo (Design, "Icons").
-   All text is in `app_en.arb` and `app_km.arb`. The Khmer is a draft
    until the owner has checked `design/KHMER_TEXT.txt`.
-   Everything tappable is at least 48 x 48 dp (Flow §3b).
-   Every screen works offline, except login, saving Shop details, and
    adding, deleting, restoring or erasing a business or account.
-   Checks pass: `flutter analyze` and `flutter test` for the app;
    `pnpm lint`, `pnpm typecheck` and `pnpm test` for the server.

## Waiting for the owner

Only the Google Cloud project stops a step: step 4 cannot be finished
without it. For the others, use what the last column says and carry on.
Version 1 is not finished until all but the last row are done.

| Open | Needed for | Until then |
|------|------------|------------|
| Colours, dark theme, app logo | the final look | greys from Design §1, the "LOGO" box |
| Khmer and Latin font files | the final look | the system font |
| Check of the Khmer text | release | the draft text |
| Google Cloud project (sign-in client IDs) | 4-4 | ask the owner when step 4 starts (see the note there) |
| Resend account and email domain | real emails, for the full run in 12-4 | the fake email sender in tests |
| Terms and Privacy pages, with their web address | a public release | both links open a simple placeholder page in the app |

## First test build

The owner decided on 2026-12-30 to build a small app that works first,
test it, and then go on from there: **login first, without Google**, then
the owner tests it, then the rest. **Until the test build is done, follow
this order instead of the step order below.** Each part builds only what
its row says. The rest of the step is built afterwards.

| Part | What | From step | Status |
|------|------|-----------|--------|
| T1 | Login: register, log in by email or phone, change a forgotten password, log out | 1, 2, 4 | Built 2026-12-30, waiting for the owner's test |
| T2 | The rest of the base: shared components | 1 | Not started |
| T3 | First business, phone database, stock calculation, sync queue | 3, 4, 5 | Not started |
| T4 | Menu, Home and Products | 6 | Not started |
| T5 | Add, view and edit a product | 7 | Not started |
| T6 | Record stock, History | 8 | Not started |
| T7 | Small sync: server and app | 3, 5 | Not started |
| T8 | The owner tests it on two phones | | Not started |

Do not start T2 until the owner has tested T1.

### Login (T1)

-   **Not built yet:** Google login (hidden on 05 and 06), the splash
    (01, 02), choosing the language on first launch (02b), Update needed
    (02c), the first business (M5), a deleted account (X4), and real
    emails.
-   After login the app opens a **test page** (`logged_in_screen.dart`).
    It is not in Figma. T4 replaces it with Home.
-   Email and phone codes are written to the server log
    (`EMAIL_SENDER=log`, `SMS_SENDER=log`).
-   The dark theme can be chosen and is remembered, but looks the same as
    light until its colours are chosen.
-   **To run it:** open Docker Desktop, then `pnpm server:setup` (once),
    `pnpm dev`, and in `mobile/` the run command from `CLAUDE.md`.

### Small sync (T7)

It uses the real sync operation format, queue, tables and download cursor
(`api.md` §6, §7; `data_model.md` §2, §3.4, §3.5), so the full sync is
added to it later without starting again.

| In the small sync | Added later |
|-------------------|-------------|
| Upload new products, categories and movements, and product edits | Deletes, restore |
| Sending the same change twice saves it once | Upload lock and rate limits |
| The newest edit of a field wins; prices are one block | Conflict log and its screens, delete against edit |
| Download changes in pages, from the saved cursor | First sync progress, hiding stock during it |
| Sync when the app opens, after a change, and every 30 seconds while open | Sync while the app is closed |
| A failed upload stays in the queue and is tried at the next sync | Longer waits between tries |
| One business for each account | Several businesses |

-   Movements are never merged or overwritten: both phones' entries count.
-   The data of the test build may be thrown away.

### The test build is done when

1.  With no internet, a product can be added, stock recorded, and both are
    still there after closing the app.
2.  With internet back, both show on a second phone within about 30
    seconds, with the same stock number.
3.  Two phones that each record stock offline end with the same number.
4.  Tests cover the stock calculation, sending twice, and point 3.
5.  The owner has tried it and said what to change.

Then go through the steps below from step 1, and build what is still
missing in each. Tick a box in `version_1.md` only when its whole check
passes, not because the test build has a part of it.

## Overview

| Step | What | Status |
|------|------|--------|
| 1 | Base: schema, theme, icons, shared components | Not started |
| 2 | Server: database and login | Not started |
| 3 | Server: businesses and sync | Not started |
| 4 | App: login and first business | Not started |
| 5 | App: local database and sync engine | Not started |
| 6 | App: menu, Home and Products | Not started |
| 7 | App: add, view and edit a product | Not started |
| 8 | App: record stock, History | Not started |
| 9 | App: stock report | Not started |
| 10 | App: More, Sync screen and conflicts | Not started |
| 11 | App: archive, swipe and delete | Not started |
| 12 | Full check before release | Not started |

## Steps

### 1. Base

-   **Build:** rename `sku` to `barcode` in
    `shared/schema/sync_op.schema.json` and run `pnpm codegen`; add
    `lucide_icons_flutter`, `device_info_plus` and `url_launcher` to
    `pubspec.yaml`; `app.db` (the phone's own settings and login state);
    the theme file; the shared components; the Khmer / English switch.
-   **Screens:** 5 · Components.
-   **Rules:** Design (all), Flow §3, §3b, §4, `requirement.md` §4,
    `data_model.md` §3.1, §3.2.
-   **Done when:** `version_1.md` 1-1 to 1-5 are ticked.

### 2. Server: database and login

-   **Build:** the tables, tokens, and the auth and account endpoints; add
    `SMS_SENDER` to `server/.env.example`.
-   **Rules:** `data_model.md` §1, §2; `api.md` §1--4, §8;
    `requirement.md` §5.
-   **Small points:** the words of the emails are not written yet. Write them in Khmer and
    English, and show the owner before using them.
-   **Before staging:** `TRUST_PROXY` must take the client IP from
    `Fly-Client-IP` (`requirement.md` §5.5); now it only turns on
    Fastify's own setting. Also remove phone accounts that were never
    verified after 7 days, and old `rate_limits` rows.
-   **Done when:** `version_1.md` 2-1 to 2-4 are ticked.

### 3. Server: businesses and sync

-   **Build:** the business endpoints, business passes, push, pull,
    conflicts, and erasing after 30 days.
-   **Rules:** `api.md` §5--7, `sync_feature.md` §4--7,
    `data_model.md` §2.4--2.11.
-   **Done when:** `version_1.md` 3-1 to 3-7 are ticked.

### 4. App: login and first business

-   **Screens:** 01, 02, 02b, 02c, 03--09, E1--E3, E5--E8, S5, M5, M5b, X4.
-   **Rules:** `features.md` §2, §3; Flow §2, §2b, §2g (M5), §2h (X4),
    §2k (S5), §3, §5; `api.md` §1--5; `data_model.md` §3.1, §3.2.
-   **Ask the owner first:** when this step starts, tell the owner that
    Google login (4-4) needs a Google Cloud project, and guide them
    through it one step at a time. They create it; do not do it for them.
    What is needed (`requirement.md` §7):
    1.  A Web client ID. It goes in `GOOGLE_CLIENT_IDS` (server `.env`)
        and `GOOGLE_SERVER_CLIENT_ID` (`mobile/config/dev.json`).
    2.  An Android client ID for `com.sovannarith.restock.dev`, with the
        SHA-1 of the debug key. Find the SHA-1 for them.

    While waiting, build the rest of the step. Leave 4-4 empty until
    Google login works.
-   **Small points:** E2 shows "{n} tries left", but the server sends no
    number. Suggested: the app counts the wrong tries itself, from 5, and
    starts again with each new code. The other error messages (Flow §2b,
    "Other errors") are a draft until the owner has checked them. An account whose businesses are all
    deleted opens X6b, which is built in step 11.
-   **Done when:** `version_1.md` 4-1 to 4-7 and 4-9 are ticked (4-8 in
    step 6).

### 5. App: local database and sync engine

-   **Build:** one database per business, the sync queue, the first sync,
    sync while open and in the background.
-   **Rules:** `data_model.md` §3, §4; `sync_feature.md` §2--6;
    `api.md` §5--7; `stack.md` §4, §5.
-   **Done when:** `version_1.md` 5-1, 5-4 and 5-6 are ticked (5-2 in
    step 6, 5-3 in step 7, 5-5 in step 10).

### 6. App: menu, Home and Products

-   **Screens:** 10, 10b, 10c, 10d, 15, 15b--15h, P1, P2, S6, and the Sync
    Icon states.
-   **Rules:** `features.md` §4--6; Flow §2e, §2f, §2k (S6), §2l, §3, §5.
-   **Small points:**
    1.  Restock card: tapping it always opens Running low, which is empty
        when products are only Out of stock. Suggested: open Out of stock
        when nothing is running low. The files also do not say what the
        card shows when both counts are 0. Ask the owner about both.
    2.  Unit words: Figma shows "18 btl", "18 bottles", "2 bags" and
        "12 box". Suggested: always the plain unit word ("18 bottle").
        Ask the owner.
-   **Done when:** `version_1.md` 6-3 to 6-8, 4-8 and 5-2 are ticked
    (6-1 and 6-2 in step 10).

### 7. App: add, view and edit a product

-   **Screens:** 11, 11b, 12, 12b, 13, 13b, P4, P4b, D2, D6. Not S1--S3 (version
    1.1).
-   **Rules:** `features.md` §4, §5; Flow §2d, §2f, §2l, §5.
-   **Done when:** `version_1.md` 7-1 to 7-10 and 5-3 are ticked.

### 8. App: record stock, History

-   **Screens:** 14a, 14b, 14c--14e, 16, 16b--16d, 17, P3.
-   **Rules:** `features.md` §4, §5; `sync_feature.md` §7; Flow §2c, §2e,
    §2f, §2l (History), §5.
-   **Done when:** `version_1.md` 8-1 to 8-5 are ticked.

### 9. App: stock report

-   **Screens:** R1. Not R1b, R2 (version 1.1) or R3 (never).
-   **Rules:** `features.md` §4 "Reports"; Flow §2j.
-   **Done when:** `version_1.md` 9-1 to 9-2 are ticked.

### 10. App: More, Sync screen and conflicts

-   **Screens:** 18, M1--M4, M4b--M4f, D4, D5, P5, S4.
-   **Rules:** `features.md` §2, §4 "More", §6; `api.md` §3 (log out,
    refresh), §5; `data_model.md` §3.1; `sync_feature.md` §6--8; Flow §2,
    §2d, §2g, §2k, §3, §5.
-   **Small points:** a change that the server refuses must be reported
    with its reason, but the Sync screen (M4) has no place for it. Ask the
    owner where it goes.
-   **Done when:** `version_1.md` 10-1 to 10-8, 5-5, 6-1 and 6-2 are
    ticked.

### 11. App: archive, swipe and delete

-   **Screens:** A1--A7, A8a--A8c, D1, X1--X3, X3b, X5--X8, X6b.
-   **Rules:** `features.md` §2, §5; `api.md` §3--5; `data_model.md` §2.4,
    §3.1; Flow §2 (Enter Code), §2d, §2h, §2i.
-   **Small points:**
    1.  X3 is not drawn with a wrong password, and the server answers
        `reauth_required` for a wrong password and for a wrong code.
        Suggested: `login_failed` and `code_wrong`, shown under the field
        as in E1 and E2. The words for a wrong password are in Flow §2b.
    2.  Log out on X4 or X6b with unsynced changes: the D4 warning offers
        Sync now, which cannot work there. Suggested: only Cancel and Log
        out anyway. Ask the owner.
-   **Done when:** `version_1.md` 11-1 to 11-6 are ticked.

### 12. Full check before release

-   **Rules:** `version_1.md`, `requirement.md` §8 (testing on a real
    phone), §9.
-   **Done when:** `version_1.md` 12-1 to 12-7 are ticked.
