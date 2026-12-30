# ReStock --- Data Model

## 1. Storage Rules

-   **IDs:** every record and every sync operation uses a UUIDv7. Phones
    create the IDs, so records can be made offline. PostgreSQL stores
    them in its `uuid` type; SQLite stores them as lowercase `TEXT`, so
    text order matches PostgreSQL's `uuid` order.
-   **Quantities:** whole thousandths of the unit (2.5 kg = `2500`).
    `BIGINT` in PostgreSQL, `INTEGER` in SQLite. At most 3 decimals.
-   **Prices:** whole smallest units plus a currency. USD in cents
    ($1.25 = `125`), riel in whole riel (5,000 riel = `5000`). Riel must
    be a multiple of 100.
-   **Times:** always stored as UTC instants (`timestamptz` in
    PostgreSQL, Unix milliseconds `INTEGER` in SQLite). Reports and
    Home split days using the business's `time_zone`.
-   **Deletes:** a deleted product or category keeps its row, with
    `deleted_at` set, on the server and on phones (the tombstone).
    Undelete clears `deleted_at`.
-   **Current stock:** never stored on the server and never synced. Each
    phone keeps a cached `stock_qty` on its products (see 3.3).
-   **Business scoping:** on the server, every business table's primary
    key is `(business_id, id)`, and `category_id` / `product_id` are
    composite foreign keys `(business_id, …)`. A record ID from one
    business can never touch another business's rows.

## 2. Server (PostgreSQL)

### 2.1 accounts

| Column            | Type        | Notes                                     |
|-------------------|-------------|-------------------------------------------|
| id                | uuid PK     |                                           |
| email             | text        | unique, stored lowercase; null for phone-only accounts |
| email_verified_at | timestamptz | null until the email code is confirmed    |
| password_hash     | text        | null for Google-only accounts             |
| google_sub        | text        | unique, null if not linked to Google      |
| phone             | text        | unique, E.164 (e.g. `+85512345678`); used for phone login; null if not set |
| phone_verified_at | timestamptz | null until a phone code is confirmed      |
| created_at        | timestamptz |                                           |
| updated_at        | timestamptz |                                           |
| deleted_at        | timestamptz | set by Delete account; locks the account  |
| tokens_valid_after | timestamptz | set on password reset and Google link; older access tokens are refused |

-   CHECK: `email` or `phone` is not null.
-   A phone-only account has no password and no email, so it has no
    Forgot password; it logs in with a new phone code.
-   Erase date = `deleted_at` + 30 days.
-   Logging back in to a deleted account does not restore it. The app
    shows **Restore account**, **Erase now** and **Log out** (keep
    waiting), with the erase date. Until the owner picks Restore, the
    login can only do these three things; nothing syncs.
-   **Erase now** is offered only on that screen, after deleting. A
    pop-up first asks "Are you sure?" and explains that the
    account and all its businesses are gone for good, with no 30-day
    restore.

### 2.2 refresh_tokens

One row per logged-in device.

| Column       | Type        | Notes                                         |
|--------------|-------------|-----------------------------------------------|
| id           | uuid PK     |                                               |
| account_id   | uuid FK     | cleared on erase (row kept, see below)        |
| device_id    | uuid        | the phone's install ID                        |
| token_hash   | bytea       | SHA-256 of the token, unique; never the token |
| created_at   | timestamptz |                                               |
| expires_at   | timestamptz |                                               |
| last_used_at | timestamptz |                                               |
| revoked_at   | timestamptz | set on log out, rotation, password reset or account delete |
| revoked_reason | text      | `logout`, `rotation`, `password_reset`, `reuse_detected`, `account_deleted` or `account_erased` |
| replaced_by  | uuid        | the new token's row after rotation            |
| auth_time    | timestamptz | the real login time; copied at each refresh   |
| next_token_enc | bytea     | the new token, encrypted (AES-256-GCM), for the 60-second grace; cleared when the new token is used |

-   Each refresh swaps the token for a new one and revokes the old row.
    For 60 seconds after that, the old token still returns the same new
    token, so a reply lost on bad internet doesn't force a new login.
