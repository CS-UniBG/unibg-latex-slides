#import "@preview/touying:0.8.0": *

#let mail(arg) = underline(text(rgb("#0097A7"), link("mailto:" + arg, arg)))

#let blue = rgb("#0A3964")
#let lightblue = rgb("#426EB0")
#let darkblue = rgb("#182642")
#let orange = rgb("#D36039")
#let white = rgb("#FFFFFF")
#let gray = rgb("#DDDDDD")
#let lightgray = rgb("#EEEEEE")

#let web-link(url, label) = underline(
  text(lightblue, link(url, label))
)
#let coloredtext(color, body) = text(fill: color, body)

#let fonts = ("Rubik")
#let title-size = 27pt

#let slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  let body = args.pos().at(0, default: none)

  let title = args.named().at("title", default: auto)

  if title == auto {
    title = utils.display-current-heading(level: 2)
  } else if title != none {
    self.store.title = title
  }

  touying-slide(self: self, {
    block(
      text(size: title-size, weight: "bold", fill: blue, title)
    )
    v(10pt)
    body
  })
})

#let new-section-slide(self: none, body) = touying-slide-wrapper(self => {
  touying-slide(self: self, config: config-page(fill: lightgray), {
    set align(center + horizon)
    text(35pt, blue, weight: "bold", utils.display-current-heading(level: 1))
  })
})

#let title-slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()

  touying-slide(
    self: self,
    config: config-page(fill: blue, margin: 0pt, footer: none),
    {
      place(top + left, dx: 2cm, rect(height: 0.3cm, width: 7.25cm, fill: orange))
      place(top + left, dx: 2cm, dy: 2cm, image("../assets/digip.svg", width: 13cm))

      place(top + left, dx: 2cm, dy: 7.15cm, block(width: 16cm, {
        text(35pt, weight: "bold", white)[#info.title]
        v(0pt)
        text(22pt, white)[#info.author]
        if info.email != none {
          v(0pt)
          text(18pt, white, mail(info.email))
        }
      }))

      if info.date != none {
        place(top + right, dx: -2cm, dy: 7.15cm, block(width: 6cm, align(left, text(fill: orange, info.date))))
      }
      place(top + right, dx: -2cm, dy: 10cm, block(width: 6cm, align(left, {
        if info.institution != none {
          text(lightblue, size: 12pt, "Institution")
          v(0pt)
          text(white, size: 10pt, info.institution)
          v(0pt)
        }
        if info.department != none {
          text(lightblue, size: 12pt, "Department")
          v(0pt)
          text(white, size: 10pt, info.department)
        }
      })))
    }
  )
})

#let slides(
  aspect-ratio: "4-3",
  handout: false,
  ..args,
  doc,
) = {
  set text(16pt, font: "Rubik", fill: darkblue)
  show: touying-slides.with(
    config-page(
      paper: "presentation-" + aspect-ratio,
      margin: (x: 2cm, y: 1.5cm),
      fill: white,
      footer-descent: 0pt,
      footer: {
        rect(fill: gray, height: 1.7cm, width: 100%, inset: (x: 2cm, y: 6pt))[
          #place(dx: -1.6cm, dy: -2pt, image("../assets/digip-blue.svg", width: 6.5cm))

          #align(right)[
            #move(dx: 10mm, dy: 3.5mm)[
              #context text(size: 12pt, fill:darkblue)[
                #utils.slide-counter.display()/#utils.last-slide-number
            ]
            ]
          ]
        ]
      },
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      slide-level: 2,
      handout: handout,
    ),
    // Set some defaults,
    config-info(
      date: none,
      email: none,
      institution: none,
      department: none,
    ),
    ..args,
  )

  title-slide()

  doc
}
