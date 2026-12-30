# ReStock --- API

## 1. General Rules

-   The API is JSON over HTTPS. Every URL starts with `/v1`.
-   Every request sends the app version in the `X-App-Version` header
    (for example `1.4.0`). If it is below the server's minimum version,
    the server answers `426` with code `update_required`. The app shows
    **Update needed** (screen 02c) and keeps all local data and its sync
    queue.
-   Every request also sends the language chosen in the app, as
    `Accept-Language: km` or `Accept-Language: en`. The server writes
    every email it sends for that request in that language. If the header
    is missing or is another language, it uses Khmer.
-   Times are UTC, written as ISO 8601 with milliseconds
    (`2026-12-17T04:00:00.000Z`). Quantities are whole thousandths,
    prices whole cents or riel, IDs lowercase UUIDv7 (see
    `data_model.md` §1).
-   Record IDs (businesses, categories, products, movements, conflict
    entries) and operation IDs are made by the phone.
-   **Health check:** `GET /v1/health` answers `200 { "status": "ok" }`
    while the server process is running. It is used by Fly.io only. It
    needs no token and no `X-App-Version`, is not rate limited, and
    does not query the database, so a database outage does not make Fly
    restart healthy machines.

### Errors

Every failed request returns:

```json
{ "error": { "code": "business_limit", "message": "Account already has 3 businesses" } }
```

-   `code` is stable. The app shows its own Khmer or English text for
    each code (`RESTOCK_SCREEN_FLOW.md` §2b). `message` is English, for
    logs only.

| HTTP | Codes                                                                 |
|------|-----------------------------------------------------------------------|
| 400  | `invalid_input`, `invalid_phone`, `confirm_text_wrong`                |
| 401  | `reauth_required`, `token_missing`, `token_expired`, `token_invalid`, `token_revoked`, `login_failed`, `code_wrong`, `code_expired` |
| 403  | `email_not_verified`, `account_deleted`, `business_deleted`, `not_allowed` |
| 404  | `not_found`, `email_not_found`                                        |
| 409  | `business_limit`, `google_mismatch`                                   |
| 426  | `update_required`                                                     |
| 429  | `rate_limited` (with `Retry-After` in seconds)                        |
| 503  | `phone_login_unavailable`                                             |

## 2. Tokens

| Token          | Lifetime                         | Holds                         | Used for                        |
|----------------|----------------------------------|-------------------------------|---------------------------------|
| Refresh token  | 90 days, restarted on each refresh | random secret, one per device | `/v1/auth/refresh`, `/v1/auth/logout` |
| Account token  | 15 minutes                       | account ID                    | account and business endpoints  |
| Business pass  | 15 minutes                       | account ID + business ID      | sync endpoints only             |

-   Access tokens are JWTs sent as `Authorization: Bearer <token>`. Each
    has a `typ` claim (`account` or `business`) and a different `aud`
    for each type; the server refuses a token of the wrong type.
-   JWTs use one pinned algorithm (`none` and algorithm switching are
    refused) and carry `iss`, `aud`, `iat`, `exp` and a `kid`, so keys
    can be rotated.
-   Every access token carries the phone's `device_id` (`did`). Each
    request checks that the account still has an active refresh token
    for that device, so a token dies at once on log out, password reset
    or theft detection. A pushed op's `device_id` must equal `did`.
-   `accounts.tokens_valid_after` (new column) is set on password reset
    and on Google link. Access tokens issued before it are refused.
-   Every account-token request (including `POST /v1/business-passes`)
    checks `accounts.deleted_at` in the database. A business pass is
    also checked against the business still belonging to the account.
-   The refresh token is a random secret, stored on the server only as
    its SHA-256 hash (`refresh_tokens`, `data_model.md` §2.2).
-   The phone keeps all tokens in secure storage (iOS Keychain,
    this-device-only; Android Keystore-backed, excluded from backups)
    and wipes them on log out.

### Login result

Login, Google login, phone login and email verification all return:

