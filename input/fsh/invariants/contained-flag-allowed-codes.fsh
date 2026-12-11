Invariant: contained-flag-allowed-codes
Description: "Contained Flag resources must not use the code canUseShortNotice, and each code may only occur once."
* severity = #error
* expression = "contained.ofType(Flag).code.coding.where(code = 'canUseShortNotice').empty() and contained.ofType(Flag).code.coding.code.isDistinct()"