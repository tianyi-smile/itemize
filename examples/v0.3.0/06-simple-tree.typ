#import "@preview/itemize:0.3.2" as el

#set page(height: auto, margin: 2em, width: 12cm)

#[
  // directory tree
  = Simple tree with branch markers
  #let space-width = 1em
  #let body-indent = 0.5em
  #let marker = box(width: space-width * 2)[├─]
  #let last-marker = box(width: space-width * 2)[└─]
  #let v-line = box(width: space-width)[│]
  #let folder = box(width: space-width)[\\]
  #let folder-flag = <itemize-dir-tree>
  #let inside-list-meta(yes) = [#metadata(yes)#folder-flag]
  #show: el.inline-list.with(
    body-indent: body-indent,
    tight-mode: "always-tight",
    tight-item-mode: "always-tight",
    label-format: it => {
      let marker-width = space-width * 2
      if it.level != 1 {
        h(-(marker-width + body-indent) * (it.level - 1))
        let parent = it.get
        for p in range(1, it.level) {
          let p-n = parent(i).n-last
          if p-n == 1 {
            h(space-width)
          } else {
            v-line
          }
          h(marker-width + body-indent - space-width)
        }
      }
      if it.n == it.n-last {
        last-marker
      } else {
        marker
      }
    },
    label-align: left,
    extra-content: (
      prefix: it => {
        if it.n == 1 {
          inside-list-meta(true)
        } else {
          inside-list-meta(false)
        }
      },
      suffix: it => {
        if it.n == it.n-last {
          inside-list-meta(false)
        }
      },
      first-line-suffix: it => context {
        let has-list = query(selector(metadata.where(label: folder-flag)).after(here())).first(default: none)
        if has-list != none and has-list.value {
          folder
        }
      },
    ),
  )
  #block()[
    root\\
    - src
      - components
        - Button.tsx
        - Modal.tsx
      - index.ts
      - styles.css
    - tests
      - unit
        - button.test.ts
    - .gitignore
    - package.json
    - README.md
  ]

]