```json
{
  "refresh_token": "…",
  "refresh_expires_at": "…",
  "account_token": "…",
  "account_token_expires_at": "…",
  "account": { "id": "…", "email": "…", "phone": null, "deleted_at": null, "erase_at": null }
}
```

`email` is null for a phone-only account, `phone` for an account with no
phone login. If `account.deleted_at` is set, the app shows **Restore account**,
**Erase now** and **Log out**. Until the account is restored, the
server refuses every other endpoint with `account_deleted`.

## 3. Auth Endpoints (no token)

| Method + path                    | Body                                     | Result |
|----------------------------------|------------------------------------------|--------|
| `POST /v1/auth/register`         | `email`, `password`, `device_id`         | `202`; a 6-digit code is emailed. No tokens yet. |
| `POST /v1/auth/verify-email`     | `email`, `code`, `device_id`, `device_name?` | Login result |
| `POST /v1/auth/resend-code`      | `email`, `purpose` (`verify_email` or `reset_password`) | `202` |
| `POST /v1/auth/login`            | `email`, `password`, `device_id`, `device_name?` | Login result, or `403 email_not_verified` (a fresh code is sent) |
| `POST /v1/auth/google`           | `id_token`, `device_id`, `device_name?`  | Login result |
| `POST /v1/auth/phone/send-code`  | `phone`, `device_id`                     | `202`; a 6-digit code is sent to the phone (v1: written to the server log, see below). `503 phone_login_unavailable` in prod |
| `POST /v1/auth/phone/verify`     | `phone`, `code`, `device_id`, `device_name?` | Login result |
| `POST /v1/auth/forgot-password`  | `email`                                  | `202`; a 6-digit code is emailed. `404 email_not_found` when no account uses the email |
| `POST /v1/auth/check-reset-code` | `email`, `code`                          | `204` when the code is right, else `401 code_wrong` or `code_expired` |
| `POST /v1/auth/reset-password`   | `email`, `code`, `new_password`, `device_id` | `204`; no tokens, the owner logs in with the new password |
| `POST /v1/auth/refresh`          | `refresh_token`, `device_id`             | New `refresh_token` + `account_token` |
| `POST /v1/auth/logout`           | `refresh_token`                          | `204`; revokes this device's token |

-   **Phone name:** `device_name` is the phone's own name, such as
    "Galaxy A15" (at most 100 characters). Each successful login saves it
    in `devices` (`data_model.md` §2.2a).
-   **Email verification:** no tokens are issued until the email is
    verified. Logging in with an unverified email sends a fresh code and
    the app shows the code screen.
-   **Register on a verified account:** answers `202` like any sign-up
    and sends no code. Instead the owner gets an email saying they
    already have an account and can log in or reset the password. So
    sign-up never shows whether an email uses ReStock.
-   **Register on an unverified account:** if an account with that email
    exists but was never verified, register replaces its password, kills
    its old codes and answers `202` as usual.
-   **Login answers:** an unknown email, a wrong password and an account
    with no password (Google only) all answer `401 login_failed`, with
    the same timing (a dummy password hash is run).
    `email_not_verified` is returned only after a correct password.
-   **Forgot password** answers `404 email_not_found` when no account uses
    the email, so a typing mistake is seen at once (owner's decision,
    2026-12-30). This does show whether an email uses ReStock, so each
    unknown email counts as a failed try for the IP (rate limits below).
    A Google-only account still answers `202`. Resend code always
    answers `202`.
-   **Codes:** 6 digits, valid 15 minutes, dead after 5 wrong tries
    (`auth_codes`).
    -   A new code kills older codes of the same purpose; verify accepts
        only the newest code.
    -   Tries are counted atomically
        (`UPDATE … SET attempts = attempts + 1 WHERE attempts < 5
        RETURNING`) before the code is compared.
    -   `code_hash` is an HMAC with a server key (a plain hash of 6
        digits can be reversed), compared in constant time.
    -   `code_expired` is answered only when the code typed is the right
        one. Any other code, a dead code and an unknown email all answer
        `code_wrong`.
    -   A correct reset code also marks the email verified.
    -   **Check reset code** lets the app show a wrong code on the code
        screen, before the owner types a new password. A wrong code
        counts as a try. A right code does not count and is not used up:
        `reset-password` checks the same code again and uses it. An
        unknown email answers `code_wrong`, like any wrong code.
