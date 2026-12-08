# yaag — Year at a Glance

Your entire year on one sheet of A3, so you can stare at all 365 days at once and
feel appropriately small. Typst, any year, no apps, no subscriptions, no
notifications.

- Leap years and weekdays handled by Typst's `datetime`, so any Gregorian year works

## Build

Default year (2049; set in `yaag.typ`):

```sh
typst compile yaag.typ
```

Any other year, without editing the file:

```sh
typst compile --input year=2030 yaag.typ
```

Output: `yaag.pdf`. Requires Typst and the TeX Gyre Heros font.

## Prebuilt PDFs

`calendars/yaag-<year>.pdf`. The calendar updates automatically every December:
a GitHub Action builds next year's calendar on Dec 1 and commits it to the repo.

To build a different year yourself, change the `year` input (see Build) and
run `typst compile`, or run the Action manually from the Actions tab with the `year`
input.

## Time travellers, read this first

Warranty void before October 1582. The Gregorian calendar only exists from
then on, so bring your own year ≥ 1583. Earlier years render as proleptic
Gregorian, a calendar nobody was using at the time, and 1582 still prints the
ten days (5–14 Oct) that the Pope deleted.

Nobody switched on the same day, so your landing date matters (Julian → Gregorian):

| When | Where |
|---|---|
| Oct 1582 | Spain, Portugal, Italy, Poland (first) |
| Dec 1582 | France, Low Countries (Catholic) |
| 1583–87 | Austria, Catholic Germany, Hungary |
| 1700 | Protestant Germany, Denmark, Norway |
| 1752 | Britain and colonies, incl. India  |
| 1753 | Sweden |
| 1873 | Japan |
| 1912–29 | China |
| 1916–19 | Bulgaria, Russia, Balkans |
| 1923 | Greece |
| 1926 | Turkey (last call) |

Safe everywhere: any year ≥ 1927. Every Julian-calendar country has switched by
then. (Iran, Afghanistan, Ethiopia, Nepal and, until 2016, Saudi Arabia keep
other official calendars alongside, but use Gregorian internationally.) Safe
for most of Europe: ≥ 1753. Safe for Spain, Portugal and Italy: ≥ 1583.

## Customise

- Default year: `default: "2049"` in `yaag.typ`
- Colours: `wk` (weekends), `nodate` (invalid dates)
- Paper/margins: `#set page(...)`; row height assumes A3 landscape with 12mm margins
