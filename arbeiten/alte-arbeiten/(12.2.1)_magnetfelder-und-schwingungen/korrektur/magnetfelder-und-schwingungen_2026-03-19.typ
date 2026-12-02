#import "@preview/cetz:0.4.2"
#set text(lang: "de")

#let fig-spule = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let fl = black + 0.8pt
  // innere Feldlinien
  for y in (-0.5, 0.5) {
    line((-2.5, y), (2.5, y), stroke: fl)
  }
  line((-4.5, 0), (4.5, 0), stroke: fl)
  for y in (-0.5, 0, 0.5) {
    line((2.15, y), (2.5, y), mark: (end: ">", fill: black), stroke: fl)
  }
  line((-4.3, 0), (-4.0, 0), mark: (end: ">", fill: black), stroke: fl)
  // äußere Bögen (geschlossen)
  for (y, h) in ((0.5, 1.6), (0.5, 2.6)) {
    for s in (1, -1) {
      bezier((2.5, s * y), (-2.5, s * y), (2.5 + h, s * (y + h)), (-2.5 - h, s * (y + h)), stroke: fl)
      let ym = s * (0.25 * y + 0.75 * (y + h))
      line((0.15, ym), (-0.15, ym), mark: (end: ">", fill: black), stroke: fl)
    }
  }
  // Windungen
  for i in range(9) {
    let x = -2 + i * 0.5
    circle((x, 0), radius: (0.12, 0.85), stroke: rgb("#b71c1c") + 1.2pt)
  }
  content((4.3, -0.4), text(size: 9pt, fill: rgb("#b71c1c"))[Spule 1])
})

#let einzug(body) = block(above: 0.8em, below: 1.5em, inset: (left: 2em), body)

= Korrektur Physikarbeit Nr. 3 - Magnetfelder und Schwingungen

== Aufgabe 1
=== a)
Lorentzkraft, Kraft des elektrischen Feldes

Polung in Abb. 1: $+ U -$

=== b)
$
          F_L & = F_Z \
  q dot v dot B & = m v^2/r \
            r & = (m v)/(q B)
$

=== c)
1. Werte in Tabelle in TR übernehmen.

2. Diagramm anlegen:
#einzug()[
  x-Achse: $v$ in $"m"/"s"$\
  y-Achse: $r$ in mm
]

3. Der Punktverlauf entspricht augenscheinlich einer Geraden.
#einzug()[
  $=>$ lineare Regression\
  $y = 0.00127 x + 12.90$
]

4. Im physikalischen Kontext:
#einzug()[
  $ r(v) = 0.00127 "mm" dot "s"/"m" dot v + 12.90 "mm" $
  Im Rahmen der Messungenauigkeiten verläuft der Graph der Regressionsfunktion durch den Ursprung.
  $ => r(v) = 1.27 dot 10^(-6) "s" dot v $
]

$
  r & = underbrace(m/(q B), k) dot v \
  k & = m/(q B) \
  m & = k dot q dot B \
    & = 1.27 dot 10^(-6) "s" dot 1.602 dot 10^(-19) "C" dot 1 "T" \
    & = 2.03 dot 10^(-25) "kg"
$

=== d)
Da $v$ im Wienfilter nicht von $q$ abhängt, ändert sich dort nichts.\
Erhöht man $q$, so ergibt sich aus $r tilde 1/q$ ein kleinerer Bahnradius.

#pagebreak()
== Aufgabe 2
=== a)
#align(center)[#fig-spule]

=== b)
Die Änderung von $I_1$ hat zur Folge, dass sich das $B$-Feld in Spule 1 auch ändert.\
Durch das sich ändernde $B$-Feld ändert sich der magnetische Fluss in Spule 2. Daher wird dort eine Spannung $U_2$ induziert.

=== c)
$
  U_2(t) & = U_"ind" (t) \
         & = -N_2 (dif Phi)/(dif t) \
         & = -N_2 A_2 dif/(dif t) B(t) \
         & = -N_2 A_2 B_0 dot 2 pi f dot cos(2 pi f t) \
         & = -2 pi N_2 A_2 B_0 f dot cos(2 pi f t)
$

