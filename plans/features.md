# ReStock --- Feature Planning

## 1. Users

-   v1 has one user per business: the owner.
-   The owner can use the app on several devices.
-   There are no staff accounts or roles in v1.
-   The app is built for an owner who may not update it every day. A
    quick shelf count (**Adjust**) is the main way to catch up.

## 2. Sign-up and Business Setup

-   The owner signs up and logs in with Google, with an email address
    and a password, or with a phone number and a 6-digit code.
-   Registering with an email address requires verification: the app
    emails a 6-digit code, and the owner types it in the app.
-   **Forgot password** on the login screen emails a 6-digit code. The
    owner types the code and sets a new password. If no account uses the
    email, the app says so. Owners who use Google sign-in do not need
    this.
-   **Phone login:** the owner types a phone number (Cambodia, +855 by
    default) and gets a 6-digit code to type in the app. One screen is
    used to enter codes for both phone and email.
-   **v1 is for testing only (local host):** no SMS service is used, so
    there is no SMS cost. The server does not send an SMS; in the dev
    and test environments it writes the code to the server log, and the
    tester types it in. A real SMS (or Telegram) sender is added before
    a public release.
-   After the first login, if the account has no business yet, the owner
    must add one before using the app. If its only businesses are
    deleted ones, it gets the "Your businesses" page instead (see
    "Deleting a business or the account").
-   Adding a business requires its **name**. The kind of business is
    optional: **Cafe**, **Small shop**, **Small mart**, or **Small
    storage**, or left empty.
-   In v1, one account can have up to 3 businesses. The owner switches
    between them in **More**.
-   After a login on a phone with no saved choice, the oldest business
    that is not deleted opens. The same business opens when the current
    one is deleted.
-   Each business has its own local database on the phone. Switching is
    instant, works offline, and never loses unsynced changes.
-   When the owner logs out and any business has unsynced changes, a
    warning shows how many, with **Sync now** and **Log out anyway**.
    Logging out clears all shop and account data from the phone. The
    language and theme stay.
-   When the login has expired, the owner signs in again from the Sync
    screen. The same account carries on and uploads what was waiting. A
    different account is treated like logging out: a warning first if
    there are unsynced changes, then the old data is cleared.

### Deleting a business or the account

-   **More** has **Delete business** (one business) and **Delete
    account** (the account and all its businesses).
-   Before deleting, the app lists what will be destroyed (for one
    business: how many products, movements and categories; for the
    account: each business with its products and movements) and warns that the data will be erased for good. The owner
    types DELETE to confirm.
-   If the owner has not logged in within the last 5 minutes, Delete
    account and every **Erase now** first ask them to prove it is them
    again: their password, Google sign-in, or a code sent to their email
    (to their phone if the account has no email).
-   After Delete account or any **Erase now**, the owner gets a
    confirmation email saying what was deleted or erased, if the account
    has an email.
-   While an account is deleted, every phone keeps its data, including
    unsynced changes, locked read-only. **Restore account** unlocks it
    and uploads the unsynced changes.
-   The deleted business or account is locked straight away and erased
    for good after 30 days. Within those 30 days the owner can cancel: a
    deleted business can be restored from **More**. Logging in to a
    deleted account does not restore it; the app shows **Restore
    account**, **Erase now** and **Log out**, with the erase date.
-   **Erase now** erases at once instead of waiting 30 days. It is
    offered only after deleting: for an account on the "Your account is
    deleted" screen, for a business from **More**. A pop-up first asks
    "Are you sure?" and explains that the data is gone for good, with no
    30-day restore.
-   A deleted business still counts toward the limit of 3 until it is
    erased.
-   When every business left is a deleted one, the app shows **Your
    businesses** as a full page. There the owner can restore or erase
    each one, add a business (if fewer than 3 are used) or log out.
-   When the data is erased, it is removed from the server and from every
    phone signed in to that account.

## 3. Languages

-   The app supports Khmer and English.
-   On first launch, the app asks the owner to choose Khmer or English.
-   Settings (in **More**) has a button to switch the language at any
    time.
-   Emails from ReStock are in the language chosen in the app.
-   Product names and other text the owner types stay as typed; they are
    not translated.

## 4. Navigation

The app has a bottom bar with four tabs and a raised **+ Add** button in
the middle. There is no sidebar.

| # | Item      | Purpose                                              |
|---|-----------|------------------------------------------------------|
| 1 | Home      | What needs attention and what happened recently      |
| 2 | Products  | The product list and recording stock                 |
| 3 | **+ Add** | Not a tab: a raised middle button that adds a product |
| 4 | History   | All stock movements, with a switch to Reports        |
| 5 | More      | Settings, categories, account, and future features   |