-   **Phone login** (sign-up and login are the same step):
    -   `phone` is normalised to E.164 (Cambodia `+855` when no country
        code is typed). Invalid numbers answer `400 invalid_phone`.
    -   Send-code always answers `202`. If no account has that phone, an
        unverified phone-only account is created (no email, no
        password); unverified phone-only accounts with no successful
        verify are removed after 7 days.
    -   Verify uses the same code rules as email codes (6 digits, 15
        minutes, 5 tries, newest code only, HMAC). A correct code sets
        `phone_verified_at` and returns the login result.
    -   **v1 (testing only):** no SMS is sent and nothing is paid. With
        `SMS_SENDER=log` the server writes `phone code for +855…: 123456`
        to its log (dev and staging only); the tester reads it there.
        In prod `log` is refused: the phone endpoints answer
        `503 phone_login_unavailable` and the app hides phone login
        until a real SMS or Telegram sender is configured.
    -   Rate limits are the same as for emailed codes, per phone number.
-   **Google login:** the server checks the Google ID token (signature
    against Google's keys, issuer `accounts.google.com` or
    `https://accounts.google.com`, audience = ReStock's client IDs,
    expiry, `email_verified`).
    -   It looks the account up by `google_sub` first, then by email.
    -   No account: a new account is created, already verified.
    -   An account with that email exists: Google is linked to it. If
        that account's email was never verified, its password is
        removed. Linking sets `email_verified_at`, kills open codes and
        sets `tokens_valid_after`.
    -   If the account is already linked to a different Google account,
        the link is refused with `409 google_mismatch`.
-   **Rate limits** (no account lockout, so nobody can lock the real
    owner out):
    -   Emailed and phone codes: at most 1 per minute, 5 per hour and 10
        per day per email or phone number.
    -   Failed logins and wrong codes: growing waits per email (from any
        IP) and per IP. Logins per email: 5 in 5 minutes, 10 an hour, 30
        a day; a right password clears them. Per IP: 50 failures in 5
        minutes, 200 an hour.
    -   Each IP has an hourly cap on all auth endpoints, kept loose
        because many mobile users share one IP.
    -   Fastify trusts `X-Forwarded-For` only from the real proxy, so the
        IP can't be faked.
    -   Over a limit, the server answers `429 rate_limited` with
        `Retry-After`.
-   **Password reset:** revokes every refresh token of the account
    (`revoked_reason = password_reset`), on this device too. It gives no
    tokens: the app goes back to the login screen.
-   **Refresh:** swaps the refresh token for a new one and revokes the
    old one. `device_id` must match the token's row.
    -   **Grace:** for 60 seconds the old token returns the same new
        token, only if it was revoked by rotation and the new token has
        not been used yet. The new token is kept encrypted for those 60
        seconds only.
    -   **Reuse = theft:** a rotated token used outside the grace
        revokes that device's whole token chain
        (`revoked_reason = reuse_detected`) and is logged.
    -   A revoked token answers `401 token_revoked` with a `reason`:
        -   `account_deleted`: the answer also carries `erase_at`, the
            erase date, and the phone saves it in `app.db`
            (`data_model.md` §3.2). The phone locks every business file
            and its queue read-only and keeps them. It shows **Restore
            account**, **Erase now** and **Log out**. Restore unlocks
            them and uploads the waiting changes. This phone's login no
            longer works, so Restore account and Erase now first open
            the login screen.
        -   `account_erased`: the phone clears the same data as a log
            out (`data_model.md` §3.1).
        -   any other reason: the phone shows **Sign in to sync**.
    -   On erase, the account's `refresh_tokens` rows are kept with
        `account_id` cleared and `revoked_reason = account_erased`, so
        every phone learns to wipe. They are deleted after 90 days,
        when every token has expired anyway.

