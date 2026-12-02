#import "@preview/cetz:0.4.2"
#import "@preview/zap:0.5.0"
#set text(lang: "de")

#let fig-roehre = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // Glühwendel
  let n = 5
  for i in range(n) {
    arc((-4 + i * 0.25, 0), start: 180deg, stop: 0deg, radius: 0.125, stroke: 0.8pt)
  }
  line((-4, 0), (-4, -1.0), (-4.6, -1.0))
  line((-4 + n * 0.25, 0), (-4 + n * 0.25, -1.6), (-4.6, -1.6))
  circle((-4.6, -1.0), radius: 0.07, fill: white)
  circle((-4.6, -1.6), radius: 0.07, fill: white)
  content((-5.0, -1.3), $U_H$)
  content((-3.4, 0.6), text(size: 9pt)[Glühwendel])
  // Lochblende
  line((-1.5, 0.15), (-1.5, 1.4), stroke: 1.5pt)
  line((-1.5, -0.15), (-1.5, -1.4), stroke: 1.5pt)
  content((-1.5, 1.7), text(size: 9pt)[Lochblende])
  // U_B: Minus an Wendel, Plus an Blende
  line((-2.75, -1.6), (-2.75, -2.4), (-2.45, -2.4))
  circle((-2.38, -2.4), radius: 0.07, fill: white)
  line((-1.5, -1.4), (-1.5, -2.4), (-1.85, -2.4))
  circle((-1.92, -2.4), radius: 0.07, fill: white)
  content((-2.15, -2.75), $U_B$)
  content((-2.38, -2.1), text(fill: red, weight: "bold")[$-$])
  content((-1.92, -2.1), text(fill: red, weight: "bold")[$+$])
  // Kondensator
  line((0, 1.2), (5, 1.2), stroke: 2pt)
  line((0, -1.2), (5, -1.2), stroke: 2pt)
  content((5.4, 1.2), $-$)
  content((5.4, -1.2), $+$)
  content((2.5, 1.5), text(size: 9pt)[Plattenkondensator, $U_A$])
  // Bahnkurve: gerade bis x=0, dann Parabel nach unten bis zur Platte
  let blue2 = rgb("#1565c0")
  line((-3.4, 0.1), (0, 0.1), stroke: blue2 + 1.4pt)
  let pts = range(0, 41).map(i => {
    let x = i / 40 * 3.0
    (x, 0.1 - 1.3 * calc.pow(x / 3.0, 2))
  })
  line(..pts, stroke: blue2 + 1.4pt)
  content((3.0, -1.5), $x_0$)
  content((0.5, -0.7), text(fill: blue2, size: 9pt)[Bahnkurve])
})

= Korrektur Physikarbeit Nr. 2

== Aufgabe 1
=== a)
#align(center)[
  #zap.circuit({
    import zap: *
    capacitor("C", (0, 0), (0, 3), label: $C$)
    resistor("R", (2.5, 0), (2.5, 3), label: $R$)
    voltmeter("V", (5, 0), (5, 3), label: $U$)
    wire((0, 3), (5, 3))
    wire((0, 0), (5, 0))
  })
]

=== b)
1. Werte in Tabelle in TR übernehmen.\
  Umrechnen $U -> I$, z.B.:
  $
    R & = U/I \
    I & = U/R = (6.1 "V")/(10000 Omega) = 610 mu"A"
  $
2. Diagramm anlegen:\
  x-Achse: $t (mu"s")$\
  y-Achse: $I (mu"A")$
3. Der Punktverlauf lässt auf einen exponentiellen Zusammenhang schließen.\
  $=>$ Exponentialfunktion
  $ y = 622.6 dot 0.989949^x $
4. Dies lässt sich in dem gegebenen Zusammenhang in
  $ I(t) = 622.6 mu"A" dot 0.989949^(t/(1 mu"s")) $
  übersetzen.

=== c)
$
  Q & = integral_0^infinity I(t) dif t \
    & = integral_0^infinity 622.6 mu"A" dot 0.989949^(t/(1 mu"s")) dif t \
    & = 61635 mu"A" mu"s" \
    & = 61635 "pC" \
    & = 61.6 "nC"
$
$ C = Q/U = (61.6 "nC")/(6.1 "V") = 10.1 "nF" $

=== d)
Halbwertszeit:
$
            0.90484^(t_(1\/2)/(1 "ms")) & = 1/2 \
  <=> t_(1\/2)/(1 "ms") dot ln(0.90484) & = -ln 2 \
                           <=> t_(1\/2) & = -(ln 2)/(ln(0.90484)) dot 1 "ms" \
                            => t_(1\/2) & = 6.93 "ms"
$
$
  C & = t_(1\/2)/(R ln 2) \
    & = 1.0 mu"F"
$

== Aufgabe 2
=== a)
Die Kapazität erhöht sich.

=== b)
$
  C_0 & = epsilon_0 A/d \
      & = epsilon_0 (0.1 "m"^2)/(0.06 "m") \
      & = 1.48 dot 10^(-11) "F"
$
$=>$ Wert bestätigt

