# examen 0.1.0

Modèle Typst pour les contrôles et les feuilles de TD. Requiert Typst 0.15.0
ou ultérieur, `@preview/theorion:0.4.1` et `@preview/itemize:0.2.0`.

## Démarrage

```typst
#import "@local/examen:0.1.0": *

#show: examen.with(
  header-left: [#smallcaps[Sorbonne Université, L3 maths]],
  header-right: [UL3MA236, 2026–2027],
  title: [CC 1 — Équations différentielles],
)

#exercise(title: [Un titre facultatif])[
  Texte de l'exercice.
  + Première question.
    + Première sous-question.
    + Deuxième sous-question.
  + Deuxième question.
]

#proof(title: "Solution")[Texte de la solution.]
#proof(title: [Indication])[Texte de l'indication.]
```

Pour créer un nouveau sujet avec l'exemple complet :

```sh
typst init @local/examen:0.1.0 mon-sujet
typst compile mon-sujet/main.typ
```

`doc` est un alias de `examen`. Les paramètres `header-left`, `header-right`
et `title` acceptent du contenu Typst et sont facultatifs. Les blocs gauche
et droit partagent la première ligne ; le titre est centré en gras en dessous.
Cet en-tête apparaît seulement au début du document.

## Exercices et solutions

- `exercise[corps]` : **Exercice 1**, **Exercice 2**, etc., sans remise à zéro
  par section. Le corps reste en romain.
  Un espace de `1.9em` est prévu avant et après chaque exercice.
- `exercise(title: [Titre])[corps]` : le titre apparaît entre parenthèses,
  en romain, après le numéro. Un label placé après l'exercice permet un renvoi
  avec `@label`.
- `proof[corps]` : « Démonstration. » en italique, corps en romain,
  sans numéro, avec un carré final.
- `proof(title: "Solution")[corps]` : le titre remplace « Démonstration ».
  Le paramètre `qed` permet de choisir le symbole final.
- `solution` reste disponible comme alias de `proof.with(title: "Solution")`.

`#qed` (sans parenthèses) place le symbole à droite de la ligne courante.
L'insérer à la fin du dernier item évite un carré isolé sous la liste :

```typst
#proof[
  + Première étape.
  + Dernière étape. #qed
]
```

Le symbole automatique est supprimé uniquement dans la preuve contenant
`#qed` ; sans cette commande, il reste présent. Le symbole choisi avec
`proof(qed: …)` est également utilisé par `#qed`. Cela fonctionne aussi avec
`solution` et avec des preuves imbriquées, traitées indépendamment.

Dans une équation en bloc, `#qed` prend la place du numéro : marge droite,
alignée sur la ligne de base de la dernière ligne. Il ne consomme pas de numéro
d'équation. Si l'équation est déjà numérotée (label ou `equation`), le symbole
est reporté en fin de preuve.

```typst
#proof[
  On conclut avec
  $
    X(t) = C e^(2 t) vec(3, -4).
    #qed
  $
]
```

## Questions

Les listes utilisent `1.`, `2.`, etc., puis `a)`, `b)`, etc. au second niveau.
Les numéros restent à la marge de leur liste. Les lignes suivantes et les
paragraphes d'un item s'alignent sur son texte, avec le retrait standard.
L'espace entre les items se règle avec `item-spacing` (défaut : `0.95em`).
Les labels d'items et leurs renvois sont pris en charge par itemize ; les renvois
incluent le numéro parent pour distinguer les sous-questions (`1.a`, `1.b`).

Pour interrompre puis reprendre une liste :

```typst
+ Première question.

Une précision entre les questions.

#resume()
+ Deuxième question, numérotée automatiquement 2.
```

Une nouvelle liste repart de 1 en l'absence de `resume()`.

## Équations et fractions

Par défaut, seules les équations en bloc munies d'un label sont numérotées,
en continu dans le document : `(1)`, `(2)`, etc.
Les références conservent les parenthèses : `@eq:cauchy` donne `(1)`.
Le format est transmis à Typst via une fonction de numérotation pour conserver
sa ponctuation dans les renvois natifs, sans règle de réécriture des références.

```typst
$ x'(t) = x(t) $ <eq:cauchy>
Voir @eq:cauchy.

#equation(tag: [E])[$x(0) = 1$] <eq:initiale>
Voir @eq:initiale.
```

`equation(tag: [E])` imprime `(E)` et conserve les renvois. Comme une équation
numérotée native, elle occupe une position dans le compteur : après `(1)` et
`(E)`, la prochaine équation numérotée automatiquement est `(3)`.
`equation[corps]` force un numéro, même sans label.

Pour numéroter toutes les équations en bloc, passer `number-all-equations: true`
à `examen`. `equation-numbering` règle le format (défaut : `"(1)"`).

Les fractions en ligne sont horizontales : `$a/b$` et `$a slash b$` donnent
la présentation avec une barre oblique. La forme `$ (a+b)/c $` reste une
fraction verticale en bloc. Les équations en bloc, y compris les formules
multilignes et `cases()`, conservent les tailles natives de Typst.

La règle en ligne utilise le style horizontal natif des
[fractions](https://typst.app/docs/reference/math/frac/) de Typst.

## Réglages de page

Valeurs par défaut : A4, marges de 2 cm, corps de 11 pt, polices New Computer
Modern et New Computer Modern Math, français, numéro de page en pied de page.

Les paramètres disponibles sont `paper`, `margin`, `size`, `font`, `math-font`,
`lang`, `title-size` (défaut : `1.35em`) et `title-gap` (défaut : `1.6em`,
espace entre la première ligne et le titre). Des règles `set` ajoutées après
`#show: examen.with(...)` permettent les autres personnalisations usuelles.