### Home

-   One **Restock needed** card with two counts: **Out of stock** (0 or
    below) and **Running low**. A product is in one group only: at 0 or
    below it is Out of stock, never also Running low. Tapping the card
    opens Products filtered to Running low.
-   **Stock In**, **Stock Out** and **Adjust stock count** buttons. Each
    lets the owner pick any product and enter a quantity and an optional
    note.
-   The number of products.
-   The number of stock-in and stock-out entries in the last 7 days
    (for example "In: 4 · Out: 12"), not just today, because the owner
    may not update the app every day.
-   The last 5 stock movements.

### Products

-   Shows the product list. Each row shows the product name, category,
    price and its quantity with its unit; negative quantities are shown
    in red.
-   The list can be sorted by name (A to Z or Z to A), lowest stock
    first, or recently updated.
-   The list can be filtered by: **All**, **Running low**, **Out of
    stock** (0 or below), each category, and **Archived**.
-   Stock is recorded from Home or from Product detail.
-   Rules for recording stock: **In** and **Out** quantities must be above 0;
    an **Adjust** count can be 0. An **Out** larger than the current
    stock is **blocked**: the app shows "Only 12 left" under the
    quantity and the save button stays off. Dates in the future are not
    allowed.
-   An entry dated before the product's latest count does not change the
    stock (see the reset point below), so an **Out** with such a date is
    not blocked. The panel always shows the stock as it will really be
    after saving.
-   Stock can still end up below 0 after sync, for example when two
    phones each sold the last item while offline. The server accepts
    both (movements are never rejected or changed), so the number stays
    true: the product shows its negative quantity in red with **Count
    needed**, and counts as Out of stock on Home and in Products,
    until an **Adjust** count fixes it.
-   The **+ Add** button in the middle of the bottom bar adds a new product.
-   Tapping a product opens **Product detail**.
-   Swiping a product row to the left shows **Delete**,
    **Archive**/**Unarchive** and **Edit**. Delete asks for
    confirmation. A one-time tip explains the swipe.
-   Movements are a permanent history log: a movement can never be
    edited or deleted. There is no Undo in
    History: a mistake is fixed by a new movement or an Adjust count.
-   Each movement's date and time default to now. The owner can change
    them, for example to enter yesterday's paper notes. History and
    Reports use that date.
-   For **Adjust**, the owner types the quantity actually counted on the
    shelf. The Adjust movement stores that counted quantity, and the app
    shows the difference (for example, counted 47 when the app showed 50
    shows -3). Quick reasons (Miscount, Damaged, Expired) fill in the
    note; there is no separate reason field.
-   A count is a reset point: a product's stock is its latest count plus
    the movements dated after it. Movements dated before the count do not
    change the stock, even if they sync from another phone later.

### Product detail

-   Shows the product's information.
-   Has **Stock in** and **Stock out** buttons. The panel they open can
    switch between **In**, **Out** and **Adjust**.
-   Has an **Edit** button. The Edit screen holds
    **Archive**/**Unarchive** and **Delete**; Delete asks for
    confirmation.
-   An archived product shows **Unarchive** in place of the stock
    buttons.
-   On **Edit**, the current stock can be changed (v1). Saving a new
    number records an **Adjust** count with the note "Count edited"; it
    never changes an existing movement.
-   Shows the product's last 3 movements, with the time of each. **See
    all** opens History with only this product.

### Search

-   A search bar at the top of Home and Products (not a tab) searches
    product names and barcodes. History has its own search by product.
-   Tapping a result opens its normal page.

### History

-   Lists all stock movements across all products, by day, newest first.
    Each day shows how many entries it has ("In 4 · Out 12"), not added-up
    quantities, because products have different units.
-   Can be filtered by type (In, Out, Adjust) and by date range.
-   A **History | Reports** switch at the top opens Reports in the same
    tab.
-   Until the first sync ends, the stock before and after each entry is
    hidden here and on the entry's own page.

### Reports

v1 has one report, the **Stock report**: a list in the app of every
product and how many the owner has right now.

-   The owner can keep all categories or pick one.
-   It shows the date and time, and for each product its name, category,
    current stock and unit, sorted by name. Quantities only: no prices
    and no totals.
-   Negative stock is shown as it is. Archived and deleted products are
    left out.
-   It is made on the phone from local data, so it works offline.
-   Until the first sync ends, the stock numbers are hidden here too.
-   Creating a PDF to print or share is version 1.1
    (`version_1_1.md`).