=== c)
$
  t_(1\/2) & = R C_"Öl" ln 2 \
    C_"Öl" & = t_(1\/2)/(R ln 2) \
           & = (2.08 "ms")/(100 "M"Omega dot ln 2) \
           & = (2.08 dot 10^(-3) "s")/(100 dot 10^6 Omega dot ln 2) \
           & = 2.08 dot 10^(-11) "s"/(Omega dot ln 2) \
           & = 3.00 dot 10^(-11) "F"
$
$
     C_"Öl" & = epsilon_r C_0 \
  epsilon_r & = C_"Öl"/C_0 \
            & = (3.00 dot 10^(-11) "F")/(1.48 dot 10^(-11) "F") \
            & = 2.03
$

=== d)
$
        C & = tilde(C)_0 + tilde(C)_"Öl" \
          & = (h - f)/h C_0 + f/h C_"Öl" \
          & = C_0 - f/h C_0 + f/h C_"Öl" \
  C - C_0 & = f/h (C_"Öl" - C_0) \
      f/h & = (C - C_0)/(C_"Öl" - C_0) \
        f & = (C - C_0)/(C_"Öl" - C_0) dot h
$
#rect(stroke: blue, inset: 8pt)[
  Mit $h = 1 "m"$, $C_"Öl" = 30 "pF"$, $C_0 = 14.8 "pF"$:
  $
    f & = h/(C_"Öl" - C_0) dot C - (C_0 dot h)/(C_"Öl" - C_0) \
      & = 0.0658 "m"/"pF" dot C - 0.974 "m"
  $
]

== Aufgabe 3
=== a)
Die Heizspannung $U_H$ sorgt für einen Stromfluss durch die Glühwendel, sodass diese sich erhitzt und der glühelektrische Effekt auftritt.

Das durch die Beschleunigungsspannung $U_B$ aufgebaute el. Feld zwischen Glühwendel und Lochblende sorgt für eine Beschleunigung der freigesetzten Elektronen in Richtung Blende.

$U_A$ ist die Ablenkspannung, durch die im Plattenkondensator ein elektrisches Feld erzeugt wird, welches die aus der Lochblende austretenden Elektronen ablenkt.

#align(center)[#fig-roehre]

=== b)
$
               W_"kin" & = W_"el" \
         <=> 1/2 m v^2 & = U q \
               <=> v^2 & = (2 U q)/m quad |m = m_e quad |q = e \
  limits(=>)_(v > 0) v & = sqrt((2 U e)/m_e) \
                     v & = sqrt((2 dot 750 "V" dot e)/m_e) \
                       & approx 1.62 dot 10^7 "m"/"s" \
                       & approx 5.4 % dot c_0
$

=== c)
$
      U_A & = U_B = U \
  Delta y & = U/(4 U d) x^2 = x^2/(4 d) \
      x^2 & = 4 d Delta y \
        x & = 2 sqrt(d Delta y) \
          & = 2 sqrt(4 "cm" dot 2 "cm") \
          & approx 5.7 "cm"
$

=== d)
1. Werte in Tabelle in TR übernehmen.
2. Diagramm anlegen:\
  x-Achse: $U_A ("V")$\
  y-Achse: $x_0 ("cm")$
3. Der Punktverlauf wird am besten durch das Ergebnis einer Potenzregression beschrieben:
  $ y = 182.2 dot x^(-0.503) $
4. Im Rahmen der Messgenauigkeiten kann davon ausgegangen werden, dass der Exponent $-0.5$ ist.
  $ => x_0 (U_A) = 182.2 "cm" dot sqrt("V") dot 1/sqrt(U_A) $

Gesucht: $U_B$
$
               Delta y & = U_A/(4 U_B d) x^2 \
               <=> x^2 & = (4 Delta y U_B d)/U_A \
  limits(=>)_(x > 0) x & = 2 sqrt(Delta y U_B d) dot 1/sqrt(U_A)
$
Vergleich mit 4.:
$
  182.2 "cm" sqrt("V") & = 2 sqrt(Delta y U_B d) \
                   U_B & = ((182.2)^2 "cm"^2 dot "V")/(4 dot Delta y dot d) \
                       & = ((182.2)^2 "cm"^2 dot "V")/(4 dot 2 "cm" dot 4 "cm") \
                       & = 1037.4 "V"
$

=== e)
Durch Stöße der Elektronen mit den Atomen des Gases werden jene abgebremst und abgelenkt. Dadurch wird $v_x$ kleiner und somit die Bahnkurve steiler.

== Aufgabe 4
=== a)
$ C_"ges" = 220 "nF" + 100 "nF" = 320 "nF" $

=== b)
$
  1/C_"ges" & = 1/(220 "nF") + 1/(100 "nF") \
            & = 10/(2200 "nF") + 22/(2200 "nF") \
            & = 32/(2200 "nF") \
    C_"ges" & = (275 "nF")/4 \
            & = 68.75 "nF"
$

=== c)
$
  C_1 + 0.1 "mF" & = 0.66 "mF" \
             C_1 & = 0.56 "mF"
$

=== d)
$
                        66 mu"F" & = 44 mu"F" + C_"oben" \
                        C_"oben" & = 22 mu"F" \
                      1/C_"oben" & = 1/(44 mu"F") + 1/C_2 \
  1/(22 mu"F") - 1/(44 mu"F") & = 1/C_2 \
                    1/(44 mu"F") & = 1/C_2 \
                             C_2 & = 44 mu"F"
$
