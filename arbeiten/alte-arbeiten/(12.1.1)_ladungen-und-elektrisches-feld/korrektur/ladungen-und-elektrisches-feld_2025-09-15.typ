#import "@preview/cetz:0.4.2"
#set text(lang: "de")

#let fig-kugeln = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.45
  let fl = black + 0.8pt
  // Feldlinien zwischen den Kugeln
  line((-2 + r, 0), (2 - r, 0), stroke: fl)
  line((-0.15, 0), (0.15, 0), mark: (end: ">", fill: black), stroke: fl)
  for (th, h) in ((40deg, 1.0), (80deg, 2.0), (120deg, 3.2)) {
    for s in (1, -1) {
      let p0 = (-2 + r * calc.cos(th), s * r * calc.sin(th))
      let p3 = (2 - r * calc.cos(th), s * r * calc.sin(th))
      let c1 = (-2 + 1.6 * calc.cos(th) - 0.3, s * h)
      let c2 = (2 - 1.6 * calc.cos(th) + 0.3, s * h)
      bezier(p0, p3, c1, c2, stroke: fl)
      let ym = 0.125 * p0.at(1) + 0.375 * c1.at(1) + 0.375 * c2.at(1) + 0.125 * p3.at(1)
      line((-0.15, ym), (0.15, ym), mark: (end: ">", fill: black), stroke: fl)
    }
  }
  // Feldlinien nach außen (links weg von +, rechts hin zu -)
  line((-2 - r, 0), (-3.6, 0), stroke: fl)
  line((-3.0, 0), (-3.3, 0), mark: (end: ">", fill: black), stroke: fl)
  line((3.6, 0), (2 + r, 0), stroke: fl)
  line((3.3, 0), (3.0, 0), mark: (end: ">", fill: black), stroke: fl)
  // Kugeln
  circle((-2, 0), radius: r, fill: red.lighten(30%), stroke: black)
  circle((2, 0), radius: r, fill: blue.lighten(30%), stroke: black)
  content((-2, 0), text(fill: white, weight: "bold")[$+$])
  content((2, 0), text(fill: white, weight: "bold")[$-$])
  // Kraftpfeile
  let fk = (paint: rgb("#2e7d32"), thickness: 1.8pt)
  line((-2 + r, 0), (-0.7, 0), mark: (end: ">", fill: rgb("#2e7d32")), stroke: fk)
  line((2 - r, 0), (0.7, 0), mark: (end: ">", fill: rgb("#2e7d32")), stroke: fk)
  content((-1.0, -0.3), text(fill: rgb("#2e7d32"), size: 9pt)[$F_C$])
  content((1.0, -0.3), text(fill: rgb("#2e7d32"), size: 9pt)[$F_C$])
  content((4.2, 1.6), text(size: 9pt)[Feldlinien])
  line((3.6, 1.45), (2.6, 1.15), mark: (end: ">", fill: black), stroke: 0.5pt)
})
#let fig-millikan = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let fl = black + 0.8pt
  rect((-3, 2), (3, 2.2), fill: red.lighten(50%), stroke: black)
  rect((-3, -2), (3, -2.2), fill: blue.lighten(50%), stroke: black)
  content((3.4, 2.1), $+$)
  content((3.4, -2.1), $-$)
  for x in (-2.25, -0.75, 0.75, 2.25) {
    line((x, 2), (x, -2), stroke: fl)
    line((x, -0.6), (x, -0.9), mark: (end: ">", fill: black), stroke: fl)
  }
  content((-3.5, 0), $arrow.b E$)
  // Tröpfchen
  circle((0, 0.3), radius: 0.18, fill: yellow.darken(10%), stroke: black)
  let fk = (paint: rgb("#2e7d32"), thickness: 1.8pt)
  line((0, 0.48), (0, 1.6), mark: (end: ">", fill: rgb("#2e7d32")), stroke: fk)
  line((0, 0.12), (0, -1.0), mark: (end: ">", fill: rgb("#2e7d32")), stroke: fk)
  content((0.15, 1.4), anchor: "west", text(fill: rgb("#2e7d32"), size: 9pt)[$F_"el"$])
  content((0.15, -0.8), anchor: "west", text(fill: rgb("#2e7d32"), size: 9pt)[$F_G$])
})

