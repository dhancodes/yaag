# yaag — Year at a Glance

Your entire year on one sheet of A3, so you can stare at all 365 days at once and
feel appropriately small. LaTeX/TikZ, any year, no apps, no subscriptions, no
notifications.

- 12 rows (months) × 31 columns (days); each cell shows weekday initial and date
- Weekends shaded light grey; non-existent dates (e.g. Feb 30) shaded darker
- Leap years handled; weekdays computed in-document ([Sakamoto's
  algorithm](https://www.geeksforgeeks.org/dsa/tomohiko-sakamotos-algorithm-finding-day-week/),
  so any Gregorian year works
- Rows stretch to fill the page height

## Build

Default year (2049; set in `yaag.tex`):

```sh
pdflatex yaag.tex
```

Any other year, without editing the file:

```sh
pdflatex "\def\Year{2030}\input{yaag.tex}"
```

Output: `yaag.pdf`. Requires `tikz`, `xcolor`, `geometry`, `helvet`.

## Time travellers

Doesn't work for you. The Gregorian calendar only starts in October 1582, so
use years ≥ 1583. Earlier years render as proleptic Gregorian, which no one
actually used at the time.

Next update: December.

## Customise

- Default year: `\def\Year{2049}` on line 13
- Colours: `wk` (weekends), `nodate` (invalid dates)
- Paper/margins: `\documentclass[a3paper,landscape]` and `geometry` options
