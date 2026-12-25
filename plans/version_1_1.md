# ReStock --- Version 1.1

What version 1.1 adds, and how to know it is finished. This is the
**only** list of done checks for version 1.1.

**Do not start yet.** Start only when both are true:

1.  Every box in `version_1.md` is ticked.
2.  The owner said to start version 1.1.

This is a draft: it may change after owners have used version 1.

## Which version is it?

Version 1.1 adds **two things only**:

1.  Barcode scanning.
2.  PDF export of the stock report, with Print and Share.

Everything else (products, units, Stock In and Out, Adjust, History,
sync, Khmer, the report in the app, typing a barcode) is version 1, in
`version_1.md`. Every function is in one file only.

## Goal

The owner finds and adds products faster by scanning the barcode, and can
print the stock report or send it to someone as a PDF.

## Open decisions

| Decision | Needed for | Who |
|----------|------------|-----|
| Which barcode scanner package | SCAN-1 to SCAN-6 | owner picks, Claude suggests |
| Which PDF package, and which print and share package | PDF-2 to PDF-5 | owner picks, after the Khmer test, PDF-1 |

Ask the owner before building the part that needs it. When one is chosen, add it with its version to `requirement.md` first.

## How to use this list

The rules are the same as in `version_1.md`, "How to use this list": run
the proof before ticking, never change a check to make it pass, and a
function is done only when the four general lines there are true too.

The screens are drawn in Figma and marked "Version 1.1". The scan buttons
are hidden layers on the version 1 screens (named "Scan Button" and
"Divider" in Search, and "Trailing Icon" in the Barcode field). Links:
`design/DESIGN_CHANGES.md`, sections 4g and 4h.

## Functions

### Barcode scanning

Screens: S1, S2, S3, and the scan buttons on 10, 11, 13, 14a, 15 and 16.
Rules: Flow §2k.

-   [ ] **SCAN-1 Scan buttons.** The hidden buttons are shown in every Search
    bar and in the Barcode field, and each opens the scanner. The two
    Barcode texts change to "Type or scan" and "Scan the code on the
    package, or type it in." *Look*
-   [ ] **SCAN-2 Scan from search.** Opens that product. From "choose
    product" it goes on to the amount. From History it shows that
    product's history. *Test*
-   [ ] **SCAN-3 Scan into the Barcode field.** Fills the field on Add product
    and Edit product. *Test*
-   [ ] **SCAN-4 No product found.** Offers Add product with the barcode
    filled in, or Scan again. *Test*
-   [ ] **SCAN-5 Camera refused.** Shows "Camera is off" with Open settings and
    Type it instead. The camera is asked for only when the owner taps a
    scan button. *Test*
-   [ ] **SCAN-6 Real use.** Scans real packages on a real phone, offline, and
    the light works. *Owner*

### PDF export

Screens: R1b, R2. Never build R3: it is Android's own menu. Rules: Flow
§2j.

-   [ ] **PDF-1 Khmer test, first.** A one-page PDF with real Khmer and
    English product names looks right. If it does not, stop and tell the
    owner before building the rest. *Owner*
-   [ ] **PDF-2 Create PDF.** The button is added to the stock report. It
    makes the PDF offline, for all categories or one, and is off when
    there are no products. *Test*
-   [ ] **PDF-3 PDF page.** Shows the shop name, date and time, then name,
    category, stock and unit, sorted by name, with page numbers. No
    prices and no totals. Its numbers match the report in the app.
    *Test*
-   [ ] **PDF-4 Preview.** Shows every page before printing or sharing.
    *Look*
-   [ ] **PDF-5 Print and Share.** Print opens Android's print screen; Share
    opens Android's share menu with "Stock report {yyyy-mm-dd}.pdf".
    *Look*

## Version 1.1 is finished when

All of these are true. If one is not, version 1.1 is **not** finished.

-   [ ] **END-1** Every box above is ticked.
-   [ ] **END-2** Every check in `version_1.md` still passes, so nothing old
    is broken. *Test*
-   [ ] **END-3** The entries marked Version 1.1 in
    `design/DESIGN_CHANGES.md` say Built. *Look*
-   [ ] **END-4** The Khmer for the new screens was checked. *Owner*

When every box is ticked, tell the owner that version 1.1 is finished,
list the known small bugs, and stop.

## Small points to settle when 1.1 starts

-   Flow §2: Back on R2 goes to "R1 Reports". It should be R1b, the
    report with the Create PDF button.
-   `design/KHMER_TEXT.txt` line 158 "Search or scan" is not used by any
    screen. Use it or remove it.

## Not in version 1.1

Everything else in `features.md` §7 and §8. Only the owner adds to this
version.
