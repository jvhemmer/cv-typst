// Define colors
#let slateblue = rgb(17%, 22%, 34%)

// Define commands
#let sqbullet = [ // Square bullet used in the preamble
  #h(0.5em, weak: true)
  #box(
    baseline: -0.15em,
    square(size: 0.3em, fill: black),
  )
  #h(0.5em, weak: true)
]

// Define font sizes and spacing
#let title_fontsize = 20pt
#let head_fontsize = 15pt
#let text_fontsize = 10pt
#let spacing = 65% * 10pt // Roughly singlespace (exaclty 0.65em)

// Define the CV template itself
#let cv_template(doc) = [
  #set page(
    paper: "us-letter",
    margin: 1in,
  )
  #set text(font: "Libertinus Serif", size: text_fontsize)

  // Define the style of the name
  #show title: set text(
    fill: slateblue,
    size: title_fontsize,
    weight: "bold",
  )
  #show title: set block(
    below: spacing,
  )

  // Sort of single spacing
  #set par(spacing: spacing)

  // Headings
  #show heading.where(level: 1): it => block(
    below: spacing,
    text(fill: slateblue, size: head_fontsize, weight: "bold")[
      #it.body
      #h(spacing)
      #box(
        width: 1fr,
        move(
          dy: -0.25em,
          line(length: 100%, stroke: 1pt + slateblue),
        ),
      )
    ],
  )

  #doc
]

#let publications(..entries) = [
  #v(spacing)
  #grid(
    columns: (50pt, 1fr),
    column-gutter: 1em,
    row-gutter: 1.5em,
    align: (center, left + top),
    fill: (x, y) => if x == 0 { slateblue.lighten(90%) } else { none },
    ..entries
  )
  // #show grid.cell.where(x: 0): set fill(rgb("#eef2ff"))
]

#let publication_entry(year, body) = (
  [*#year*],
  [#body],
)
