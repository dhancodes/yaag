// Year at a Glance -- works for any year.
// Change the default below, or override from the command line:
//   typst compile --input year=2030 yaag.typ

#let year = int(sys.inputs.at("year", default: "2049"))  // <-- default year

#let wk = luma(88%)
#let nodate = luma(78%)
#let months = ("JAN", "FEB", "MAR", "APR", "MAY", "JUN",
               "JUL", "AUG", "SEP", "OCT", "NOV", "DEC")

#set page(paper: "a3", flipped: true, margin: 12mm)
#set text(font: "TeX Gyre Heros", size: 10pt)

#let leap = calc.rem(year, 4) == 0 and (calc.rem(year, 100) != 0 or calc.rem(year, 400) == 0)
#let ndays = (31, if leap { 29 } else { 28 }, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31)

#let day(m, d) = {
  if d > ndays.at(m - 1) { return table.cell(fill: nodate)[] }
  let dw = datetime(year: year, month: m, day: d).weekday()  // 1 = Monday
  table.cell(
    fill: if dw >= 6 { wk } else { white },
    inset: 1mm,
    [#text(size: 5pt, "MTWTFSS".at(dw - 1))#h(0.15em)#d],
  )
}

#text(size: 17pt, weight: "bold")[#year Year at a Glance]
#v(5mm, weak: true)

#table(
  columns: (17mm,) + (1fr,) * 31,
  rows: ((273mm - 16mm) / 12,) * 12,
  stroke: 0.3pt,
  inset: 0pt,
  ..range(1, 13).map(m => (
    table.cell(inset: (top: 2mm), align: center, strong(months.at(m - 1))),
    ..range(1, 32).map(d => day(m, d)),
  )).flatten()
)
