#set page(height: auto, margin: 15pt, width: 12cm)
#import "../../lib.typ" as el
#show: el.default-enum-list.with(
  extra-content: (
    first-line-prefix: text(fill: red)[Prefix],
    first-line-suffix: text(fill: blue)[Suffix],
    first-line-append: [#line()],
  ),
  body-format: (inner: (stroke: red)),
)
+ #el.item(fill: blue) First Line

  #lorem(5)
+ #rect() // no first line
  #lorem(2)
+ #el.item(extra-content: (first-line-append: text(fill: purple)[#sym.suit.stroked])) First Line

  Second Line
