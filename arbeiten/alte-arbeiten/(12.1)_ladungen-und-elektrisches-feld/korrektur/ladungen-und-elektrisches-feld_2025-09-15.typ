#set text(lang: "de")

= Korrektur Physikarbeit Nr. 1 - Ladungen und elektrisches Feld

== Aufgabe 1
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