## 4. Account Endpoints (account token)

| Method + path                       | Body               | Result |
|-------------------------------------|--------------------|--------|
| `GET /v1/account`                   |                    | `id`, `email`, `phone`, `has_password`, `google_linked`, `deleted_at`, `erase_at` |
| `GET /v1/account/devices`           |                    | `[{ device_id, name }]` for every phone that has logged in |
| `GET /v1/account/delete-summary`    |                    | Each business with its product, movement and category counts |
| `POST /v1/account/confirm-code`     |                    | `202`; sends a 6-digit `confirm_delete` code by email, or to the phone if the account has no email |
| `POST /v1/account/delete`           | `confirm: "DELETE"`, `proof?` | `204`; locks the account and revokes every refresh token (`account_deleted`); phones lock their data read-only |
| `POST /v1/account/restore`          |                    | `204` |
| `POST /v1/account/erase`            | `confirm: "DELETE"`, `proof?` | `204`; erases at once (`data_model.md` §2.4 Erase) |

-   The app downloads the phone names with the business list and keeps
    them in `app.db`. A phone with no name is shown as "another phone".
-   **Prove it's you:** Delete account and every Erase now (account or
    business) need a login from the last 5 minutes. Otherwise the app
    asks again for the password, Google sign-in, or a 6-digit code
    sent to the owner (purpose `confirm_delete`), and the request
    carries that proof. Access tokens carry `auth_time` (the real
    login time; refresh does not change it). `proof` is one of
    `{ "password": … }`, `{ "google_id_token": … }` or
    `{ "code": … }`; without a recent login or a valid proof the
    server answers `401 reauth_required`.
-   After Delete account or any Erase now, the owner gets a
    confirmation email saying what was deleted or erased, if the account
    has an email.
-   While the account is deleted, only `GET /v1/account`, confirm-code, restore, erase,
    `POST /v1/auth/refresh` and `POST /v1/auth/logout` work. Refresh
    gives no business passes.

## 5. Business Endpoints (account token)

| Method + path                              | Body                                 | Result |
|--------------------------------------------|--------------------------------------|--------|
| `GET /v1/businesses`                       |                                      | Every business not yet erased: `id`, `name`, `kind`, `time_zone`, `created_at`, `deleted_at`, `erase_at` |
| `POST /v1/businesses`                      | `id`, `name`, `kind?`, `time_zone?`  | The business, or `409 business_limit` |
| `PATCH /v1/businesses/{id}`                | `name?`, `kind?`                     | The updated business |
| `GET /v1/businesses/{id}/delete-summary`   |                                      | Product, movement and category counts |
| `POST /v1/businesses/{id}/delete`          | `confirm: "DELETE"`                  | `204` |
| `POST /v1/businesses/{id}/restore`         |                                      | `204` |
| `POST /v1/businesses/{id}/erase`           | `confirm: "DELETE"`, `proof?`        | `204` |
| `POST /v1/business-passes`                 |                                      | `[{ business_id, token, expires_at }]` for every business not deleted |

-   `POST /v1/businesses` is safe to resend: the same `id` returns the
    existing business only if it belongs to the same account. Otherwise
    it answers `400 invalid_input` with no data.
-   **Update business** changes the name, the kind or both; a field left
    out stays as it is, and `kind: null` clears it. An empty body or an
    empty name answers `400 invalid_input`; a deleted business answers
    `403 business_deleted`. It needs internet and does not use the sync
    queue: the last save wins. Other phones get the change from
    `GET /v1/businesses`.
-   Creating a business locks the account row, so two requests at once
    can't pass the limit of 3.
-   A business missing from `GET /v1/businesses` has been erased; the
    phone deletes its `business_<id>.db`.
-   Every `{id}` is checked against the account in the token; another
    account's business answers `404`.

