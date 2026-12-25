# ReStock --- Design file

Every padding, margin, radius, border, colour and text style used in the
Figma wireframe. Measured from Figma on 2026-12-24, updated 2026-12-25.

-   **How to use it:** put these values in one theme file in the app and
    use them by name. Do not type raw numbers or colours in screens.
-   **Exact size of every part of every screen:** `DESIGN_SCREENS.md`.
    Open it only for the screen you are building.
-   **If a value here differs from Figma,** Figma wins. Update this file.
-   **Greyscale for now.** Colours, logo and font will change when
    the UI designer is done. Sizes, spacing and layout should stay.
-   All sizes are in dp, text in sp. Screen size in Figma: 360 x 800.

## 1. Colours (temporary greys)

| Name | Value | Used for |
|------|-------|----------|
| `background` | #F7F7F7 | Every screen |
| `surface` | #FFFFFF | Cards, inputs, sheets, pop-ups, bottom menu |
| `surfaceMuted` | #EBEBEB | IN / OUT / ADJ tags, offline note, icon circles, type switch |
| `surfaceStrong` | #E6E6E6 | Switches, alert banner, swipe tip, skeleton blocks |
| `primary` | #333333 | Primary button, + button, active menu icon |
| `primaryStrong` | #262626 | Selected chip, dialog button, toast, badges, Delete swipe button |
| `onPrimary` | #FFFFFF | Text and icons on dark |
| `textPrimary` | #1A1A1A | Titles, numbers |
| `textStrong` | #262626 | Row names, chip labels (#1F1F1F in some rows: use this one) |
| `textLabel` | #404040 | Field labels |
| `textSecondary` | #666666 | Hints, meta lines, placeholders. Never lighter than this |
| `border` | #D1D1D1 | Inputs, cards |
| `borderChip` | #BFBFBF | Chips and small outlined buttons |
| `borderStrong` | #262626 | Outlined buttons, status tags, error and focus borders |
| `divider` | #E6E6E6 | Lines between rows (#E0E0E0 in History rows: use this one) |
| `iconInactive` | #666666 | Inactive menu icons |
| `scrim` | #000000 at 45% | Behind sheets and pop-ups |
| `scannerBackground` | #292929 | Scanner screens (version 1.1) |

