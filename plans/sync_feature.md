# ReStock --- Sync Feature Planning (v3)

## 1. Authentication

-   Users must log in or register before using the application.
-   An internet connection is required for authentication.
-   After successful login, users can enter the application without
    waiting for the full initial synchronization.
-   On a new device, the application downloads the user's existing
    business data.

## 2. Offline-Capable Local Data

-   The application uses a local database to support offline operation.
-   Product changes are saved locally first.
-   Owners can continue using the application when the internet
    connection is unavailable.
-   Local changes remain available if the application is closed or the
    device restarts.

## 3. Initial Background Synchronization

-   Initial synchronization starts in the background after login.
-   The owner can enter the application while synchronization is
    running.
-   Product data is downloaded progressively.
-   Initial synchronization uses the same change download described in
    Section 5, starting from change number 0. The server returns the
    total number of changes so progress can be shown.
-   At the start of initial synchronization, the server also returns its
    current change number (the target). Initial synchronization is
    complete when the device has saved every row up to and including that
    number: its cursor has passed the target, or the server says there
    are no more pages. Reaching the target is not enough, because one
    change number can cover several rows.
-   Products become visible as they are successfully downloaded and
    saved locally.
-   The Products page displays synchronization progress as a percentage
    of all records. The total is approximate, so the page never shows
    "120 of 248 products".
-   A record is counted as downloaded only after it has been saved
    successfully to the local database.
-   Until initial synchronization is complete, stock numbers are hidden
    and Stock In, Stock Out, Adjust and changing a product's unit are
    disabled, because the stock movements may not all have arrived yet.
-   The application indicates when synchronization is complete or has
    failed.

## 4. Synchronization Queue

-   New and changed data is saved locally first and then placed in a
    persistent synchronization queue.
-   Each product has a unique ID and is associated with a Business ID.
-   Each product has a version number that the server increases on
    every change.
-   Each queued operation has:
    -   A unique operation ID.
    -   The affected record ID.
    -   The Business ID.
    -   An operation type, such as create, update, or delete.
    -   A synchronization status.
    -   A creation timestamp.
    -   The base version: the record version the device had when the
        change was made.
    -   For updates, only the changed fields, each with its previous
        value and new value (`from` and `to`).
    -   The device edit time (`edited_at`) and the device ID.
-   Pending queue operations survive application closure, crashes, and
    device restarts.
-   Editing a product that has not yet been uploaded updates its pending
    create operation rather than adding unnecessary operations.
-   Deleting a product that has not yet been uploaded removes its
    pending create operation and any pending stock movements for that
    product.
-   Queued operations are uploaded in the order they were created. The
    order comes from a counter, not from the phone's clock
    (`data_model.md` §3.4).
-   Changes made after an operation has entered the upload process are
    recorded as a subsequent operation.
-   Upload retries must not create duplicate records. The server uses
    the Business ID and operation ID together to recognize repeated
    submissions.
-   An operation is marked as synchronized only after the server
    acknowledges it.

## 5. Automatic and Manual Synchronization

### Automatic synchronization

-   Synchronization starts when an internet connection becomes
    available.
-   Local changes are queued and uploaded when connectivity is
    available.
-   The application checks for server-side changes and downloads them.
-   The application also checks for pending changes when opened.
-   While the app is open and online, it checks the server every 30
    seconds. It also checks at once when the app is started or brought
    back to the front.
    -   A check uploads waiting changes and downloads new ones, for
        every business that is not deleted.
    -   Only one sync runs at a time. After a failure, the longer retry
        delays (section 6) replace the 30 seconds.
    -   A check that finds nothing new does not show **Syncing**, so the
        Sync Icon does not blink every 30 seconds.
    -   There are no checks while the login has expired.

### Downloading server changes

-   Each business has a change counter on the server. Every save
    increases it inside the same database transaction
    (`UPDATE businesses SET change_seq = change_seq + 1 ... RETURNING change_seq`)
    and stamps the changed rows with the new number. This keeps change
    numbers in commit order with no gaps, so no change is skipped.
