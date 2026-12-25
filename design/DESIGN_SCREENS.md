# ReStock --- Size of every screen part

Measured from Figma on 2026-12-24, checked again on 2026-12-25. Read `DESIGN.md` first; open this file only for
the screen you are building. If a value differs from Figma, Figma wins.

-   **›** means the part is inside the one above it.
-   **x, y** is the position inside the parent, in dp. Use the padding and gap to build the
    layout, not fixed positions.
-   **(C)** is a shared component: see `DESIGN.md` section 10.
-   Heights change with the text. Hidden layers, the status bar, the bottom menu and the
    screen behind a sheet are left out.
-   Lists are cut after three rows of the same kind.
-   Screens marked **Version 1.1** are not built in version 1.


## 1 · Launch & Login

### [01 Splash — start](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=10-58)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Logo | 36 x 36 | 162, 332 | 10 | #404040 |  | 0 |  |  |
| › Logo Text | 18 x 7 | 9, 15 |  |  |  |  |  | 6 Bold #FFFFFF |
| App Name | 122 x 36 | 119, 442 |  |  |  |  |  | 30 Bold #1F1F1F |
| Tagline | 192 x 17 | 84, 482 |  |  |  |  |  | 14 Regular #666666 |
| Loading | 37 x 7 | 164, 720 |  |  |  | 0 | 8 |  |
| › Dot 1 | 7 x 7 | 0, 0 |  | #4D4D4D |  |  |  |  |
| › Dot 2 | 7 x 7 | 15, 0 |  | #BFBFBF |  |  |  |  |
| › Dot 3 | 7 x 7 | 30, 0 |  | #BFBFBF |  |  |  |  |

### [02 Splash — logo in](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=10-67)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Logo | 72 x 72 | 144, 315 | 20 | #404040 |  | 0 |  |  |
| › Logo Text | 32 x 13 | 20, 30 |  |  |  |  |  | 11 Bold #FFFFFF |
| App Name | 122 x 36 | 119, 413 |  |  |  |  |  | 30 Bold #1F1F1F |
| Tagline | 192 x 17 | 84, 453 |  |  |  |  |  | 14 Regular #666666 |
| Loading | 37 x 7 | 164, 720 |  |  |  | 0 | 8 |  |
| › Dot 1 | 7 x 7 | 0, 0 |  | #4D4D4D |  |  |  |  |
| › Dot 2 | 7 x 7 | 15, 0 |  | #BFBFBF |  |  |  |  |
| › Dot 3 | 7 x 7 | 30, 0 |  | #BFBFBF |  |  |  |  |

### [02b Choose language (first launch)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=115-2196)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| Body | 360 x 672 | 0, 94 |  |  |  | 24/24/16/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 72 | 24, 112 |  |  |  | 0 | 8 |  |
| › › Title (Khmer) | 159 x 35 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Title | 312 x 29 | 0, 43 |  |  |  |  |  | 22 Bold #1A1A1A |
| › Language Khmer | 312 x 80 | 24, 200 | 12 | #FFFFFF | 1.5 #1A1A1A | 0/20/0/20 | 12 |  |
| › › Text | 237 x 44 | 22, 18 |  |  |  | 0 | 2 |  |
| › › icon/chevron-right | 20 x 20 | 271, 30 |  |  |  |  |  |  |
| › Language English | 312 x 80 | 24, 296 | 12 | #FFFFFF | 1.5 #1A1A1A | 0/20/0/20 | 12 |  |
| › › Text | 237 x 24 | 22, 28 |  |  |  | 0 |  |  |
| › › icon/chevron-right | 20 x 20 | 271, 30 |  |  |  |  |  |  |
| › Hint (Khmer) | 312 x 18 | 24, 392 |  |  |  |  |  | 13 Regular #666666 |
| › Hint | 312 x 15 | 24, 426 |  |  |  |  |  | 12 Regular #666666 |

### [02c Update needed](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=181-3545)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| Body | 360 x 672 | 0, 94 |  |  |  | 24/24/16/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 99 | 24, 112 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 57 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |

### [03 Login — Phone](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=12-58)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 616 | 0, 94 |  |  |  | 24/24/16/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 112 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 19 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |
| › Phone Field | 312 x 79 | 24, 189 |  |  |  | 0 | 8 |  |
| › › Label | 92 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Inputs | 312 x 54 | 0, 25 |  |  |  | 0 | 8 |  |
| › Primary Button (C) | 312 x 53 | 24, 284 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Alt Login | 312 x 48 | 24, 353 |  |  |  | 0 |  |  |
| › › Link | 120 x 18 | 96, 15 |  |  |  |  |  | 14 Semi Bold #595959 |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [04 Enter Code (phone or email)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=16-129)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 117 | 24, 8 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Code Sent To (C) | 312 x 75 | 0, 42 |  |  |  | 0 | 8 |  |
| › Code Boxes | 312 x 56 | 24, 141 |  |  |  | 0 | 8 |  |
| › › Digit 1 | 45 x 56 | 0, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 2 | 45 x 56 | 53, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 3 | 47 x 56 | 106, 0 | 10 | #FFFFFF | 2 #333333 | 0 |  |  |
| › › Digit 4 | 45 x 56 | 161, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 5 | 45 x 56 | 214, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 6 | 45 x 56 | 267, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › Autofill Hint | 312 x 16 | 24, 213 |  |  |  |  |  | 12 Regular #666666 |
| › Primary Button (C) | 312 x 53 | 24, 245 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Resend | 312 x 48 | 24, 314 |  |  |  | 0 | 4 |  |
| › › Text | 84 x 18 | 61, 15 |  |  |  |  |  | 14 Regular #666666 |
| › › Timer | 102 x 18 | 149, 15 |  |  |  |  |  | 14 Semi Bold #666666 |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [05 Login — Email + Google](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=13-58)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 668 | 0, 94 |  |  |  | 24/24/12/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 112 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 19 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |
| › Email Field | 312 x 79 | 24, 189 |  |  |  | 0 | 8 |  |
| › › Label | 34 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 54 | 0, 25 | 10 | #FFFFFF | 1.5 #595959 | 16/16/16/16 |  |  |
| › Password Field | 312 x 135 | 24, 284 |  |  |  | 0 | 8 |  |
| › › Label | 62 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 54 | 0, 25 | 10 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 | 8 |  |
| › › Forgot | 312 x 48 | 0, 87 |  |  |  | 0 |  |  |
| › Primary Button (C) | 312 x 53 | 24, 435 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Divider | 312 x 16 | 24, 504 |  |  |  | 0 | 12 |  |
| › › Line | 138 x 1 | 0, 8 |  | #CCCCCC |  |  |  |  |
| › › Text | 13 x 16 | 150, 0 |  |  |  |  |  | 13 Medium #666666 |
| › › Line | 138 x 1 | 175, 8 |  | #CCCCCC |  |  |  |  |
| › Google Button | 312 x 56 | 24, 536 | 12 | #FFFFFF | 1.5 #999999 | 16/16/16/16 | 12 |  |
| › › Google logo | 20 x 20 | 56, 18 |  | image |  |  |  |  |
| › › Label | 168 x 21 | 88, 18 |  |  |  |  |  | 16 Semi Bold #262626 |
| › Use Phone | 312 x 48 | 24, 608 |  |  |  | 0 |  |  |
| › › Link | 182 x 18 | 65, 15 |  |  |  |  |  | 14 Semi Bold #595959 |
| Sign Up | 360 x 48 | 0, 762 |  |  |  | 0/0/12/0 | 4 |  |
| › Text | 114 x 17 | 68, 10 |  |  |  |  |  | 14 Regular #666666 |
| › Link | 106 x 17 | 186, 10 |  |  |  |  |  | 14 Bold #262626 |
| Offline Note (C) | 312 x 56 | 24, 810 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [06 Register](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=16-75)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 515 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 61 | 24, 8 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 19 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |
| › Email Field | 312 x 78 | 24, 85 |  |  |  | 0 | 8 |  |
| › › Label | 312 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 53 | 0, 25 | 10 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 |  |  |
| › Password Field | 312 x 103 | 24, 179 |  |  |  | 0 | 8 |  |
| › › Label | 312 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 54 | 0, 25 | 10 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 | 8 |  |
| › › Hint | 312 x 16 | 0, 87 |  |  |  |  |  | 12 Regular #666666 |
| › Primary Button (C) | 312 x 53 | 24, 298 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Divider | 312 x 16 | 24, 367 |  |  |  | 0 | 12 |  |
| › › Line | 138 x 1 | 0, 8 |  | #CCCCCC |  |  |  |  |
| › › Text | 12 x 16 | 150, 0 |  |  |  |  |  | 12 Regular #666666 |
| › › Line | 138 x 1 | 174, 8 |  | #CCCCCC |  |  |  |  |
| › Google Button | 312 x 56 | 24, 399 | 12 | #FFFFFF | 1.5 #999999 | 16/16/16/16 | 12 |  |
| › › Google logo | 20 x 20 | 63, 18 |  | image |  |  |  |  |
| › › Label | 155 x 21 | 95, 18 |  |  |  |  |  | 16 Semi Bold #262626 |
| › Terms | 312 x 32 | 24, 471 |  |  |  |  |  | mixed  |
| Log In Link | 360 x 48 | 0, 620 |  |  |  | 0/0/12/0 | 4 |  |
| › Text | 171 x 18 | 72, 9 |  |  |  |  |  | 14 Regular #666666 |
| › Link | 42 x 18 | 247, 9 |  |  |  |  |  | 14 Bold #262626 |
| Offline Note (C) | 312 x 56 | 24, 668 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [07 Forgot Password](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=25-120)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 80 | 24, 8 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 38 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |
| › Email Field | 312 x 79 | 24, 104 |  |  |  | 0 | 8 |  |
| › › Label | 312 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 54 | 0, 25 | 10 | #FFFFFF | 1.5 #595959 | 16/16/16/16 |  |  |
| › Primary Button (C) | 312 x 53 | 24, 199 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Link | 312 x 48 | 24, 268 |  |  |  | 0 |  |  |
| › › Link | 91 x 18 | 111, 15 |  |  |  |  |  | 14 Semi Bold #404040 |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [08 Enter Code — email state (same ](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=25-157)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 136 | 24, 8 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Code Sent To (C) | 312 x 94 | 0, 42 |  |  |  | 0 | 8 |  |
| › Code Boxes | 312 x 56 | 24, 160 |  |  |  | 0 | 8 |  |
| › › Digit 1 | 45 x 56 | 0, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 2 | 45 x 56 | 53, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 3 | 47 x 56 | 106, 0 | 10 | #FFFFFF | 2 #333333 | 0 |  |  |
| › › Digit 4 | 45 x 56 | 161, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 5 | 45 x 56 | 214, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › › Digit 6 | 45 x 56 | 267, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 0 |  |  |
| › Autofill Hint | 312 x 16 | 24, 232 |  |  |  |  |  | 12 Regular #666666 |
| › Primary Button (C) | 312 x 53 | 24, 264 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Resend | 312 x 48 | 24, 333 |  |  |  | 0 | 4 |  |
| › › Text | 84 x 18 | 61, 15 |  |  |  |  |  | 14 Regular #666666 |
| › › Timer | 102 x 18 | 149, 15 |  |  |  |  |  | 14 Semi Bold #666666 |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [09 New Password](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=25-208)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| › › Theme Switch (C) | 86 x 36 | 0, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| › › Language Switch (C) | 94 x 36 | 94, 0 | 999 | #E6E6E6 |  | 2/2/2/2 | 2 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 80 | 24, 8 |  |  |  | 0 | 8 |  |
| › › Title | 312 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Subtitle | 312 x 38 | 0, 42 |  |  |  |  |  | 15 Regular #666666 |
| › New password Field | 312 x 104 | 24, 104 |  |  |  | 0 | 8 |  |
| › › Label | 312 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Input | 312 x 55 | 0, 25 | 10 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › Hint | 312 x 16 | 0, 88 |  |  |  |  |  | 12 Regular #666666 |
| › Primary Button (C) | 312 x 53 | 24, 224 | 12 | #333333 |  | 16/16/16/16 |  |  |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

