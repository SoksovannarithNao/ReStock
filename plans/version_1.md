# ReStock --- Version 1

What version 1 does, and how to know it is finished. This is the **only**
list of done checks for version 1. The order to build in is in
`build_plan.md`; the full rules stay in the files named there.

## Which version is it?

| Version 1 (this file) | Version 1.1 (`version_1_1.md`) |
|-----------------------|--------------------------------|
| Login, businesses, Khmer and English | Barcode scanning |
| Products, units, prices, categories, typed barcodes | PDF export of the stock report, with Print and Share |
| Stock In, Stock Out, Adjust, History | |
| Home, search, filters, stock report in the app | |
| Working offline, sync, conflicts | |
| Archive, delete, restore | |

Every function is in one file only. If a function is not in this file, it
is not in version 1.

## Goal

A small shop owner always knows what is in stock. They can add products,
record what comes in and goes out, and count the shelf, in Khmer or
English, with or without internet, on more than one phone, and the
numbers stay right.

Version 1 is for testing: it runs with a local server. Publishing it is
separate work (`features.md` §2).

## How to use this list

1.  Function 7-4 is the fourth function of step 7 in `build_plan.md`.
2.  Tick a box only after running its proof and seeing it pass. Reading
    the code is not proof.
    -   **Test:** an automated test covers it and passes.
    -   **Look:** run the app on an emulator or phone and use the
        function. Compare the screen with Figma, in Khmer and in English.
    -   **Owner:** only the owner can say yes. Ask; never tick it alone.
3.  If a check fails, or could not be run, leave the box empty and say
    why. Never change a check to make it pass. If a check looks wrong,
    stop and ask.
4.  If a later change breaks a ticked function, untick it.
5.  Six checks need a screen from a later step, so they are ticked at
    the end of that step: 4-8 and 5-2 in step 6; 5-3 in step 7; 5-5, 6-1
    and 6-2 in step 10. Build and test the rest of the function in its own step.

A function is done only when its own check **and** all of these are true:

-   It matches its screens in Figma and `design/RESTOCK_SCREEN_FLOW.md`.
-   All its text is in both language files.
-   It works offline, unless its check says it needs internet.
-   `flutter analyze` and `flutter test` pass (app), or `pnpm lint`,
    `pnpm typecheck` and `pnpm test` pass (server).

## Functions

### 1. Base

-   [ ] **1-1 Shared data format.** No `sku` is left in `shared/`,
    `server/` or `mobile/`; it is `barcode`. `pnpm codegen` changes
    nothing when run again. *Test*
-   [ ] **1-2 Theme.** Colours, text styles, spacing and radius come from
    one theme file. Changing one value there changes it everywhere.
    *Look*
-   [ ] **1-3 Shared components.** Every component in Flow §4 exists once
    and matches Figma. *Look*
-   [ ] **1-4 Icons.** Every icon comes from `lucide_icons_flutter`,
    except Google's logo. *Look*
-   [ ] **1-5 Khmer and English.** The switch changes all app text at
    once and the choice is kept after a restart. Text the owner typed
    does not change. *Test*

### 2. Server: login

-   [ ] **2-1 Auth and account endpoints.** Every endpoint in `api.md` §3
    and §4 has a test on a real PostgreSQL, for success and for each
    error code. Emails are in the language the app sends. *Test*
-   [ ] **2-2 Private accounts.** Register, login and resend code never
    reveal whether an email has an account. Forgot password does say when
    no account uses the email, and limits how many can be tried. *Test*
-   [ ] **2-3 Codes and limits.** A code dies after 15 minutes or 5 wrong
    tries, only the newest works, and going over a limit answers
    `429 rate_limited`. *Test*
-   [ ] **2-4 Tokens.** Refresh swaps the token; using an old one again
    outside the 60 seconds logs that phone out. *Test*

### 3. Server: businesses and sync

-   [ ] **3-1 Businesses.** Create, update, delete, restore and erase work; a
    fourth business is refused, also when two requests arrive at once.
    *Test*
-   [ ] **3-2 Upload.** Sending the same operation twice changes the data
    once. A date that is too early or too late is corrected, never
    rejected. *Test*
-   [ ] **3-3 Download.** Pages of changes never skip or repeat a row,
    also when one save changed several rows. *Test*
-   [ ] **3-4 Two phones.** Two phones that edit at the same time end with
    the same data, and the replaced value is in the conflict log. *Test*
-   [ ] **3-5 Delete against edit.** Both cases are held for the owner and
    nothing is lost. An edit and then a delete from the same phone is
    simply deleted, with no conflict. *Test*
-   [ ] **3-6 Separate accounts.** One account can never read or change
    another account's business. *Test*