=== d)
1. Werte in Tabelle in TR übernehmen.

2. Diagramm anlegen:
#einzug()[
  x-Achse: $f$ in Hz\
  y-Achse: $hat(U)_2$ in V
]

3. Der Punktverlauf entspricht augenscheinlich einer Geraden.
#einzug()[
  $=>$ lineare Regression\
  $y = 0.1768 x + 0.62$\
  Der y-Achsenabschnitt wird physikalisch nicht erwartet und kann auf Messungenauigkeiten zurückgeführt werden.
]

4. Im physikalischen Kontext:
#einzug()[
  $ hat(U)_2 (f) = underbrace(0.1768 "V"/"Hz", k) dot f $
]

$
    k & = 2 pi N_2 A_2 B_0 \
  B_0 & = k/(2 pi N_2 A_2) \
      & = (0.1768 "V"/"Hz")/(2 pi dot 1200 dot 0.0004 "m"^2) \
      & = 0.0586 "T"
$

=== e)
$B tilde I$ und phasengleich\
$Phi tilde B$, auch phasengleich\
$(dif Phi)/(dif t)$ ist um $90°$ nach links verschoben ($sin -> cos$)\
$U_"ind" tilde -(dif Phi)/(dif t)$ und darum um $180°$ nach rechts verschoben\
$=>$ Gesamtverschiebung ist $90°$ nach rechts

#pagebreak()
== Aufgabe 3
=== a)
#align(center)[
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let w = 10
    let n = 120
    let pts(f) = range(n + 1).map(i => {
      let x = i / n * w
      (x, f(2 * calc.pi * i / n * 1.5))
    })
    line((0, -2.4), (0, 2.6), mark: (end: ">"))
    line((0, 0), (w + 0.5, 0), mark: (end: ">"))
    content((w + 0.6, -0.3), $t$)
    content((-0.4, 2.5), $y, E$)
    line(..pts(p => 2 * calc.cos(p)), stroke: blue + 1.2pt)
    line(..pts(p => 1.6 * calc.pow(calc.cos(p), 2)), stroke: red + 1.2pt)
    line(..pts(p => 1.6 * calc.pow(calc.sin(p), 2)), stroke: (paint: green.darken(20%), thickness: 1.2pt, dash: "dashed"))
    content((-0.4, 2), $y_0$)
    content((2.0, -2.6), text(fill: blue, size: 9pt)[$y(t)$])
    content((5.0, -2.6), text(fill: red, size: 9pt)[$E_"spann"$])
    content((8.3, -2.6), text(fill: green.darken(20%), size: 9pt)[$E_"kin"$])
  })
]

=== b)
Ansatz:
$
            y(t) & = y_0 sin(omega t + phi) \
       dot(y)(t) & = y_0 omega cos(omega t + phi) \
  dot.double(y)(t) & = -y_0 omega^2 sin(omega t + phi)
$
Einsetzen:
$
  -m y_0 omega^2 sin(omega t + phi) + D y_0 sin(omega t + phi) & = 0 \
               (D - m omega^2) y_0 sin(omega t + phi) & = 0 quad && "soll für alle" t "gelten" \
                                         m omega^2 & = D \
                                           omega^2 & = D/m \
                                             omega & = sqrt(D/m) = 2 pi dot 1/T \
                                                 T & = 2 pi sqrt(m/D)
$
Die Formel konnte bestätigt werden.

$
       y(t = 0) & limits(=)^! y_0 \
  y_0 sin(0 + phi) & = y_0 \
        sin(phi) & = 1 \
            => phi & = pi/2 + n dot 2 pi \
         => y(t) & = y_0 sin(omega t + pi/2)
$

=== c)
Die Rückstellkraft ist nicht proportional zur Auslenkung.\
$=>$ Die DGL beschreibt keine harmonische Schwingung.\
$=>$ Ansatz $y(t) tilde sin(omega t + phi)$ ist ungeeignet, um die DGL zu lösen.

$
  F_m + F_"spann" & = 0 \
       F_"spann" & != D x \
                 & = D_1 x + D_2 x^2 + D_3 x^3 + ...
$
Ansatz z.B. $y(t) = sum D_i sin(omega_i t)$
