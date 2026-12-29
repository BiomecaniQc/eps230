// Extract the plain text of a content, including nested elements
#let _to-plain-text(body) = {
  if body == none { "" } else if type(body) != content {
    str(body)
  } else if body.has("text") { _to-plain-text(body.text) } else if body.has(
    "children",
  ) { body.children.map(_to-plain-text).join(default: "") } else if body.has(
    "child",
  ) { _to-plain-text(body.child) } else if body.has("body") {
    _to-plain-text(body.body)
  } else if body.func() == smartquote {
    if body.at("double", default: true) { "\"" } else { "'" }
  } else if body == [ ] or body.func() in (linebreak, parbreak) { " " } else {
    ""
  }
}


// Validate the extra content and return an array with the extra content of each
// lecture, in the same order as `lectures`. The extra content is a dictionary of
// `"Lecture title": (right: content, bottom: content)`, where both panes are
// optional. Lectures without extra content get an empty dictionary.
#let prepare-extra-content(lectures, extra-content) = {
  let titles = lectures.map(l => _to-plain-text(l.title))
  let valid-panes = ("right", "bottom")
  for (title, panes) in extra-content {
    assert(
      title in titles,
      message: "Invalid extra-content: \""
        + title
        + "\". Valid titles are: "
        + titles.join(", "),
    )
    assert(
      type(panes) == dictionary and panes.keys().all(k => k in valid-panes),
      message: "Invalid extra-content for \""
        + title
        + "\": expected a dictionary with the keys: "
        + valid-panes.join(", "),
    )
  }
  titles.map(title => extra-content.at(title, default: (:)))
}


// Fade rectangular regions of `body`, as `#pause` does for the content still to
// come, to reveal a figure step by step without modifying its source file. Each
// region is `(x0, y0, x1, y1)`, in fractions (0 to 1) of the size of `body`.
// Regions must not overlap; an empty array shows everything. `alpha` is what
// remains visible of them: 15% is the same as `#pause`, 0% hides them completely.
#let fade-regions(body, regions, alpha: 15%) = layout(size => {
  let measured = measure(body, width: size.width, height: size.height)
  let bleed = 3pt // Strokes stick out a bit from the figure
  // Position in the figure, with the bleed added on its outer edges only
  let resolve(value, total) = {
    if value <= 0 { -bleed } else if value >= 1 { total + bleed } else {
      value * total
    }
  }

  block(width: measured.width, height: measured.height, {
    place(top + left, block(width: size.width, height: size.height, body))
    for region in regions {
      let (x0, y0, x1, y1) = region
      let (x0, x1) = (x0, x1).map(x => resolve(x, measured.width))
      let (y0, y1) = (y0, y1).map(y => resolve(y, measured.height))
      place(top + left, dx: x0, dy: y0, rect(
        width: x1 - x0,
        height: y1 - y0,
        fill: page.fill.transparentize(alpha),
      ))
    }
  })
})
