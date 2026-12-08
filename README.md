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

## For Time travellers

The Gregorian calendar only starts in October 1582, so use years ≥ 1583. Earlier
years render as proleptic Gregorian, which no one actually used at the time (and
1582 still shows the ten days, 5–14 Oct, that never happened).

Adoption was staggered over 340 years. Local date of the switch (Julian → Gregorian):

| When | Where |
|---|---|
| 4 Oct → 15 Oct 1582 | Spain, Portugal, Papal States, most Italian states, Polish–Lithuanian Commonwealth (first) |
| Dec 1582 | France, Spanish Netherlands, Holland, Zeeland, Lorraine |
| 1583–1584 | Catholic German states, Austria, Catholic Switzerland |
| 1587 | Hungary |
| 1700 | Protestant Germany, Denmark–Norway, Protestant Netherlands and Switzerland |
| 1752 | Britain and its colonies (incl. North America): 2 Sep → 14 Sep |
| 1753 | Sweden and Finland |
| 1873 | Japan |
| 1912–1929 | China (republic 1912; nationwide 1929) |
| 1916 | Bulgaria |
| 1918 | Russia (31 Jan → 14 Feb), Estonia |
| 1919 | Serbia/Yugoslavia, Romania |
| 1923 | Greece (last in Europe) |
| 1926 | Turkey |

Safe everywhere, no doubt: any year ≥ 1927. Every Julian-calendar country has
switched by then. (Iran, Afghanistan, Ethiopia, Nepal and, until 2016, Saudi
Arabia keep other official calendars alongside, but use Gregorian
internationally.) Safe for most of Europe: ≥ 1753. Safe for Spain, Portugal
and Italy: ≥ 1583.

Weekdays are unaffected by the switch (Thu 4 Oct 1582 was followed by Fri 15
Oct); only the date labels jumped.

## Customise

- Default year: `\def\Year{2049}` on line 13
- Colours: `wk` (weekends), `nodate` (invalid dates)
- Paper/margins: `\documentclass[a3paper,landscape]` and `geometry` options

Next update: December.