## 6. Sync Endpoints (business pass)

The server takes the business ID and account ID from the pass, never
from the request. Every sync query matches both (a business ID can be
re-used by another account after an erase). On every sync request it
checks that the account and the business are not deleted
(`403 account_deleted` / `business_deleted`); during push this check
runs inside each op's transaction with the business row locked, so a
delete or erase racing a batch can't let writes through.

Push, pull and the delete summaries are rate limited per account and
per business (counters in `rate_limits`, `data_model.md` §2.11). Only
one push runs at a time per business: a push that finds the business's
push lease taken (`push_locked_until`, `data_model.md` §2.4) answers
`429 rate_limited` with `Retry-After`, and the phone retries the same
batch later. The pull limit must leave room for the normal check: every
30 seconds, for up to 3 businesses, from several phones
(`sync_feature.md` §5).

### Push

`POST /v1/sync/push`

```json
{ "ops": [ /* 1 to 100 SyncOp, in queue order */ ] }
```

Response `200`:

```json
{ "results": [ { "op_id": "…", "result": "applied" },
               { "op_id": "…", "result": "rejected",
                 "error": { "code": "invalid_input", "message": "…" } } ] }
```

-   Ops are applied in the order sent, each in its own database
    transaction, so one bad op does not block the others.
-   `result` is `applied`, `no_change`, `conflict_logged` or `rejected`.
    The phone marks `applied`, `no_change` and `conflict_logged` as done
    and `rejected` as **failed** (not retried).
-   The whole request is checked only for its outline (`ops` is 1 to 100
    objects, each with a UUID `op_id`). Each op is then checked on its
    own; a bad op gets `rejected`, the rest go on. The request has a
    size limit and a nesting depth limit.
-   An op already in `applied_ops` for this business gets its stored
    result back and is not applied again. The `applied_ops` row is
    inserted (`ON CONFLICT DO NOTHING`) in the same transaction as the
    apply, so two retries at once can't both apply. A hash of the op is
    stored; the same `op_id` with a different body is `rejected`.
-   `create` on a record that already exists is never an upsert: it is
    `no_change` or `rejected`.
-   An op whose `business_id` differs from the pass is rejected.
-   A reference to a record of another business (`category_id`,
    `product_id`, `conflict_id`) fails the composite foreign key; it is
    answered `rejected invalid_input`, never a `500`.
-   `base_version` must be null on create, set on every other op, and
    never above the server's `version`. It is 0 when the phone has no
    version from the server yet, and always 0 for `conflict_log`, which
    has no version.
-   An op is never rejected because `edited_at` or `occurred_at` is too
    early or too late: a phone with a wrong clock would lose its data.
    More than 5 minutes after the receive time becomes receive time + 5
    minutes; before 2020-01-01 becomes the receive time. Only text that
    is not a valid date-time is rejected.
-   **Undelete** is accepted only if `record_id` is the conflict's
    product and the conflict is an unanswered `delete_vs_edit`. The
    conflict is marked `restored` in the same transaction. The fields
    are checked like an update.
-   A product create or update whose `category_id` points at a deleted
    category is accepted with the category cleared (no category). The
    product is re-stamped so every phone, including the sender, shows
    it without a category.
-   A conflict status change only moves forward.
-   If the whole request fails (network, `5xx`, `429`), the phone
    retries the same batch later with growing delays.

### Pull

`GET /v1/sync/pull?after_seq=…&after_type=…&after_id=…&limit=500`

```json
{
  "changes": [ { "type": "product", "change_seq": 42, "record": { … } } ],
  "next": { "seq": 42, "type": "product", "id": "…" },
  "has_more": true,
  "server_seq": 97,
  "total": 1800
}
```

-   Changes are ordered by change number, record type (`COLLATE "C"`),
    record ID, and start after the cursor. `limit` is a whole number from
    1 to 500; `after_type` must be one of the four types.
