#let accent = rgb(0x22, 0x44, 0x88)
#let soft = luma(92%)

// Render a numbered Q/A frame with two columns.
#let Frame(q, a) = context {
  counter("frame").step()
  let frame_num = counter("frame").get().first() + 1
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 12pt,
      [
        #text(size: 8pt, weight: "regular", fill: luma(55%))[#(str(frame_num) + ".")]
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
}
