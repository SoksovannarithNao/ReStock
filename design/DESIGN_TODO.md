# ReStock — Design work: where we stopped

> Design-session notes, not a build spec. For what to build, use
> `RESTOCK_SCREEN_FLOW.md` (here in `design/`) and the files in `plans/`. Last session: 2026-12-25.

## Figma

- File: **ReStock App Design** — https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design (key `A16y49I937FJZKYMOMFZlD`)
- Pages: Cover · Demo · Screens · Demo · Components · Demo · Reference · **Workspace (editing)** (id `21:6`, the real work)
- Greyscale wireframes only. Colour, final logo and font come later. Icons are Lucide.
- Workspace sections, top to bottom:
  - 1 · Launch & Login (01–09, 02b language, 02c update needed) · 1b · Login error states (E1–E3, E5–E8)
  - 2 · Main App (10 Home + 10b empty, 10c offline, 10d loading · 11 Add · 12, 12b Detail · 13, 13b Edit)
  - 3 · Stock In / Out sheets (14a, 14b)
  - 4 · Tabs (`56:532`): 15, 15b–h Products · 16, 16b–d History · 17 Movement Detail · 18 More
  - 4b · Pop-ups D1, D2, D4, D6 · 4c · Pickers P1–P4, P4b · 4d · More screens M1–M5, M4b, D5, P5 (`80:1355`)
  - 4e · Delete business / account X1–X8 (`86:1583`)
  - 4f · Archive products A1–A8 (`95:2254`)
  - 4g · Reports R1 (version 1), R1b, R2 (version 1.1), R3 (`110:2047`)
  - 4h · Scanner S1–S3 (version 1.1), Help and small states S4–S6 (`116:2330`)
  - 5 · Components (`20:125`) · 6 · Reference (other apps)
- Components 1–23 (the last ones: 17 Dialog `72:727`, 18 Dialog / Stacked `72:735`,
  19 Empty State Card `73:1088`, 20 Option Row `75:965`, 21 Sync Icon set `84:1542`, 22 Primary Button / Loading `116:2206`, 23 Toast `116:2213`).

## Done

Login + errors, Home (4 states), Add / Detail / Edit product, Stock in/out sheets,
Products and History (normal, empty, no results, running low, nothing in range, one product),
Movement detail, More, pop-ups (delete product, discard, log out), pickers (sort,
category, date range), Shop details, Categories (+ edit sheet, delete warning),
Sync + conflict log, Switch business + New business (also first-login setup),
Sync Icon in every top bar, Delete business / account (type DELETE, confirm it's you,
account deleted, erase now), Archive products (button on Edit Product, Undo toast,
Archived filter, archived detail, search, swipe a row for Delete / Archive / Edit, swipe tip). Default currency setting was removed (not in features.md).
All of it is written up in `RESTOCK_SCREEN_FLOW.md` sections 2–6.

## Design vs plan: decided 2026-12-24 (done in Figma and the plan files)

1. Barcode in v1 (replaces SKU), typed only; scanning is version 1.1 (2026-12-25); product photos later.
2. Register: email code first, then New business (M5). No shop name on Register.
3. Register never says an email already has an account (E4 removed). Forgot password does say when no account uses the email (2026-12-30).
4. Adjust reason is saved in the note.
5. Keep Theme and Help & feedback; low-stock push alerts and CSV export later.
6. No Record stock button on Products (Home and Product Detail have it).
7. Search covers product names and barcodes; History searches by product.
8. One Restock card; negative stock counts as Out of stock and is tagged "Count needed" (15e).

**Done 2026-12-30:** `sku` is renamed to `barcode` in `shared/schema/sync_op.schema.json`.

**Version 1.1 only** (`plans/version_1_1.md`): a barcode scanner package, and a PDF and a print / share
package (`pdf` and `printing` are the candidates; test Khmer product names first).

## Still left

The version 1 screens found missing in the check of 2026-12-25 are drawn: 11b, 14c–14e, M4c–M4f, M5b,
X3b, X6b. What is left needs the owner:

1. **Look:** colours, final logo and the final font (must support Khmer).
2. **Check the Khmer** in `KHMER_TEXT.txt`: a draft of all the app text, written by Claude, now with the
   team (2026-12-24). Do not put
   it in the app until the owner has checked it.
3. **After any Workspace change:** refresh the **Demo** pages before presenting (last refreshed
   2026-12-24, before the 2026-12-25 and 2026-12-26 changes to 02c (new), 11b, 14c–14e, M4c–M4f, M5b, X3b, X6b (all new), M4, M4b, 10d, 12b, 13b, 15f–15h, P4, P4b, D6, R1, 16, 17, 18, D4 and the hidden scan buttons; their icons and Google logo are up to date; Demo · Screens is clickable, start at "App launch").

## Known small issues

- None open. (Decided 2026-12-24: after a new password the owner goes back to login; api.md matches.)
- Riel sign ៛ shows as "KHR" in the wireframes (Inter lacks it); the app must use a
  Khmer-capable font.
- Switches are 32 tall: give them a 48dp tap area in code. Product Detail chips (24 tall)
  must not be tappable.

## How we work (owner's rules)

- One thing at a time; short answers.
- Follow the plan files in `plans/`. If design and plan disagree, ask, then update both.
- Sizes and styles are in `DESIGN.md`, per screen in `DESIGN_SCREENS.md` (measured 2026-12-24).
  Measure again after the UI designer changes the look.
- After every UI change, update `RESTOCK_SCREEN_FLOW.md` (and its "Last updated" line) and add a
  line to `DESIGN_CHANGES.md`. If a new screen is added, put it in a step in
  `plans/build_plan.md` too, so Claude Code knows what to build.
- Run a UI/UX design-flaw scan (UI UX Pro Max skill) when asked.
- v1 is local-host testing only (phone login codes go to the server log, no SMS).
