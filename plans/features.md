# ReStock --- Feature Planning

## 1. Users

-   v1 has one user per business: the owner.
-   The owner can use the app on several devices.
-   There are no staff accounts or roles in v1.
-   The app is built for an owner who may not update it every day. A
    quick shelf count (**Adjust**) is the main way to catch up.

## 2. Sign-up and Business Setup

-   The owner signs up and logs in with Google, or with an email address
    and a password.
-   Registering with an email address requires verification: the app
    emails a 6-digit code, and the owner types it in the app.
-   **Forgot password** on the login screen emails a 6-digit code. The
    owner types the code and sets a new password. Owners who use Google
    sign-in do not need this.
-   A phone number is optional. It is not used to log in.
-   After the first login, if the account has no business yet, the owner
    must add one before using the app.
-   Adding a business requires its **name**. The kind of business is
    optional: **Cafe**, **Small shop**, **Small mart**, or **Small
    storage**, or left empty.
-   In v1, one account can have up to 3 businesses. The owner switches
    between them in **More**.
-   Each business has its own local database on the phone. Switching is
    instant, works offline, and never loses unsynced changes.
-   When the owner logs out and any business has unsynced changes, a
    warning shows how many, with **Sync now** and **Log out anyway**.
    Logging out clears all local data from the phone.

### Deleting a business or the account

-   **More** has **Delete business** (one business) and **Delete
    account** (the account and all its businesses).
-   Before deleting, the app lists exactly what will be destroyed (for
    example the business names and how many products and movements each
    has) and warns that the data will be erased for good. The owner
    types DELETE to confirm.
-   If the owner has not logged in within the last 5 minutes, Delete
    account and every **Erase now** first ask them to prove it is them
    again: their password, Google sign-in, or a code emailed to them.
-   After Delete account or any **Erase now**, the owner gets a
    confirmation email saying what was deleted or erased.
-   While an account is deleted, every phone keeps its data, including
    unsynced changes, locked read-only. **Restore account** unlocks it
    and uploads the unsynced changes.
-   The deleted business or account is locked straight away and erased
    for good after 30 days. Within those 30 days the owner can cancel: a
    deleted business can be restored from **More**. Logging in to a
    deleted account does not restore it; the app shows **Restore
    account**, **Erase now** and **Log out**, with the erase date.
-   **Erase now** erases at once instead of waiting 30 days. It is
    offered on the Delete account screen, and for a business on the
    Delete business screen or later from **More**. A pop-up first asks
    "Are you sure?" and explains that the data is gone for good, with no
    30-day restore.
-   A deleted business still counts toward the limit of 3 until it is
    erased.
-   When the data is erased, it is removed from the server and from every
    phone signed in to that account.

## 3. Languages

-   The app supports Khmer and English.
-   On first launch, the app asks the owner to choose Khmer or English.
-   Settings (in **More**) has a button to switch the language at any
    time.
-   Product names and other text the owner types stay as typed; they are
    not translated.

## 4. Navigation

The app has five bottom tabs and no sidebar.

| # | Tab       | Purpose                                              |
|---|-----------|------------------------------------------------------|
| 1 | Dashboard | What needs attention and what happened recently      |
| 2 | Stock     | The product list and recording stock                 |
| 3 | Search    | Global search (middle tab)                           |
| 4 | History   | All stock movements, with a switch to Reports        |
| 5 | More      | Settings, categories, account, and future features   |

### Dashboard

-   Low-stock list. Tapping a product opens it.
-   Negative-stock list. Tapping a product opens it.
-   The number of stock-in and stock-out entries in the last 7 days
    (for example "In: 4 · Out: 12"), not just today, because the owner
    may not update the app every day.
-   The last 5 stock movements.

### Stock

-   Shows the product list. Each row shows the product name and its
    quantity with its unit; negative quantities are shown in red.
-   The list can be filtered by: **All**, each category, **Low**,
    **Negative**, and **Archived**. The visual style of the filters is
    decided with the UI designer.
-   A **Record stock** button lets the owner pick any product, choose
    **In**, **Out** or **Adjust**, and enter a quantity and an optional
    note.