## 1b · Login error states

### [E1 Login Email — wrong email or pa](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=27-186)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| Body | 360 x 710 | 0, 94 |  |  |  | 24/24/12/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 112 |  |  |  | 0 | 8 |  |
| › Email Field | 312 x 79 | 24, 189 |  |  |  | 0 | 8 |  |
| › Password Field | 312 x 177 | 24, 284 |  |  |  | 0 | 8 |  |
| › Primary Button (C) | 312 x 53 | 24, 477 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Divider | 312 x 16 | 24, 546 |  |  |  | 0 | 12 |  |
| › Google Button | 312 x 56 | 24, 578 | 12 | #FFFFFF | 1.5 #999999 | 16/16/16/16 | 12 |  |
| › Use Phone | 312 x 48 | 24, 650 |  |  |  | 0 |  |  |
| Sign Up | 360 x 48 | 0, 804 |  |  |  | 0/0/12/0 | 4 |  |
| › Text | 114 x 17 | 68, 10 |  |  |  |  |  | 14 Regular #666666 |
| › Link | 106 x 17 | 186, 10 |  |  |  |  |  | 14 Bold #262626 |
| Offline Note (C) | 312 x 56 | 24, 852 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [E2 Enter Code — wrong code](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=27-247)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 117 | 24, 8 |  |  |  | 0 | 8 |  |
| › Code Boxes | 312 x 56 | 24, 141 |  |  |  | 0 | 8 |  |
| › Autofill Hint | 312 x 32 | 24, 213 |  |  |  |  |  | 12 Semi Bold #1A1A1A |
| › Primary Button (C) | 312 x 53 | 24, 261 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Resend | 312 x 48 | 24, 330 |  |  |  | 0 | 4 |  |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [E3 Enter Code — code expired](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=27-299)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 117 | 24, 8 |  |  |  | 0 | 8 |  |
| › Code Boxes | 312 x 56 | 24, 141 |  |  |  | 0 | 8 |  |
| › Autofill Hint | 312 x 16 | 24, 213 |  |  |  |  |  | 12 Semi Bold #1A1A1A |
| › Primary Button (C) | 312 x 53 | 24, 245 | 12 | #333333 |  | 16/16/16/16 |  |  |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [E5 Register — password too short](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=27-411)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| Body | 360 x 517 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 61 | 24, 8 |  |  |  | 0 | 8 |  |
| › Email Field | 312 x 78 | 24, 85 |  |  |  | 0 | 8 |  |
| › Password Field | 312 x 105 | 24, 179 |  |  |  | 0 | 8 |  |
| › Primary Button (C) | 312 x 53 | 24, 300 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Divider | 312 x 16 | 24, 369 |  |  |  | 0 | 12 |  |
| › Google Button | 312 x 56 | 24, 401 | 12 | #FFFFFF | 1.5 #999999 | 16/16/16/16 | 12 |  |
| › Terms | 312 x 32 | 24, 473 |  |  |  |  |  | mixed  |
| Log In Link | 360 x 48 | 0, 622 |  |  |  | 0/0/12/0 | 4 |  |
| › Text | 171 x 18 | 72, 9 |  |  |  |  |  | 14 Regular #666666 |
| › Link | 42 x 18 | 247, 9 |  |  |  |  |  | 14 Bold #262626 |
| Offline Note (C) | 312 x 56 | 24, 670 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [E6 Login — no internet on first lo](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=27-475)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| Body | 360 x 672 | 0, 94 |  |  |  | 24/24/16/24 | 16 |  |
| › Alert Banner (C) | 312 x 114 | 24, 24 | 12 | #E6E6E6 | 1.5 #262626 | 12/16/12/16 | 12 |  |
| › Logo (C) | 72 x 72 | 24, 154 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 242 |  |  |  | 0 | 8 |  |
| › Phone Field | 312 x 79 | 24, 319 |  |  |  | 0 | 8 |  |
| › Primary Button (C) | 312 x 53 | 24, 414 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Alt Login | 312 x 48 | 24, 483 |  |  |  | 0 |  |  |

### [E7 Enter Code — too many wrong cod](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2221)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 56 | 0, 49 |  |  |  | 4/16/4/16 | push apart |  |
| › Back | 48 x 48 | 16, 4 |  |  |  | 0 |  |  |
| › Top Controls | 188 x 36 | 156, 10 |  |  |  | 0 | 8 |  |
| Body | 360 x 605 | 0, 105 |  |  |  | 8/24/12/24 | 16 |  |
| › Heading | 312 x 117 | 24, 8 |  |  |  | 0 | 8 |  |
| › Code Boxes | 312 x 56 | 24, 141 |  |  |  | 0 | 8 |  |
| › Autofill Hint | 312 x 16 | 24, 213 |  |  |  |  |  | 12 Semi Bold #1A1A1A |
| › Primary Button (C) | 312 x 53 | 24, 245 | 12 | #333333 |  | 16/16/16/16 |  |  |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [E8 Login — too many tries](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2252)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| Body | 360 x 710 | 0, 94 |  |  |  | 24/24/12/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 112 |  |  |  | 0 | 8 |  |
| › Email Field | 312 x 79 | 24, 189 |  |  |  | 0 | 8 |  |
| › Password Field | 312 x 177 | 24, 284 |  |  |  | 0 | 8 |  |
| › Primary Button (C) | 312 x 53 | 24, 477 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Divider | 312 x 16 | 24, 546 |  |  |  | 0 | 12 |  |
| › Google Button | 312 x 56 | 24, 578 | 12 | #FFFFFF | 1.5 #999999 | 16/16/16/16 | 12 |  |
| › Use Phone | 312 x 48 | 24, 650 |  |  |  | 0 |  |  |
| Sign Up | 360 x 48 | 0, 804 |  |  |  | 0/0/12/0 | 4 |  |
| › Text | 114 x 17 | 68, 10 |  |  |  |  |  | 14 Regular #666666 |
| › Link | 106 x 17 | 186, 10 |  |  |  |  |  | 14 Bold #262626 |
| Offline Note (C) | 312 x 56 | 24, 852 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

## 2 · Main App

### [10 Home](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=1-11)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 830 | 0, 50 |  |  |  | 8/16/126/16 | 14 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 12 |  |
| › › Greeting | 118 x 47 | 0, 1 |  |  |  | 0 | 2 |  |
| › › Sync Status | 138 x 33 | 130, 8 | 999 | #FFFFFF | 1 #D1D1D1 | 8/12/8/12 | 8 |  |
| › › Profile Button | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 70 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Summary | 328 x 73 | 16, 136 |  |  |  | 0 | 12 |  |
| › › Products Card | 158 x 73 | 0, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/16/12/16 | 2 |  |
| › › Last 7 Days Card | 158 x 73 | 170, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/16/12/16 | 2 |  |
| › Low Stock Card (whole card taps) | 328 x 83 | 16, 223 | 12 | #E0E0E0 | 1.5 #8C8C8C | 16/16/16/16 | 12 |  |
| › › Text | 261 x 48 | 18, 18 |  |  |  | 0 | 8 |  |
| › › icon/chevron-right | 20 x 20 | 291, 32 |  |  |  |  |  |  |
| › Quick Actions | 328 x 61 | 16, 320 |  |  |  | 0 | 12 |  |
| › › Stock In Button | 158 x 61 | 0, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › › Stock Out Button | 158 x 61 | 170, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › Adjust Link | 328 x 48 | 16, 395 |  |  |  | 0 | 8 |  |
| › › icon/sliders-horizontal | 20 x 20 | 0, 14 |  |  |  |  |  |  |
| › › Label | 128 x 18 | 28, 15 |  |  |  |  |  | 14 Semi Bold #262626 |
| › › Hint | 86 x 16 | 164, 16 |  |  |  |  |  | 12 Regular #666666 |
| › Recent Header | 328 x 19 | 16, 457 |  |  |  | 0 | push apart |  |
| › › Title | 151 x 19 | 0, 0 |  |  |  |  |  | 16 Bold #1F1F1F |
| › › See All Link | 64 x 48 | 264, -14 |  |  |  | 0 |  |  |
| › Movement List | 328 x 214 | 16, 490 |  |  |  | 0 | 8 |  |
| › › Movement Row (C) | 328 x 66 | 0, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Movement Row (C) | 328 x 66 | 0, 74 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Movement Row (C) | 328 x 66 | 0, 148 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [10b Home — empty (new owner)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=35-313)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 642 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 12 |  |
| › › Greeting | 268 x 47 | 0, 1 |  |  |  | 0 | 2 |  |
| › › Profile Button | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Empty State | 328 x 330 | 16, 72 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 16 |  |
| › › Illustration (placeholder) | 96 x 96 | 116, 33 | 999 | #EBEBEB |  | 0 |  |  |
| › › Title | 238 x 29 | 45, 145 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Body | 278 x 38 | 25, 190 |  |  |  |  |  | 15 Regular #666666 |
| › › Primary Button (C) | 278 x 53 | 25, 244 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Next Steps | 328 x 98 | 16, 418 |  |  |  | 0 | 8 |  |
| › › Heading | 68 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Step | 147 x 19 | 0, 25 |  |  |  |  |  | 15 Regular #666666 |
| › › Step | 228 x 19 | 0, 52 |  |  |  |  |  | 15 Regular #666666 |
| › › Step | 260 x 19 | 0, 79 |  |  |  |  |  | 15 Regular #666666 |

