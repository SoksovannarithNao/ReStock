# ReStock — Screen Flow & UI Spec (v1, login + basic app)

_Last updated: 2026-12-24 — Language choice 02b, stock date, scanner, Help and small states S1–S6 (2k), E7–E8; Restore a deleted business X6–X8 (2h); Reports R1–R3 (2j) and History / Reports switch; Archive products and row swipe A1–A8 (2i); Delete business / account X1–X5 (2h); Sync Icon everywhere; switch business P5 + M5; More screens (2g); pickers (2f); empty states (2e); pop-ups (2d)._

Read this before writing screens. **Figma is the reference for how screens look**; this file explains behaviour and navigation. If the look differs, Figma wins and this file is updated to match (rules in `CLAUDE.md`).

- **Design file (Figma):** https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design
  - Edit page: **Workspace (editing)** (originals). Demo pages are copies and may be out of date.
- **Platform:** Android first (no iOS build in v1). Design frame: **360 × 800 dp**.
- **Stage:** greyscale wireframe. Colours are not decided yet: do not invent a palette; use neutral greys and keep colours in one theme file so they can be swapped later.
- **App:** stock management for small shop owners (one owner, no staff accounts). Offline-first: needs internet for the first login only, then works offline and syncs when online.

---

## 1. Screen list

| # | Screen | Figma name | Route (suggested) | Purpose |
|---|---|---|---|---|
| 01 | Splash (start) | `01 Splash — start` | `/splash` | Animation start state, logo hidden |
| 02 | Splash (logo in) | `02 Splash — logo in` | `/splash` (same screen, end state) | Logo + "ReStock" + tagline + loading dots |
| 02b | Choose language | `02b Choose language (first launch)` | `/language` | Khmer or English, first launch only |
| 03 | Login — Phone | `03 Login — Phone` | `/login/phone` | Log in / sign up with phone number |
| 04 | Enter Code | `04 Enter Code (phone or email)` | `/verify?channel=phone\|email&to=…` | 6-digit one-time code, **one screen for phone and email** |
| 05 | Login — Email + Google | `05 Login — Email + Google` | `/login/email` | Email + password, or Continue with Google |
| 06 | Register | `06 Register` | `/register` | Create account (email, password) or Google |
| 07 | Forgot Password | `07 Forgot Password` | `/forgot-password` | Enter email to get a reset code |
| 08 | Enter Code (email state) | `08 Enter Code — email state (same screen as 04)` | `/verify?channel=email&purpose=reset` | **Not a separate screen in code.** Same as 04 with `channel=email` |
| 09 | New Password | `09 New Password` | `/reset-password` | Set a new password |
| 10 | Home | `10 Home` | `/home` | Summary, restock card, Stock In/Out, Adjust link, recent movements |
| 10b | Home — empty | `10b Home — empty (new owner)` | `/home` (state when there are 0 products) | First-use empty state with "Add product" |
| 10c | Home — offline | `10c Home — offline (changes waiting)` | `/home` (state) | Offline banner + pending-change count |
| 10d | Home — loading | `10d Home — loading` | `/home` (state) | Skeleton blocks while data loads |
| 11 | Add Product | `11 Add Product` | `/products/new` | Name, category, qty, unit, low-stock limit, prices, barcode |
| 12 | Product Detail | `12 Product Detail` | `/products/:id` | Everything about one product, its stock status and history; Edit; Stock in / out |
| 13 | Edit Product | `13 Edit Product` | `/products/:id/edit` | Same form as 11, prefilled; every field editable incl. current stock; Save changes; Archive product; Delete product |
| 14a | Stock in / out — choose product | `14a Stock in / out — choose product` | bottom sheet over Home | Search or scan, pick a product |
| 14b | Stock in / out — amount | `14b Stock in / out — amount` | bottom sheet over Product Detail (or after 14a) | In / Out / Adjust, quantity, note, confirm |
| 15 | Products (tab) | `15 Products` | `/products` | Full product list with search, filters, sort |
| 15b | Products — empty | `15b Products — empty` | `/products` | No products yet |
| 15c | Products — no search results | `15c Products — no search results` | `/products` | Search matched nothing |
| 15e | Products — out of stock | `15e Products — out of stock (with Count needed)` | `/products?filter=out` | Out of stock chip selected; 0 or below; negative rows are tagged "Count needed" |
| 16 | History (tab) | `16 History` | `/history` | Every stock change, newest first, grouped by day |
| 16b | History — empty | `16b History — empty` | `/history` | No stock changes yet |
| 15d | Products — running low | `15d Products — running low (from Home Restock card)` | `/products?filter=low` | Running low chip selected, count "3 running low" |
| 16d | History — one product | `16d History — one product (from Product Detail See all)` | `/history?product={id}` | Product chip first (dark, "{name} ✕"), subtitle "{name} only"; tap ✕ clears it |
| 16c | History — nothing in this range | `16c History — nothing in this range` | `/history` | Filters or dates match nothing |
| 17 | Stock change detail | `17 Movement Detail` | `/history/:movementId` | One stock change: what, when, before/after, note, sync, undo |
| R1 | Reports — stock report | `R1 Reports — stock report` | `/history/reports` | Second half of the History tab: pick a category, Create PDF |
| R2 | PDF preview | `R2 PDF preview — Print or Share` | `/history/reports/preview` | Shows the PDF; Print or Share |
| S1 | Scan barcode | `S1 Scan barcode` | `/scan` | Full-screen camera; S2 not found, S3 camera off |
| S4 | Help & feedback | `S4 Help & feedback` | `/more/help` | Five questions, Email us |
| 18 | More (settings) | `18 More (settings)` | `/more` | Profile, shop & app settings, sync, help, log out |

---

## 2. Navigation map