-   A password reset revokes every row of the account, so all other
    phones must log in again with the new password.
-   `revoked_reason` tells a refused phone what to do:
    `account_deleted` locks its data read-only and keeps it (see 3.1);
    `account_erased` deletes all its data; the others show **Sign in to
    sync**.
-   Delete account revokes every row of the account, so every phone is
    refused at its next sync and locks its data.
-   A rotated token used outside the 60-second grace is treated as
    stolen: that device's whole token chain is revoked
    (`reuse_detected`).
-   On erase, the account's rows are kept with `account_id` cleared and
    `revoked_reason = account_erased`, so every phone learns to wipe.
    They are deleted after 90 days, when every token has expired.

### 2.2a devices

The name of each phone, shown on conflict cards and on Movement detail.

| Column     | Type        | Notes                                         |
|------------|-------------|-----------------------------------------------|
| account_id | uuid FK     | primary key with `device_id`                  |
| device_id  | uuid        | the phone's install ID                        |
| name       | text        | the phone's own name, such as "Galaxy A15"; at most 100 characters |
| updated_at | timestamptz |                                               |

-   Saved or updated at every login. Kept after log out, so old changes
    still show a name. Erased with the account.

### 2.3 auth_codes

Email verification, Forgot password, phone login and delete-confirmation codes.

| Column     | Type        | Notes                                   |
|------------|-------------|-----------------------------------------|
| id         | uuid PK     |                                         |
| account_id | uuid FK     |                                         |
| purpose    | text        | `verify_email`, `reset_password`, `phone_login` or `confirm_delete` |
| code_hash  | text        | HMAC of the 6-digit code with a server key |
| attempts   | int         | max 5, then the code is dead            |
| expires_at | timestamptz | 15 minutes after creation               |
| used_at    | timestamptz |                                         |
| created_at | timestamptz |                                         |

### 2.4 businesses

| Column     | Type        | Notes                                              |
|------------|-------------|----------------------------------------------------|
| id         | uuid PK     |                                                    |
| account_id | uuid FK     |                                                    |
| name       | text        | required                                           |
| kind       | text        | null, `cafe`, `small_shop`, `small_mart`, `small_storage` |
| time_zone  | text        | default `Asia/Phnom_Penh`                          |
| change_seq | bigint      | the business's change counter, starts at 0         |
| created_at | timestamptz |                                                    |
| updated_at | timestamptz |                                                    |
| deleted_at | timestamptz | set by Delete business; erased 30 days later       |
| push_locked_until | timestamptz | push lease; null or in the past = no push running |

-   **Push lease:** a push takes the lease with
    `UPDATE businesses SET push_locked_until = now() + interval '60 seconds'
    WHERE … AND (push_locked_until IS NULL OR push_locked_until < now())`
    and clears it when the push ends. If no row is updated, another push
    is running and the request answers `429 rate_limited`. A crashed
    push frees the lease after 60 seconds.
-   An account can have at most 3 businesses (checked by the server). A
    deleted business still counts until it is erased.
-   **Erase now:** instead of waiting 30 days, the owner can erase a
    deleted business at once from **More**, only after deleting it.
    A pop-up first asks "Are you sure?" and explains that the data is
    gone for good, with no 30-day restore. It frees the slot right away.
-   The server checks `businesses.deleted_at` and `accounts.deleted_at`
    on every sync request, because business access tokens are
    stateless.
-   Phones learn about deleted, restored and erased businesses from the
    account-level business list, which returns `deleted_at`. A business
    missing from the list has been erased, so the phone deletes its
    `business_<id>.db`.

### Erase

Erasing (after 30 days, or **Erase now**) runs in one transaction:
delete the business's `applied_ops`, then its business tables, then the
business (and, for an account, every business, its codes, then the
account; its refresh tokens are kept as described in 2.2). All other foreign keys use `ON DELETE CASCADE`.

The Delete business / Delete account screen gets its counts (products,
movements and categories per business) from the server, which includes every
phone's synced data. The phone adds its own count of unsynced changes.

