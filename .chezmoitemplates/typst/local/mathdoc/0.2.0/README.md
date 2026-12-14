# mathdoc 0.2.0

Mise en forme de documents mathématiques, extraite de `template.typ` du projet
Bible. Requiert Typst 0.15.0 ou ultérieur, `@preview/theorion:0.4.1` et
`@preview/itemize:0.2.0`.

```typst
#import "@local/mathdoc:0.2.0": *
#show: doc.with(title: [Mon cours], author: "Dorian Boully")
```

Pour créer un document de départ :

```sh
typst init @local/mathdoc:0.2.0 mon_cours
typst compile mon_cours/main.typ
```

## Interface

`doc(body, title: none, author: none, date: none, lang: "fr", paper: "a4",
size: 11pt, font: "New Computer Modern", math-font: "New Computer Modern Math",
qed: sym.square.stroked)` applique la mise en page. `date` accepte `none`,
`auto` (aujourd'hui) ou un `datetime` ; les dates sont formatées en français
ou en anglais selon `lang`.

`theorem`, `lemma`, `proposition`, `corollary`, `definition`, `example` et
`remark` acceptent un corps et un titre optionnel (`title: "…"`). Ils partagent
un compteur, remis à zéro à chaque section. Leurs variantes `theorem-box`,
`lemma-box`, etc. ne sont pas numérotées. Les énoncés et les preuves peuvent
se poursuivre sur la page suivante. Pour garder un énoncé sur une seule page,
l'entourer de `#unbreakable[#theorem[...] <thm:exemple>]`.

`proof` fournit une preuve avec QED automatique. `proof-terms` s'active dans
une preuve pour aligner ses items
de termes sur la marge gauche. Les labels et `@label` donnent des renvois.

`#qed` (sans parenthèses) place le symbole de fin de preuve à droite de la
ligne courante. Dans une liste, l'insérer à la fin du dernier item :

```typst
#proof[
  + Première étape.
  + Dernière étape. #qed
]
```

Sa présence supprime le symbole automatique de cette preuve. Sans `#qed`,
le symbole automatique est conservé. Le placement manuel respecte le symbole
choisi avec `doc(qed: …)` ou `proof(qed: …)` et fonctionne aussi avec
`proof-terms`. Les preuves imbriquées sont traitées indépendamment.

Dans une équation en bloc, `#qed` prend la place du numéro : marge droite,
alignée sur la ligne de base de la dernière ligne (au milieu d'un diagramme,
comme un numéro). Il ne consomme pas de numéro d'équation. Si l'équation est
déjà numérotée, le symbole est reporté en fin de preuve. Cela permet de terminer
une preuve par une formule ou un diagramme :

```typst
#proof[
  On conclut avec
  $
    #align(center, diagram(...))
    #qed
  $
]
```

Les renvois aux énoncés s'écrivent en minuscule : `@lem:x` donne
« lemme 1.2 », tandis que l'énoncé garde son titre « Lemme 1.2 ». Un
supplément explicite est conservé, par exemple `@lem:x[Lemme]` en début de
phrase.

Les fractions en ligne s'écrivent avec une barre oblique : `$a/b$` donne
a/b, `$(x+1)/y$` donne (x+1)/y. Les fractions des équations en bloc restent
empilées.

Dans une équation en bloc, `#align(center, …)` (typiquement autour d'un
diagramme fletcher) est centré verticalement sur l'axe mathématique : le
numéro d'équation et les symboles voisins s'alignent sur le milieu du
diagramme.

Seules les équations en bloc labellisées sont numérotées, par section.
`doc` active directement `el.config.ref.with(supplement: none)` et
`el.default-enum-list` du package itemize (listes numérotées et à puces ; sans
cela, une équation en bloc dans un item à puce n'est pas centrée quand la ligne
qui la précède est courte). Les items numérotés se référencent avec
`<label>` et `@label`, y compris dans les intitulés d'une preuve `proof-terms`.
Le module `el` est exporté pour les ancres explicites `#el.elabel(<cible>)`.
Les listes de termes ne sont pas référencées automatiquement et les renvois
ne recopient pas la typographie de la liste source.

Les autres définitions importées de theorion restent accessibles comme dans
le fichier d'origine ; consulter theorion pour leur documentation.

## Migration depuis 0.1.0

Cette version reprend le modèle du projet Bible et change l'interface :
`#show: mathdoc.with(...)` devient `#show: doc.with(...)`, `textfont` devient
`font`, `mathfont` devient `math-font`, et `thstyle` disparaît. Les valeurs
par défaut, les marges, les titres, les énoncés et les équations changent.
Le document de départ ne préimporte plus macros, thenvs, cetz ou fletcher ;
les importer explicitement au besoin.

Le passage de 0.1.0 à 0.2.0 signale une évolution pendant la phase de
développement 0.x, sans promesse de compatibilité. Conserver 0.1.0 pour les
anciens documents. À la demande de l'utilisateur, la version de travail 0.2.0
a été simplifiée sur place pour revenir à itemize seul. Les imports existants
de mathdoc restent valides ; retirer les anciennes activations de list-refs.
