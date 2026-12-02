// style.typ: the look of the Algebra 1 notes, on top of greenbook. It follows
// companion/style.tex of "Linear Algebra in Depth", so that the notes and the
// book read alike. Each lecture imports this file instead of the package:
//
//   #import "../style.typ": *
//
// and main.typ applies the rules once, after greenbook:
//
//   #show: greenbook.with(..)
//   #show: notes-rules
//
// What is local to the notes (everything else is greenbook's):
//   - definitions, theorems, lemmas, propositions, corollaries, examples,
//     non-examples and computations share one counter in each chapter, so
//     "3.14" is found between "3.13" and "3.15" whatever kind of box it is;
//   - proposition and corollary are framed like theorems, with the name in
//     the margin (greenbook sets them plain);
//   - computation: a worked calculation, the example box with a green tab;
//   - knowcold: what to recall without looking, at the end of a chapter;
//   - para: a small run-in heading inside a section;
//   - more air around displays, lists and tables (notes-rules).

#import "@local/greenbook:0.1.0": *

// The looks of the boxes, as in greenbook's boxes.typ (the package does not
// export them, so they are repeated here; keep them in step with it).
#let _margin-label(c, label, base, top-inset, right-inset, fill: black) = place(
  top + left, dx: 100% + right-inset + L.labelsep, dy: base - top-inset,
  box(width: L.labelw, text(..c.roles.thmlabel, fill: fill, top-edge: "baseline", bottom-edge: "baseline",
    hyphenate: false, label)),
)
#let _framed(c, label, title, body, breakable, fill: white, stroke: 0.8pt + black, italic: false) = block(
  width: 100%, breakable: breakable, fill: fill, stroke: stroke, radius: 4pt,
  inset: (x: 10pt, top: 8pt, bottom: 8pt), above: 15pt, below: 12pt,
  {
    _margin-label(c, label, 16.3pt, 8pt, 10pt)
    if title != none { block(below: 0.8em, sticky: true, text(..c.roles.thmnote, title)) }
    if italic { emph(body) } else { body }
  },
)
#let _tabbed(c, label, title, body, breakable, ink, paper) = block(
  width: 100%, breakable: breakable, fill: paper, radius: 1.5pt,
  stroke: (top: 1.2pt + ink, left: 1.2pt + ink),
  inset: (left: 10pt, right: 10pt, top: 2.4pt, bottom: 11pt), above: 16pt, below: 14pt,
  {
    let tab = text(..c.roles.tab, fill: gbpaper, label)
    let tabw = measure(tab).width
    place(top + left, dx: -10pt - 0.6pt, dy: -2.4pt - 0.6pt, box(
      width: tabw + 16pt, height: 17pt, fill: ink, radius: (top-left: 1.5pt, bottom-right: 1.5pt),
      inset: (left: 8pt), place(top + left, dy: 12pt, text(top-edge: "baseline", bottom-edge: "baseline", tab)),
    ))
    set par(spacing: 0.62em + 0.4 * 13.2pt)
    block(below: 0pt, grid(
      columns: (tabw + 16pt + 9pt - 10pt, 1fr),
      box(height: 17pt - 2.4pt),
      if title != none {
        pad(top: 12pt - 2.4pt, text(..c.roles.examplenote, fill: black, top-edge: "baseline", title))
      },
    ))
    v(7pt)
    body
  },
)
#let _make(kind, supplement, look) = (breakable: auto, ..args) => {
  let p = args.pos()
  let (title, body) = if p.len() == 2 { (p.at(0), p.at(1)) } else { (none, p.at(0)) }
  figure(kind: kind, supplement: supplement, numbering: by-chapter, outlined: false, context {
    let c = gb-config.get()
    // boxes are kept whole by default, so that a tab or a title is never left
    // alone at the foot of a page; pass breakable: true for a very long one
    let br = if breakable == auto { false } else { breakable }
    let label = [#supplement #counter(figure.where(kind: kind)).display(by-chapter)]
    if look == "theorem" { _framed(c, label, title, body, br) }
    else if look == "definition" { _framed(c, label, title, body, br, fill: gbdefpaper, stroke: 0.6pt + slategreen) }
    else if look == "example" { _tabbed(c, label, title, body, br, c.accent, gbpaper) }
    else if look == "nonexample" { _tabbed(c, label, title, body, br, gbplum, gbplumpaper) }
  })
}