-   The device stores the last change number it has applied (its
    cursor).
-   One save can stamp several rows (for example a product, a stock
    movement and a conflict log entry) with the same change number.
-   All record types are served in one change feed, ordered by change
    number, then record type, then record ID.
-   The cursor is that full position (change number, record type,
    record ID). The device requests changes after its cursor, 500 at a
    time, so a page that ends partway through one change number does
    not skip the remaining rows.
-   Each downloaded page and the new cursor are saved together in one
    local database transaction.
-   Downloaded data does not overwrite a field that still has an unsent
    local change.
-   The server determines the Business ID from the login token, not from
    the request. Every read and write is limited to that business, and
    an operation on a record that belongs to another business is
    rejected.

### Manual synchronization

-   A manual **Sync** action is available in Settings.
-   The owner can start synchronization on demand.
-   Settings displays the time of the last successful synchronization.

## 6. Synchronization Failure Handling

-   If the internet connection is lost, unsynchronized operations remain
    in the local queue.
-   Successfully acknowledged operations remain marked as synchronized.
-   Failed or unacknowledged operations are retried automatically.
-   Retries use increasing delays rather than repeatedly retrying
    immediately.
-   The application resumes pending work when connectivity returns.
-   If the application closes or crashes, it recovers pending operations
    from the persistent queue.
-   If authentication expires, the application keeps working with local
    data and only synchronization is paused. The status shows
    **Sign in to sync**, and queued operations wait until the owner logs
    in again.
-   Invalid data is reported as a failure with an explanation; it is not
    retried indefinitely.
-   The application shows clear synchronization states, including
    syncing, up to date, pending, failed, and sign in to sync.

## 7. Conflict Detection and Resolution

Changes merge automatically when they do not conflict. Same-field
conflicts are resolved automatically and logged so the owner can
restore the replaced value. Only delete-versus-edit conflicts wait for
the owner.

  -----------------------------------------------------------------------
  Situation                           Behavior
  ----------------------------------- -----------------------------------
  Different products created on       Merge automatically
  separate devices                    

  Different fields changed on the     Merge the independent changes
  same product                        

  The same field changed to the same  No conflict; nothing to do
  value on two devices                

  The same field changed differently  The edit with the newer device
  on two devices                      edit time is kept; the replaced
                                      value is logged and can be
                                      restored

  A product is deleted on one device  Ask the owner to resolve the
  and edited on another               conflict

  The same operation is submitted     Ignore the duplicate submission
  more than once                      

  Valid stock movements occur on      Combine the stock movements rather
  separate devices                    than overwrite the stock balance
  -----------------------------------------------------------------------

### Server rules for each changed field

1.  If the current server value equals the operation's `from` value,
    apply the change.
2.  If the current server value already equals the `to` value, do
    nothing.
3.  Otherwise it is a conflict. Compare the operation's effective edit
    time with the field's stored edit time:
    -   If the incoming edit is newer, apply it and log the old server
        value as replaced.
    -   If it is older, keep the server value and log the incoming value
        as replaced.
    -   If the times are equal, the higher operation ID wins.
4.  The effective edit time is the device's `edited_at`, but never later
    than 5 minutes after the server's receive time. If `edited_at` is
    before 2020-01-01, the receive time is used. The server stores
    the effective edit time of each field's current value on the
    product.
5.  When an incoming change loses, the server re-stamps the product with
    a new change number, so every device, including the sender,
    downloads the winning value.

### Delete versus edit

-   An edit to a deleted product is not applied. A delete-versus-edit
    conflict is logged, and the owner chooses **Restore with this edit**
    or **Keep deleted**.
-   The conflict log entry stores the full set of rejected field values,
    so **Restore with this edit** can apply them.
-   Restoring a deleted product uses an explicit undelete operation. A
    tombstone is never cleared by an ordinary update.
