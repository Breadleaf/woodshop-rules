#let TODAY = (
  datetime.today().display("[month repr:long] [day], [year repr:full]")
)

#set page(paper: "us-letter", margin: 0.5in, footer: align(center, [
  _ Last Updated: #TODAY _
]))

#show link: underline

#let monthYear(month, year) = datetime(day: 1, month: month, year: year)

#text("Hello")