-   [ ] **3-7 Erasing after 30 days.** Deleted data is erased on time,
    from the server and from every phone. *Test*

### 4. Login and first business (needs internet)

-   [ ] **4-1 First launch.** The splash plays, then the app asks for
    Khmer or English, once. *Look*
-   [ ] **4-2 Phone login.** A phone number and the 6-digit code from the
    server log reach the app. *Test*
-   [ ] **4-3 Email sign-up and login.** Register, type the emailed code,
    log in. *Test*
-   [ ] **4-4 Google login.** The button shows Google's own logo and login
    works with a real Google account. *Look*
-   [ ] **4-5 Forgot password.** The emailed code lets the owner set a new
    password, then log in with it. *Test*
-   [ ] **4-6 Login errors.** E1--E3 and E5--E8 can each be reached and
    show the right words. So can the other errors in Flow §2b. *Test*
-   [ ] **4-7 First business.** An account with no business, not even a
    deleted one, must add one; only the name is required. *Test*
-   [ ] **4-8 Stay logged in.** After a restart, also offline, the app
    opens on Home. *Test*
-   [ ] **4-9 Update needed.** When the server says the app is too old,
    02c shows, and nothing on the phone is deleted. *Test*

### 5. Local data and sync

-   [ ] **5-1 Offline first.** A change made offline survives closing the
    app and restarting the phone, then uploads once. The upload order
    stays right when the phone's clock moves back. *Test*
-   [ ] **5-2 First sync.** It runs in the background, shows progress, and
    continues after the connection drops. It does not end while rows of
    the last change number are still missing. *Test*
-   [ ] **5-3 Automatic sync.** Changes upload and download by themselves
    while the app is open, and when it is closed. With two phones open, a
    change on one shows on the other within about 30 seconds. *Look*
-   [ ] **5-4 Retry.** A failed upload tries again with longer waits and
    never blocks the ones after it for good. Invalid data is reported,
    not retried forever. *Test*
-   [ ] **5-5 Login expired.** The app keeps working, shows "Sign in to
    sync", and uploads after the same account logs in. Another account
    never sees or uploads the old data. *Test*
-   [ ] **5-6 Unsent changes are safe.** Downloaded data never overwrites a
    field with an unsent change. *Test*

### 6. Menu, Home and Products

-   [ ] **6-1 Menu.** Home, Products, + Add, History and More work, and
    More shows a badge for unseen conflicts. *Look*
-   [ ] **6-2 Sync Icon.** Every signed-in screen listed in Flow §3 shows the right state
    (synced, syncing, pending with the count, failed, sign in to sync),
    and tapping it opens Sync. *Test*
-   [ ] **6-3 Home.** Shows the product count, entries of the last 7 days,
    the Restock card and the last 5 movements, all correct. Empty,
    offline and loading states work. *Test*
-   [ ] **6-4 Product list.** Shows name, category, price, stock and unit;
    products that have not synced say "not synced". *Test*
-   [ ] **6-5 Search.** Finds products by name and by a typed barcode.
    Archived ones are tagged. *Test*
-   [ ] **6-6 Filter and sort.** All, Running low, Out of stock, each
    category and Archived work, and so do all four sort orders. *Test*
-   [ ] **6-7 Stock below 0.** Shows the real number as Out of stock with
    "Count needed". *Test*
-   [ ] **6-8 During the first sync.** Stock numbers are hidden and Stock
    In, Stock Out and Adjust are off. "No products yet" never shows.
    *Test*

### 7. Add, view and edit a product

-   [ ] **7-1 Add product.** Only name and unit are required. A starting
    quantity is saved as a Stock In. *Test*
-   [ ] **7-2 Units.** The ten preset units show in the app language, and
    the owner can type their own, up to 30 characters. *Test*
-   [ ] **7-3 Prices.** Cost and selling price are optional, in USD (2
    decimals) or riel (steps of 100), chosen per product. *Test*
-   [ ] **7-4 Barcode.** Optional and typed by hand. *Test*
-   [ ] **7-5 Low stock level.** Above 0 and at or below the level, the
    product shows as Running low. At 0 it shows only as Out of stock. A
    new product has no level unless the owner turns on the suggested 5.
    *Test*
-   [ ] **7-6 Product detail.** Shows all details, stock status, Total cost
    and the last 3 movements. *Test*
-   [ ] **7-7 Edit product.** Every field can be changed. Changing Current
    stock is saved as an Adjust. *Test*
-   [ ] **7-8 Change unit.** Never converts the stock number; the pop-up
    warns first when there is stock. *Test*
-   [ ] **7-9 Unsaved edits.** Going back asks before throwing them away.
    *Test*