### [10c Home — offline (changes waitin](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=53-466)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 942 | 0, 50 |  |  |  | 8/16/126/16 | 14 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 12 |  |
| › › Greeting | 113 x 47 | 0, 1 |  |  |  | 0 | 2 |  |
| › › Sync Status | 143 x 33 | 125, 8 | 999 | #FFFFFF | 1 #D1D1D1 | 8/12/8/12 | 8 |  |
| › › Profile Button | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Alert Banner (C) | 328 x 98 | 16, 70 | 12 | #E6E6E6 | 1.5 #262626 | 12/16/12/16 | 12 |  |
| › Search | 328 x 52 | 16, 182 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Summary | 328 x 73 | 16, 248 |  |  |  | 0 | 12 |  |
| › › Products Card | 158 x 73 | 0, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/16/12/16 | 2 |  |
| › › Last 7 Days Card | 158 x 73 | 170, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/16/12/16 | 2 |  |
| › Low Stock Card (whole card taps) | 328 x 83 | 16, 335 | 12 | #E0E0E0 | 1.5 #8C8C8C | 16/16/16/16 | 12 |  |
| › › Text | 261 x 48 | 18, 18 |  |  |  | 0 | 8 |  |
| › › icon/chevron-right | 20 x 20 | 291, 32 |  |  |  |  |  |  |
| › Quick Actions | 328 x 61 | 16, 432 |  |  |  | 0 | 12 |  |
| › › Stock In Button | 158 x 61 | 0, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › › Stock Out Button | 158 x 61 | 170, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › Adjust Link | 328 x 48 | 16, 507 |  |  |  | 0 | 8 |  |
| › › icon/sliders-horizontal | 20 x 20 | 0, 14 |  |  |  |  |  |  |
| › › Label | 128 x 18 | 28, 15 |  |  |  |  |  | 14 Semi Bold #262626 |
| › › Hint | 86 x 16 | 164, 16 |  |  |  |  |  | 12 Regular #666666 |
| › Recent Header | 328 x 19 | 16, 569 |  |  |  | 0 | push apart |  |
| › › Title | 151 x 19 | 0, 0 |  |  |  |  |  | 16 Bold #1F1F1F |
| › › See All Link | 64 x 48 | 264, -14 |  |  |  | 0 |  |  |
| › Movement List | 328 x 214 | 16, 602 |  |  |  | 0 | 8 |  |
| › › Movement Row (C) | 328 x 66 | 0, 0 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Movement Row (C) | 328 x 66 | 0, 74 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Movement Row (C) | 328 x 66 | 0, 148 | 10 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [10d Home — loading](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=53-597)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 846 | 0, 50 |  |  |  | 8/16/126/16 | 14 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 12 |  |
| › › Greeting | 158 x 47 | 0, 1 |  |  |  | 0 | 2 |  |
| › › Sync Status | 98 x 33 | 170, 8 | 999 | #FFFFFF | 1 #D1D1D1 | 8/12/8/12 | 8 |  |
| › › Profile Button | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 70 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Summary | 328 x 73 | 16, 136 |  |  |  | 0 | 12 |  |
| › › Skeleton card | 158 x 73 | 0, 0 | 12 | #E6E6E6 |  |  |  |  |
| › › Skeleton card | 158 x 73 | 170, 0 | 12 | #E6E6E6 |  |  |  |  |
| › Skeleton restock card | 328 x 83 | 16, 223 | 12 | #E6E6E6 |  |  |  |  |
| › Quick Actions | 328 x 61 | 16, 320 |  |  |  | 0 | 12 |  |
| › › Stock In Button | 158 x 61 | 0, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › › Stock Out Button | 158 x 61 | 170, 0 | 12 | #FFFFFF | 1.5 #595959 | 12/12/12/12 | 12 |  |
| › Adjust Link | 328 x 48 | 16, 395 |  |  |  | 0 | 8 |  |
| › › icon/sliders-horizontal | 20 x 20 | 0, 14 |  |  |  |  |  |  |
| › › Label | 128 x 18 | 28, 15 |  |  |  |  |  | 14 Semi Bold #262626 |
| › › Hint | 86 x 16 | 164, 16 |  |  |  |  |  | 12 Regular #666666 |
| › Stock buttons note | 328 x 32 | 16, 457 |  |  |  |  |  | 12 Regular #666666 |
| › Recent Header | 328 x 19 | 16, 503 |  |  |  | 0 | push apart |  |
| › › Title | 151 x 19 | 0, 0 |  |  |  |  |  | 16 Bold #1F1F1F |
| › › See All Link | 64 x 48 | 264, -14 |  |  |  | 0 |  |  |
| › Movement List | 328 x 184 | 16, 536 |  |  |  | 0 | 8 |  |
| › › Skeleton row | 328 x 56 | 0, 0 | 10 | #FFFFFF | 1 #E6E6E6 | 12/12/12/12 | 12 |  |
| › › Skeleton row | 328 x 56 | 0, 64 | 10 | #FFFFFF | 1 #E6E6E6 | 12/12/12/12 | 12 |  |
| › › Skeleton row | 328 x 56 | 0, 128 | 10 | #FFFFFF | 1 #E6E6E6 | 12/12/12/12 | 12 |  |

Stock In, Stock Out and Adjust Link are at 35% opacity (disabled).

### [11 Add Product](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=7-55)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Form | 360 x 927 | 0, 114 |  |  |  | 12/16/110/16 | 16 |  |
| › Section: Basic info | 328 x 200 | 16, 12 |  |  |  | 0 | 12 |  |
| › › Section Title | 72 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Form Field (C) | 328 x 78 | 0, 31 |  |  |  | 0 | 8 |  |
| › › Form Field (C) | 328 x 79 | 0, 121 |  |  |  | 0 | 8 |  |
| › Section: Stock | 328 x 254 | 16, 228 |  |  |  | 0 | 12 |  |
| › › Section Title | 43 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Qty + Unit | 328 x 102 | 0, 31 |  |  |  | 0 | 12 |  |
| › › Low Stock Limit | 328 x 109 | 0, 145 | 12 | #E6E6E6 | 1.5 #8C8C8C | 16/16/16/16 | 8 |  |
| › Section: Price | 328 x 170 | 16, 498 |  |  |  | 0 | 12 |  |
| › › Price Header | 328 x 36 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Prices | 328 x 78 | 0, 48 |  |  |  | 0 | 12 |  |
| › › Price Hint | 328 x 32 | 0, 138 |  |  |  |  |  | 12 Regular #666666 |
| › Section: Barcode (optional) | 328 x 133 | 16, 684 |  |  |  | 0 | 12 |  |
| › › Section Title | 137 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Form Field (C) | 328 x 102 | 0, 31 |  |  |  | 0 | 8 |  |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [12 Product Detail](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=39-324)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 48 | 0, 49 |  |  |  | 0/8/0/8 | 4 |  |
| › Back | 48 x 48 | 8, 0 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 148 x 29 | 60, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › Sync Icon (C) | 48 x 48 | 212, 0 |  |  |  |  |  |  |
| › Edit (48dp tap area) | 88 x 48 | 264, 0 |  |  |  | 0 |  |  |
| › › Edit Button | 88 x 40 | 0, 4 | 999 | #FFFFFF | 1.5 #999999 | 0/16/0/16 | 8 |  |
| Body | 360 x 854 | 0, 97 |  |  |  | 8/16/109/16 | 16 |  |
| › Title Block | 328 x 66 | 16, 8 |  |  |  | 0 | 8 |  |
| › › Name | 328 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Chips | 255 x 24 | 0, 42 |  |  |  | 0 | 8 |  |
| › Stock Card | 328 x 122 | 16, 90 | 16 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › Row | 293 x 63 | 18, 18 |  |  |  | 0 | push apart |  |
| › › Alert Level | 142 x 16 | 18, 89 |  |  |  |  |  | 12 Regular #666666 |
| › Details | 328 x 250 | 16, 228 | 16 | #FFFFFF | 1 #D1D1D1 | 4/16/4/16 | 0 |  |
| › › Row Cost price | 294 x 48 | 17, 5 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Selling price | 294 x 48 | 17, 53 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Total cost | 294 x 48 | 17, 101 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Unit | 294 x 48 | 17, 149 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Added | 294 x 48 | 17, 197 |  |  |  | 0 | push apart |  |
| › History Header | 328 x 48 | 16, 494 |  |  |  | 0 | push apart |  |
| › › Title | 79 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Link | 45 x 18 | 283, 15 |  |  |  |  |  | 14 Semi Bold #404040 |
| › History List | 328 x 187 | 16, 558 | 16 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › › History Row (C) | 294 x 62 | 17, 1 |  |  | bottom 1 #E0E0E0 | 12/0/12/0 | 12 |  |
| › › History Row (C) | 294 x 62 | 17, 63 |  |  | bottom 1 #E0E0E0 | 12/0/12/0 | 12 |  |
| › › History Row (C) | 294 x 61 | 17, 125 |  |  | 0 #E0E0E0 | 12/0/12/0 | 12 |  |
| Footer | 360 x 93 | 0, 707 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/24/16 | 12 |  |
| › Stock in Button | 160 x 56 | 16, 13 | 12 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › icon/download | 20 x 20 | 34, 18 |  |  |  |  |  |  |
| › › Label | 63 x 21 | 62, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Stock out Button | 157 x 53 | 188, 13 | 12 | #333333 |  | 16/16/16/16 | 8 |  |
| › › icon/upload | 20 x 20 | 27, 17 |  |  |  |  |  |  |
| › › Label | 74 x 21 | 55, 16 |  |  |  |  |  | 16 Semi Bold #FFFFFF |

### [12b Product Detail — first sync](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=153-9461)

Background #F7F7F7. Same as 12 Product Detail, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Body | 360 x 851 | 0, 97 |  |  |  | 8/16/109/16 | 16 |  |
| › Stock Card | 328 x 122 | 16, 90 | 16 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › Stock block (instead of the number) | 96 x 32 |  | 6 | #E6E6E6 |  |  |  |  |
| › Stock buttons note | 328 x 32 | 16, 228 |  |  |  |  |  | 12 Regular #666666 |
| › Details (no Total cost row) | 328 x 202 | 16, 276 | 16 | #FFFFFF | 1 #D1D1D1 | 4/16/4/16 | 0 |  |
| › History Header | 328 x 48 | 16, 494 |  |  |  | 0 | push apart |  |
| › History List (3 skeleton rows, as in 10d) | 328 x 184 | 16, 558 |  |  |  | 0 | 8 |  |

No status badge. Stock in and Stock out are at 35% opacity (disabled).

### [13 Edit Product](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=42-333)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Form | 360 x 1140 | 0, 114 |  |  |  | 12/16/110/16 | 16 |  |
| › Section: Basic info | 328 x 200 | 16, 12 |  |  |  | 0 | 12 |  |
| › › Section Title | 72 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Form Field (C) | 328 x 78 | 0, 31 |  |  |  | 0 | 8 |  |
| › › Form Field (C) | 328 x 79 | 0, 121 |  |  |  | 0 | 8 |  |
| › Section: Stock | 328 x 259 | 16, 228 |  |  |  | 0 | 12 |  |
| › › Section Title | 43 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Qty + Unit | 328 x 79 | 0, 31 |  |  |  | 0 | 12 |  |
| › › Stock Note | 328 x 16 | 0, 122 |  |  |  |  |  | 12 Regular #666666 |
| › › Low Stock Limit | 328 x 109 | 0, 150 | 12 | #E6E6E6 | 1.5 #8C8C8C | 16/16/16/16 | 8 |  |
| › Section: Price | 328 x 170 | 16, 503 |  |  |  | 0 | 12 |  |
| › › Price Header | 328 x 36 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Prices | 328 x 78 | 0, 48 |  |  |  | 0 | 12 |  |
| › › Price Hint | 328 x 32 | 0, 138 |  |  |  |  |  | 12 Regular #666666 |
| › Section: Barcode (optional) | 328 x 133 | 16, 689 |  |  |  | 0 | 12 |  |
| › › Section Title | 137 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Form Field (C) | 328 x 102 | 0, 31 |  |  |  | 0 | 8 |  |
| › Archive Product | 328 x 56 | 16, 838 | 12 |  | 1.5 #262626 | 16/0/16/0 | 8 |  |
| › › icon/archive | 20 x 20 | 88, 18 |  |  |  |  |  |  |
| › › Label | 124 x 21 | 116, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Archive Note | 328 x 16 | 16, 910 |  |  |  |  |  | 12 Regular #666666 |
| › Delete Product | 328 x 56 | 16, 942 | 12 |  | 1.5 #262626 | 16/0/16/0 | 8 |  |
| › › icon/trash-2 | 20 x 20 | 92, 18 |  |  |  |  |  |  |
| › › Label | 116 x 21 | 120, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Delete Note | 328 x 16 | 16, 1014 |  |  |  |  |  | 12 Regular #666666 |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [13b Edit Product — first sync](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=153-9562)