Do not rely on colour alone: keep the words ("Out of stock", "Running
low") and the + and − signs.

## 2. Text styles

Font: Inter (temporary). Khmer: Noto Sans Khmer (temporary). Line height
130% unless the font's own height is used.

| Name | Size | Weight | Used for |
|------|------|--------|----------|
| `numberXL` | 44 | Bold | Quantity on the Stock in / out sheet |
| `numberL` | 36 | Bold | Stock on Product Detail |
| `appName` | 30 | Bold | "ReStock" on Splash |
| `display` | 26 | Bold | Login titles, product name |
| `title` | 22 | Bold | Screen titles, sheet and pop-up titles |
| `language` | 20 | Semi Bold | ខ្មែរ and English on 02b |
| `titleS` | 18 | Bold | Sync status |
| `button` | 16 | Semi Bold | Buttons |
| `bodyStrong` | 15 | Semi Bold | Row names, section titles |
| `bodyBold` | 15 | Bold | Quantities on the right of rows |
| `body` | 15 | Regular | Inputs, messages, settings rows |
| `link` | 14 | Semi Bold | Text links, See all, Undo |
| `placeholder` | 14 | Regular | Search placeholder, tagline |
| `label` | 13 | Semi Bold | Field labels, group titles, switch options (Bold when selected) |
| `captionStrong` | 12 | Semi Bold | Chips, status tags, field errors |
| `captionBold` | 12 | Bold | IN / OUT / ADJ, badges, active menu label |
| `caption` | 12 | Regular | Hints, meta lines |
| `menu` | 12 | Medium | Inactive menu label |

Smallest text in the app: 12. The 9 and 14 sizes on R2 (version 1.1) are the PDF page
drawn small, not app text.

## 3. Spacing

Scale: **2, 4, 8, 12, 16, 20, 24, 32, 48.**

Figma has no "margin". The space between two parts is the **gap** of the
box that holds them.

| Where | Value |
|-------|-------|
| Side margin, login screens | 24 |
| Side margin, all other screens | 16 |
| Top of the content under the top bar | 8 |
| Gap between blocks on a screen | 16 (More: 20) |
| Gap between label and input | 8 |
| Gap between title and subtitle on login | 8 |
| Gap between cards in a list | 8 |
| Gap between chips | 8 |
| Gap between icon and text | 8 (rows: 12) |
| Gap between name and meta line in a row | 2 |
| Space under scrolling content, with bottom menu | 126 (110 menu + 16) |
| Space under scrolling content, with fixed button | footer height + 16 |

### Padding (top / right / bottom / left)

| Part | Padding |
|------|---------|
| Primary button, input | 16 / 16 / 16 / 16 |
| Outlined button (48 tall) | 0 / 16 / 0 / 16 |
| Product card, movement card | 12 / 12 / 12 / 12 |
| Settings row (56 tall) | 0 / 12 / 0 / 16 |
| Option row (56 tall) | 0 / 4 / 0 / 4 |
| History row | 12 / 0 / 12 / 0 |
| Choose-product row | 12 / 4 / 12 / 4 |
| Chip | 0 / 16 / 0 / 16 (with arrow: 0 / 12 / 0 / 16) |
| Status tag | 2 / 8 / 2 / 8 (the big one on Product Detail: 8 / 12 / 8 / 12) |
| Search bar | 0 / 2 / 0 / 16 |
| Bottom sheet | 12 / 16 / 32 / 16 (the two tall stock sheets: 8 / 16 / 24 / 16) |
| Pop-up | 24 / 24 / 24 / 24 |
| Empty card | 32 / 24 / 32 / 24 |
| Offline note, alert banner | 12 / 16 / 12 / 16 |
| Footer with fixed button | 12 / 16 / 28 / 16 |
| Bottom menu | 12 / 8 / 26 / 8 |
| Top bar, login | 4 / 16 / 4 / 16 |
| Top bar, other screens | 8 / 16 / 8 / 8 |

Padding is inside the border: a card with a border of 1 and padding of
12 has its content 13 from the edge.

## 4. Radius

| Name | Value | Used for |
|------|-------|----------|
| `radiusPill` | 999 | Chips, switches, status tags, round icon areas, radio |
| `radiusSheet` | 24 (top corners only) | Bottom sheets |
| `radiusDialog` | 20 | Pop-ups, logo |
| `radiusCardL` | 16 | Empty card, stock card on Product Detail, scan area |
| `radiusCard` | 12 | Cards, buttons, search bar, toast, banner, type switch |
| `radiusInput` | 10 | Inputs, code boxes, movement cards |
| `radiusTag` | 8 | IN / OUT / ADJ tags |
| circle | half the size | + button (52), − and + on the stock sheet (56) |

The selected half of the 48 tall switch (In / Out / Adjust, History /
Reports) uses 9: the outer 12 with 4 of padding.

## 5. Borders

| Width | Colour | Used for |
|-------|--------|----------|
| 1 | `border` | Cards, normal inputs, search bar |
| 1 | `borderChip` | Chips that are not selected, small outlined buttons |
| 1 | `borderStrong` | Status tags such as "Running low" |
| 1, bottom only | `divider` | Between rows. The last row in a card has none |
| 1, top only | `border` | Bottom menu and fixed footer |
| 1.5 | `borderStrong` | Outlined buttons, alert banner, language cards, stock card |
| 2 | `borderStrong` | Inputs with an error, active code box, radio |
| 3 | `onPrimary` | Scan area |

## 6. Shadows and see-through

| What | Value |
|------|-------|
| Pop-up | y 8, blur 24, black 20% |
| + button | y 4, blur 10, black 18% |
| Cards, sheets, menu | no shadow |
| Disabled button | 35% opacity, and not tappable |

## 7. Sizes

| Part | Size |
|------|------|
| Smallest tap area | 48 x 48, 8 apart |
| Primary button | full width x 53 |
| Outlined button, link row, icon button | 48 tall (Archive and Delete on Edit Product: 56) |
| Input | 53 tall |
| Search bar | 52 tall |
| Chip | 40 tall (tap area 48) |
| Code box | 45 x 56, 8 apart, six boxes |
| Settings row, option row | 56 tall |
| Product card | at least 74 tall |
| Movement card / choose-product row | at least 66 / 69 tall |
| History row | 62 tall |
| Type switch, History / Reports switch | 48 tall, options 40 |
| Language, theme and currency switch | 36 tall, options 32 (tap area 48) |
| − and + on the stock sheet | 56 x 56 |
| Bottom menu | 110 tall in Figma, including 26 for Android's own bar |
| + button in the menu | 52 round, raised 20 above the other items |
| Pop-up | 312 wide |
| Toast | 328 x 52, 16 above the bottom menu |
| Swipe actions | 3 x 64 wide |
| Icons | 24 in bars, 20 in rows and buttons, 16 in small buttons |
| Sync badge | 20 round |
| Sheet handle | 36 x 4 |

Android's real status bar replaces the drawn one. Respect the phone's
safe areas instead of using the fixed 50 and 26.

## 8. Style rules (UX and UI)

-   One dark primary button per screen or sheet. The second choice is
    outlined, the third is plain text.
-   Main actions sit at the bottom, near the thumb. On forms they stay
    fixed while the form scrolls.
-   Cards are white on grey with a thin border, no shadow.
-   Rows: name on the left with a small grey line under it, the number on
    the right in bold.
-   Selected = dark fill with white text. Not selected = white with a thin
    border.
-   Status is always in words, in a pill tag. "Out of stock" and "Count
    needed" are dark; "Running low" and "Archived" are outlined.
-   Sheets for choosing and quick entry. Pop-ups only to confirm. Full
    screens for forms.
-   Deleting or losing data always asks first. Archive does not ask, but
    offers Undo.
-   An empty list shows an icon, one title, one sentence and one button.
-   Errors sit under the field and say what to do next.
-   Text that does not fit wraps to a second line. Khmer is taller than
    English: never give a text box a fixed height.

## 9. Motion

| What | Timing |
|------|--------|
| Splash logo in | wait 0.3 s, 0.8 s, ease out with a small bounce |
| Splash to next screen | wait 1.0 s, fade 0.4 s |
| Swipe tip | wait 0.6 s, out 0.6 s, hold 0.4 s, back 0.7 s, curve (0.4, 0, 0.2, 1) |
| Toast | stays 4 s |

Turn motion off when the phone has animations turned off.

## 10. Components

Exact values from Figma. **›** means the part is inside the one above
it. Border = width and colour; padding is top / right /
bottom / left.

### 1. Logo

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Logo | 72 x 72 | 20 | #404040 |  | 0 |  |  |
| › Logo Text | 32 x 13 |  |  |  |  |  | 11 Bold, #FFFFFF |

### 2. Primary Button

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Primary Button | 342 x 53 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Label | 52 x 21 |  |  |  |  |  | 16 Semi Bold, #FFFFFF |

### 3. Form Field

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Form Field | 358 x 78 |  |  |  | 0 | 8 |  |
| › Label | 358 x 17 |  |  |  |  |  | 13 Semi Bold, #404040 |
| › Input | 358 x 53 | 10 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 |  |  |
| › › Value | 324 x 19 |  |  |  |  |  | 15 Regular, #666666 |

### 4. Language Switch

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Language Switch | 94 x 36 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › Option KH | 44 x 32 | 999 |  |  | 0 |  |  |
| › › Label | 17 x 15 |  |  |  |  |  | 12 Medium, #666666 |
| › Option EN | 44 x 32 | 999 | #FFFFFF |  | 0 |  |  |
| › › Label | 17 x 15 |  |  |  |  |  | 12 Bold, #1F1F1F |

### 5. Theme Switch

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Theme Switch | 86 x 36 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › Option Light | 40 x 32 | 999 | #FFFFFF |  | 0 |  |  |
| › › icon/sun | 16 x 16 |  |  |  |  |  |  |
| › Option Dark | 40 x 32 | 999 |  |  | 0 |  |  |
| › › icon/moon | 16 x 16 |  |  |  |  |  |  |

### 6. Offline Note

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Offline Note | 312 x 56 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |
| › icon/info | 16 x 16 |  | line #666666 |  |  |  |  |
| › Text | 252 x 32 |  |  |  |  |  | 12 Regular, #666666 |

### 7. Movement Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Movement Row | 358 x 66 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › Text | 290 x 36 |  |  |  | 0 | 2 |  |
| › › Name | 290 x 18 |  |  |  |  |  | 15 Semi Bold, #262626 |
| › › Meta | 290 x 16 |  |  |  |  |  | 12 Regular, #666666 |
| › Qty | 30 x 18 |  |  |  |  |  | 15 Bold, #262626 |

### 8. Nav Item

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Nav Item | 32 x 51 |  |  |  | 4/0/4/0 | 4 |  |
| › Icon | 24 x 24 |  | line #666666 |  |  |  |  |
| › Label | 32 x 15 |  |  |  |  |  | 12 Medium, #666666 |

### 9. Code Sent To

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Code Sent To | 384 x 216 | 8 | #FFFFFF | 1 #9959E5 | 20/20/20/20 | 24 |  |
| › Channel=Phone | 342 x 75 |  |  |  | 0 | 8 |  |
| › › Sent To | 342 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › › Edit | 138 x 48 |  |  |  | 0 |  |  |
| › › › Edit Link | 138 x 18 |  |  |  |  |  | 14 Semi Bold, #333333 |
| › Channel=Email | 342 x 75 |  |  |  | 0 | 8 |  |
| › › Sent To | 342 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › › Edit | 122 x 48 |  |  |  | 0 |  |  |
| › › › Edit Link | 122 x 18 |  |  |  |  |  | 14 Semi Bold, #333333 |

### 10. Field Error

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Field Error | 312 x 16 |  |  |  | 0 | 8 |  |
| › icon/triangle-alert | 16 x 16 |  |  |  |  |  |  |
| › Message | 288 x 16 |  |  |  |  |  | 12 Semi Bold, #1A1A1A |

### 11. Alert Banner

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Alert Banner | 312 x 82 | 12 | #E6E6E6 | 1.5 #262626 | 12/16/12/16 | 12 |  |
| › Icon | 20 x 20 |  |  |  |  |  |  |
| › Text | 245 x 55 |  |  |  | 0 | 2 |  |
| › › Title | 245 x 17 |  |  |  |  |  | 13 Semi Bold, #1A1A1A |
| › › Message | 245 x 16 |  |  |  |  |  | 12 Regular, #4D4D4D |
| › › Action | 38 x 18 |  |  |  |  |  | 14 Bold, #1A1A1A |

### 12. Currency Switch

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Currency Switch | 94 x 36 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › Option KHR | 44 x 32 | 999 |  |  | 0 |  |  |
| › › Label | 25 x 15 |  |  |  |  |  | 12 Medium, #666666 |
| › Option USD | 44 x 32 | 999 | #FFFFFF |  | 0 |  |  |
| › › Label | 26 x 15 |  |  |  |  |  | 12 Bold, #1F1F1F |

### 13. History Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| History Row | 328 x 62 |  |  | bottom 1 #E0E0E0 | 12/0/12/0 | 12 |  |
| › Type | 44 x 28 | 8 | #EBEBEB |  | 0 |  |  |
| › › Type Text | 13 x 16 |  |  |  |  |  | 12 Bold, #262626 |
| › Text | 230 x 37 |  |  |  | 0 | 2 |  |
| › › Title | 230 x 19 |  |  |  |  |  | 15 Semi Bold, #262626 |
| › › Meta | 230 x 16 |  |  |  |  |  | 12 Regular, #666666 |
| › Qty | 30 x 19 |  |  |  |  |  | 15 Bold, #1A1A1A |

### 14. Product Pick Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Product Pick Row | 328 x 69 |  |  | bottom 1 #E6E6E6 | 12/4/12/4 | 12 |  |
| › Name | 270 x 19 |  |  |  |  |  | 15 Semi Bold, #262626 |
| › Stock | 38 x 16 |  |  |  |  |  | 12 Semi Bold, #666666 |

### 15. Product List Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Product List Row | 328 x 74 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › Text | 249 x 37 |  |  |  | 0 | 2 |  |
| › › Name | 249 x 19 |  |  |  |  |  | 15 Semi Bold, #1F1F1F |
| › › Meta | 249 x 16 |  |  |  |  |  | 12 Regular, #666666 |
| › Stock | 41 x 19 |  |  |  | 0 |  |  |
| › › Qty | 41 x 19 |  |  |  |  |  | 15 Bold, #1A1A1A |

### 16. Settings Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Settings Row | 328 x 56 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › Label | 225 x 19 |  |  |  |  |  | 15 Regular, #1F1F1F |
| › Value | 39 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › Chevron | 20 x 20 |  |  |  |  |  |  |

### 17. Dialog

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Dialog | 312 x 180 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |
| › Title | 264 x 29 |  |  |  |  |  | 22 Bold, #1A1A1A |
| › Message | 264 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › Actions | 264 x 60 |  |  |  | 12/0/0/0 | 8 |  |
| › › Cancel Button | 86 x 48 | 12 |  |  | 0/16/0/16 |  |  |
| › › › Label | 54 x 21 |  |  |  |  |  | 16 Semi Bold, #1A1A1A |
| › › Confirm Button | 95 x 48 | 12 | #262626 |  | 0/16/0/16 |  |  |
| › › › Label | 63 x 21 |  |  |  |  |  | 16 Semi Bold, #FFFFFF |

### 18. Dialog / Stacked

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Dialog / Stacked | 312 x 292 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |
| › Title | 264 x 29 |  |  |  |  |  | 22 Bold, #1A1A1A |
| › Message | 264 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › Actions | 264 x 172 |  |  |  | 12/0/0/0 | 8 |  |
| › › Primary Button | 264 x 48 | 12 | #262626 |  | 0/16/0/16 |  |  |
| › › › Label | 61 x 21 |  |  |  |  |  | 16 Semi Bold, #FFFFFF |
| › › Secondary Button | 264 x 48 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| › › › Label | 84 x 21 |  |  |  |  |  | 16 Semi Bold, #1A1A1A |
| › › Tertiary Button | 264 x 48 | 12 |  |  | 0/16/0/16 |  |  |
| › › › Label | 61 x 21 |  |  |  |  |  | 16 Semi Bold, #1A1A1A |

### 19. Empty State Card

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Empty State Card | 328 x 283 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |
| › Illustration | 80 x 80 | 999 | #EBEBEB |  | 0 |  |  |
| › › Icon Box | 36 x 36 |  |  |  |  |  |  |
| › Title | 278 x 29 |  |  |  |  |  | 22 Bold, #1A1A1A |
| › Message | 278 x 19 |  |  |  |  |  | 15 Regular, #666666 |
| › Action | 278 x 53 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › › Label | 52 x 21 |  |  |  |  |  | 16 Semi Bold, #FFFFFF |

### 20. Option Row

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Option Row | 328 x 56 |  |  |  | 0/4/0/4 | 12 |  |
| › Label | 266 x 19 |  |  |  |  |  | 15 Regular, #1F1F1F |
| › Count | 8 x 16 |  |  |  |  |  | 12 Regular, #666666 |
| › Radio | 22 x 22 | 999 |  | 2 #404040 | 0 |  |  |
| › › Dot | 12 x 12 |  | #262626 |  |  |  |  |

### 21. Sync Icon

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Sync Icon | 328 x 72 | 8 | #FFFFFF |  | 12/12/12/12 | 16 |  |
| › State=Synced | 48 x 48 |  |  |  |  |  |  |
| › › Icon | 24 x 24 |  |  |  |  |  |  |
| › State=Syncing | 48 x 48 |  |  |  |  |  |  |
| › › Icon | 24 x 24 |  |  |  |  |  |  |
| › State=Pending | 48 x 48 |  |  |  |  |  |  |
| › › Icon | 24 x 24 |  |  |  |  |  |  |
| › › Badge | 20 x 20 | 10 | #262626 |  | 0/5/0/5 |  |  |
| › › › Count | 8 x 16 |  |  |  |  |  | 12 Bold, #FFFFFF |
| › State=Failed | 48 x 48 |  |  |  |  |  |  |
| › › Icon | 24 x 24 |  |  |  |  |  |  |
| › › Badge | 20 x 20 | 10 | #262626 |  | 0/5/0/5 |  |  |
| › › › Count | 4 x 16 |  |  |  |  |  | 12 Bold, #FFFFFF |
| › State=Signed out | 48 x 48 |  |  |  |  |  |  |
| › › Icon | 24 x 24 |  |  |  |  |  |  |

### 22. Primary Button / Loading

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Primary Button / Loading | 342 x 53 | 12 | #333333 |  | 0 | 8 |  |
| › Spinner | 20 x 20 |  |  |  |  |  |  |
| › Label | 77 x 21 |  |  |  |  |  | 16 Semi Bold, #FFFFFF |

### 23. Toast

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Toast | 328 x 52 | 12 | #262626 |  | 0/16/0/16 | push apart |  |
| › Message | 164 x 19 |  |  |  |  |  | 15 Regular, #FFFFFF |
| › Action | 37 x 18 |  |  |  |  |  | 14 Semi Bold, #FFFFFF |

The purple border and white fill around **Code Sent To**, and the white box around **Sync Icon**, are Figma frames that hold the versions. Do not build them.

### Bottom menu

| Part | Size | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|
| Bottom menu | 360 x 110 |  | #FFFFFF | top 1 #D1D1D1 | 12/8/26/8 | 0 |  |
| › Item (5, equal width) | 69 x 51 |  | icon #666666 |  | 4/0/4/0 | 4 | 12 Medium, #666666 |
| › Active item | 69 x 51 |  | icon #333333 |  | 4/0/4/0 | 4 | 12 Bold, #1A1A1A |
| › + button | 52 x 52 | 26 | #333333 |  | 0 | 4 | "Add" 12 Semi Bold, #333333 |

## Icons

Every icon is from **Lucide** (https://lucide.dev/icons), in Figma and in
the app. The only exception is Google's own logo on the sign-in button. If
Lucide has no icon that fits, ask the owner. In Figma each icon layer is
named `icon/` + the Lucide name. Line width is Lucide's default (2 on a
24 icon, scaled with the size).

| Where | Lucide icon |
|-------|-------------|
| Menu: Home, Products, History, More | `house`, `package`, `history`, `ellipsis` |
| + button in the menu; − and + | `plus`; `minus`, `plus` |
| Back; close or clear; opens a page; dropdown | `chevron-left`; `x`; `chevron-right`; `chevron-down` |
| Search | `search` |
| Version 1.1: scan barcode; scanner light; print; share | `scan-barcode`; `flashlight`; `printer`; `share-2` |
| Sort; date | `arrow-down-up`; `calendar` |
| Stock In; Stock Out; Adjust | `download`; `upload`; `sliders-horizontal` |
| Edit; archive; unarchive; delete | `pencil`; `archive`; `archive-restore`; `trash-2` |
| Sync Icon: synced, syncing, pending, failed, signed out | `cloud-check`, `refresh-cw`, `cloud-upload`, `cloud-alert`, `cloud-off` |
| Field error; no internet banner; offline note | `triangle-alert`; `wifi-off`; `info` |
| Empty states: products, search, history | `package`, `search`, `clock` |
| Theme: light, dark | `sun`, `moon` |
| Show password; log out; button waiting | `eye`; `log-out`; `loader-circle` |
| Swipe tip | `arrow-left` |

### Google logo

-   File: `design/assets/google_logo_3x.png` (54 x 54), from Google's own
    [sign-in library](https://github.com/google/GoogleSignIn-iOS). Copy it
    into the app's assets when building login.
-   Shown at 20 x 20. Never recolour, stretch or redraw it, and never
    show it in grey. It stays on a white button.
-   Allowed words: "Continue with Google", "Sign up with Google", "Sign in
    with Google", also translated.
-   Google's rules: https://developers.google.com/identity/branding-guidelines.
    They also ask for a set border colour, font and dark version. Check the
    button against them when the final colours are chosen.

## 11. Small differences in Figma

A few older parts use values outside the lists above. In the app, use the nearest named value:

-   Text #1A1A1A, #1F1F1F, #262626 and #333333 look the same: use the names in section 1.
-   Some 1.5 borders are lighter (#595959 on the stock card, #8C8C8C on the Restock card and the low stock box): use `borderStrong`.
-   The "All" chip has a #999999 border when not selected: use `borderChip`.
-   The Restock card is #E0E0E0: use `surfaceStrong`.
-   Gaps of 6 (warning card) become 8, and 14 (Home, loading) becomes 16.
-   Movement cards have a radius of 10 and product cards 12: keep both until the designer decides.