-   `type` is `category`, `product`, `stock_movement` or
    `conflict_log`. `record` is the full row as the phone stores it,
    built from a fixed list of columns, so server-only columns
    (`business_id`, `field_edited_at`) never leave the server.
-   `server_seq` is the business's current change number. At the start
    of initial sync the phone saves it as `initial_target_seq`. When
    initial sync is done: `data_model.md` §3.5.
-   `total` (approximate number of records) is returned only on the
    first page (no cursor), for the progress display.
-   The phone saves the page and `next` in one local transaction.

## 7. Sync Operation Format

The format lives in one file, `shared/schema/sync_op.schema.json`. Dart
and TypeScript types are generated from it with quicktype; neither side
writes them by hand.

| Field          | Type             | Notes |
|----------------|------------------|-------|
| `op_id`        | uuid             | UUIDv7 |
| `business_id`  | uuid             | must match the pass |
| `record_type`  | enum             | `category`, `product`, `stock_movement`, `conflict_log` |
| `record_id`    | uuid             | |
| `op_type`      | enum             | `create`, `update`, `delete`, `undelete` |
| `base_version` | integer or null  | null for create |
| `edited_at`    | date-time        | device edit time |
| `device_id`    | uuid             | |
| `payload`      | object or null   | see below |

Allowed combinations:

| record_type      | create | update | delete | undelete |
|------------------|--------|--------|--------|----------|
| `category`       | yes    | yes    | yes    | no       |
| `product`        | yes    | yes    | yes    | yes      |
| `stock_movement` | yes    | no     | no     | no       |
| `conflict_log`   | no     | `status` only | no | no   |

Payloads:

-   **create:** the full record (product: `name`, `unit`,
    `category_id`, `barcode`, `currency`, `cost_price`, `sell_price`,
    `low_stock_level`, `archived`; category: `name`; movement:
    `product_id`, `type`, `qty`, `occurred_at`, `note`).
-   **update:** `{ field: { "from": …, "to": … } }` with only the
    changed fields. A product's price block is one field, `price`, whose
    `from` and `to` are `{ currency, cost_price, sell_price }`.