Background #F7F7F7. Same as 13 Edit Product, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Form | 360 x 1156 | 0, 114 |  |  |  | 12/16/110/16 | 16 |  |
| › › › Current stock input | 158 x 53 | 0, 25 | 10 | #FFFFFF | border at 35% |  |  |  |
| › › › › Stock block (instead of the number) | 47 x 19 | 17, 17 | 6 | #E6E6E6 |  |  |  |  |
| › › Stock Note | 328 x 32 | 0, 122 |  |  |  |  |  | 12 Regular #666666 |

The "Current stock" label, and the Unit label, value, arrow and border, are at 35% opacity (disabled). Everything below the note moves down 16.

### [11b Add Product — no low stock alert yet (new product)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4838)

The same as 11, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Low Stock Limit | 328 x 125 | 0, 145 |  | #E6E6E6 | 1.5 #8C8C8C | 16/16/16/16 | 8 |  |
| › › › 5 |  |  |  |  |  |  |  | 16 Regular #666666 |
| › Hint | 293 x 32 | 18, 76 |  |  |  |  |  | 12 Regular #666666 |

## 3 · Stock In / Out (bottom sheet)

### [14a Stock in / out — choose produc](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=44-389)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 600 | 0, 200 | 24/24/0/0 | #FFFFFF |  | 8/16/24/16 | 16 |  |
| › Handle Row | 328 x 4 | 16, 8 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #CCCCCC |  |  |  |  |
| › Header | 328 x 48 | 16, 28 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 92 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 216 x 19 | 49, 17 |  |  |  |  |  | 15 Regular #666666 |
| › Group Label | 45 x 17 | 16, 160 |  |  |  |  |  | 13 Semi Bold #666666 |
| › Product List | 328 x 276 | 16, 193 |  |  |  | 0 | 0 |  |
| › › Product Pick Row (C) | 328 x 69 | 0, 0 |  |  | bottom 1 #E6E6E6 | 12/4/12/4 | 12 |  |
| › › Product Pick Row (C) | 328 x 69 | 0, 69 |  |  | bottom 1 #E6E6E6 | 12/4/12/4 | 12 |  |
| › › Product Pick Row (C) | 328 x 69 | 0, 138 |  |  | bottom 1 #E6E6E6 | 12/4/12/4 | 12 |  |

### [14b Stock in / out — amount](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=44-562)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 600 | 0, 200 | 24/24/0/0 | #FFFFFF |  | 8/16/24/16 | 12 |  |
| › Handle Row | 328 x 4 | 16, 8 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #CCCCCC |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Type Switch | 328 x 48 | 16, 84 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › › Option In | 104 x 40 | 4, 4 | 9 | #FFFFFF |  | 0 |  |  |
| › › Option Out | 104 x 40 | 112, 4 | 9 |  |  | 0 |  |  |
| › › Option Adjust | 104 x 40 | 220, 4 | 9 |  |  | 0 |  |  |
| › Product Pick Row (C) | 328 x 69 | 16, 144 |  |  | bottom 1 #E6E6E6 | 12/4/12/4 | 12 |  |
| › Quantity | 328 x 57 | 16, 225 |  |  |  | 0 | 24 |  |
| › › Btn − | 56 x 56 | 56, 1 | 28 | #EBEBEB |  | 0 |  |  |
| › › Value | 57 x 57 | 136, 0 |  |  |  |  |  | 44 Bold #1A1A1A |
| › › Btn + | 56 x 56 | 217, 1 | 28 | #EBEBEB |  | 0 |  |  |
| › Quick Add | 328 x 40 | 16, 294 |  |  |  | 0 | 8 |  |
| › › Chip | 64 x 40 | 24, 0 | 999 |  | 1 #BFBFBF | 0 |  |  |
| › › Chip | 64 x 40 | 96, 0 | 999 |  | 1 #BFBFBF | 0 |  |  |
| › › Chip | 64 x 40 | 168, 0 | 999 |  | 1 #BFBFBF | 0 |  |  |
| › Preview | 328 x 19 | 16, 346 |  |  |  |  |  | 15 Semi Bold #666666 |
| › Date Row | 328 x 52 | 16, 377 | 12 | #FFFFFF | 1 #D1D1D1 | 0/0/0/16 | push apart |  |
| › › Label | 34 x 19 | 17, 17 |  |  |  |  |  | 15 Regular #1A1A1A |
| › › Value | 104 x 19 | 223, 17 |  |  |  |  |  | 15 Regular #666666 |
| › Note | 328 x 52 | 16, 441 | 12 | #FFFFFF | 1 #D1D1D1 | 0/0/0/16 |  |  |
| › › Placeholder | 310 x 19 | 17, 17 |  |  |  |  |  | 15 Regular #666666 |
| › Primary Button (C) | 328 x 53 | 16, 505 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [14c Stock in / out — Adjust (count the shelf)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4348)

The same as 14b, with no Quick Add, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Preview | 328 x 19 | 16, 294 |  |  |  |  |  | 15 Semi Bold #666666 |
| Date Row | 328 x 52 | 16, 325 |  |  |  |  |  |  |
| Quick Reasons | 328 x 40 | 16, 389 |  |  |  | 0 | 8 |  |
| › Chip, selected | 40 tall |  | 999 | #262626 |  | 0/16/0/16 |  | 12 Semi Bold #FFFFFF |
| › Chip | 40 tall |  | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  | 12 Semi Bold #262626 |
| Note, filled in | 328 x 52 | 16, 441 |  |  |  |  |  | 15 Regular #1A1A1A |

### [14d Stock in / out — Out is more than the stock](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4502)

The same as 14b, with no Preview, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Field Error (C) | 328 x 16 | 16, 346 |  |  |  | 0 | 8 | 12 Semi Bold #1A1A1A |
| Date Row | 328 x 52 | 16, 374 |  |  |  |  |  |  |
| Note | 328 x 52 | 16, 438 |  |  |  |  |  |  |
| Primary Button (C), 35% opacity | 328 x 53 | 16, 502 |  |  |  |  |  |  |

### [14e Stock in / out — typing the amount (Android's own keyboard)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4655)