-   A held or rejected operation is acknowledged as "conflict logged",
    not as failed, so it is not retried.
-   A delete of a product that **another device** has changed since the
    deleting device last saw it is not applied. The product stays
    visible with a warning until the owner chooses **Delete anyway** or
    **Keep**.
    -   The server checks `field_edited_at` (`data_model.md` §2.5a): the
        delete is held back only if a field has a `version` above the
        delete's base version and a different `device_id`.
    -   The device's own earlier edits never hold back its delete, for
        example an edit and then a delete made offline.
-   Stock movements are always accepted, even for a deleted product.

### Conflict log

-   Each logged conflict records the product, field, kept value,
    replaced value, the device and edit time of each side, the conflict
    type (overwrite, delete versus edit, or stale delete), and a status (unseen, seen,
    restored, or dismissed).
-   Conflict log entries are downloaded through the same change download
    as other data.
-   The **More** tab shows a badge when there are unseen entries, and
    the conflict log in Settings shows how many, such as "2 overwritten
    edits".
-   An overwrite entry offers **Restore** and **Dismiss**. Restore sends
    an ordinary update operation that sets the replaced value again.
    -   For prices, Restore puts back the cost price, the selling price
        and the currency together. The entry shows both prices, each in
        its own currency, for the kept and the replaced side, also when
        only one of them changed.
-   The two delete entries have no Dismiss, only their own buttons (see
    above). **Restore with this edit** saves the status restored. **Keep
    deleted**, **Keep** and **Delete anyway** save dismissed; Delete
    anyway also sends a new delete with the current version.
-   A status change (seen, restored, dismissed) is queued and uploaded
    like any other update. Status only moves forward (unseen, then seen,
    then restored or dismissed), so the server keeps the furthest
    status.
-   Conflict log entries are kept for 90 days. Delete-versus-edit and
    stale-delete entries are removed only after the owner has answered
    them; unanswered ones stay until the owner picks.
-   A delete that is not applied because another device changed the product (see
    above) is logged as a stale-delete entry, which offers **Delete
    anyway** or **Keep**.
-   Category conflicts are not logged: the newest edit wins, and a
    category deleted on one phone stays deleted even if renamed on
    another. A product saved into a category that another phone
    already deleted is kept with no category.

### Data integrity safeguards

-   Do not automatically merge products solely because their names are
    similar.
-   Do not treat stock quantity as an ordinary field that can be
    overwritten by the latest edit.
-   Record stock-in, stock-out, and adjustment activity as separate
    stock movements.
-   An Adjust movement stores the counted quantity. A product's stock is
    its latest count plus the movements dated after it.
-   Stock movements can never be edited or deleted. Corrections are new
    movements.
-   A product's currency, cost price and sell price are resolved as one
    block in conflicts: the newest edit wins all three.
-   Stock may go below zero when stock-out movements from separate
    devices are combined. Negative stock is shown in red, and the owner
    corrects it with an adjustment.
-   Use unique record IDs, version information, and server-side conflict
    detection.
-   Preserve deletion information (tombstones) so deleted records are
    not accidentally restored by another device. Tombstones are kept
    permanently.

## 8. Synchronization Status Display

The application displays clear states for synchronization, including:

-   **Syncing** --- synchronization is in progress.
-   **Up to date** --- no pending changes remain.
-   **Pending** --- changes are waiting to be synchronized.
-   **Failed** --- an operation could not be synchronized and needs
    attention.
-   **Sign in to sync** --- the login has expired; the app works locally
    and synchronization resumes after the owner logs in again.

The owner can view synchronization progress and the last successful
synchronization time in the application.

------------------------------------------------------------------------

## Scope Note

This document records only the authentication, local data,
synchronization, queue, failure-handling, and conflict-resolution
features discussed for the project. It does not define the complete
product-management feature set, technical stack, database schema, or
deployment architecture.
