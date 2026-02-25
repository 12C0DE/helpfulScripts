
## How to move docs from side by side to vertically stacked
    - Right click on the divider and select ‘Rotate to right/left’
## How to find strings that contain more than a specific number of characters
Using regex in Search Mode

`^.{200,}`

`^` Asserts the start of the string.

`.`  Matches any character (except for a newline).

`{200,}` Specifies that the preceding character (which is . in this case) must appear 200 or more times.

## How to find RegEx that is DIFFERENT than `"legalentity": "KAE-M02529"`

`^\s"legalentity":\s"(?!KAE-M02529")[^"]",?\s$`
        
<b>What it does:</b>

`^\s*` start of line (allow leading spaces). 

`"legalentity":\s*"` matches the literal key and opening quote of the value. 

`(?!KAE-M02529")` negative lookahead: ensures the value is not KAE-M02529.

`[^"]*"` consumes the rest of the quoted value (anything up to the next "). 

`,?\s*$` optional trailing comma and spaces, then end of line.
