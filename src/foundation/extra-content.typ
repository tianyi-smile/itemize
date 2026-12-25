#import "../util/parse-args.typ": *

#let extra-keys = (
  "prefix",
  "suffix",
  "first-line-prefix",
  "first-line-suffix",
  "first-line-append",
)

// #let parse-extra-content(
//   extra-content,
//   level,
//   ..args,
// ) = {
//   let extra
// }

#let get-extra-content(
  extra-content,
  elem-extra-content,
  item-extra-content,
  rel-level,
  curr-level,
  level-item,
  args-with-tags,
  args-with-tags-item,
) = {
  let verfiy(e) = if e not in (none, auto, (), (:)) {
    assert(
      type(e) == dictionary,
      message: "`extra-content` must be a dictionary with the following keys: "
        + extra-keys.map(it => "`" + it + "`").join(", ", last: " and ")
        + "."
        + "\nBut found: "
        + repr(e),
    )
  }

  verfiy(extra-content)
  verfiy(elem-extra-content)

  let extra = parse-format-with(extra-content, rel-level, ..args-with-tags, fmt-args: extra-keys)
  let extra-e = parse-format-with(elem-extra-content, curr-level, ..args-with-tags, fmt-args: extra-keys)
  let extra-item = n => {
    let _extra = item-extra-content(n)
    verfiy(_extra)
    parse-format-with(
      _extra,
      level-item(n),
      ..args-with-tags-item,
      fmt-args: extra-keys,
    )
  }
  return (n, ..more-args) => (
    extra(n, ..more-args) + (extra-e)(n, ..more-args) + extra-item(n)(n, ..more-args)
  )
}
