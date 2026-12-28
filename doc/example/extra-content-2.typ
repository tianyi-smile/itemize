#set page(height: auto, margin: 15pt, width: 12cm)
#import "../../lib.typ" as el
#show: el.default-enum-list.with(
  extra-content: (
    prefix: (
      {
        set par(first-line-indent: 2em) // so `prefix` will be the first line
        text(size: 2em, emph[Prefix])
      },
      none,
    ),
    first-line-prefix: strong[First-Line-Prefix],
    first-line-suffix: text(orange)[suffix],
    first-line-append: text(blue)[append],
  ),
  body-format: (inner: (stroke: red)),
  first-line-inset: 2em,
)
+ #lorem(2)
+ #circle()
  #lorem(2)