### More

-   Settings: language, theme (light or dark, saved on this phone only),
    manual sync, last sync time, and the conflict log.
-   Help & feedback, Terms of use and Privacy policy.
-   **Shop details:** change the business name and kind. Saving needs
    internet.
-   Manage categories. Deleting a category that products use shows a
    warning with the number of products; after confirming, those
    products have no category.
-   Account and log out.
-   Future features are added here, so the tab bar does not change.

## 5. Products and Quantities

-   Required fields: **name** and **unit**.
-   Optional fields: one category, barcode (typed;
    scanning is version 1.1), cost price, sell
    price with its currency, and low-stock level.
-   **Add product** has an optional **Starting quantity**. If it is
    filled in, saving creates the product and records an **In**
    movement with that quantity (note "Starting stock"), so it shows in
    History. If it is empty, the product starts at 0. The quantity is
    never stored on the product itself; it always comes from movements.
-   The **name** is the main way to find a product. Many small shops have
    no barcodes, so the app never requires one, never warns about a
    missing one, and works fully without it.
-   Each product has a unit. The owner picks from a preset list shown in
    Khmer and English (pcs, kg, g, L, ml, box, pack, bottle, can, bag) or
    types a custom unit.
-   Changing a product's unit never converts its stock number (12 pcs
    becomes 12 box). If the product has stock, a pop-up says so before
    the change is saved. The unit can't be changed until the phone's
    first sync has finished.
-   Quantities can have decimals, such as 2.5 kg, at most 3. On the
    Stock in / out panel the owner can tap the number and type it.
-   Each product can have a cost price and a sell price. Both are
    optional.
-   When adding a product, the owner picks its currency: USD or riel.
    The product's prices are shown in the currency the owner picked.
-   USD prices can have decimals (cents, up to 2 decimal places). Riel
    prices have no decimals and go in steps of 100 (0, 100, 200, ...).
-   A product's currency, cost price and sell price are treated as one
    block when two phones change them. The newest edit wins all three
    together (by the newest-edit rule in `sync_feature.md`), so a price
    is never paired with the wrong currency.
-   Each product can have an optional low-stock level, such as 10 cans.
    When its stock is above 0 and at or below that level, it counts as
    **Running low** on Home and in Products. At 0 or below it is **Out
    of stock** instead. A product without a level is never Running low.
-   A new product starts with **no** low-stock level. The app only
    suggests one, 5, shown in grey. It is saved only if the owner turns
    it on.
-   The owner can **archive** a product they no longer sell. An
    archived product keeps its data and movement history, and can be
    unarchived. It is hidden from the All, Running low and Out of stock
    views, Home and the product picker for recording stock, and shows only under the **Archived**
    filter and in Search, tagged "Archived".
-   The owner can still **delete** a product, for example one entered by
    mistake. Delete works as defined in `sync_feature.md`.
-   Prices are shown on each product only. The app never adds prices
    up into money totals across products; Reports show quantities, not
    value.
-   **One exception:** Product detail shows that product's **Total
    cost** = current stock × cost price, in the product's own currency
    (for example "Total cost (12 × $1.20) $14.40"). It is never added
    up across products. It is hidden when the product has no cost price
    or its stock is 0 or below.

## 6. Sync Status Display

-   Every signed-in screen shows a sync icon, except the empty Home of a
    new owner, the Sync screen itself and Account deleted. It is
    in the top bar and shows: up to date, syncing, pending (with the
    number of unsynced changes), failed, or sign in to sync. Tapping it
    opens the sync settings.
-   The **More** tab shows a badge when there are unseen conflicts.
-   Each product or movement that has not synced yet shows the
    words "not synced".

## 7. Not in v1

In version 1.1 (`version_1_1.md`):

-   Barcode scanning.
-   PDF export of the Stock report, with Print and Share.

Later, not planned yet:

-   Product photos.
-   In / out by period report: for a date range, the total In, Out and
    Adjust for each product.
-   Low-stock push notifications.
-   Export products (CSV).
-   Staff accounts and roles.

## 8. Never in the App

-   Orders of any kind (sales orders, purchase orders, checkout). The app
    tracks stock only.
-   Money totals across products, such as total stock value for the
    shop. (A single product's Total cost on Product detail is allowed.)

## 9. v1 Is Done When

The full list of functions, the check for each one, and the finish line
are in `version_1.md`. Do not keep a second list here.

------------------------------------------------------------------------

## Scope Note

This document records only the features agreed so far. Synchronization
behavior is defined in `sync_feature.md`, and the technical stack in
`stack.md`.
