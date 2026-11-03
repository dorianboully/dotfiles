// Modèle de sujets de contrôle et de TD.
#import "@preview/theorion:0.4.1": make-frame
#import "proof.typ": proof as manual-proof, qed
#import "@preview/itemize:0.2.0" as el

// La largeur pleine centre les équations en bloc sur la ligne même quand le
// texte de l'énoncé est court.
#let render-exercise(prefix: none, title: "", full-title: auto, body) = block(
  width: 100%, breakable: true, above: 1.9em, below: 1.9em,
  {
  strong(prefix)
  if title != "" and title != none { [ (#title)] }
  [. ]
  body
  },
)

#let (exercise-counter, exercise-box, exercise, show-exercise) = make-frame(
  "exam-exercise",
  (fr: "Exercice", en: "Exercise"),
  inherited-levels: 0,
  numbering: "1",
  render: render-exercise,
)

// Preuve non numérotée : titre en italique, corps en romain et carré final.
#let proof(title: (fr: "Démonstration", en: "Proof"), qed: sym.square.stroked, body) = block(
  breakable: true, above: 0.8em, below: 0.8em,
  manual-proof(title: title, qed: qed, body),
)

// Alias conservé pour les documents utilisant l'ancienne interface.
#let solution = proof.with(title: "Solution")

// Reprise explicite d'une liste interrompue par un paragraphe.
#let resume = el.resume

// Étiquette imprimée personnalisée ; le label Typst reste utilisable pour @ref.
// Comme une équation numérotée native, cette équation avance le compteur.
#let equation(tag: auto, body) = {
  if tag == auto {
    math.equation(block: true, numbering: n => numbering("(1)", n), body)
  } else {
    math.equation(block: true, numbering: _ => [(#tag)], body)
  }
}

#let examen(
  title: none,
  header-left: none,
  header-right: none,
  lang: "fr",
  paper: "a4",
  margin: (x: 2cm, y: 2cm),
  size: 11pt,
  font: "New Computer Modern",
  math-font: "New Computer Modern Math",
  title-size: 1.35em,
  title-gap: 1.6em,
  item-spacing: 0.95em,
  equation-numbering: "(1)",
  number-all-equations: false,
  body,
) = {
  set document(title: if title == none { "" } else { title })
  set page(paper: paper, margin: margin, numbering: "1")
  set text(lang: lang, font: font, size: size)
  set par(justify: true, first-line-indent: 0pt, leading: 0.62em, spacing: 0.8em)
  show math.equation: set text(font: math-font)

  // « a / b » devient une fraction horizontale en ligne. « a slash b »
  // reste utilisable. Les équations en bloc gardent les tailles natives.
  show math.equation.where(block: false): set math.frac(style: "horizontal")

  set enum(
    numbering: (..numbers) => {
      let ns = numbers.pos()
      if ns.len() == 1 { numbering("1.", ns.last()) }
      else { numbering("a)", ns.last()) }
    },
    full: true, indent: 0pt, body-indent: 0.5em, spacing: item-spacing,
  )
  show: el.config.ref.with(supplement: none, full: true, numbering: "1.a")
  show: el.default-enum.with(
    indent: 0pt,
    item-spacing: item-spacing,
    auto-resuming: auto,
  )

  // Numérotation continue, indépendante des exercices et des sections.
  // Par défaut, seules les équations munies d'un label sont numérotées.
  // Une fonction conserve la ponctuation dans les références natives ;
  // Typst retire les parenthèses des formats fournis comme chaînes.
  let equation-format = if type(equation-numbering) == str {
    (..ns) => numbering(equation-numbering, ..ns)
  } else { equation-numbering }
  set math.equation(supplement: none, numbering: if number-all-equations { equation-format } else { none })
  show: content => context {
    let labels = query(math.equation.where(block: true))
      .filter(it => it.has("label"))
      .map(it => it.label)
    if labels.len() == 0 { return content }
    let labelled = selector(labels.first()).or(..labels.slice(1))
    show labelled: set math.equation(numbering: equation-format)
    content
  }
  show: show-exercise

  // Deux blocs alignés sur la première ligne, puis titre centré en gras.
  block(breakable: false, {
    if header-left != none or header-right != none {
      grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        align: (left, right),
        if header-left == none { [] } else { header-left },
        if header-right == none { [] } else { header-right },
      )
      if title != none { v(title-gap) }
    }
    if title != none {
      align(center, text(size: title-size, weight: "bold", title))
    }
  })
  if title != none or header-left != none or header-right != none { v(1.1em) }
  body
}

// Alias pour conserver la convention #show: doc.with(...).
#let doc = examen