-   Record stock rules: **In** and **Out** quantities must be above 0;
    an **Adjust** count can be 0. An **Out** larger than the current
    stock is allowed but shows a red warning first. Dates in the future
    are not allowed.
-   A **+** button adds a new product.
-   Tapping a product opens **Product detail**.
-   Movements are a permanent history log: a movement can never be
    edited or deleted. A mistake is fixed by recording a new movement or
    an Adjust count.
-   Each movement's date and time default to now. The owner can change
    them, for example to enter yesterday's paper notes. History and
    Reports use that date.
-   For **Adjust**, the owner types the quantity actually counted on the
    shelf. The Adjust movement stores that counted quantity, and the app
    shows the difference (for example, counted 47 when the app showed 50
    shows -3).
-   A count is a reset point: a product's stock is its latest count plus
    the movements dated after it. Movements dated before the count do not
    change the stock, even if they sync from another phone later.

### Product detail

-   Shows the product's information.
-   Has **In**, **Out** and **Adjust** buttons.
-   Has an **Edit** button. A ⋮ menu holds **Archive**/**Unarchive** and
    **Delete**; Delete asks for confirmation.
-   Shows the product's full movement history, with the time of each
    movement.

### Search

-   Searches products, categories and history.
-   Tapping a result opens its normal page.

### History

-   Lists all stock movements across all products.
-   A **History | Reports** switch at the top opens Reports in the same
    tab.

### Reports

Reports show quantities only.

-   **Stock on hand:** the current quantity of every product, which can
    be filtered by category.
-   **In/out by period:** for a date range the owner chooses, the total
    In, Out and Adjust for each product. The Adjust total is the sum of
    each count's difference (counted minus what the app showed).

### More

-   Settings: manual sync, last sync time, and the conflict log.
-   Manage categories. Deleting a category that products use shows a
    warning with the number of products; after confirming, those
    products have no category.
-   Account and log out.
-   Future features are added here, so the tab bar does not change.

## 5. Products and Quantities

-   Required fields: **name** and **unit**.
-   Optional fields: one category, product code (SKU), cost price, sell
    price with its currency, and low-stock level.
-   A new product starts with a quantity of 0. The owner adds the
    starting quantity with **Record stock** or **In**.
-   Each product has a unit. The owner picks from a preset list shown in
    Khmer and English (pcs, kg, g, L, ml, box, pack, bottle, can, bag) or
    types a custom unit.
-   Quantities can have decimals, such as 2.5 kg.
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
    When its stock is at or below that level, it appears in the
    Dashboard's low-stock list. A product without a level never appears
    there.
-   The owner can **archive** a product they no longer sell. An
    archived product keeps its data and movement history, and can be
    unarchived. It is hidden from the All, Low and Negative views, the
    Dashboard and Record stock, and shows only under the **Archived**
    filter and in Search, tagged "Archived".
-   The owner can still **delete** a product, for example one entered by
    mistake. Delete works as defined in `sync_feature.md`.
-   Prices are shown on each product only. The app never adds prices
    up into money totals; Reports show quantities, not value.

## 6. Sync Status Display

-   Every screen shows a sync icon in the top bar: up to date, syncing,
    pending (with the number of unsynced changes), failed, or sign in to
    sync. Tapping it opens the sync settings.
-   The **More** tab shows a badge when there are unseen conflicts.
-   Each product or movement that has not synced yet shows a small
    "not synced" dot.

## 7. Not in v1

-   Staff accounts and roles.

## 8. Never in the App

-   Orders of any kind (sales orders, purchase orders, checkout). The app
    tracks stock only.
-   Money totals, such as total stock value.

## 9. v1 Is Done When

Every feature in this document works end to end. Small bugs (layout,
wording, slow screens) can ship and be fixed later. These must never
happen:

1.  Data is lost, including unsynced changes.
2.  A stock number is wrong after sync.
3.  The app crashes during a normal task.
4.  Sync gets stuck and never recovers.

------------------------------------------------------------------------

## Scope Note

This document records only the features agreed so far. Synchronization
behavior is defined in `sync_feature.md`, and the technical stack in
`stack.md`.
