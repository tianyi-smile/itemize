#set page(height: auto, margin: 15pt, width: 12cm)
#import "../../lib.typ" as el
#show: el.default-enum-list.with(
  auto-resuming: (false, true, false), // only resume the 2nd level enums
)
+ #lorem(2)
  + #lorem(2)
  + #lorem(2)
    + #lorem(2)
Paragraph
+ #lorem(2)
  + #el.item(fill: red) #lorem(2) resume
    + #lorem(2)
+ #lorem(2)
  + #el.item(fill: red) #lorem(2)
  + #lorem(2) resume
