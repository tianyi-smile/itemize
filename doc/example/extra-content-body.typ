#set page(height: auto, margin: 15pt, width: 12cm)
#import "../../lib.typ" as el
#show: el.default-enum-list.with(
  extra-content: (
    prefix: ([Prefix], none),
    first-line-suffix: [First Line Prefix],
  ),
)
#let v-line(color) = box(height: 1em, stroke: (left: color + 2pt), width: 1pt)
#show: el.default-enum-list.with(
  extra-content: (
    prefix: (v-line(red), v-line(blue), none),
    suffix: (v-line(red), v-line(blue), none),
  ),
  body-format: (inner: (stroke: red, inset: 5pt)),
)
+ #lorem(2)
  + #lorem(2)

    #lorem(2)
  #lorem(2)
+ #lorem(2)
  + #lorem(2)
    + #lorem(2)
    #lorem(2)
+ #lorem(2)
