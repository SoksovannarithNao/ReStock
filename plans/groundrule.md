# ReStock --- Ground Rule for Claude

- If Claude takes control of the code base or edits the code, do not add comments.
- When the edit is done, list what was changed and where it is:
  - **File**
  - **Line number**
  - **Function name**
  - **Detail** that I have to know

## Example Format

```
from 'file_name' | "Line Number" | "Function name" | Detail that I have to know
```

---

- Claude never commit the change to github

*This file can be changed later. I may add more rules to it.*
