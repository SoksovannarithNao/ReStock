# ReStock

Follow `plans/groundrule.md` in every session.

**To know what to code next, open `plans/build_plan.md`.** It lists the
steps in order, with the screens and rules for each.

**To know when something is done, open `plans/version_1.md`.** It has the
goal, every function of version 1 and the check for each. Version 1 is
finished only when every box there is ticked. Tick a box only after
running its check.

**Never build anything marked "Version 1.1"** (barcode scanning, PDF
export) until every box in `plans/version_1.md` is ticked and the owner
says to start. Then follow `plans/version_1_1.md`.

**Before building or changing anything,** read the files and screens that
its step in `plans/build_plan.md` names. For work outside a step, read
the files below that cover it. Do not read all of them every time.

-   In `plans/` (what to build): `build_plan.md`, `version_1.md`,
    `features.md`, `sync_feature.md`,
    `data_model.md`, `api.md`, `requirement.md`, `stack.md`,
    `groundrule.md`.
-   In `design/` (how it looks and works on screen): `DESIGN.md`,
    `RESTOCK_SCREEN_FLOW.md`, `DESIGN_CHANGES.md`.

If two files disagree, stop and ask before building. For how a screen
looks, Figma decides (see "Figma is the UI reference").

-   What to build: `plans/features.md`, `plans/sync_feature.md`,
    `plans/data_model.md`, `plans/api.md`.
-   Screens, navigation and UI rules: `design/RESTOCK_SCREEN_FLOW.md`
    (matches the Figma design).
-   Versions, libraries and services: `plans/requirement.md`. Do not
    add or upgrade a dependency without changing that file too.
-   Repo: `mobile/` (Flutter, Android), `server/` (Fastify),
    `shared/schema/` (sync op schema). The generated files in
    `server/src/gen/` and `mobile/lib/gen/` come from `pnpm codegen`;
    never edit them by hand.

## Figma is the UI reference

-   File: https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design
    (key `A16y49I937FJZKYMOMFZlD`). Use only the page **Workspace
    (editing)** (`21:6`). The Demo pages are old copies; never build
    from them.
-   Before building or changing a screen, read that screen from Figma
    with the Figma connector. If Figma cannot be reached, stop and say
    so; do not build the look from memory.
-   **Figma decides** what a screen shows: layout, sizes, spacing,
    wording, order of items, and animation timing.
-   **The plan files decide** what Figma cannot show: data, sync, stock
    rules, validation, limits, when a state appears, and accessibility.
-   The owner edits Figma directly. If the look in Figma differs from
    `RESTOCK_SCREEN_FLOW.md`, follow Figma, update the flow file to
    match, and list what changed.
-   If a change in Figma would alter a rule or a feature (for example a
    new button or a removed step), stop and ask first.
-   Sizes, padding, gaps, radius, borders and text styles are in
    `design/DESIGN.md`: build the theme file from it. Exact numbers per
    screen are in `design/DESIGN_SCREENS.md`; it is long, so read only the
    part for the screen you are building.
-   **Every change made in Figma is written down in the same session:**
    add a line to `design/DESIGN_CHANGES.md` and update
    `RESTOCK_SCREEN_FLOW.md`, and `DESIGN.md` and `DESIGN_SCREENS.md` if
    a size or style changed. What to build next is in
    `plans/build_plan.md`.
-   A direct link to every screen is in `design/DESIGN_CHANGES.md`, "Where
    the design is".
-   The design is finished before building starts. While building, copy
    it as it is; do not redesign.
-   Ignore hidden layers in Figma: they are features saved for a later
    version.
-   The design is still greyscale. Keep colours, text styles and spacing
    in one theme file so they can be changed in one place.

## Icons

-   **Every icon comes from Lucide** (https://lucide.dev/icons), in Figma
    and in the app, now and for every new icon. No Material icons, no
    other icon set, no hand-drawn icons, no symbols typed as text.
-   The only exception is **Google's own logo on the sign-in button**
    (`design/assets/google_logo_3x.png`).
-   If Lucide has no icon that fits, stop and ask the owner.
-   In Flutter use `lucide_icons_flutter`, not `lucide_icons` (outdated).
    Which icon goes where: `design/DESIGN.md`, "Icons".

## Commands

| Task | Command |
|------|---------|
| Install Node packages | `pnpm install` |
| Server dev | `pnpm dev` |
| Server checks | `pnpm lint`, `pnpm typecheck`, `pnpm test` |
| Regenerate sync types | `pnpm codegen` |
| App checks | `cd mobile`, `flutter analyze`, `flutter test` |
| Run the app | `cd mobile`, `flutter run --flavor dev --dart-define-from-file=config/dev.json` |