The same as 14b, moved up above the keyboard, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Bottom Sheet | 360 x 664 | 0, 136 |  |  |  |  |  |  |
| › Value being typed | 75 x 57 | 127, 0 |  |  |  | 0 | 4 | 44 Bold #1A1A1A |
| › › Cursor | 2 x 44 | 73, 7 |  | #262626 |  |  |  |  |
| Keyboard (Android's own, do not build) | 360 x 260 | 0, 540 |  |  |  |  |  |  |

## 4 · Tabs: Products, History, More

### [15 Products](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=56-534)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 970 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 170 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 170, 0 |  |  |  |  |  |  |
| › › Sort (48dp tap area) | 110 x 48 | 218, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › › Chip All 248 | 73 x 40 | 0, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip Running low 3 | 116 x 40 | 81, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Out of stock 2 | 116 x 40 | 205, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Category | 103 x 40 | 329, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/12/0/16 | 4 |  |
| › › Chip Archived 3 | 97 x 40 | 440, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Product List | 328 x 648 | 16, 196 |  |  |  | 0 | 8 |  |
| › › Product List Row (C) | 328 x 74 | 0, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 82 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 164 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [15b Products — empty](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=73-1107)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 500 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Empty State Card (C) | 328 x 302 | 16, 72 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |

### [15c Products — no search results](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=73-1282)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 713 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Empty State Card (C) | 328 x 391 | 16, 196 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |

### [15d Products — running low (from H](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=76-1294)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 560 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 170 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 170, 0 |  |  |  |  |  |  |
| › › Sort (48dp tap area) | 110 x 48 | 218, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › › Chip All 248 | 75 x 40 | 0, 0 | 999 | #FFFFFF | 1 #999999 | 0/16/0/16 |  |  |
| › › Chip Running low 3 | 114 x 40 | 83, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip Out of stock 2 | 116 x 40 | 205, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Category | 103 x 40 | 329, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/12/0/16 | 4 |  |
| › › Chip Archived 3 | 97 x 40 | 440, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Product List | 328 x 238 | 16, 196 |  |  |  | 0 | 8 |  |
| › › Product List Row (C) | 328 x 74 | 0, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 82 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 164 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [15e Products — out of stock (with ](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=106-2944)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 478 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 170 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 170, 0 |  |  |  |  |  |  |
| › › Sort (48dp tap area) | 110 x 48 | 218, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › › Chip All 248 | 75 x 40 | 0, 0 | 999 | #FFFFFF | 1 #999999 | 0/16/0/16 |  |  |
| › › Chip Running low 3 | 116 x 40 | 83, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Out of stock 2 | 114 x 40 | 207, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip Category | 103 x 40 | 329, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/12/0/16 | 4 |  |
| › › Chip Archived 3 | 97 x 40 | 440, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Product List | 328 x 156 | 16, 196 |  |  |  | 0 | 8 |  |
| › › Product List Row (C) | 328 x 74 | 0, 0 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 82 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [15f Products — first sync, downloading](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=147-2428)

Background #F7F7F7. Same as 15 Products, with this card between the chips and the list.

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1103 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › First sync card | 328 x 117 | 16, 196 | 12 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 | 12 |  |
| › › Title row | 294 x 19 | 17, 17 |  |  |  | 0 | 8 | 15 Semi Bold, percentage 15 Bold, #1A1A1A |
| › › Progress bar | 294 x 8 | 17, 48 | 999 | #E6E6E6, filled part #333333 |  |  |  |  |
| › › Hint | 294 x 32 | 17, 68 |  |  |  |  |  | 12 Regular #666666 |
| › Product List | 328 x 648 | 16, 329 |  |  |  | 0 | 8 |  |
| › › Stock block (in each row) | hugs the quantity |  | 6 | #E6E6E6 |  |  |  | hidden |

### [15g Products — first sync, paused](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=147-2557)

Background #F7F7F7. Same as 15 Products, with this card between the chips and the list.

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1163 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › First sync card | 328 x 177 | 16, 196 | 12 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 | 12 |  |
| › › Title row | 294 x 19 | 17, 17 |  |  |  | 0 | 8 | 15 Semi Bold, percentage 15 Bold, #1A1A1A |
| › › Progress bar | 294 x 8 | 17, 48 | 999 | #E6E6E6, filled part #333333 |  |  |  |  |
| › › Hint | 294 x 32 | 17, 68 |  |  |  |  |  | 12 Regular #666666 |
| › › Try again | 294 x 48 | 17, 112 | 12 |  | 1.5 #262626 |  |  | 16 Semi Bold #1A1A1A |
| › Product List | 328 x 648 | 16, 389 |  |  |  | 0 | 8 |  |
| › › Stock block (in each row) | hugs the quantity |  | 6 | #E6E6E6 |  |  |  | hidden |

### [15h Products — first sync, done](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=147-2691)

Same as 15 Products, plus Toast (C) 328 x 52 at 16, 622.

### [16 History](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=57-616)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 946 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 164 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 164, 0 |  |  |  |  |  |  |
| › › Date Range (48dp tap area) | 116 x 48 | 212, 0 |  |  |  | 0 |  |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › › Option History | 158 x 40 | 4, 4 | 9 | #FFFFFF |  | 0 |  |  |
| › › Option Reports | 158 x 40 | 166, 4 | 9 |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 136 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 204 |  |  |  | 0 | 8 |  |
| › › Chip All | 47 x 40 | 0, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip In | 45 x 40 | 55, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Out | 56 x 40 | 108, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Adjust | 72 x 40 | 172, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Day: Today | 328 x 228 | 16, 260 |  |  |  | 0 | 8 |  |
| › › Day Header | 328 x 17 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Movements | 328 x 203 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › Day: Yesterday | 328 x 212 | 16, 504 |  |  |  | 0 | 8 |  |
| › › Day Header | 328 x 17 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Movements | 328 x 187 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › Day: Sat 20 Dec | 328 x 88 | 16, 732 |  |  |  | 0 | 8 |  |
| › › Day Header | 328 x 17 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Movements | 328 x 63 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 |  |  |

### [16b History — empty](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=73-1457)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 564 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › Empty State Card (C) | 328 x 302 | 16, 136 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |

### [16c History — nothing in this rang](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=75-972)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 683 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › Search | 328 x 52 | 16, 136 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 204 |  |  |  | 0 | 8 |  |
| › Empty State Card (C) | 328 x 297 | 16, 260 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |

### [16d History — one product (from Pr](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=76-1452)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 703 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 164 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 164, 0 |  |  |  |  |  |  |
| › › Date Range (48dp tap area) | 116 x 48 | 212, 0 |  |  |  | 0 |  |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › › Option History | 158 x 40 | 4, 4 | 9 | #FFFFFF |  | 0 |  |  |
| › › Option Reports | 158 x 40 | 166, 4 | 9 |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 136 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 204 |  |  |  | 0 | 8 |  |
| › › Chip Product (tap ✕ to clear) | 129 x 40 | 0, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip All | 49 x 40 | 137, 0 | 999 | #FFFFFF | 1 #999999 | 0/16/0/16 |  |  |
| › › Chip In | 45 x 40 | 194, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Out | 56 x 40 | 247, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Adjust | 72 x 40 | 311, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Day: Today | 328 x 89 | 16, 260 |  |  |  | 0 | 8 |  |
| › › Day Header | 328 x 17 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Movements | 328 x 64 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › Day: Yesterday | 328 x 212 | 16, 365 |  |  |  | 0 | 8 |  |
| › › Day Header | 328 x 17 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Movements | 328 x 187 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |

### [17 Movement Detail](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=58-666)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 48 | 0, 49 |  |  |  | 0/8/0/8 | 4 |  |
| › Back | 48 x 48 | 8, 0 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 240 x 29 | 60, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › Sync Icon (C) | 48 x 48 | 304, 0 |  |  |  |  |  |  |
| Body | 360 x 566 | 0, 97 |  |  |  | 8/16/24/16 | 16 |  |
| › Summary | 328 x 158 | 16, 8 | 16 | #FFFFFF | 1.5 #595959 | 24/16/24/16 | 8 |  |
| › › Type | 38 x 25 | 145, 26 | 8 | #EBEBEB |  | 4/12/4/12 |  |  |
| › › Change | 143 x 47 | 93, 59 |  |  |  |  |  | 36 Bold #1A1A1A |
| › › When | 160 x 19 | 84, 114 |  |  |  |  |  | 15 Regular #666666 |
| › Product | 328 x 94 | 16, 182 |  |  |  | 0 | 8 |  |
| › › Label | 50 x 17 | 0, 0 |  |  |  |  |  | 13 Semi Bold #404040 |
| › › Product Pick Row (C) | 328 x 69 | 0, 25 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › Details | 328 x 250 | 16, 292 | 16 | #FFFFFF | 1 #D1D1D1 | 4/16/4/16 | 0 |  |
| › › Row Stock before | 294 x 48 | 17, 5 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Stock after | 294 x 48 | 17, 53 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Note | 294 x 48 | 17, 101 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Recorded on | 294 x 48 | 17, 149 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Sync | 294 x 48 | 17, 197 |  |  |  | 0 | push apart |  |

### [18 More (settings)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=59-680)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1263 | 0, 50 |  |  |  | 8/16/126/16 | 20 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 280, 0 |  |  |  |  |  |  |
| › Profile Card | 328 x 82 | 16, 76 | 16 | #FFFFFF | 1 #D1D1D1 | 16/16/16/16 | 12 |  |
| › › Avatar | 48 x 48 | 17, 17 |  | #CCCCCC |  |  |  |  |
| › › Text | 202 x 37 | 77, 23 |  |  |  | 0 | 2 |  |
| › › Chevron | 20 x 20 | 291, 31 |  |  |  |  |  |  |
| › Group: Shop | 328 x 139 | 16, 178 |  |  |  | 0 | 8 |  |
| › › Group Title | 33 x 17 | 0, 0 |  |  |  |  |  | 13 Bold #666666 |
| › › Card | 328 x 114 | 0, 25 | 16 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |
| › Group: App | 328 x 139 | 16, 337 |  |  |  | 0 | 8 |  |
| › › Group Title | 27 x 17 | 0, 0 |  |  |  |  |  | 13 Bold #666666 |
| › › Card | 328 x 114 | 0, 25 | 16 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |
| › Group: Data & sync | 328 x 83 | 16, 496 |  |  |  | 0 | 8 |  |
| › › Group Title | 76 x 17 | 0, 0 |  |  |  |  |  | 13 Bold #666666 |
| › › Card | 328 x 58 | 0, 25 | 16 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |
| › Group: Help & about | 328 x 251 | 16, 599 |  |  |  | 0 | 8 |  |
| › › Group Title | 81 x 17 | 0, 0 |  |  |  |  |  | 13 Bold #666666 |
| › › Card | 328 x 226 | 0, 25 | 16 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |
| › Log Out Button | 328 x 56 | 16, 870 | 12 |  | 1.5 #262626 | 16/16/16/16 | 8 |  |
| › › icon/log-out | 20 x 20 | 121, 18 |  |  |  |  |  |  |
| › › Label | 59 x 21 | 149, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Log Out Note | 328 x 32 | 16, 946 |  |  |  |  |  | 12 Regular #666666 |
| › Group: Delete | 328 x 139 | 16, 998 |  |  |  | 0 | 8 |  |
| › › Group Title | 42 x 17 | 0, 0 |  |  |  |  |  | 13 Bold #666666 |
| › › Card | 328 x 114 | 0, 25 | 16 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |

## 4b · Pop-ups (dialogs)

### [D1 Delete product?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=72-751)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 218 | 24, 291 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [D2 Discard changes?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=72-873)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 199 | 24, 301 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [D4 Log out — unsynced changes](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=72-1052)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog / Stacked (C) | 312 x 330 | 24, 235 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [D6 Change unit?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=150-2790)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 218 | 24, 291 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

## 4c · Pickers (bottom sheets)

### [P1 Sort products](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=75-1361)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 360 | 0, 440 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Option: Name A–Z (C) | 328 x 56 | 16, 80 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Name Z–A (C) | 328 x 56 | 16, 144 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Lowest stock first (C) | 328 x 56 | 16, 208 |  |  |  | 0/4/0/4 | 12 |  |

### [P2 Category](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=75-1549)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 544 | 0, 256 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Option: All categories (C) | 328 x 56 | 16, 80 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Drinks (C) | 328 x 56 | 16, 144 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Snacks (C) | 328 x 56 | 16, 208 |  |  |  | 0/4/0/4 | 12 |  |
| › Manage Link | 130 x 48 | 16, 464 |  |  |  | 0 |  |  |
| › › Label | 130 x 18 | 0, 15 |  |  |  |  |  | 14 Semi Bold #404040 |

### [P3 Date range](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=75-1749)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 528 | 0, 272 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Option: Today (C) | 328 x 56 | 16, 80 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Last 7 days (C) | 328 x 56 | 16, 144 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Last 30 days (C) | 328 x 56 | 16, 208 |  |  |  | 0/4/0/4 | 12 |  |
| › Custom Dates | 328 x 75 | 16, 336 |  |  |  | 4/0/0/0 | 12 |  |
| › › Date From | 158 x 71 | 0, 4 |  |  |  | 0 | 6 |  |
| › › Date To | 158 x 71 | 170, 4 |  |  |  | 0 | 6 |  |
| › Hint | 234 x 16 | 16, 419 |  |  |  |  |  | 12 Regular #666666 |
| › Apply (C) | 328 x 53 | 16, 443 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [P4 Unit (sheet)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=149-2637)

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 728 | 0, 72 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Unit list | 328 x 560 | 16, 80 |  |  |  | 0 | 0 |  |
| › › Option (C), ten rows | 328 x 56 | 0, 0 |  |  |  | 0/4/0/4 | 12 |  |
| › Own unit link | 142 x 48 | 16, 648 |  |  |  | 0 |  | 14 Semi Bold #404040 |

### [P4b Your own unit (sheet)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=149-2780)

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 307 | 0, 493 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 12 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › Header | 328 x 48 | 16, 28 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Form Field (C) | 328 x 78 | 16, 88 |  |  |  | 0 | 8 |  |
| › Hint | 328 x 32 | 16, 178 |  |  |  |  |  | 12 Regular #666666 |
| › Use this unit (C) | 328 x 53 | 16, 222 | 12 | #333333 |  | 16/16/16/16 |  |  |

## 4d · More screens (Shop, Categories, Sync)

### [M1 Shop details](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=80-1357)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 471 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Form Field (C) | 328 x 78 | 16, 8 |  |  |  | 0 | 8 |  |
| › Kind Label | 169 x 17 | 16, 102 |  |  |  |  |  | 13 Semi Bold #404040 |
| › Kind Chips | 328 x 88 | 16, 135 |  |  |  | 0 | 8 |  |
| › › Chip Cafe | 62 x 40 | 0, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Small shop | 96 x 40 | 70, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip Small mart | 97 x 40 | 174, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Small storage | 114 x 40 | 0, 48 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Kind Hint | 328 x 32 | 16, 239 |  |  |  |  |  | 12 Regular #666666 |
| › Account Card | 328 x 74 | 16, 287 | 16 | #FFFFFF | 1 #D9D9D9 | 8/16/8/16 |  |  |
| › › Row: Signed in as (C) | 294 x 56 | 17, 9 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [M2 Categories](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=80-1496)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 506 | 0, 114 |  |  |  | 8/16/32/16 | 16 |  |
| › Add category Button (icon/plus 20, gap 8) | 328 x 48 | 16, 8 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| › › Label | 120 x 21 | 104, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Category List | 328 x 354 | 16, 72 | 16 | #FFFFFF | 1 #D9D9D9 | 8/16/8/16 | 0 |  |
| › › Row: Drinks (C) | 294 x 56 | 17, 9 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row: Snacks (C) | 294 x 56 | 17, 65 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row: Household (C) | 294 x 56 | 17, 121 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › Hint | 328 x 32 | 16, 442 |  |  |  |  |  | 12 Regular #666666 |

### [M3 Category — rename / delete (she](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=80-1643)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 323 | 0, 477 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 12 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 28 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Form Field (C) | 328 x 78 | 16, 88 |  |  |  | 0 | 8 |  |
| › Save (C) | 328 x 53 | 16, 178 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Delete category Button | 328 x 48 | 16, 243 | 12 |  |  | 0/16/0/16 |  |  |
| › › Label | 124 x 21 | 102, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |

### [D5 Delete category?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=80-1686)

Background #FFFFFF

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 218 | 24, 291 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [M4 Sync](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=80-1716)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 280 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| Content | 360 x 955 | 0, 114 |  |  |  | 8/16/32/16 | 16 |  |
| › Status Card | 328 x 179 | 16, 8 | 16 | #FFFFFF | 1 #D9D9D9 | 16/16/16/16 | 4 |  |
| › › Status | 294 x 29 | 17, 17 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Last Sync | 294 x 19 | 17, 50 |  |  |  |  |  | 15 Regular #666666 |
| › › Hint | 294 x 32 | 17, 73 |  |  |  |  |  | 12 Regular #666666 |
| › › Sync now (C) | 294 x 53 | 17, 109 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Conflict Header | 328 x 23 | 16, 203 |  |  |  | 0 | 0 |  |
| › › Title | 290 x 23 | 0, 0 |  |  |  |  |  | 18 Bold #1A1A1A |
| › › Count | 38 x 17 | 290, 3 |  |  |  |  |  | 13 Semi Bold #262626 |
| › Conflict Hint | 328 x 48 | 16, 242 |  |  |  |  |  | 12 Regular #666666 |
| › Entry: Cooking oil 1L · Prices | 328 x 171 | 16, 306 | 16 | #FFFFFF | 1 #D9D9D9 | 16/16/8/16 | 4 |  |
| › › Title | 294 x 17 | 17, 17 |  |  |  |  |  | 13 Semi Bold #1A1A1A |
| › › Line | 294 x 32 | 17, 38 |  |  |  |  |  | 12 Regular #666666 |
| › › Line | 294 x 32 | 17, 74 |  |  |  |  |  | 12 Regular #666666 |
| › › Actions | 294 x 52 | 17, 110 |  |  |  | 4/0/0/0 | 8 |  |
| › Entry: Rice 25kg · deleted, edit held back | 328 x 207 | 16, 493 | 16 | #FFFFFF | 1 #D9D9D9 | 16/16/8/16 | 4 |  |
| › › Title | 294 x 17 | 17, 17 |  |  |  |  |  | 13 Semi Bold #1A1A1A |
| › › Line | 294 x 48 | 17, 38 |  |  |  |  |  | 12 Regular #666666 |
| › › Actions (stacked) | 294 x 108 | 17, 90 |  |  |  | 4/0/0/0 | 8 |  |
| › › › Restore with this edit | 294 x 48 | 0, 4 | 12 |  | 1.5 #262626 |  |  | 16 Semi Bold #1A1A1A |
| › › › Keep deleted | 294 x 48 | 0, 60 | 12 |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Entry: Soy sauce 500ml · delete held back | 328 x 207 | 16, 716 | 16 | #FFFFFF | 1 #D9D9D9 | 16/16/8/16 | 4 |  |
| › › Title | 294 x 17 | 17, 17 |  |  |  |  |  | 13 Semi Bold #1A1A1A |
| › › Line | 294 x 48 | 17, 38 |  |  |  |  |  | 12 Regular #666666 |
| › › Actions (stacked) | 294 x 108 | 17, 90 |  |  |  | 4/0/0/0 | 8 |  |
| › › › Keep | 294 x 48 | 0, 4 | 12 |  | 1.5 #262626 |  |  | 16 Semi Bold #1A1A1A |
| › › › Delete anyway | 294 x 48 | 0, 60 | 12 |  |  |  |  | 16 Semi Bold #1A1A1A |

M4 was measured again on 2026-12-26. [M4b](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=145-2435) is the same screen scrolled to the end, with the same sizes.

### [P5 Switch business (sheet)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=82-1897)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 344 | 0, 456 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Option: My Shop (C) | 328 x 56 | 16, 80 |  |  |  | 0/4/0/4 | 12 |  |
| › Option: Tea Corner (C) | 328 x 56 | 16, 144 |  |  |  | 0/4/0/4 | 12 |  |
| › Add business Button | 328 x 48 | 16, 208 | 12 |  | 1.5 #262626 | 0 |  |  |
| › › Label | 120 x 21 | 104, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Hint | 328 x 48 | 16, 264 |  |  |  |  |  | 12 Regular #666666 |

### [M5 New business](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=82-2037)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 381 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Form Field (C) | 328 x 78 | 16, 8 |  |  |  | 0 | 8 |  |
| › Kind Label | 169 x 17 | 16, 102 |  |  |  |  |  | 13 Semi Bold #404040 |
| › Kind Chips | 328 x 88 | 16, 135 |  |  |  | 0 | 8 |  |
| › › Chip Cafe | 62 x 40 | 0, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Small shop | 98 x 40 | 70, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Small mart | 97 x 40 | 176, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Small storage | 114 x 40 | 0, 48 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Kind Hint | 328 x 32 | 16, 239 |  |  |  |  |  | 12 Regular #666666 |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [M4c Sync — syncing](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4000)

The same as M4, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| › Primary Button / Loading (C) | 294 x 53 | 17, 109 |  | #333333 |  | 0 | 8 | 16 Semi Bold #FFFFFF |

### [M4d Sync — changes waiting](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4049), [M4e Sync — failed](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4094), [M4f Sync — sign in to sync (login expired)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4139)

The same sizes as M4. Only the words change.

### [M5b New business — first login (no Back)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4184)

The same as M5, with no Back and no Sync Icon, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/16 | 8 |  |
| › Title | 328 x 29 | 16, 18 |  |  |  |  |  | 22 Bold #1F1F1F |

## 4e · Delete business / account

### [X1 Delete business](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=86-1585)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 598 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Warning Card | 328 x 127 | 16, 8 | 16 | #F0F0F0 | 1.5 #262626 | 16/16/16/16 | 6 |  |
| › › Title | 293 x 29 | 18, 18 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Message | 293 x 57 | 18, 53 |  |  |  |  |  | 15 Regular #404040 |
| › List Label | 328 x 17 | 16, 151 |  |  |  |  |  | 13 Semi Bold #404040 |
| › Destroyed List | 328 x 186 | 16, 184 | 16 | #FFFFFF | 1 #D9D9D9 | 8/16/8/16 | 0 |  |
| › › Settings Row (C) | 294 x 56 | 17, 9 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Settings Row (C) | 294 x 56 | 17, 65 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Settings Row (C) | 294 x 56 | 17, 121 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › Form Field (C) | 328 x 102 | 16, 386 |  |  |  | 0 | 8 |  |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [X2 Delete account](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=86-1657)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 641 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Warning Card | 328 x 194 | 16, 8 | 16 | #F0F0F0 | 1.5 #262626 | 16/16/16/16 | 6 |  |
| › › Title | 293 x 58 | 18, 18 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Message | 293 x 95 | 18, 82 |  |  |  |  |  | 15 Regular #404040 |
| › List Label | 328 x 17 | 16, 218 |  |  |  |  |  | 13 Semi Bold #404040 |
| › Destroyed List | 328 x 186 | 16, 251 | 16 | #FFFFFF | 1 #D9D9D9 | 8/16/8/16 | 0 |  |
| › › Settings Row (C) | 294 x 56 | 17, 9 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Settings Row (C) | 294 x 56 | 17, 65 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Settings Row (C) | 294 x 56 | 17, 121 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › Form Field (C) | 328 x 78 | 16, 453 |  |  |  | 0 | 8 |  |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [X3 Confirm it's you (sheet)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=86-1729)

Background #FFFFFF

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 373 | 0, 427 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 12 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 28 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Message | 328 x 38 | 16, 88 |  |  |  |  |  | 15 Regular #666666 |
| › Form Field (C) | 328 x 78 | 16, 138 |  |  |  | 0 | 8 |  |
| › Continue (C) | 328 x 53 | 16, 228 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Email me a code instead Button | 328 x 48 | 16, 293 | 12 |  |  | 0/16/0/16 |  |  |
| › › Label | 187 x 21 | 71, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |

### [X4 Account deleted (after login)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=86-1776)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 45 | 0, 50 |  |  |  | 8/16/8/16 | 8 |  |
| › Title | 328 x 29 | 16, 8 |  |  |  |  |  | 22 Bold #1F1F1F |
| Content | 360 x 431 | 0, 95 |  |  |  | 8/16/32/16 | 16 |  |
| › Warning Card | 328 x 146 | 16, 8 | 16 | #F0F0F0 | 1.5 #262626 | 16/16/16/16 | 6 |  |
| › › Title | 293 x 29 | 18, 18 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Message | 293 x 76 | 18, 53 |  |  |  |  |  | 15 Regular #404040 |
| › Restore account (C) | 328 x 53 | 16, 170 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Hint | 328 x 32 | 16, 239 |  |  |  |  |  | 12 Regular #666666 |
| › Erase now Button | 328 x 48 | 16, 287 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| › › Label | 80 x 21 | 124, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Log out Button | 328 x 48 | 16, 351 | 12 |  |  | 0/16/0/16 |  |  |
| › › Label | 59 x 21 | 135, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |

### [X5 Erase now?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=86-1829)

Background #FFFFFF

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 237 | 24, 282 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [X6 Your businesses — one deleted](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=113-2079)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 344 | 0, 456 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 8 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 24 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Option: My Shop (C) | 328 x 56 | 16, 80 |  |  |  | 0/4/0/4 | 12 |  |
| › Deleted: Tea Corner (C) | 328 x 56 | 16, 144 |  |  |  | 0/4/0/4 | 12 |  |
| › Add business Button | 328 x 48 | 16, 208 | 12 |  | 1.5 #262626 | 0 |  |  |
| › › Label | 120 x 21 | 104, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Hint | 328 x 48 | 16, 264 |  |  |  |  |  | 12 Regular #666666 |

### [X7 Restore or erase a deleted busi](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=113-2219)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 366 | 0, 434 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 16 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 32 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Message | 328 x 57 | 16, 96 |  |  |  |  |  | 15 Regular #404040 |
| › Restore business (C) | 328 x 53 | 16, 169 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Hint | 328 x 32 | 16, 238 |  |  |  |  |  | 12 Regular #666666 |
| › Erase now Button | 328 x 48 | 16, 286 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| › › Label | 80 x 21 | 124, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |

### [X8 Erase this business now?](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=113-2365)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Bottom Sheet | 360 x 366 | 0, 434 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 16 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › Header | 328 x 48 | 16, 32 |  |  |  | 0 | 0 |  |
| › Message | 328 x 57 | 16, 96 |  |  |  |  |  | 15 Regular #404040 |
| › Restore business (C) | 328 x 53 | 16, 169 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Hint | 328 x 32 | 16, 238 |  |  |  |  |  | 12 Regular #666666 |
| › Erase now Button | 328 x 48 | 16, 286 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 218 | 24, 291 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [X3b Confirm it's you — Google account (sheet)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4221)

The same as X3, with no Password and no Continue, except:

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Bottom Sheet | 360 x 286 | 0, 514 |  |  |  | 12/16/32/16 | 12 |  |
| › Google Button | 328 x 56 | 16, 138 |  | #FFFFFF | #999999 | 16/16/16/16 | 12 | 16 Semi Bold #262626 |
| › Email me a code instead Button | 328 x 48 | 16, 206 |  |  |  | 0/16/0/16 |  | 16 Semi Bold |

### [X6b Your businesses — all deleted (full page)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=188-4289)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/16 | 8 |  |
| › Title | 328 x 29 | 16, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| Content | 360 wide | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Businesses | 328 x 114 | 16, 8 | 12 | #FFFFFF | 1 #D1D1D1 | 0/12/0/12 | 0 |  |
| › › Option Row (C) | 302 x 56 | 13, 1 |  |  | bottom 1 #E6E6E6 | 0/4/0/4 | 12 | 15 and 12 Regular #666666 |
| › Hint | 328 x 48 | 16, 138 |  |  |  |  |  | 12 Regular #666666 |
| › Add business Button | 328 x 48 | 16, 202 | 12 |  | 1.5 #262626 | 0 |  | 16 Semi Bold #1A1A1A |
| › Log Out Button | 328 x 56 | 16, 266 | 12 |  | 1.5 #262626 | 16/16/16/16 | 8 | 16 Semi Bold #1A1A1A |
| › Log Out Note | 328 x 32 | 16, 338 |  |  |  |  |  | 12 Regular #666666 |

## 4f · Archive products

### [A1 Edit Product — Archive (scrolle](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=95-2256)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Form | 360 x 649 | 0, 114 |  |  |  | 12/16/110/16 | 16 |  |
| › Section: Price | 328 x 170 | 16, 12 |  |  |  | 0 | 12 |  |
| › › Price Header | 328 x 36 | 0, 0 |  |  |  | 0 | push apart |  |
| › › Prices | 328 x 78 | 0, 48 |  |  |  | 0 | 12 |  |
| › › Price Hint | 328 x 32 | 0, 138 |  |  |  |  |  | 12 Regular #666666 |
| › Section: Barcode (optional) | 328 x 133 | 16, 198 |  |  |  | 0 | 12 |  |
| › › Section Title | 137 x 19 | 0, 0 |  |  |  |  |  | 15 Bold #1A1A1A |
| › › Form Field (C) | 328 x 103 | 0, 31 |  |  |  | 0 | 8 |  |
| › Archive Product | 328 x 56 | 16, 347 | 12 |  | 1.5 #262626 | 16/0/16/0 | 8 |  |
| › › icon/archive | 20 x 20 | 88, 18 |  |  |  |  |  |  |
| › › Label | 124 x 21 | 116, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Archive Note | 328 x 16 | 16, 419 |  |  |  |  |  | 12 Regular #666666 |
| › Delete Product | 328 x 56 | 16, 451 | 12 |  | 1.5 #262626 | 16/0/16/0 | 8 |  |
| › › icon/trash-2 | 20 x 20 | 92, 18 |  |  |  |  |  |  |
| › › Label | 116 x 21 | 120, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Delete Note | 328 x 16 | 16, 523 |  |  |  |  |  | 12 Regular #666666 |
| Footer | 360 x 94 | 0, 706 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/28/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [A2 Products — just archived (Undo)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=95-2377)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 888 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Product List | 328 x 566 | 16, 196 |  |  |  | 0 | 8 |  |
| Toast (C) | 328 x 52 | 16, 622 | 12 | #262626 |  | 0/16/0/16 | push apart |  |

### [A3 Products — Archived filter](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=95-2544)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 642 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Product List | 328 x 320 | 16, 196 |  |  |  | 0 | 8 |  |

### [A4 Product Detail — archived](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=95-2708)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 48 | 0, 49 |  |  |  | 0/8/0/8 | 4 |  |
| › Back | 48 x 48 | 8, 0 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 148 x 29 | 60, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › Sync Icon (C) | 48 x 48 | 212, 0 |  |  |  |  |  |  |
| › Edit (48dp tap area) | 88 x 48 | 264, 0 |  |  |  | 0 |  |  |
| › › Edit Button | 88 x 40 | 0, 4 | 999 | #FFFFFF | 1.5 #999999 | 0/16/0/16 | 8 |  |
| Body | 360 x 948 | 0, 97 |  |  |  | 8/16/109/16 | 16 |  |
| › Alert Banner (C) | 328 x 78 | 16, 8 | 12 | #E6E6E6 | 1.5 #262626 | 12/16/12/16 |  |  |
| › Title Block | 328 x 66 | 16, 102 |  |  |  | 0 | 8 |  |
| › › Name | 328 x 34 | 0, 0 |  |  |  |  |  | 26 Bold #1A1A1A |
| › › Chips | 255 x 24 | 0, 42 |  |  |  | 0 | 8 |  |
| › Stock Card | 328 x 122 | 16, 184 | 16 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › Row | 293 x 63 | 18, 18 |  |  |  | 0 | push apart |  |
| › › Alert Level | 142 x 16 | 18, 89 |  |  |  |  |  | 12 Regular #666666 |
| › Details | 328 x 250 | 16, 322 | 16 | #FFFFFF | 1 #D1D1D1 | 4/16/4/16 | 0 |  |
| › › Row Cost price | 294 x 48 | 17, 5 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Selling price | 294 x 48 | 17, 53 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Total cost | 294 x 48 | 17, 101 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Unit | 294 x 48 | 17, 149 |  |  | bottom 1 #E6E6E6 | 0 | push apart |  |
| › › Row Added | 294 x 48 | 17, 197 |  |  |  | 0 | push apart |  |
| › History Header | 328 x 48 | 16, 588 |  |  |  | 0 | push apart |  |
| › › Title | 79 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Link | 45 x 18 | 283, 15 |  |  |  |  |  | 14 Semi Bold #404040 |
| › History List | 328 x 187 | 16, 652 | 16 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › › History Row (C) | 294 x 62 | 17, 1 |  |  | bottom 1 #E0E0E0 | 12/0/12/0 | 12 |  |
| › › History Row (C) | 294 x 62 | 17, 63 |  |  | bottom 1 #E0E0E0 | 12/0/12/0 | 12 |  |
| › › History Row (C) | 294 x 61 | 17, 125 |  |  | 0 #E0E0E0 | 12/0/12/0 | 12 |  |
| Footer | 360 x 90 | 0, 710 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/24/16 |  |  |
| › Primary Button (C) | 328 x 53 | 16, 13 | 12 | #333333 |  | 16/16/16/16 |  |  |

### [A5 Products — search finds an arch](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=95-2813)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 478 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Product List | 328 x 156 | 16, 196 |  |  |  | 0 | 8 |  |

### [A6 Products — row swiped left (Del](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=96-1883)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 970 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 170 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 170, 0 |  |  |  |  |  |  |
| › › Sort (48dp tap area) | 110 x 48 | 218, 0 |  |  |  | 0 |  |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › › icon/search | 20 x 20 | 17, 16 |  |  |  |  |  |  |
| › › Placeholder | 203 x 17 | 49, 18 |  |  |  |  |  | 14 Regular #666666 |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › › Chip All 248 | 73 x 40 | 0, 0 | 999 | #262626 |  | 0/16/0/16 |  |  |
| › › Chip Running low 3 | 116 x 40 | 81, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Out of stock 2 | 116 x 40 | 205, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › › Chip Category | 103 x 40 | 329, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/12/0/16 | 4 |  |
| › › Chip Archived 3 | 97 x 40 | 440, 0 | 999 | #FFFFFF | 1 #BFBFBF | 0/16/0/16 |  |  |
| › Product List | 328 x 648 | 16, 196 |  |  |  | 0 | 8 |  |
| › › Swiped Row | 328 x 74 | 0, 0 | 12 |  |  |  |  |  |
| › › Product List Row (C) | 328 x 74 | 0, 82 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 164 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |
| › › Product List Row (C) | 328 x 74 | 0, 246 | 12 | #FFFFFF | 1 #D1D1D1 | 12/12/12/12 | 12 |  |

### [A7 Delete product? (after swipe → ](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=96-2091)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 970 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Product List | 328 x 648 | 16, 196 |  |  |  | 0 | 8 |  |
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Dialog (C) | 312 x 218 | 24, 291 | 20 | #FFFFFF |  | 24/24/24/24 | 12 |  |

### [A8a Swipe tip — start (row closed)](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=99-2196)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1042 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Swipe Tip | 328 x 56 | 16, 196 | 12 | #E6E6E6 |  | 4/4/4/16 | 12 |  |
| › Product List | 328 x 648 | 16, 268 |  |  |  | 0 | 8 |  |

### [A8b Swipe tip — row slides over](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=97-2104)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1042 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Swipe Tip | 328 x 56 | 16, 196 | 12 | #E6E6E6 |  | 4/4/4/16 | 12 |  |
| › Product List | 328 x 648 | 16, 268 |  |  |  | 0 | 8 |  |

### [A8c Swipe tip — row slides back](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=99-2274)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1042 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Swipe Tip | 328 x 56 | 16, 196 | 12 | #E6E6E6 |  | 4/4/4/16 | 12 |  |
| › Product List | 328 x 648 | 16, 268 |  |  |  | 0 | 8 |  |

## 4g · Reports

### [R1 Reports — stock report](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=162-3600)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 1054 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 280, 0 |  |  |  |  |  |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › › Option History | 158 x 40 | 4, 4 | 9 |  |  | 0 |  |  |
| › › Option Reports | 158 x 40 | 166, 4 | 9 | #FFFFFF |  | 0 |  |  |
| › Stock Report Card | 328 x 255 | 16, 136 | 12 | #FFFFFF | 1 #D1D1D1 | 16/0/8/0 | 4 |  |
| › › Head | 326 x 49 | 1, 17 |  |  |  | 0/16/8/16 | 4 |  |
| › › Row Category (C) | 326 x 56 | 1, 70 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row Products (C) | 326 x 56 | 1, 130 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row Stock as of (C) | 326 x 56 | 1, 190 |  |  |  | 0/12/0/16 | 8 |  |
| › Note | 328 x 16 | 16, 407 |  |  |  |  |  | 12 Regular #666666 |
| › Report List | 328 x 489 | 16, 439 | 12 | #FFFFFF | 1 #D1D1D1 | 0/16/0/16 | 0 |  |
| › › Report Row | 294 x 61 | 17, 1 |  |  | bottom 1 #E6E6E6 | 12/0/12/0 | 12 |  |
| › › › Product | 238 x 36 | 0, 12 |  |  |  | 0 | 4 | 14 Semi Bold #1A1A1A, then 12 Regular #666666 |
| › › › Stock | 44 x 17 | 250, 22 |  |  |  |  |  | 14 Bold #1A1A1A |
| › › Report Row | 294 x 61 | 17, 62 |  |  | bottom 1 #E6E6E6 | 12/0/12/0 | 12 |  |
| › › Report Row | 294 x 61 | 17, 123 |  |  | bottom 1 #E6E6E6 | 12/0/12/0 | 12 |  |

### [Version 1.1: R1b Reports — Create PDF](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=110-2048)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 634 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 45 | 0, 2 |  |  |  | 0 | 0 |  |
| › › Sync Icon (C) | 48 x 48 | 280, 0 |  |  |  |  |  |  |
| › History / Reports Switch | 328 x 48 | 16, 72 | 12 | #EBEBEB |  | 4/4/4/4 | 4 |  |
| › › Option History | 158 x 40 | 4, 4 | 9 |  |  | 0 |  |  |
| › › Option Reports | 158 x 40 | 166, 4 | 9 | #FFFFFF |  | 0 |  |  |
| › Stock Report Card | 328 x 271 | 16, 136 | 12 | #FFFFFF | 1 #D1D1D1 | 16/0/8/0 | 4 |  |
| › › Head | 326 x 65 | 1, 17 |  |  |  | 0/16/8/16 | 4 |  |
| › › Row Category (C) | 326 x 56 | 1, 86 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row Products (C) | 326 x 56 | 1, 146 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Row Stock as of (C) | 326 x 56 | 1, 206 |  |  |  | 0/12/0/16 | 8 |  |
| › Primary Button (C) | 328 x 53 | 16, 423 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Works offline. Archived  | 328 x 16 | 16, 492 |  |  |  |  |  | 12 Regular #666666 |

### [Version 1.1: R2 PDF preview — Print or Share](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=110-2202)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 614 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › PDF Page (A4) | 328 x 464 | 16, 8 |  | #FFFFFF | 1 #BFBFBF | 20/20/16/20 | 0 |  |
| › › My Shop: Stock repor | 153 x 17 | 21, 21 |  |  |  |  |  | 14 Bold #1A1A1A |
| › › 24 Dec 2026, 14:47 | 84 x 11 | 21, 38 |  |  |  |  |  | 9 Regular #666666 |
| › › All categories · 248 | 123 x 11 | 21, 49 |  |  |  |  |  | 9 Regular #666666 |
| › › PDF Header Row | 286 x 33 | 21, 60 |  |  | bottom 1 #D9D9D9 | 14/0/7/0 | 0 |  |
| › › PDF Row | 286 x 26 | 21, 93 |  |  | bottom 1 #D9D9D9 | 7/0/7/0 | 0 |  |
| › › PDF Row | 286 x 26 | 21, 119 |  |  | bottom 1 #D9D9D9 | 7/0/7/0 | 0 |  |
| › › PDF Row | 286 x 26 | 21, 145 |  |  | bottom 1 #D9D9D9 | 7/0/7/0 | 0 |  |
| › › Spacer | 100 x 135 | 21, 301 |  |  |  | 0 |  |  |
| › › Page 1 of 7 · Made w | 137 x 11 | 21, 436 |  |  |  |  |  | 9 Regular #666666 |
| › Scroll to see all 7 page | 134 x 16 | 113, 488 |  |  |  |  |  | 12 Regular #666666 |
| Footer | 360 x 93 | 0, 707 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/24/16 | 12 |  |
| › Print Button | 160 x 56 | 16, 13 | 12 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › › icon/printer | 20 x 20 | 47, 18 |  |  |  |  |  |  |
| › › Label | 37 x 21 | 75, 18 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Share Button | 157 x 53 | 188, 13 | 12 | #333333 |  | 16/16/16/16 | 8 |  |
| › › icon/share-2 | 20 x 20 | 42, 17 |  |  |  |  |  |  |
| › › Label | 45 x 21 | 70, 16 |  |  |  |  |  | 16 Semi Bold #FFFFFF |

### [Never build: R3 Share — Android's own menu (do ](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=110-2321)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 614 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › PDF Page (A4) | 328 x 464 | 16, 8 |  | #FFFFFF | 1 #BFBFBF | 20/20/16/20 | 0 |  |
| › Scroll to see all 7 page | 134 x 16 | 113, 488 |  |  |  |  |  | 12 Regular #666666 |
| Footer | 360 x 93 | 0, 707 |  | #FFFFFF | top 1 #D1D1D1 | 12/16/24/16 | 12 |  |
| › Print Button | 160 x 56 | 16, 13 | 12 | #FFFFFF | 1.5 #595959 | 16/16/16/16 | 8 |  |
| › Share Button | 157 x 53 | 188, 13 | 12 | #333333 |  | 16/16/16/16 | 8 |  |
| Scrim | 360 x 800 | 0, 0 |  | #000000 45% |  |  |  |  |
| Android share menu (system) | 360 x 189 | 0, 611 | 24/24/0/0 | #FFFFFF |  | 24/16/48/16 | 16 |  |
| › Stock report 2026-12-24. | 328 x 21 | 16, 24 |  |  |  |  |  | 16 Semi Bold #1A1A1A |
| › Apps | 328 x 80 | 16, 61 |  |  |  | 0 | push apart |  |

## 4h · Scanner, Help and small states

### [Version 1.1: S1 Scan barcode](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2332)

Background #292929

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 0/8/0/8 | 8 |  |
| › Close | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/x | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 232 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #FFFFFF |
| › Light | 48 x 48 | 304, 8 |  |  |  | 0 |  |  |
| › › icon/flashlight | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| Scan Area | 296 x 184 | 32, 264 | 16 | #4D4D4D | 3 #FFFFFF |  |  |  |
| Scan Line | 264 x 2 | 48, 355 |  | #FFFFFF |  |  |  |  |
| Hint | 328 x 19 | 16, 472 |  |  |  |  |  | 15 Regular #FFFFFF |
| Type it instead Button | 328 x 48 | 16, 704 | 12 |  | 1.5 #FFFFFF | 0/16/0/16 |  |  |
| › Label | 114 x 21 | 107, 14 |  |  |  |  |  | 16 Semi Bold #FFFFFF |

### [Version 1.1: S2 Scan — no product has this barc](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2349)

Background #292929

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 0/8/0/8 | 8 |  |
| › Close | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/x | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 232 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #FFFFFF |
| › Light | 48 x 48 | 304, 8 |  |  |  | 0 |  |  |
| › › icon/flashlight | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| Scan Area | 296 x 184 | 32, 264 | 16 | #4D4D4D | 3 #FFFFFF |  |  |  |
| Scan Line | 264 x 2 | 48, 355 |  | #FFFFFF |  |  |  |  |
| Bottom Sheet | 360 x 312 | 0, 488 | 24/24/0/0 | #FFFFFF |  | 12/16/32/16 | 16 |  |
| › Handle Row | 328 x 4 | 16, 12 |  |  |  | 0 |  |  |
| › › Handle | 36 x 4 | 146, 0 | 2 | #BFBFBF |  |  |  |  |
| › Header | 328 x 48 | 16, 32 |  |  |  | 0 | 0 |  |
| › › Title | 280 x 29 | 0, 10 |  |  |  |  |  | 22 Bold #1A1A1A |
| › › Close | 48 x 48 | 280, 0 |  |  |  | 0 |  |  |
| › Message | 328 x 19 | 16, 96 |  |  |  |  |  | 15 Regular #404040 |
| › Add product (C) | 328 x 53 | 16, 131 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Hint | 328 x 16 | 16, 200 |  |  |  |  |  | 12 Regular #666666 |
| › Scan again Button | 328 x 48 | 16, 232 | 12 |  | 1.5 #262626 | 0/16/0/16 |  |  |
| › › Label | 85 x 21 | 122, 14 |  |  |  |  |  | 16 Semi Bold #1A1A1A |

### [Version 1.1: S3 Scan — camera is off](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2380)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 499 | 0, 114 |  |  |  | 8/16/110/16 |  |  |
| › Empty State Card (C) | 328 x 381 | 16, 8 | 16 | #FFFFFF | 1 #D1D1D1 | 32/24/32/24 | 12 |  |

### [S4 Help & feedback](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2445)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 64 | 0, 50 |  |  |  | 8/16/8/8 | 8 |  |
| › Back | 48 x 48 | 8, 8 |  |  |  | 0 |  |  |
| › › icon/chevron-left | 24 x 24 | 12, 12 |  |  |  |  |  |  |
| › Title | 224 x 29 | 64, 18 |  |  |  |  |  | 22 Bold #1F1F1F |
| › Sync Icon (C) | 48 x 48 | 296, 8 |  |  |  |  |  |  |
| Content | 360 x 583 | 0, 114 |  |  |  | 8/16/110/16 | 16 |  |
| › Questions | 328 x 348 | 16, 8 | 12 | #FFFFFF | 1 #D1D1D1 | 0 | 0 |  |
| › › Question 1 (C) | 326 x 56 | 1, 1 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Answer 1 (open) | 326 x 66 | 1, 57 |  | #F7F7F7 |  | 12/16/16/16 |  |  |
| › › Question 2 (C) | 326 x 56 | 1, 123 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Question 3 (C) | 326 x 56 | 1, 179 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Question 4 (C) | 326 x 56 | 1, 235 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › › Question 5 (C) | 326 x 56 | 1, 291 |  |  | bottom 1 #E6E6E6 | 0/12/0/16 | 8 |  |
| › Primary Button (C) | 328 x 53 | 16, 372 | 12 | #333333 |  | 16/16/16/16 |  |  |
| › Hint | 328 x 32 | 16, 441 |  |  |  |  |  | 12 Regular #666666 |

### [S5 Button while waiting (all serve](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2519)

Background #F7F7F7, padding 0/0/34/0

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Top Bar | 360 x 44 | 0, 50 |  |  |  | 4/16/4/16 |  |  |
| › Top Controls | 188 x 36 | 156, 4 |  |  |  | 0 | 8 |  |
| Body | 360 x 616 | 0, 94 |  |  |  | 24/24/16/24 | 16 |  |
| › Logo (C) | 72 x 72 | 24, 24 | 20 | #404040 |  | 0 |  |  |
| › Heading | 312 x 61 | 24, 112 |  |  |  | 0 | 8 |  |
| › Phone Field | 312 x 79 | 24, 189 |  |  |  | 0 | 8 |  |
| › Primary Button / Loading (C) | 312 x 53 | 24, 284 | 12 | #333333 |  | 0 | 8 |  |
| › Alt Login | 312 x 48 | 24, 353 |  |  |  | 0 |  |  |
| Offline Note (C) | 312 x 56 | 24, 710 | 12 | #EBEBEB |  | 12/16/12/16 | 12 |  |

### [S6 Products — changes not synced](https://www.figma.com/design/A16y49I937FJZKYMOMFZlD/ReStock-App-Design?node-id=116-2562)

Background #F7F7F7

| Part | Size | x, y | Radius | Fill | Border | Padding | Gap | Text |
|---|---|---|---|---|---|---|---|---|
| Content | 360 x 970 | 0, 50 |  |  |  | 8/16/126/16 | 16 |  |
| › Header | 328 x 48 | 16, 8 |  |  |  | 0 | 0 |  |
| › Search | 328 x 52 | 16, 72 | 12 | #FFFFFF | 1 #D1D1D1 | 0/2/0/16 | 12 |  |
| › Filter Chips | 328 x 40 | 16, 140 |  |  |  | 0 | 8 |  |
| › Product List | 328 x 648 | 16, 196 |  |  |  | 0 | 8 |  |