-   **delete:** null.
-   **undelete:** `{ "conflict_id": "…", "fields": { field: value } }`.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "sync_op.schema.json",
  "title": "SyncOp",
  "type": "object",
  "required": ["op_id", "business_id", "record_type", "record_id",
               "op_type", "base_version", "edited_at", "device_id", "payload"],
  "additionalProperties": false,
  "properties": {
    "op_id":        { "$ref": "#/$defs/Uuid" },
    "business_id":  { "$ref": "#/$defs/Uuid" },
    "record_type":  { "enum": ["category", "product", "stock_movement", "conflict_log"] },
    "record_id":    { "$ref": "#/$defs/Uuid" },
    "op_type":      { "enum": ["create", "update", "delete", "undelete"] },
    "base_version": { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 },
    "edited_at":    { "type": "string", "format": "date-time" },
    "device_id":    { "$ref": "#/$defs/Uuid" },
    "payload": {
      "anyOf": [
        { "type": "null" },
        { "$ref": "#/$defs/CategoryFields" },
        { "$ref": "#/$defs/ProductFields" },
        { "$ref": "#/$defs/MovementFields" },
        { "$ref": "#/$defs/FieldChanges" },
        { "$ref": "#/$defs/Undelete" }
      ]
    }
  },
  "$defs": {
    "Uuid": {
      "type": "string",
      "pattern": "^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$"
    },
    "PriceBlock": {
      "type": "object", "additionalProperties": false,
      "properties": {
        "currency":   { "enum": ["USD", "KHR", null] },
        "cost_price": { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 },
        "sell_price": { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 }
      }
    },
    "CategoryFields": {
      "type": "object", "required": ["name"], "additionalProperties": false,
      "properties": { "name": { "type": "string", "minLength": 1, "maxLength": 100 } }
    },
    "ProductFields": {
      "type": "object", "required": ["name", "unit"], "additionalProperties": false,
      "properties": {
        "name":            { "type": "string", "minLength": 1, "maxLength": 200 },
        "unit":            { "type": "string", "minLength": 1, "maxLength": 30 },
        "category_id":     { "anyOf": [{ "$ref": "#/$defs/Uuid" }, { "type": "null" }] },
        "barcode":         { "type": ["string", "null"], "maxLength": 100 },
        "currency":        { "enum": ["USD", "KHR", null] },
        "cost_price":      { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 },
        "sell_price":      { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 },
        "low_stock_level": { "type": ["integer", "null"], "minimum": 0, "maximum": 9007199254740991 },
        "archived":        { "type": "boolean" }
      }
    },
    "MovementFields": {
      "type": "object",
      "required": ["product_id", "type", "qty", "occurred_at"],
      "additionalProperties": false,
      "properties": {
        "product_id":  { "$ref": "#/$defs/Uuid" },
        "type":        { "enum": ["in", "out", "adjust"] },
        "qty":         { "type": "integer", "minimum": 0, "maximum": 9007199254740991 },
        "occurred_at": { "type": "string", "format": "date-time" },
        "note":        { "type": ["string", "null"], "maxLength": 500 }
      }
    },
    "Change": {
      "type": "object", "required": ["from", "to"], "additionalProperties": false,
      "properties": { "from": {}, "to": {} }
    },
    "FieldChanges": {
      "type": "object", "minProperties": 1,
      "propertyNames": { "enum": ["name", "unit", "category_id", "barcode", "price",
                                  "low_stock_level", "archived", "status"] },
      "additionalProperties": { "$ref": "#/$defs/Change" }
    },
    "Undelete": {
      "type": "object", "required": ["conflict_id", "fields"], "additionalProperties": false,
      "properties": {
        "conflict_id": { "$ref": "#/$defs/Uuid" },
        "fields":      { "type": "object" }
      }
    }
  }
}
```

-   Every ID in the schema also uses the pattern
    `^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$`
    (lowercase UUIDv7), so an uppercase ID can't make a duplicate.
-   Every integer has `"maximum": 9007199254740991` (2^53 - 1, the
    largest whole number JavaScript keeps exactly). Strings may not
    contain `\u0000` (PostgreSQL refuses it).
-   The schema checks shape only. The server also checks, per
    `(record_type, op_type)`, with Ajv: the allowed combinations table,
    which fields each record type may change, the value rules for both
    `from` and `to`, and the `data_model.md` CHECKs (price needs a
    currency, riel in steps of 100, In/Out quantity above 0).
-   In the generated Dart and TypeScript code, `payload` stays a loose
    JSON object (quicktype handles `anyOf` and `propertyNames` poorly).
    The server's Ajv check is the real guard.

## 8. Security

This section lists where each protection lives.

| Threat                         | Protection |
|--------------------------------|------------|
| Stolen refresh token           | Rotation, reuse = theft (whole chain revoked), device ID must match, hashed on server, secure storage on phone |
| Stolen access token            | 15-minute life, tied to an active device login, `tokens_valid_after`, `deleted_at` checked per request |
| Forged or confused JWT         | Pinned algorithm, `iss`/`aud`/`typ`/`exp`/`kid` checked |
| Another business's data        | Business and account ID from the pass, composite keys, owner check on every `{id}`, fixed column list in pull |
| Replayed or altered op         | `applied_ops` with op hash, same transaction as the apply, no upsert on create, undelete tied to an unanswered conflict |
| Code brute force               | 5 tries counted atomically, newest code only, HMAC, rate limits incl. 10 codes a day |
| Email probing                  | Same login error and timing, `202` on register and resend code. Forgot password does say when an email is unknown; unknown emails are limited per IP |
| Email squatting                | Re-register replaces an unverified password; reset and Google link mark the email verified |
| Google account mix-up          | Look up by `google_sub` first, refuse a second Google account |
| Deleted account or business    | Database checks per request, inside each op's transaction |
| Abuse and overload             | Rate limits on auth and sync, one push at a time, size, depth and integer limits |