```mermaid
flowchart LR
  S1[01 Splash start] -- auto 0.3s, smart animate 0.8s --> S2[02 Splash logo in]
  S2 -- auto 1.0s, fade 0.4s --> LP[03 Login Phone]

  LP -- Continue --> OTP[04 Enter Code\nchannel=phone]
  LP -- Use email instead --> LE[05 Login Email + Google]
  OTP -- Verify --> H[10 Home]
  OTP -- Back / Wrong number? Edit --> LP

  LE -- Log in --> H
  LE -- Continue with Google --> H
  LE -- Use phone number instead --> LP
  LE -- Create account --> R[06 Register]
  LE -- Forgot password? --> FP[07 Forgot Password]

  R -- Create account --> OTPR[04 Enter Code\nchannel=email, purpose=register]
  OTPR -- Verify --> NB[M5 New business\nfirst login]
  R -- Sign up with Google --> NB
  NB -- Add business --> HE
  R -- Back / Log in --> LE

  FP -- Send code --> OTPE[04 Enter Code\nchannel=email, purpose=reset]
  FP -- Back / Back to log in --> LE
  OTPE -- Verify --> NP[09 New Password]
  OTPE -- Back / Wrong email? Edit --> FP
  NP -- Save password --> LE
  NP -- Back --> OTPE

  H -- + Add (bottom nav) --> AP[11 Add Product]
  HE[10b Home empty] -- Add product --> AP
  H -- tap a recent movement --> PD[12 Product Detail]
  PD -- Edit --> EP[13 Edit Product]
  EP -- Save changes / Back --> PD
  H -- Stock In / Out / Adjust --> SA[14a choose product sheet]
  SA -- pick product --> SB[14b amount sheet]
  PD -- Stock in / out --> SB
  SB -- confirm --> PD
  NAV[Bottom nav] -- Products --> PL[15 Products]
  PL -- tap product --> PD
  NAV -- History --> HI[16 History]
  H -- See all --> HI
  HI -- tap movement --> MD[17 Movement Detail]
  PD -- tap history row --> MD
  MD -- tap product --> PD
  NAV -- More --> MO[18 More]
  MO -- Log out --> LP
  PD -- Back --> H
```

### Same map as a table

