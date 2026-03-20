#let accent = rgb(0x22, 0x44, 0x88)
#let soft = luma(92%)

// Render a numbered Q/A frame with two columns.
#let Frame(n, q, a) = [
  #grid(
    columns: (auto, 1fr),
    gutter: 12pt,
    [
      #text(size: 8pt, weight: "regular", fill: luma(55%))[#(str(n) + ".")]
    ],
    [
      #grid(
        columns: (1fr, 1fr),
        gutter: 16pt,
        [
          #align(left)[
            #q
          ]
        ],
        [
          #align(left)[
            #a
          ]
        ],
      )
    ],
  )
  #v(0.7em)
  #line(length: 100%, stroke: 0.35pt + luma(85%))
  #v(0.7em)
]
