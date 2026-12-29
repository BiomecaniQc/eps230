#let summable-table(
  unit: [],
  total-label: [*Total*],
  headers,
  table-fn: table,
  ..rows,
) = {
  let rows = rows.pos()
  let total = rows.map(r => r.at(1)).sum(default: 0)

  align(center, table-fn(
    columns: (auto, auto),
    align: center,
    ..headers,
    ..rows.map(((label, value)) => (label, [#value#unit])).flatten(),
    total-label,
    [*#total#unit*],
  ))
}