= Korrektur Physikarbeit Nr. 1 - Ladungen und elektrisches Feld

#let einzug(body) = block(above: 0.8em, below: 1.5em, inset: (left: 2em), body)

== Aufgabe 1
=== a)
#align(center)[#fig-kugeln]

=== b)
1. Werte in Tabelle in TR übernehmen.

2. Diagramm anlegen:
#einzug()[
  x-Achse: $d$ in mm\
  y-Achse: $F$ in mN
]

3. Die Punkte im Diagramm entsprechen augenscheinlich einer Hyperbel.
#einzug()[
  $=>$ Potenzregression\
  $=> y = 1334 dot x^(-2.002)$
]

4. $-2.002$ liegt nahe an $-2$. Die Nachkommastellen sind vermutlich auf Messungenauigkeiten zurückzuführen.
#einzug()[
  $ y = 1334 dot x^(-2) $
]

5. Im physikalischen Kontext: $F(d) = 1334 dot 1/d^2$
#einzug()[
  $ F(d) = 1334 "mN" dot "mm"^2 dot 1/d^2 $
]

=== c)
Aus b):
$ F(d) = 1334 "mN" dot "mm"^2 dot 1/d^2 $
Hier:
$ F(d) = k dot Q_1 dot Q_2 dot 1/d^2 $

Man erkennt, dass in beiden Formeln $F$ proportional zu $1/d^2$ ist.\
Da $Q_1 = -Q_2 =$ konst. gilt, enthalten auch beide Formeln einen konstanten Vorfaktor.

=== d)
Es gilt:
$
  k dot Q^2 & = 1334 "mN" dot "mm"^2 \
      <=> Q & = plus.minus sqrt((1334 "mN" dot "mm"^2)/k) \
            & = plus.minus sqrt((1334 dot 10^(-3) "N" dot 10^(-6) "m"^2)/(8.99 dot 10^9 ("N" "m"^2)/"C"^2)) \
            & approx plus.minus sqrt(1.484 dot 10^(-16)) "C" \
            & approx plus.minus 1.218 dot 10^(-8) "C"
$
$=>$ Die erste Ladung beträgt $Q_1 = 12.18 "nC"$ und die zweite Ladung $Q_2 = -12.18 "nC"$.

== Aufgabe 2
=== a)
#align(center)[#fig-millikan]

=== b)
$
     F_"el" & = F_G \
    E dot q & = m g \
  U/d dot q & = m g quad && | dot d/U \
          q & = (d m g)/U
$

=== c)
Beispielrechnung:
$
  q(55 "V") & = (0.03 "m" dot 6 dot 10^(-17) "kg" dot 9.81 "m"/"s"^2)/(55 "V") \
            & approx 3.21 dot 10^(-19) "C"
$
// In der Vorlage stehen hier nur Punkte; Werte berechnet.
$
  q(37 "V") & approx 4.77 dot 10^(-19) "C" \
  q(28 "V") & approx 6.31 dot 10^(-19) "C" \
  q(22 "V") & approx 8.03 dot 10^(-19) "C"
$

=== d)
// Auch hier in der Vorlage nur Punkte; Werte passen zum Mittelwert unten.
$
  q(37 "V") - q(55 "V") & = 1.56 dot 10^(-19) "C" \
  q(28 "V") - q(37 "V") & = 1.54 dot 10^(-19) "C" \
  q(22 "V") - q(28 "V") & = 1.72 dot 10^(-19) "C"
$
$
  Delta q & = ((1.56 + 1.54 + 1.72) dot 10^(-19) "C") : 3 \
          & approx 1.607 dot 10^(-19) "C"
$

*Hypothese:* Die Tröpfchen können nur mit festen Ladungsmengen geladen werden.

*Begründung:* Gäbe es kleinere Ladungsmengen als $1.607 dot 10^(-19) "C"$, so würden auch bei Spannungen zwischen den angegebenen Spannungen Tröpfchen schweben können.\
$=>$ $1.607 dot 10^(-19) "C" approx 1.602 dot 10^(-19) "C"$, was der Elementarladung, also der kleinsten unteilbaren Ladungsmenge, entspricht.

#underline[Wichtig:] „Möglichst genau“ bedeutet in jedem Fall (solange es sich nicht um eine Regression handelt), einen Mittelwert zu bilden.