### 2.5 Columns shared by synced tables

`categories`, `products`, `stock_movements` and `conflict_log` all have:

| Column      | Type    | Notes                                              |
|-------------|---------|----------------------------------------------------|
| business_id | uuid FK | taken from the login token, never from the request |
| change_seq  | bigint  | stamped from `businesses.change_seq` on every save |

-   Index on `(business_id, change_seq, id)` for the change feed.
-   Indexes on foreign keys: `businesses(account_id)`,
    `refresh_tokens(account_id)`, `auth_codes(account_id, purpose,
    created_at)`, `products(business_id, category_id)`,
    `stock_movements(business_id, product_id)`.

### 2.5a field_edited_at

`categories` and `products` keep, per field, who made the current value
and when:

```json
{ "name": { "at": "2026-12-17T04:00:00Z", "op_id": "…", "device_id": "…", "version": 4 },
  "price": { "at": "…", "op_id": "…", "device_id": "…", "version": 2 },
  "deleted_at": { "at": "…", "op_id": "…", "device_id": "…", "version": 5 } }
```

-   `at` is the effective edit time (`sync_feature.md` §7, "Server rules
    for each changed field").
-   `op_id` is used for the tie-break (higher op ID wins) and
    `device_id` for the conflict log.
-   `version` is the record's version after that change. With
    `device_id` it shows whether another phone changed the product since
    a delete's base version (`sync_feature.md` §7, "Delete versus
    edit").

### 2.5b Re-stamping

Whenever an incoming operation is not fully applied (a field loses, a
`delete_vs_edit`, or a `stale_delete`), the server gives the record a new
`change_seq`, so every phone, including the sender, downloads the
server's real state. Re-stamping does not raise `version`.

### 2.6 categories

| Column          | Type        | Notes                                    |
|-----------------|-------------|------------------------------------------|
| id              | uuid        | primary key is `(business_id, id)`       |
| name            | text        | required                                 |
| version         | int         | raised by the server on every change     |
| field_edited_at | jsonb       | see 2.5a                                 |
| created_at      | timestamptz |                                          |
| updated_at      | timestamptz |                                          |
| deleted_at      | timestamptz | tombstone                                |

-   Deleting a category sets `category_id` to null on its products, as
    normal update operations.
-   Category conflicts: a same-field conflict is settled by the newest
    edit (same rule as products) but is not written to the conflict log.
    A category deleted on one phone and renamed on another stays
    deleted.
-   A product create or update that points at a deleted category is
    accepted with `category_id` set to null, and the product is
    re-stamped.

### 2.7 products

| Column          | Type        | Notes                                                  |
|-----------------|-------------|--------------------------------------------------------|
| id              | uuid        | primary key is `(business_id, id)`                     |
| name            | text        | required                                               |
| unit            | text        | required; a preset key (`pcs`, `kg`, `g`, `L`, `ml`, `box`, `pack`, `bottle`, `can`, `bag`) or the custom text typed |
| category_id     | uuid FK     | null = no category                                     |
| barcode         | text        | optional; typed (scanning is version 1.1)              |
| currency        | text        | null, `USD` or `KHR`; required if a price is set       |
| cost_price      | bigint      | optional; cents or whole riel                          |
| sell_price      | bigint      | optional; cents or whole riel                          |
| low_stock_level | bigint      | optional; thousandths; null = no alert (the app saves null, never 0) |
| archived        | boolean     | default false                                          |
| version         | int         | raised by the server on every change                   |
| field_edited_at | jsonb       | see 2.5a; `currency`, `cost_price` and `sell_price` share one key, `price` |
| created_at      | timestamptz |                                                        |
| updated_at      | timestamptz |                                                        |
| deleted_at      | timestamptz | tombstone                                              |

-   CHECKs (also in Drift):
    -   `currency` is not null when `cost_price` or `sell_price` is set;
    -   if `currency = 'KHR'`, each price is a multiple of 100;
    -   prices are 0 or more; `low_stock_level` is 0 or more.
-   A preset unit is shown in Khmer or English; a custom unit is shown
    as typed.

### 2.8 stock_movements

Immutable: rows are only inserted, never updated or deleted.

| Column      | Type        | Notes                                                |
|-------------|-------------|------------------------------------------------------|
| id          | uuid        | primary key is `(business_id, id)`                   |
| product_id  | uuid FK     | accepted even if the product is deleted              |
| type        | text        | `in`, `out` or `adjust`                              |
| qty         | bigint      | thousandths; CHECK In/Out > 0, Adjust >= 0 (counted qty) |
| occurred_at | timestamptz | the movement date, editable by the owner (see below) |
| note        | text        | optional                                             |
| device_id   | uuid        | phone that recorded it                               |
| created_at  | timestamptz | when the phone saved it                              |
| received_at | timestamptz | when the server received it                          |

-   The app does not allow future dates. The server never rejects a
    movement for its date, because a phone with a wrong clock would lose
    it. It corrects the date instead:
    -   more than 5 minutes after the receive time: receive time + 5
        minutes;
    -   before 2020-01-01: the receive time.

    The phone gets the corrected date at its next download.
-   If the server rejects a movement as invalid data, the phone removes
    that local row, recalculates `stock_qty` and shows the error.

### 2.9 conflict_log

| Column             | Type        | Notes                                              |
|--------------------|-------------|----------------------------------------------------|
| id                 | uuid        | primary key is `(business_id, id)`                 |
| product_id         | uuid FK     |                                                    |
| conflict_type      | text        | `overwrite`, `delete_vs_edit` or `stale_delete`    |
| field              | text        | for `overwrite`; `price` for the price block       |
| kept_value         | jsonb       | for `overwrite`                                    |
| replaced_value     | jsonb       | for `overwrite`                                    |
| rejected_fields    | jsonb       | for `delete_vs_edit`: every rejected field value   |
| kept_device_id     | uuid        |                                                    |
| kept_edited_at     | timestamptz |                                                    |
| replaced_device_id | uuid        |                                                    |
| replaced_edited_at | timestamptz |                                                    |
| op_id              | uuid        | the operation that caused the entry                |
| status             | text        | `unseen` → `seen` → `restored` or `dismissed`; only moves forward |
| created_at         | timestamptz | start of the 90-day expiry (see below)             |

-   `stale_delete`: a delete was not applied because another phone changed the product
    since the deleting phone last saw it. The entry offers **Delete anyway** or
    **Keep**.
-   Expiry: `overwrite` entries are deleted 90 days after `created_at`.
    `delete_vs_edit` and `stale_delete` entries are deleted 90 days after
    `created_at` only once answered (`restored` or `dismissed`);
    unanswered ones stay until the owner picks.
-   A status change for an entry that has already expired is answered
    `no_change`.
-   `rejected_fields` format: `{field: {from, to}}` plus the effective
    edit time of the rejected operation.
-   **Restore with this edit** sends an `undelete` operation whose
    payload carries `conflict_id` and the fields to apply.

### 2.10 applied_ops

Every operation the server has handled, kept forever, so a resent
operation is never applied twice.

| Column      | Type        | Notes                                                   |
|-------------|-------------|---------------------------------------------------------|
| business_id | uuid        | primary key with `op_id`                                |
| op_id       | uuid        |                                                         |
| record_type | text        |                                                         |
| record_id   | uuid        |                                                         |
| op_hash     | bytea       | hash of the op; same `op_id` with another body is rejected |
| result      | text        | `applied`, `no_change`, `conflict_logged` or `rejected` |
| error       | text        | reason when rejected (invalid data)                     |
| received_at | timestamptz |                                                         |

-   A resent operation gets the stored result back.

### 2.11 rate_limits

Counters for every rate limit in `api.md` (auth, push, pull, delete
summaries). Kept in PostgreSQL so limits hold across several server
machines and restarts.

| Column     | Type        | Notes                                                   |
|------------|-------------|---------------------------------------------------------|
| key        | text PK     | limit name + subject, for example `login_fail:email:<email>` or `push:business:<id>` |
| hits       | int         | requests counted in the current window                  |
| reset_at   | timestamptz | end of the current window                               |

-   Counted atomically in one statement:
    `INSERT … ON CONFLICT (key) DO UPDATE SET hits = CASE WHEN rate_limits.reset_at < now() THEN 1 ELSE rate_limits.hits + 1 END, reset_at = …
    RETURNING hits, reset_at`.
-   `Retry-After` is `reset_at` minus now, in whole seconds.
-   Rows whose `reset_at` has passed are deleted by a cleanup job.
-   Not tied to an account, so erase does not touch it.

## 3. Phone (Drift / SQLite)

### 3.1 Files

-   `app.db`: one per install; account-level data.
-   `business_<id>.db`: one per business. Switching business opens
    another file.
-   **Log out** deletes every `business_<id>.db`, and in `app.db` it
    clears `account`, `businesses`, `devices` and `auth`. It keeps
    `device` and `settings` (language, theme, swipe tip), so the app does
    not ask for the language again; only `active_business_id` is cleared.
-   **Logging in with another account** while `account` still holds the
    old one clears the same data as a log out, before the new account is
    saved. If the old data has unsent changes, the app asks first
    (`RESTOCK_SCREEN_FLOW.md` §2g). The same `account_id` keeps
    everything.
-   When a business is deleted, each phone keeps its file and queue,
    locked read-only. Restore unlocks it and uploads the waiting
    changes; erase (Erase now or after 30 days) deletes the file.
-   When the account is deleted, each phone also keeps every business
    file and queue locked read-only. Restore account unlocks them and
    uploads the waiting changes; erase deletes them.
-   Login tokens are kept in the phone's secure storage, not in SQLite.
-   Every database file uses WAL mode and a busy timeout, so background
    sync and the open app can use the same file.

### 3.2 app.db

| Table      | Columns                                                       |
|------------|---------------------------------------------------------------|
| device     | device_id (made once per install)                             |
| account    | account_id, email, phone, erase_at (null unless the account is deleted; see below) |
| businesses | id, name, kind, time_zone, created_at, deleted_at             |
| devices    | device_id, name; copied from the server, so names show offline |
| settings   | language (`km`, `en`, or null = first launch not done), active_business_id, theme (`light` or `dark`), last_currency (`USD` or `KHR`), swipe_tip_visits, swipe_tip_done; all on this phone only |
| auth       | auth_state (`ok` or `sign_in_needed`); login is per account   |

-   When `active_business_id` is empty (a new login) or its business was
    deleted or erased, the app opens the oldest business that is not
    deleted: the lowest `created_at`, then the lowest `id`.
-   `erase_at` comes from the login result, or from the refusal with the
    reason `account_deleted` (`api.md` §3). While it is set, the app opens
    on "Your account is deleted", also after a restart and offline.
    Restore account clears it.

### 3.3 business_<id>.db

-   **categories:** same columns as the server, without `business_id`
    and `field_edited_at`, plus `change_seq`.
-   **products:** same columns as the server, without `business_id` and
    `field_edited_at`, plus:
    -   `stock_qty` (thousandths): cached, never synced. Recalculated
        for one product whenever one of its movements is saved or
        downloaded: the latest Adjust count plus the In and Out
        movements dated after it. It can always be rebuilt from the
        movements.
    -   Movements are ordered by `occurred_at`; at the same time, In
        and Out come before Adjust; then by `id`. Every phone uses this
        order, so a count includes anything else dated at the same
        time.
-   **stock_movements:** same columns as the server, without
    `business_id` and `received_at`.
-   **conflict_log:** same columns as the server, without
    `business_id`. Entries expire by the same rule as the server (2.9).
-   **search_text** (phone only, never synced): products have a hidden
    column holding their name and barcode, lower-cased and
    Unicode-normalised (NFC). History searches by product with the same
    column. Search finds rows whose `search_text`
    contains what was typed, normalised the same way. This works for
    Khmer, which has no spaces between words.
-   **No foreign keys between these tables on the phone.** A movement,
    conflict entry or product can be downloaded before the product or
    category it points at, because a later edit gives that record a
    higher change number.
-   A row shows the words "not synced" when the sync queue holds an unsent
    operation for it.
-   Indexes:
    -   `stock_movements(product_id, occurred_at, (type = 'adjust'), id)`
        for stock recalculation and product history;
    -   `stock_movements(occurred_at, (type = 'adjust'), id)` for
        History, Home and Reports;
    -   `products(deleted_at, archived)`, `products(category_id)`;
    -   `sync_queue(record_type, record_id)`,
        `sync_queue(status, next_attempt_at, seq)`;
    -   `conflict_log(status)`.
-   Reports, In/out by period (later version, not in v1): the Adjust column is the sum of each
    count's difference (counted minus what the app showed just before
    it), found by replaying the ordered movements when the report opens.
    It is not stored.
