/// Lay out a slide in panes: `left` and `right` side by side, `bottom` under
/// them on the full width. Every pane is optional; when only one of `left` and
/// `right` is given, it takes the full width.
///
/// ```typ
/// #panes(
///   left: [Text],
///   right: image("media/figure.png", height: 80%),
///   bottom: [Conclusion],
/// )
/// ```
///
/// - left (content, none): The left pane.
/// - right (content, none): The right pane.
/// - bottom (content, none): The bottom pane.
/// - columns (array): Widths of the left and right panes.
/// - height (auto, length, fraction): Height of the left and right panes. Use
///   `1fr` to fill the slide, which pushes `bottom` to the end of the slide and
///   makes relative heights (`height: 80%`) in the panes relative to the slide.
/// - bottom-height (auto, length, fraction): Height of the bottom pane. Use `1fr`
///   to fill the space left under the other panes; relative heights in the
///   bottom pane are then relative to that space.
/// - align (array): Alignments of the left and right panes.
/// - gutter (length): Space between the panes.
/// -> content
#let panes(
  left: none,
  right: none,
  bottom: none,
  columns: (1fr, 1fr),
  height: auto,
  bottom-height: auto,
  align: (auto, auto),
  gutter: 1em,
) = {
  let sides = (left, right).zip(columns, align).filter(p => p.at(0) != none)
  let cells = sides.map(((body, _, alignment)) => grid.cell(
    align: alignment,
    body,
  ))
  let rows = if sides.len() > 0 { (height,) } else { () }
  if bottom != none {
    cells.push(grid.cell(colspan: calc.max(sides.len(), 1), bottom))
    rows.push(bottom-height)
  }

  grid(
    columns: if sides.len() == 2 { columns } else { (1fr,) },
    rows: rows,
    gutter: gutter,
    ..cells,
  )
}

/// Center `body` horizontally, and vertically a bit above the exact center,
/// which tends to look too low. Needs a container with a fixed or `1fr` height,
/// such as a pane of `panes`.
///
/// - body (content): The content to center.
/// - above (ratio): Share of the free vertical space left above `body`. `50%`
///   is the exact center (same as `horizon`); smaller values move `body` up.
/// -> content
#let optical-center(body, above: 25%) = {
  set align(center + top)
  v(above / 100% * 1fr)
  block(spacing: 0pt, body)
  v((100% - above) / 100% * 1fr)
}

/// Place `body` at a position measured from the top-left corner of the page,
/// wherever the call is made.
///
/// - dx (length, ratio, relative): Distance from the left edge of the page.
///   Percentages are relative to the page width.
/// - dy (length, ratio, relative): Distance from the top edge of the page.
///   Percentages are relative to the page height.
/// - body (content): The content to place.
/// -> content
#let place-on-page(dx: 0pt, dy: 0pt, body) = context {
  let resolve(value, total) = {
    let value = value + 0% + 0pt
    value.ratio * total + value.length
  }
  let pos = here().position()
  box(place(
    dx: resolve(dx, page.width) - pos.x,
    dy: resolve(dy, page.height) - pos.y,
    block(width: page.width, height: page.height, body),
  ))
}