| From | Action | To | Notes |
|---|---|---|---|
| 01 Splash | automatic after ~0.3 s | 02 Splash | logo scales up with slight bounce (~0.8 s) |
| 02 Splash | first launch, automatic after ~1.0 s | 02b Choose language | only until a language is picked |
| 02b Choose language | tap ខ្មែរ or English | 03 Login — Phone | one tap, no Continue button; saved on this phone |
| 02 Splash | automatic after ~1.0 s | 03 Login — Phone | fade. **If already logged in → go straight to 10 Home** |
| 03 Login — Phone | Continue | 04 Enter Code (`channel=phone`) | send code to `+855…` |
| 03 Login — Phone | Use email instead | 05 Login — Email | |
| 04 Enter Code | Verify | 10 Home | on success; clear the back stack (user can't go "back" into login) |
| 04 Enter Code | Back / "Wrong number? Edit" | 03 Login — Phone | |
| 05 Login — Email | Log in | 10 Home | clear back stack |
| 05 Login — Email | Continue with Google | 10 Home | clear back stack |
| 05 Login — Email | Use phone number instead | 03 Login — Phone | |
| 05 Login — Email | Create account | 06 Register | |
| 05 Login — Email | Forgot password? | 07 Forgot Password | |
| 06 Register | Create account | 04 Enter Code (`channel=email`, `purpose=register`) | always, even if the email is already used (see 2b) |
| 04 Enter Code (register) | Verify | M5 New business (no Back) | then 10b Home — empty |
| any login | account has no business yet | M5 New business (no Back) | phone, email and Google |
| 06 Register | Sign up with Google | M5 New business if the account has none, else 10 Home | |
| 06 Register | Back / "Log in" | 05 Login — Email | |
| 07 Forgot Password | Send code | 04 Enter Code (`channel=email`, `purpose=reset`) | |
| 07 Forgot Password | Back / Back to log in | 05 Login — Email | |
| 04 Enter Code (reset) | Verify | 09 New Password | |
| 04 Enter Code (reset) | Back / "Wrong email? Edit" | 07 Forgot Password | |
| 09 New Password | Save password | 05 Login — Email | show a short "Password updated" message |
| 09 New Password | Back | 04 Enter Code | |
| 10 Home | + (centre of bottom nav) | 11 Add Product | |
| 10 Home | Restock card (whole card) | 15d Products tab with **Running low** chip selected | no separate low-stock screen |
| 10 Home | Stock In / Stock Out button | 14a choose product sheet (type preselected) | |
| 10 Home | Adjust stock count | 14a choose product sheet (type = Adjust) | |
| 14a | tap a product | 14b amount sheet | |
| Bottom nav | Products | 15 Products | from any tab |
| Bottom nav | History | 16 History | from any tab |
| Bottom nav | More | 18 More (settings) | from any tab |
| 18 More | Profile card | P5 Switch business sheet | ＋ Add business → M5 |
| P5 Switch business | tap a deleted business | X7 Restore or erase | list state is X6 |
| X7 | Restore business | P5 Switch business | needs internet |
| X7 | Erase now | X8 confirm → X3 if needed → P5 | needs internet |
| 18 More | Shop details | M1 Shop details | Save / Back → 18 |
| 18 More | Categories | M2 Categories | row or Add category → M3 sheet; Delete category → D5 |
| 18 More | Sync | M4 Sync | also opened by the Sync Icon on any screen and the Home pill |
| any scan button | tap | S1 Scan barcode | returns to the screen it came from |
| 18 More | Help & feedback | S4 Help & feedback | |
| 18 More | Terms of use / Privacy policy | open web page | |
| 18 More | Log out | if unsynced changes: warning ("3 changes not synced") with Sync now / Log out anyway; then clear local data → 03 Login | D4 dialog |
| 10 Home | See all (Recent movements) | 16 History | |
| 16 History | tap a movement | 17 Movement Detail | |
| 12 Product Detail | tap a History row | 17 Movement Detail | |
| 17 Movement Detail | Back | previous screen | |
| 17 Movement Detail | tap the product | 12 Product Detail | |
| 17 Movement Detail | Undo this change | D3 confirm → saves an opposite movement, returns to History | |
| 16 History | Date range button | P3 date range sheet | |
| 16 History | Reports (switch) | R1 Reports | same tab, no Back |
| R1 Reports | History (switch) | 16 History | |
| R1 Reports | Category | P2 category sheet | without "Manage categories" |
| R1 Reports | Create PDF | R2 PDF preview | |
| R2 PDF preview | Print | Android print screen | system screen |
| R2 PDF preview | Share | Android share menu | system menu (R3 is only a picture of it) |
| R2 PDF preview | Back | R1 Reports | |
| 15 Products | tap a product row | 12 Product Detail | |
| 15 Products | swipe a row left | Delete → D1 · Archive → toast with Undo · Edit → 13 | A6 (2i) |
| 15 Products | Sort | P1 sort sheet | |
| 15 Products | Category chip | P2 category sheet | |
| 14a / 14b | Close (×) or swipe down | back to the screen underneath | nothing saved |
| 14b | confirm button | saves the movement, closes the sheet | Home / Product Detail update (qty, Last 7 days, History) |
| 10 Home | Tap a row in Recent movements | 12 Product Detail | |
| 12 Product Detail | Back | previous screen | |
| 12 Product Detail | Edit | 13 Edit Product | |
| 13 Edit Product | Back | 12 Product Detail | if there are unsaved edits, D2 "Discard changes?" first |
| 13 Edit Product | Save changes | 12 Product Detail | show "Changes saved" briefly |
| 13 Edit Product | Archive product | 15 Products | toast "{product} archived" · Undo (2i) |
| 13 Edit Product | Delete product | D1 confirm dialog → product list / Home | movement history is kept |
| 12 Product Detail | Stock in / Stock out | 14b amount sheet for this product (type preselected) | |
| 12 Product Detail | See all (History) | 16d History tab filtered to this product | no separate product-history screen; Back returns to 12 |
| 10b Home — empty | Add product | 11 Add Product | after the first product is saved, Home shows the normal state |

### Enter Code is one screen with parameters

```
EnterCodeScreen(
  channel: "phone" | "email",   // changes the message + edit link
  destination: String,          // "+855 12 345 678" or "you@example.com"
  purpose: "login" | "register" | "reset"  // decides where Verify goes
)
```
- channel=phone → "We sent a 6-digit code to {destination}." + "Wrong number? Edit"
- channel=email → "We sent a 6-digit code to {destination}." + "Wrong email? Edit"
- Hint under boxes: "The code expires in 15 minutes." (both)
- Resend: disabled with countdown "Resend in 0:45", then enabled.
- On Android, auto-fill the SMS code when possible.

## 2b. Error states (Figma section "1b · Login error states")

Errors are states of existing screens, not new screens or routes. Greyscale in the wireframe: input gets a **2 dp dark border** + **Field Error** under it (warning icon + message). Colour comes later (use an `error` theme token).

| ID | Screen | Trigger | What changes |
|---|---|---|---|
| E1 | 05 Login — Email | wrong email or password | Password input error border; Field Error: "Wrong email or password. Try again or reset your password." **Never say which one was wrong.** |
| E2 | 04 Enter Code | wrong code | All 6 boxes error border; hint becomes "Wrong code. Check the message and try again. {n} tries left." |
| E3 | 04 Enter Code | code expired (15 min) | Hint: "This code has expired. Send a new one."; button label → "Send new code"; resend timer hidden |
| E5 | 06 Register | password < 8 characters | Password hint is replaced by Field Error: "Too short. Use at least 8 characters." (validate on leaving the field / on submit) |
| E6 | 03 Login — Phone (and 05, 06) | **no internet and no saved session** | Alert Banner at top of body: "No internet connection" / "Connect to Wi-Fi or mobile data to log in the first time. After that, ReStock works offline." + "Retry". Primary button disabled (35% opacity). Offline Note hidden. |
| E7 | 04 Enter Code | 5 wrong codes (the code is dead) | Hint: "Too many wrong codes. Send a new one."; button → "Send new code". A new code can be sent once a minute, 5 an hour, 10 a day; over that show "Try again in {time}." |
| E8 | 05 Login — Email | too many failed logins (`429` with `Retry-After`) | Field Error: "Too many tries. Try again in {time}, or reset your password."; Log in disabled until the time is up. The account is never locked. |

Rules:
- Show a field error after the user leaves the field or presses the button, not while typing.
- **Never say that an email already has an account.** Register always goes on to Enter Code; the owner of an existing account gets an email saying so instead (api.md). E4 was removed for this reason.
- Keep what the user typed (except clear the code boxes after a wrong code).
- Error messages say what went wrong **and** what to do next.
- **All auth screens scroll vertically** (03–09 and E1–E6). 05 Login — Email is full at 360×800, so with an error (E1) the bottom of the screen goes below the fold and the user scrolls to it. It must also scroll when the keyboard is open. Never hide the logo or other content to make things fit.

## 2c. Stock in / out — bottom sheet (confirmed)

Figma section "3 · Stock In / Out (bottom sheet)". This is a **bottom sheet** (modal panel over the current screen), not a separate page or tab. Both sheets use the **same height (600 dp, top corners 24)** and the same header: title + close (48). Title: "Stock in · choose product" (14a) and "Stock in" / "Stock out" / "Adjust" (14b, follows the switch).

- **14a Choose product sheet** (opens from Home → Stock In, Stock Out or Adjust stock count; title follows the type, e.g. "Stock out · choose product"): panel slides up over Home (45% black scrim). Title "Stock in · choose product", close (48), search with scan button, "Recent", list of Product Pick Rows (name, current stock). Tap a product → 14b.
- **14b Amount sheet** (opens from Product Detail → Stock in / Stock out, or after 14a): header (title + close) · In / Out / Adjust switch (preselected by the button pressed) · product row ("Now 12 pcs") · big quantity with − / + (56 dp) · quick-add chips +1 +5 +10 +24 · preview "12 → 36 pcs after this" · **Date** row ("Today, 14:47" ›; opens Android's date and time picker; starts at now, future dates not allowed) · optional note · Primary "Add 24 to stock" (Out: "Remove 3 from stock"; Adjust: "Set count to 15") → saves a movement and closes back to where it opened.
- Out is blocked above the current stock: field error "Only 12 left", confirm button disabled. Stock can still go below 0 after two phones sync (both sold the last item offline) — then the product shows its real negative quantity in red with "Count needed" until an Adjust count fixes it. Never hide or clamp the real number. Adjust asks for the real count and offers quick reasons (Miscount / Damaged / Expired) that fill in the note; there is no separate reason field.


## 2d. Pop-ups (dialogs) — Figma section "4b · Pop-ups (dialogs)"

Modal dialog centred over the current screen (45% black scrim), 312 wide, radius 20, padding 24: Title, message, actions. Text button = safe choice, filled dark button = the action. Tapping outside or Back = the safe choice.

| ID | Opens from | Title | Message | Actions |
|---|---|---|---|---|
| D1 | 13 Edit Product → Delete product, or 15 Products → swipe a row → Delete (A7) | "Delete {product}?" | "It will be removed from your products. Its History stays, so past stock changes are not lost." | Cancel (from a swipe: closes the row, stays on 15) · **Delete** → product list / Home |
| D2 | 13 Edit Product → Back, **only if there are unsaved edits** | "Discard changes?" | "Your edits to this product haven't been saved." | Keep editing · **Discard** → 12 Product Detail |
| D3 | 17 Movement Detail → Undo this change | "Undo this change?" | "This adds a Stock out of 24 pcs for {product}. Stock goes from 36 to 12." (wording follows the type) | Cancel · **Undo** → saves the opposite movement, back to History |
| D4 | 18 More → Log out, **only if any business has unsynced changes** | "{n} changes not synced" | "Logging out removes this shop's data from the phone. Sync first, or these changes will be lost for good." | stacked: **Sync now** (filled) · Log out anyway (outlined) · Cancel (text) |

- With no unsynced changes, Log out uses the simple Dialog: "Log out?" / "You can log back in any time." / Cancel · **Log out**.
- Undo is blocked (button hidden) if it would take the stock below 0 (stock-out rule).

## 2e. Empty and no-results states — Figma section "4 · Tabs"

One **Empty State Card** in place of the list: icon in a grey circle, title, message, filled button, optional text link.

| ID | When | Hidden | Icon | Title | Message | Action |
|---|---|---|---|---|---|---|
| 15b | account has 0 products | search, filter chips, sort; count shows "0 items" | box | "No products yet" | "Add your first product to start tracking your stock." | **Add product** → 11 Add Product |
| 15c | search or filter matches nothing | product list only (search, chips, sort stay) | search | "No products match "{search}"" | "Check the spelling, or add it as a new product." | **Add "{search}"** → 11 Add Product with the name filled in · link **Clear search** → full list |
| 16b | account has 0 stock changes | search, filter chips (date button stays) | clock | "No stock changes yet" | "When you record Stock in, Stock out or an Adjust count, it shows up here." | **Record stock in** → 14a Stock in sheet |

| 16c | History has changes, but the chip or date range matches none | day groups only (search, chips, date button stay) | clock | "Nothing in this range" | "No stock changes match these filters and dates." | no button · link **Show all** → resets chip to All and date to Last 7 days |
- Home empty is 10b (already designed).

## 2f. Pickers (bottom sheets) — Figma section "4c · Pickers (bottom sheets)"

Same sheet style as Stock in/out: slides up, 45% scrim, top radius 24, handle, title + Close (48dp). Built from **Option Row** (56 tall, label, optional count, radio on the right). Single choice. Tapping an option applies it and closes the sheet; Close, Back or tapping the scrim closes without changing anything. The choice is remembered on that screen until the app is closed.

| ID | Opens from | Title | Options | Notes |
|---|---|---|---|---|
| P1 | 15 Products → Sort button | "Sort by" | Name A–Z (default) · Name Z–A · Lowest stock first · Recently updated | Sort button label shows the current choice |
| P2 | 15 Products → Category chip | "Category" | All categories (default) · each category · No category; each with its product count | **Manage categories** link at the bottom → M2 Categories. Chip label shows the chosen category |
| P3 | 16 History → Date range button | "Date range" | Today · Last 7 days (default) · Last 30 days · Custom range | Custom range shows **From** / **To** date boxes (Android date picker on tap), hint "Pick both dates, then Apply. Up to 1 year.", and an **Apply** button. Only Custom needs Apply |

## 2g. More screens — Figma section "4d · More screens (Shop, Categories, Sync)"

Pushed screens with Back (48) + title, like Edit Product. From features.md §2 and §4 (More) and sync_feature.md §7 (conflict log).

- **M1 Shop details:** Business name * (required) · Kind of business (optional, single choice chips: Cafe, Small shop, Small mart, Small storage; tap the selected one again to clear) · hint "Tap the selected kind again to clear it. It is only used to describe your shop." · read-only row "Signed in as {email or phone}" · fixed **Save**. Data: `businesses.name`, `businesses.kind`.
- **M2 Categories:** outlined **＋ Add category** · list of rows "{name} · {n} products ›" · hint "Tap a category to rename or delete it. Products with no category show under "No category"."
- **M3 Category sheet** (slides up over M2): title "Edit category" or "New category" · Category name * · **Save** · text button **Delete category** (edit only). Names must be unique in the business (case-insensitive).
- **D5 Delete category?** (Dialog): "Delete "{name}"?" / "{n} products use this category. They will stay, with no category. Their stock and History are not changed." · Cancel · **Delete**. With 0 products the message is "No products use this category."
- **Switch business — P5 sheet** (opened by tapping the profile card at the top of More; the card reads "{business name}" / "{kind} · Tap to switch business"): title "Your businesses" · one Option Row per business: name, kind, and "{n} not synced" when it has unsynced changes; radio on the current one · outlined **＋ Add business** (hidden when 3 exist) · hint "Up to 3 businesses. {n} of 3 used. Each one keeps its own products, stock and History; unsynced changes are kept when you switch." Tapping another business switches at once (offline, its own local database) and opens its Home. Tapping the current one just closes the sheet. A deleted business still counts toward 3 until erased (features.md §2).
- **M5 New business** (from ＋ Add business): Back · "New business" · Business name * (placeholder "e.g. Tea Corner") · Kind of business chips (optional, none selected) · hint "Optional. It is only used to describe your shop. You can change both later in Shop details." · fixed **Add business** → creates it, switches to it, opens its empty Home (10b). The same form, without Back, is the required **first-login setup** when the account has no business yet.
- **M4 Sync:** status card — state (Up to date / Syncing… / {n} changes waiting / Sync failed / Sign in to sync), "Last synced today at 10:12 · this phone", hint "Changes sync by themselves when you are online. Use Sync now to send them straight away.", **Sync now** · **Conflict log** header with "{n} new" · hint "When two phones changed the same thing, the newest edit was kept. You can put the other value back." · one card per entry:
  - overwrite: "{product} · {field}", "Kept: {value} — {device}, {time}", "Replaced: …", buttons **Dismiss** · **Restore {old value}**
  - stale delete / delete vs edit: "{product} · deleted on another phone", explanation, buttons **Delete anyway** · **Keep** (stays until answered)
  - Opening M4 marks entries as seen (clears the More badge). Entries kept 90 days.

## 2h. Delete business / account — Figma section "4e · Delete business / account"

From features.md §2 "Deleting a business or the account". More has a last group **Delete** (below Log out) with rows **Delete business** and **Delete account**.

- **X1 Delete business** (current business): warning card "This deletes {business}" / "It is locked straight away and erased for good after 30 days. Until then you can restore it from More." · **What will be deleted**: Products {n}, Stock changes in History {n}, Categories {n} · field "Type DELETE to confirm" (hint "Capital letters. The button works only when it matches.") · fixed **Delete business**, disabled until the field is exactly DELETE. After deleting: switch to another business; if none is left, show the New business setup (M5 without Back). A deleted business still counts toward 3 until erased.
- **X6 Your businesses, one deleted:** the P5 sheet with the deleted business in grey, no radio, "Deleted · erases on {date}" (30 days after deleting) · hint "Up to 3 businesses. {n} of 3 used. A deleted business counts until it is erased. Tap it to restore it or erase it now." Tapping it opens X7; it can't be switched to.
- **X7 Restore or erase** (sheet, title = business name): "Deleted on {date}. It is locked, and everything in it will be erased for good on {date}." · **Restore business** (filled) · hint "Brings back its products, stock and History on all your phones. Needs internet." · **Erase now** (outlined). Offline: both buttons are disabled.
  - Restore → back to the P5 sheet, the business is normal again, toast "{name} restored"; its waiting changes upload. It does not switch business by itself.
- **X8 Erase now?** (Dialog over X7): "Are you sure?" / "{name} and all its data are erased for good, on every phone. There is no 30-day restore." · Cancel · **Erase now** → X3 Confirm it's you first if the last login was more than 5 minutes ago → back to P5 without it, toast "{name} erased"; its slot is free again.
- **X2 Delete account**: warning card "This deletes your account and {all n / both} businesses" / "Every phone keeps the data locked, read-only, for 30 days. Logging in during that time lets you restore the account. After 30 days everything is erased for good, and we email you to confirm." · list: each business "{n} items · {n} changes", Account "{email or phone}" · DELETE field · fixed **Delete account** (disabled until DELETE).
- **X3 Confirm it's you** (sheet; only if the last login was more than 5 minutes ago; before Delete account and every Erase now): "You last logged in more than 5 minutes ago. Enter your password to continue." · Password · **Continue** · text button "Email me a code instead". Google accounts get "Continue with Google"; phone accounts get a code.
- **X4 Account deleted** (shown after login to a deleted account, no Back, no tabs): "Your account is deleted" / "Everything will be erased for good on {date}. Until then the data on this phone is locked and read-only, including changes that were not synced." · **Restore account** (unlocks and uploads waiting changes → Home) · hint · outlined **Erase now** · text **Log out**.
- **X5 Erase now?** (Dialog): "Are you sure?" / "Your account, both businesses and all their data are erased for good, on every phone. There is no 30-day restore." · Cancel · **Erase now** → Login. After Delete account or Erase now the server sends a confirmation email.

## 2i. Archive products — Figma section "4f · Archive products"

From features.md §5. Archiving hides a product the owner no longer sells; its data and History stay. Data: `products.archived`.

- **A1 Edit Product:** outlined **Archive product** (box icon) directly above Delete product, hint "Hides it from your lists. You can bring it back any time." No confirm pop-up. With unsaved edits, show D2 "Discard changes?" first. For an archived product the button reads **Unarchive product**.
- **A2 After archiving:** goes to 15 Products with a toast "{product} archived" · **Undo**. Counts drop by one.
- **A3 Archived filter:** chip **Archived {n}**, last in the chip row on 15 Products; header count reads "{n} archived"; every row has an "Archived" badge. Tap a row → A4.
- **A4 Product Detail, archived:** banner "This product is archived" / "Hidden from your lists. Unarchive it to record stock again."; status badge "Archived"; the Stock in / Stock out footer is replaced by **Unarchive product**, which returns the screen to normal.
- **A5 Search:** archived products are found by search, tagged "Archived".
- **A6 Swipe a row** (15 Products, every filter and search): swiping left slides the row 192 dp and shows, left to right, **Delete** → D1 dialog (drawn as A7), **Archive** → toast with Undo (A2), **Edit** → 13. Edit is at the right edge so it is the first action to appear. Each action is 64 dp wide with icon and label. On an archived row, Archive reads **Unarchive**. A full swipe never triggers an action; one row open at a time; tapping elsewhere, scrolling or swiping back closes it. The same three actions must be available as screen-reader actions on the row. Edit Product stays the visible route to Archive and Delete.
- **A8 Swipe tip** (15 Products, only when there is at least 1 product): grey bar between the filter chips and the list: "Swipe a product left to edit, archive or delete it." · **Got it** (48 dp). It goes away for good when the owner taps Got it or swipes any row. With it, the top row slides 48 dp left, shows Edit, and slides back (wait 0.6 s after the list is drawn, 0.6 s out, hold 0.4 s, 0.7 s back; both moves use the curve cubic-bezier(0.4, 0, 0.2, 1), `Curves.fastOutSlowIn` in Flutter; move only the row, without rebuilding the list; stop at once if the owner touches the list; check on a real phone in profile mode that no frames drop; the tip bar does not move; drawn as A8a → A8b → A8c, Figma flow "Swipe tip"): once per visit, on the first 2 visits at most, and never when the phone has animations turned off. Remembered on this phone only, not synced.
- Archived products are hidden from All, Running low, Out of stock, Home and the 14a choose product sheet.

## 2j. Reports — Figma section "4g · Reports"

From features.md §4 Reports. One report in v1.

- **Switch "History | Reports"** (48 tall, same style as In / Out / Adjust) sits under the header on 16, 16b, 16c, 16d and R1. Opening the History tab always starts on History.
- **R1 Stock report:** header "History" / "Reports", no date button. Card: "Stock report", "A PDF list of every product and how many you have right now.", rows **Category** ("All categories" ›), **Products** (count for the chosen category), **Stock as of** ("Today, 14:47") · **Create PDF** · "Works offline. Archived products are not included." With 0 products, Create PDF is disabled and the hint reads "Add a product first."
- **R2 PDF preview:** Back · "Stock report" · A4 pages, scroll to see all · fixed footer **Print** (outlined) and **Share** (dark).
- **PDF page (A4):** "{shop}: Stock report", date and time, "{category} · {n} products", table # / Product / Category / Stock / Unit sorted by name, header row repeated on every page, "Page {n} of {total} · Made with ReStock". No prices.
- File name: "Stock report {yyyy-mm-dd}.pdf".
- **R3** is a picture of Android's own share menu. Do not build it.
- **Khmer risk:** Flutter's `pdf` package does not fully shape Khmer text, so complex letters can come out wrong. Test real Khmer product names first, before building the rest of the report.

## 2k. Scanner, Help and small states — Figma section "4h · Scanner, Help and small states"

- **S1 Scan barcode:** full screen, dark · Close · "Scan barcode" · light on / off · scan area · "Point the camera at the barcode" · **Type it instead** (returns with the search or barcode field focused). Works offline. When a barcode is read: from search → that product (12); from 14a → 14b; from the Barcode field on 11 / 13 → fills the field.
- **S2 No product found** (sheet over S1): "No product has the barcode {code}." · **Add product** → 11 with the barcode filled in · **Scan again**.
- **S3 Camera is off:** shown when camera permission is refused: **Open settings** · **Type it instead**.
- **S4 Help & feedback:** five questions that open in place, one at a time · **Email us** (opens the email app; adds the app version, never stock data). Answers: *How do I record stock?* "On Home, tap Stock In or Stock Out, pick the product, then enter how many." · *Does it work without internet?* "Yes. Changes are saved on this phone and sync when you are back online." · *My stock number is wrong* "Tap Adjust stock count on Home and enter how many you really have." · *Why is a number below 0?* "Two phones sold the same items while offline. Count the shelf and use Adjust." · *How do I get a deleted shop back?* "More, tap your shop name, then tap the deleted shop. You have 30 days." **Email us** sends to `sovannarithnao@gmail.com`, subject "ReStock help". Keep the address in one config value so it can be changed before a public release.
- **S5 Waiting for the server:** the button becomes Primary Button / Loading: spinner + "Sending code…", "Logging in…", "Checking…", "Saving…". Same size, not tappable. Used only where the server is needed (login, codes, restore, delete, erase). Saving stock and products is instant and never shows it.
- **S6 Not synced:** rows that have not uploaded yet end their second line with "· not synced" (words, no dot). The Sync Icon shows the number waiting.
- **Toasts** (component Toast, above the bottom bar, 4 seconds): "Product added" · "Changes saved" · "Stock updated" · "{product} archived" + Undo · "{product} unarchived" · "Product deleted" · "Change undone" · "Category saved" · "{business} restored" · "{business} erased" · "Password updated".

---

## 3. App-wide rules

- **Sync icon in every top bar** (features.md §6): component **Sync Icon** (48dp tap area, 24 icon) on every signed-in screen — in the tab headers just left of the right-hand button (Products, History) or at the right end (More), and in pushed top bars at the right end (before Edit on Product Detail). Not on login screens or the Sync screen itself. Home keeps its labelled pill ("Synced · 2m ago") showing the same states. States: **Synced** (cloud + tick), **Syncing** (turning arrows), **Pending** (cloud + up arrow, badge = number of unsynced changes), **Failed** (cloud + !, badge "!"), **Signed out** ("sign in to sync", cloud crossed out). Tapping it, or the Home pill, opens M4 Sync. Screen-reader label says the state in words, e.g. "Sync: 3 changes waiting".

- Filter chip rows scroll sideways when they don't fit; the last chip is cut off on purpose so people see there is more.

1. **Stay logged in.** Owner logs in once. Splash checks for a saved session and goes to Home.
2. **Offline after first login.** Login screens show the Offline Note: "Internet is needed the first time. After that, ReStock works offline."
3. **Long screens scroll** (auth screens, Home, Add/Edit Product, Product Detail); bottom bars stay fixed.
   **Auth screens scroll.** Content is never hidden to fit; the body scrolls, including with the keyboard open.
4. **Touch targets ≥ 48 dp.** Some visuals are smaller (language/theme switches are 36 dp tall) — pad the tappable area to 48 dp.
5. **Top bar on auth screens:** Back (44 dp) on the left where there is a previous screen; Theme Switch + Language Switch on the right.
6. **Language:** KH / EN switch. All strings in a translation file from day one.
7. **Theme:** Light / Dark switch. Wireframe is light only; dark colours come later — build with theme tokens.
8. **Terms / Privacy:** Register shows "By creating an account you agree to the Terms and Privacy Policy." "Terms" and "Privacy Policy" are underlined, bold links that open a web page (privacy policy must be a public URL for Google Play).
9. **Phone login cost:** each SMS code costs money. Decision still open: SMS code, Telegram Gateway code, or phone + password. Email codes and Google sign-in are free.

## 3b. Accessibility & sizing rules (UI audit, 2026-12-23)

- **Tap areas ≥ 48 × 48 dp** for everything tappable, with ≥ 8 dp between targets. Text links ("Use email instead", "Forgot password?", "Create account", "Log in", "See all", "Back to log in", "Wrong number? Edit", "Resend") sit in a 48 dp tall row. Back buttons 48 × 48. Search barcode button 48 × 48. Profile avatar 40 visual inside a 48 tap area. Stepper − / + 48 × 48. Language / Theme switch options are 32 dp visual — give each a 48 dp hit area in code.
- **Bottom nav:** 5 items, equal width (each 1/5 of the bar), labels 12 sp.
- **Text contrast ≥ 4.5 : 1.** Text greys: primary ≈ #262626, secondary / hint / placeholder **no lighter than #666666** on the #F7F7F7 background or white. Do not use lighter grey for any text (timers like "Resend in 0:45" included).
- **Minimum text size 12 sp.** (The "LOGO" placeholder is the only exception and will be replaced.)
- **Spacing scale (dp):** 4, 8, 12, 16, 24, 32, 48. No 6 / 10 / 14 / 18.
- **Disabled buttons:** use the platform disabled state (not tappable, not focusable for actions), not just lower opacity.
- **Currency:** chosen **per product** (USD or KHR / riel). Each product stores its prices as integers in the smallest unit (USD cents, KHR riel) plus its currency code. Prices always show with their own currency. **Never add USD and KHR together** — there is no exchange rate in v1, so Home shows no money totals. A shop-wide total value (with an exchange-rate setting) can come in a later version.
- **Status colours (later):** neutral UI + green / amber / red for stock status. Never use colour alone — always keep the words ("Out of stock", "Running low") and +/− signs.
- **Status bar:** use the real Android system status bar; the wireframe "12:30" is a placeholder.
- **Scrolling:** 05 Login — Email and 06 Register are taller than 800 dp after these fixes — they scroll (see rule "Auth screens scroll"). Home content scrolls under a fixed bottom nav.

---

## 4. Shared components (build once, reuse)

| Component | Spec | Used in |
|---|---|---|
| Logo | 72 × 72, radius 20, placeholder until real logo | Splash (end), logins |
| Primary Button | full width, 16 padding, radius 12, label = Button style, dark fill | Continue, Log in, Create account, Send code, Verify, Save password, Save product |
| Form Field | label (Label style) + input (radius 10, 16 padding, Body style); optional barcode icon, dropdown chevron, hint line | Add Product, auth forms |
| Language Switch | pill, two options KH / EN, 44 × 32 each, 36 tall total | auth top bar |
| Theme Switch | pill, sun / moon, 40 × 32 each, 36 tall total | auth top bar |
| Offline Note | grey card, info dot + Caption text, 312 wide | bottom of auth screens |
| Currency Switch | pill like Language Switch: KHR / USD, 36 tall, 48 dp tap areas | Add Product → Price (per product) |
| Product Pick Row | min height 69, name, current stock; bottom divider | 14a choose product sheet |
| History / Reports Switch | 48 tall, two equal options, selected = white | 16, 16b–d, R1 |
| Settings Row | 56 dp row: label, value, chevron; divider; whole row tappable | 18 More |
| Dialog | 312 wide, radius 20, title + message + text button and filled button on the right | D1, D2, D3 |
| Dialog / Stacked | same, with 3 full-width stacked actions | D4 |
| Sync Icon | variants State = Synced, Syncing, Pending (count badge), Failed (! badge), Signed out; 48×48 | every signed-in top bar |
| Primary Button / Loading | same size as Primary Button, spinner + label, not tappable | S5 |
| Toast | 328 × 52, radius 12, dark, message + optional action | see 2k |
| Option Row | 328×56, label, optional count, radio (Dot visible = selected) | P1, P2, P3 |
| Empty State Card | 328 wide card: icon (Box / Search / Clock, show one), title, message, filled button, optional link | 15b, 15c, 16b |
| Product List Row | card: min height 74, name, "category · price", qty, optional status badge | 15 Products |
| History Row | type tag (IN / OUT / ADJ) + title + "time · before → after" + change; bottom divider | Product Detail → History (title = type), 16 History (title = product name) |
| Code Sent To | variants `Channel = Phone \| Email` | Enter Code |
| Field Error | warning icon 16 + Caption (Semi Bold) message, full width | under any invalid field (E1, E5) |
| Alert Banner | grey card, 1.5 dark border, icon 20, Title (Label) + Message (Caption) + action link | screen-level problems: no internet on first login (E6), Home offline / sync failed (10c) |
| Movement Row | min height 66, name, "Stock in · 10 min ago", qty change | Home → Recent movements |
| Nav Item | icon 24 + label 12 sp, equal width, ≥ 48 dp tall | bottom nav |

### Text styles

| Style | Size | Weight |
|---|---|---|
| Display | 26 | Bold |
| Title | 22 | Bold |
| Body | 15 | Regular |
| Label | 13 | Semi Bold |
| Button | 16 | Semi Bold |
| Link | 14 | Semi Bold |
| Caption | 12 | Regular |

Font in wireframe: Inter (final font not decided; must support Khmer — check before choosing).

### Spacing

- Screen side padding: 24 on auth screens, 16 on app screens.
- Gap between form blocks: 16. Gap label → input: 8.
- Input and card radius: 10–12.

---

## 5. Screen contents (top → bottom)

**01–02 Splash:** Logo, "ReStock", "Stock control for small shops", 3 loading dots. Keep total under ~2 s.

**02b Choose language (first launch):** Logo · "ជ្រើសរើសភាសា" · "Choose your language" · card ខ្មែរ / Khmer · card English · "អ្នកអាចប្តូរភាសាបាននៅពេលក្រោយ។" · "You can change it later in More."

**03 Login — Phone:** top bar (theme, language) · Logo · "Welcome to ReStock" · "Log in with your phone number." · Phone field (`+855` box + number) · Primary "Continue" · link "Use email instead" · Offline Note.

**04 Enter Code:** top bar (back, theme, language) · "Enter the code" · Code Sent To (channel) · 6 code boxes · "The code expires in 15 minutes." · Primary "Verify" · "Didn't get it? Resend in 0:45" · Offline Note.

**05 Login — Email + Google:** top bar · Logo · "Welcome to ReStock" · "Log in with your email." · Email · Password (eye toggle) · "Forgot password?" (right) · Primary "Log in" · divider "or" · "Continue with Google" (outlined) · "Use phone number instead" · "New to ReStock? Create account" · Offline Note.

**06 Register:** top bar (back) · "Create your account" · "Set up your shop in under a minute." · Email · Password (eye, hint "At least 8 characters.") · Primary "Create account" · "or" · "Sign up with Google" · terms line · "Already have an account? Log in" · Offline Note.

**07 Forgot Password:** top bar (back) · "Forgot password?" · "Enter your email. We'll send you a 6-digit code to reset it." · Email · Primary "Send code" · "Back to log in" · Offline Note.

**09 New Password:** top bar (back) · "Set a new password" · "Choose a password you have not used before." · New password (eye, hint "At least 8 characters.") · Primary "Save password" · Offline Note.

**10 Home (scrolls; bottom nav fixed):** greeting + shop name · sync badge ("Synced · 2m ago" / "not synced" — words, not just a dot) · profile button · **search bar** right under the header (52 dp tall, radius 12, 16 dp left padding, search icon, placeholder "Search product or barcode", thin divider, 48 dp barcode-scan button) · **summary row**: 2 cards "Products 248" and "Last 7 days · In 4 · Out 12" (number of stock-in and stock-out **entries** in the last 7 days, not units — features.md Home). No money totals on Home in v1 · **Restock card** (the whole card is one button): "Restock needed" + badge "2 Out of stock" (strong) + badge "3 Running low" + chevron; out-of-stock = qty 0 **or below**, running-low = qty ≤ product's low-stock limit · **2 compact action buttons side by side** (~60 dp tall, icon on the left, label + hint on the right): Stock In (arrow-into-tray icon, "Receive goods") and Stock Out (arrow-out-of-tray icon, "Sell or remove") · **Adjust link row** (48 dp): "Adjust stock count · fix a miscount" · "Recent movements" + "See all" · Movement Rows (qty with +/− sign) · bottom padding = nav height + 16 so nothing hides behind the nav · bottom nav: Home, Products, **+ Add** (raised centre), History, More.

**10b Home — empty (new owner, 0 products):** greeting "Welcome" + shop name · no sync badge, search, summary or lists · empty-state card: box illustration, "Add your first product", "ReStock keeps count of your stock and warns you before anything runs out.", Primary "Add product" · "Next steps": 1. Add your products 2. Set a low-stock alert for each 3. Record stock in and out every day · bottom nav.

**10c Home — offline (state of 10):** sync badge "Offline · 3 waiting" (hollow dot) · **Alert Banner** under the header: "You're offline" / "3 changes are saved on this phone. They will sync when you are back online." / "Try again" · rows not yet uploaded show "· not synced". Show when there is no connection **and** pending changes > 0; hide automatically when everything is synced. Sync failed (online but server error) uses the same banner: "Couldn't sync" / "{n} changes are saved on this phone. We'll keep trying." / "Try again". Everything still works offline — never block the user.

**10d Home — loading (state of 10):** sync badge "Syncing…" · header, search, Stock In/Out and Adjust stay real and usable · summary cards, Restock card and Recent movements rows are **grey skeleton blocks** (same size as the real ones, radius 12; rows: 2 lines). Show only while local data is not ready yet (e.g. first launch after login); normal launches read the local database and skip this. No spinner-only screens.

**11 Add Product (scrolls; "Save product" fixed at the bottom):** back + "Add product" · **Basic info**: Product name · Category (dropdown) · **Stock**: "Starting qty (optional)" with hint "Saved as the first Stock in." + Unit (dropdown, e.g. pcs) · Low stock box ("Low stock alert at" − 5 +, "It shows up on Home under 'running low'.") · **Price**: header with **Currency Switch (KHR | USD) — per product** · Cost price + Selling price (both optional; USD shows "$ 0.00" with 2 decimals, KHR shows "0 ៛" with no decimals (the wireframe writes "KHR" because its font lacks ៛ — use a Khmer-capable font in the app)); hint "Each product has its own currency (USD or KHR). Both prices are optional." · **Barcode (optional)**: field with scan button, hint "Scan the code on the package, or type it in." · Primary "Save product" fixed above the system nav; form bottom padding = footer height + 16. **Starting quantity** (optional): if filled, saving also records an In movement with that amount (note "Starting stock"); empty = 0. Required: **Product name** and **Unit** (labels "Product name *" and "Unit *"; features.md §5). Unit is a preset (pcs, kg, g, L, ml, box, pack, bottle, can, bag) or a custom unit typed by the owner. Default currency for a new product = the currency of the last product saved (start with USD).

**12 Product Detail (scrolls; Stock in / Stock out fixed at the bottom):** top bar: Back (48) · "Product" · **Edit** pill button (pencil + "Edit", 48 dp tap area) · name (Display) · chips: category, barcode (each chip is hidden when the product has none; most small shops have no barcodes) · **Stock card**: "In stock" + big quantity "12 pcs" + status badge ("In stock" / "Running low" / "Out of stock" — words, not just colour) + "Low stock alert at 15 pcs" · **Details list** (48 dp rows): Cost price, Selling price, **Total cost** ("Total cost (12 × $1.20)" · "$14.40" = stock × cost price, this product's currency only; hidden if no cost price or stock ≤ 0), Unit, Added date. No money totals anywhere else in the app (features.md §5, §8) · **History** + "See all": last 3 History Rows (type tag IN/OUT/ADJ, title, "time · before → after", change with +/−) · fixed footer: "Stock in" (outlined, arrow-in icon) and "Stock out" (dark, arrow-out icon), equal width.

**13 Edit Product (same layout as 11; scrolls; "Save changes" fixed at the bottom):** Back (48) · "Edit product" · all fields prefilled (Product name, Category, Unit, Cost price, Selling price + currency switch, Barcode, Low stock alert e.g. 15) · **Current stock is editable in v1** (normal input, e.g. "12") + note "Changing the count saves it as an Adjust count in History." When saved with a different quantity, record an **Adjust** movement with the new count (note "Count edited"). Movements are never edited; there is no `edit` type. · at the end of the form: outlined "Archive product" (box icon, see 2i), then outlined "Delete product" (trash icon) + "Asks for confirmation. History is kept." · Primary "Save changes".

**15 Products (tab; scrolls; bottom nav fixed, "Products" active):** header "Products" + "248 items" · Sort button ("Name A–Z", 48 dp tap area) · search bar (same as Home, with scan) · **filter chips** (one row, scrolls sideways; 40 tall, 48 dp tap area): "All 248" (selected = dark), "Running low 3", "Out of stock 2", "Category ▾", "Archived 3" · **Product List Rows** (radius 12, 8 apart): name, "Category · price" (price in the product's own currency), quantity + unit on the right, status badge "Running low" (outlined) or "Out of stock" (dark) only when needed · tap row → 12 Product Detail. While searching, the header count reads "{n} results". Empty states: 15b and 15c (see 2e).

**16 History (tab; scrolls; bottom nav fixed, "History" active):** header "History" + "All stock changes" · switch History / Reports (see 2j) · date range button ("Last 7 days", calendar icon, 48 dp tap area) · search "Search product" (with scan) · **type chips** (scroll sideways): All (selected), In, Out, Adjust · **grouped by day**, newest first: day header ("Today", "Yesterday", then "Sat 20 Dec") with that day's totals on the right ("+24 in · −8 out") · a white card of **History Rows**: type tag (IN / OUT / ADJ), **product name**, "type · time · before → after" (+ "· not synced" when pending); Adjust rows read "Adjusted · {reason or note} · before → after", change with +/−. Tap a row → 17 Movement Detail. Load older days as you scroll. Empty states: 16b and 16c (see 2e).

**17 Movement Detail (scrolls):** Back (48) · "Stock change" · **summary card**: type tag (IN / OUT / ADJ), big signed change "+24 pcs", "Stock in · Today, 09:10" · **Product** (Product Pick Row style card, "Now 36 pcs", tap → 12 Product Detail) · **details list** (48 dp rows): Stock before, Stock after, Note (or "—"), Recorded on (device name), Sync ("Synced · 09:12" / "Not synced yet") · **"Undo this change"** (outlined, undo icon) + "Adds an opposite change (−24) so History stays complete." Undo never deletes a movement; it creates a reverse one. Hide Undo if the product was deleted.

**18 More (tab; scrolls; bottom nav fixed, "More" active):** header "More" + "Account and settings" · **profile card** (avatar 48, business name, "{kind} · Tap to switch business", chevron → P5) · grouped white cards of **Settings Rows** (56 dp, label · value · chevron):
- **Shop:** Shop details ("My Shop"), Categories (count). No "Default currency" setting (not in features.md): the owner picks the currency on each product, pre-selected with the currency of the last product saved (USD at first).
- **App:** Language (Language Switch KH / EN inline), Theme (Theme Switch light / dark inline, saved on this phone only)
- **Data & sync:** Sync ("Synced · 2m ago" / "3 waiting")
- **Help & about:** Help & feedback, Terms of use, Privacy policy, App version (no chevron)
- **Log out** (outlined, icon) + "Logging out removes this shop's data from the phone. If changes haven't synced yet, you'll be asked to sync first." Logging out **clears all local data** (as in features.md). If any business has unsynced changes, a warning shows how many, with **Sync now** and **Log out anyway**.

---

## 6. Not designed yet (do not build until designed)

- (later version) product photos, low-stock push notifications, Export products (CSV), In / out by period report. For the first three, their layers are hidden in Figma, not deleted
- (later version) shop-wide stock value with an exchange-rate setting
- Colours, final logo, final font
