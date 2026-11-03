#import "@local/examen:0.1.0": *

#show: examen.with(
  header-left: [#smallcaps[Sorbonne Université, L3 maths]],
  header-right: [UL3MA236, 2026–2027],
  title: [CC 1 — Équations différentielles],
)

#exercise(title: [Un problème de Cauchy])[
  On considère le problème
  $ cases(x'(t) = x(t)/2, x(0) = 1). $ <eq:cauchy>
  + Résoudre @eq:cauchy. <q:resolution>
    + Donner l'expression de la solution.
    + Préciser son intervalle de définition. <q:intervalle>
  + Calculer $x'(0) = 1/2$.

  On étudie maintenant le comportement de cette solution.

  #resume()
  + Déterminer sa limite lorsque $t$ tend vers $+infinity$.
] <exo:cauchy>

#proof(title: "Solution")[
  La solution de @eq:cauchy est $x(t) = exp(t/2)$, définie sur $RR$.
]

#proof(title: [Indication pour la question @q:resolution])[
  Séparer les variables. Pour la question @q:intervalle, utiliser
  l'expression obtenue dans l'@exo:cauchy.
]

#exercise[
  Étudier la fonction définie par
  $ f(t, x) = cases((t + 1)/(1 + x^2) & "si" x != 0, 0 & "sinon"). $ <eq:fonction>

  Une équation peut aussi porter une étiquette personnalisée :
  #equation(tag: [E])[$y'(t) = f(t, y(t))$] <eq:personnalisee>
  On renvoie alors à @eq:personnalisee.
]