-   [ ] **7-10 During the first sync.** Current stock and Unit are off;
    the other fields can be saved. *Test*

### 8. Record stock and History

-   [ ] **8-1 Stock In, Stock Out, Adjust.** Can be recorded from Home and
    from Product detail, with an optional note. The quantity can be
    typed, with up to 3 decimals. *Test*
-   [ ] **8-2 Limits.** An Out larger than the stock is blocked with "Only
    {n} left", unless it is dated before the latest count. In and Out
    must be above 0. Future dates cannot be picked. *Test*
-   [ ] **8-3 Right stock number.** Stock = the latest count + entries
    dated after it, also when an older entry arrives late. The number
    shown before saving is the same as after saving, for any date. *Test*
-   [ ] **8-4 History.** Lists every movement by day, with search by
    product, type and date filters. During the first sync it hides the
    stock before and after. *Test*
-   [ ] **8-5 Movement detail.** Shows one entry in full. Entries are
    never edited, deleted or undone. *Test*

### 9. Stock report

-   [ ] **9-1 Report in the app.** Lists every product with its stock and
    unit, for all categories or one. Archived and deleted products are
    left out. *Test*
-   [ ] **9-2 Quantities only.** No prices and no totals of money. *Test*

### 10. More, Sync screen and conflicts

-   [ ] **10-1 Shop details (saving needs internet).** Name and kind can
    be changed, and a second phone shows the change. *Test*
-   [ ] **10-2 Categories.** Add, rename and delete. Deleting one that
    products use warns first, and those products keep their stock and
    history. *Test*
-   [ ] **10-3 Several businesses.** Up to 3. Adding one needs
    internet. Switching works offline and
    keeps unsynced changes. After login on a new phone, the oldest one
    opens. *Test*
-   [ ] **10-4 Sync screen.** Shows the state and last sync time; Sync now
    works. *Test*
-   [ ] **10-5 Conflicts.** Each of the three types shows its own card and
    both buttons do what they say. A price card shows both prices, and
    Restore puts both back with their currency. *Test*
-   [ ] **10-6 Settings.** Language, and light or dark theme on this
    phone. *Look*
-   [ ] **10-7 Help.** The five questions open; Email us opens the email
    app; Terms and Privacy open. *Look*
-   [ ] **10-8 Log out.** Warns first when changes are not synced, then
    clears all shop and account data. The language and theme stay. *Test*

### 11. Archive and delete

-   [ ] **11-1 Archive.** Hides the product, can be undone and unarchived,
    and keeps its history. *Test*
-   [ ] **11-2 Swipe a row.** Shows Delete, Archive and Edit; the tip
    shows as described in Flow §2i. *Look*
-   [ ] **11-3 Delete product.** Always asks first; its history stays.
    *Test*
-   [ ] **11-4 Delete business or account (needs internet).** Lists what
    will be lost and needs DELETE typed. After deleting the only
    business, the owner can still restore it, erase it, add another or
    log out, also after a restart. *Test*
-   [ ] **11-5 Restore (needs internet).** Works for 30 days and brings
    back everything, including changes that had not synced. *Test*
-   [ ] **11-6 Erase now (needs internet).** Asks who you are if the login
    is older than 5 minutes, then erases for good. *Test*

## Version 1 is finished when

All of these are true. If one is not, version 1 is **not** finished.

-   [ ] **12-1** Every box above is ticked.
-   [ ] **12-2** Every check in "A function is done only when" passes on
    the final code, in one run. *Test*
-   [ ] **12-3** A test proves each of these can never happen: *Test*
    1.  Data is lost, including unsynced changes.
    2.  A stock number is wrong after sync.
    3.  The app crashes during a normal task.
    4.  Sync gets stuck and never recovers.
-   [ ] **12-4** One full run on a real phone works from start to end:
    sign up, add a product, go offline, record stock, go online, and see
    the same number on a second phone. *Owner*
-   [ ] **12-5** Every entry in `design/DESIGN_CHANGES.md` says Built,
    except those marked Version 1.1. *Look*
-   [ ] **12-6** Colours, dark theme, app logo and fonts are chosen and in
    the app. *Owner*
-   [ ] **12-7** The Khmer text was checked and the corrections are in the
    app. *Owner*

Small bugs (layout, wording, a slow screen) may stay, if they are listed
for the owner. When every box is ticked, tell the owner that version 1 is
finished, list the known small bugs, and stop. Do not start version 1.1
until the owner says so.

## If something seems to need version 1.1

Build it without. Do not add packages, buttons or empty screens for
barcode scanning or PDF export. `features.md` §7 and §8 list what else is
left out.