// ---- boxes on one counter
#let theorem = _make("gb-theorem", [Theorem], "theorem")
#let lemma = _make("gb-theorem", [Lemma], "theorem")
#let proposition = _make("gb-theorem", [Proposition], "theorem")
#let corollary = _make("gb-theorem", [Corollary], "theorem")
#let definition = _make("gb-theorem", [Definition], "definition")
#let example = _make("gb-theorem", [Example], "example")
#let nonexample = _make("gb-theorem", [Non-example], "nonexample")

/// A worked computation: the example box, with its tab in the second green.
/// `#computation[Title][Body]` or `#computation[Body]`.
#let computation(breakable: auto, ..args) = {
  let p = args.pos()
  let (title, body) = if p.len() == 2 { (p.at(0), p.at(1)) } else { (none, p.at(0)) }
  figure(kind: "gb-theorem", supplement: [Computation], numbering: by-chapter, outlined: false,
    context {
      let c = gb-config.get()
      let br = if breakable == auto { c.breakable } else { breakable }
      let label = [Computation #counter(figure.where(kind: "gb-theorem")).display(by-chapter)]
      _tabbed(c, label, title, body, br, hkgreen, gbpaper)
    })
}

/// What should be known without looking: a framed box with "Know cold" in
/// the margin, small type, at the end of a chapter.
#let knowcold(body) = context {
  let c = gb-config.get()
  block(width: 100%, breakable: false, stroke: 0.8pt + slategreen, radius: 4pt,
    inset: (x: 10pt, top: 9pt, bottom: 9pt), above: 22pt, below: 14pt, {
      _margin-label(c, [Know cold], 16.3pt, 9pt, 10pt)
      set text(size: 9pt)
      set par(first-line-indent: 0pt)
      set list(spacing: 0.7em)
      body
    })
}

/// A small run-in heading at the start of a paragraph, as \para in the book:
/// `#para[Why it works.] The first paragraph ...`. The paragraph is not
/// indented.
#let para(title) = context {
  let c = gb-config.get()
  parbreak()
  block(above: 14pt, below: 0pt, sticky: true, none)
  text(font: c.families.sans, weight: 500, size: 9.5pt, fill: gbheading, title)
  h(0.6em)
}

/// A defined term, where it is defined.
#let vocab(body) = emph(body)

/// A short line of text set off in the middle of the page, framed: a slogan
/// worth remembering.
#let slogan(body) = align(center, block(above: 12pt, below: 12pt, stroke: 0.5pt + slategreen,
  radius: 2pt, inset: (x: 10pt, y: 7pt), body))

/// The date (and number) of a lecture, in the margin next to its heading.
#let lecture(n, date) = note[#text(fill: gbheading)[Lecture #n]\ #date]

// ---- spacing and the parts of the page
#let notes-rules(body) = {
  // references: "Chapter 3", "Section 3.2"
  show heading.where(level: 1): set heading(supplement: [Chapter])
  show heading.where(level: 2): set heading(supplement: [Section])
  // displayed maths stands apart from the text around it
  show math.equation.where(block: true): set block(above: 11pt, below: 11pt)
  // lists: a little air between items and a narrower indent, parts cited
  // as (a), (b), ... as in the book
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.85em)
  set enum(indent: 0.2em, body-indent: 0.6em, spacing: 0.85em, numbering: "(a)")
  show list: set block(above: 10pt, below: 10pt)
  show enum: set block(above: 10pt, below: 10pt)
  // tables: rules above and below and under the head, no grid
  set table(stroke: (x, y) => if y == 0 { (bottom: 0.4pt) }, inset: (x: 6pt, y: 5pt))
  show table: it => block(stroke: (top: 0.8pt, bottom: 0.8pt), it)
  show figure.where(kind: table): set block(above: 14pt, below: 14pt)
  // matrices a little more open
  set math.mat(row-gap: 0.45em, column-gap: 0.7em)
  set math.vec(gap: 0.35em)
  body
}