-   The stock before and after each movement ("12 → 36" in History and
    Movement detail) is worked out the same way, from the ordered
    movements. It is not stored.
-   "Adjust after In/Out" is ordered by `(type = 'adjust')`, not by
    `type`, because `adjust` sorts first alphabetically.

### 3.4 sync_queue

| Column          | Type    | Notes                                                    |
|-----------------|---------|----------------------------------------------------------|
| seq             | INTEGER PK | counts up by itself (`AUTOINCREMENT`); the upload order |
| op_id           | TEXT    | UUIDv7, unique                                           |
| business_id     | TEXT    |                                                          |
| record_type     | TEXT    | `category`, `product`, `stock_movement`, `conflict_log`  |
| record_id       | TEXT    |                                                          |
| op_type         | TEXT    | `create`, `update`, `delete`, `undelete`                 |
| status          | TEXT    | `pending`, `sending`, `synced`, `conflict_logged`, `failed` |
| base_version    | INTEGER | the record version the phone had; null for create, 0 when the server has not sent one yet |
| payload         | TEXT    | JSON: full record for create; `{field: {from, to}}` for update |
| edited_at       | INTEGER | device edit time                                         |
| device_id       | TEXT    |                                                          |
| created_at      | INTEGER | when it was queued; never used for the order             |
| attempts        | INTEGER | for retry delays                                         |
| next_attempt_at | INTEGER |                                                          |
| last_error      | TEXT    | shown when `failed`                                      |
| acked_at        | INTEGER | when the server acknowledged it                          |

-   Rows are uploaded in `seq` order, never by time: two rows can be
    saved in the same millisecond, and the phone's clock can move back. A
    product's create is queued before its "Starting stock" movement.
-   A row waiting for its retry time also holds back later rows for the
    same record, and rows that point at that record (a movement waits
    for its product's create). Other rows go on.
-   An unsent create is edited in place, or removed with its unsent
    movements when the product is deleted, only while its status is
    `pending`. If it is `sending`, a new update or delete operation is
    queued instead.
-   At app start, any `sending` row goes back to `pending`.
-   Acknowledged rows (`synced`, `conflict_logged`) stay for 7 days after
    `acked_at`, then are deleted.

### 3.5 sync_state

One row per business DB.

| Column             | Type    | Notes                                         |
|--------------------|---------|-----------------------------------------------|
| cursor_seq         | INTEGER | change feed cursor: change number             |
| cursor_type        | TEXT    | change feed cursor: record type               |
| cursor_id          | TEXT    | change feed cursor: record ID                 |
| initial_target_seq | INTEGER | server change number at start of initial sync |
| initial_total      | INTEGER | for the progress display                      |
| initial_done       | INTEGER | 0 or 1; set when `cursor_seq > initial_target_seq`, or a page answers `has_more: false` |
| last_sync_at       | INTEGER | shown in Settings                             |

-   `cursor_seq` equal to the target is not enough: one change number can
    cover several rows, and the rest may be on the next page.
-   `initial_total` is approximate (records can be re-stamped during
    initial sync).

## 4. Implementation Notes

-   Drizzle: use `bigint({ mode: 'number' })` for quantities, prices and
    `change_seq`, and a custom type for `bytea`.
