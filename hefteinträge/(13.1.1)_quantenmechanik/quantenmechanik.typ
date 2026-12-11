#import "@preview/cetz:0.4.2": canvas, decorations, draw
#import "@preview/cetz-plot:0.1.3": plot

#align(center + horizon)[
  #text(size: 24pt, weight: "bold")[Quantenmechanik]

  #v(1cm)
  #text(
    size: 14pt,
    fill: gray,
  )[ Herr Dr. Kurfürst Dr. Dr. Baron Inquisitor Dr. Prof. Erzbischof Prof. Graf Dr.\ Tepe]

  #v(2cm)
  #text(size: 12pt)[Arthur Thiele\ Matrixnummer: 476]

  #v(1cm)
  #text(size: 10pt)[Abgabedatum: 14.04.1834]
]


#pagebreak()
= Der Lichtelektrische (Photo-) Effekt

== Versuchsaufbau:
#align(center)[#image("images/Lichelektrische (Photo-) Effekt.png", width: 60%)]


== Beobachtungen

#align(center)[
  #table(
    columns: 4,
    align: center + horizon,
    inset: 8pt,

    // Linien nur im eigentlichen Tabellenbereich (ab Spalte 1 / Zeile 1)
    stroke: (x, y) => (
      left: if x >= 2 and y >= 1 { 0.8pt },
      top: if y >= 2 and x >= 1 { 0.8pt },
    ),

    [], [], table.cell(colspan: 2)[*Lampe*],
    [], [], [Kohlebogen], [UV],

    table.cell(rowspan: 2)[#rotate(-90deg, reflow: true)[*Ladung*]],

    [+], [Ladung bleibt auf Platte], [Ladung bleibt auf Platte],
    [-], [Ladung bleibt auf Platte], [Ladung fließt ab],
  )
]


#v(1em)
== Deutungen:

- Das UV-Licht ist in der Lage, aus der Zinkplatte Elektronen zu lösen.
- Die Intensität des Lichts spielt keine Rolle, die Wellenlänge schon.

#v(1em)
== Interpretationen:
- Licht überträgt seine Energie in Form kleinster Energiepakete auf die Elektronen in der Platte.
- Die Energie dieser Pakete hängt nur von deren Wellenlänge ab

*Def.: * Die kleinsten Lichteneergiepakete nennt man #underline[Photonen].

#v(0.5em)
$=>$ Die Natur des Lichts ist doppeldeutig:\
Im Wellenmodell entspricht die Intensität  dem Amplituden-quadrat des E- oder B-Feldes. Im Photonenmodell ist die Anzahl der Photonen ein Maß für Lichtintensität.\

$*$ Die Wellenlängenabhängigkeit ergibt sich hier über die Mittelung über eine Periode der Welle.

#pagebreak()

= Bestimmung der Photonenenergie mit der Gegenfeldmethode
== Versuch:
#align(center)[#image("images/Bestimmung der Photonenenergie mit der Gegenfeldmethode.png", width: 70%)]



== Durchführung:
Das Licht einer Quecksilberdampflampe wird durch einen Farbfilter auf eine Metalloberfläche geleitet, die Cäsium enthält. Der Photoeffekt löst dort Elektronen aus. Überwinden die Elektronen das angelegte E-Feld, so kann ein Stromfluss vom Draht gemessen werden. \
Abhängig von der Wellenlänge des Farbfilters wird die Spannung U so veriiert, dass kein Stromfluss mehr messbar, die kinetische Energie der Elektronen also maximal der potenztiellen Energie im E-Feld entspricht.

#v(1em)
== Beobachtungen:

#align(center)[
  #table(
    columns: (13%, 13%, auto, auto),
    stroke: 0.7pt,
    fill: (x, y) => if y == 0 { silver },

    [*$lambda$ (nm)*], [*$U_0$ (V)*], [*$f$ ($10^14$ Hz)*], [*$E_("kin,max")$ (eV)*],

    [436], [1,993], [6,876], [0,986],
    [366], [1,436], [8,191], [1,436],
    [405], [1,106], [7,402], [1,106],
    [546], [0,443], [5,491], [0,443],
    [576], [0.362], [5,187], [0,362],
  )
]

#v(1em)
== F-E-Diagramm
$
  f & = e/lambda \
  E & = U dot q = U dot e^-
$


== Ergebnis
// Prinzipskizze: Zusammenhang E_kin,max = h*f - E_A.
// Bewusst ohne Messpunkte, Skala und Legende -- nur die Aussage.
#align(center)[
  #canvas({
    import draw: *

    let m = 0.62 // Steigung (entspricht h)
    let ea = 2.0 // Austrittsarbeit (Betrag)
    let xende = 8.6 // Ende der x-Achse
    let xgerade = 7.6 // Ende der Geraden

    // --- Achsen ---
    line((-0.7, 0), (xende, 0), mark: (end: ">", scale: 1.6), stroke: 1.2pt)
    line((0, -2.7), (0, 3.4), mark: (end: ">", scale: 1.6), stroke: 1.2pt)
    content((xende + 0.4, -0.35), $f$)
    content((0.15, 3.8), $E_("kin,max")$, anchor: "west")

    // --- Gerade E = h*f - E_A ---
    line((0, -ea), (xgerade, m * xgerade - ea), stroke: rgb("#4a9df0") + 1.8pt)

    // --- Markierung des y-Achsenabschnitts ---
    line((-0.2, -ea), (0.2, -ea), stroke: 1.2pt)

    // --- geschweifte Klammer fuer die Austrittsarbeit ---
    decorations.flat-brace(
      (-0.85, -ea),
      (-0.85, 0),
      amplitude: 0.32,
      stroke: 1.1pt,
      name: "kl",
    )
    content(
      (-1.35, -ea / 2),
      align(right)[Austritts-\ arbeit $E_A$],
      anchor: "east",
    )
  })
]


$
  => E_("kin", max) = & h dot f - E_A \
                      & "h = Plancksche Wirkungskonstante" \
$

Literaturwert:
$
  h & = 6.626 dot 10^(-34) underbrace("Js", "Einheit einer 'Wirkung'")
$


#pagebreak()
= Messung des Planckschen Wirkungsquantums mit Leuchtdioden

== Abbildung:
#image("images/Abbildung - Plancksche Wirkung.png", width: 100%)

== Versuchsaufbau:

#grid(
  columns: (50%, 25%, 25%),

  [
    #align(center)[#image("images/Versuchsaufbau - Plancksche Wirkung.png", width: 80%)]
  ],
  align(horizon)[
    $
        U & = U_D + U_R \
          & = U_D + I R \
      U_D & = U - I R
    $
  ],
  [],
)



#v(1em)
== Durchführung:

Messung der Kennlinien:
#image("images/Durchführung - Plancksche Wirkung.png", width: 100%)



#pagebreak()
== Messwerte
#v(1em)
#align(center)[
  #table(
    columns: (10%, 15%, 15%, 15%, 20%),
    stroke: 0.5pt,
    align: horizon,
    fill: (x, y) => if x == 0 or y == 0 { silver },
    // if x == 2 and y == 1 { silver },
    //(x, y) => (
    //top: if y == 0 { none } else { 0.5pt },
    //),
    table.cell(rowspan: 2)[LED],
    table.cell(rowspan: 2)[$lambda (n m)$],
    table.cell(colspan: 2)[Ausgleichsgerade],
    table.cell(rowspan: 2)[$U_s = - B/A (V)$],
    [$A ( (m A)/U)$], [$B ( m A)$],

    [*grün:*], [514], [2,231], [-3,99], [1,79],

    [*rot:*], [632], [1,954], [-3,29], [1,68],

    [*blau:*], [463], [1,846], [-4,75], [2,57],

    [*UV:*], [399], [/], [/], [3,08],

    [*IR:*], [921], [1,950], [-1,94], [0.99],
  )]


#v(1em)
#grid(
  columns: (1fr, 1fr),
  [
    $
      U_D & = U - I R \
        I & = A dot U + B \
        U & = (I - B)/A
    $

  ],
  [
    $
      U_D & = I/A - B/A - I R \
          & = (1/A -R) dot I - B/A \
      U_s & = U_D (I = 0) = - B/A
    $
  ],
)

#v(1em)
== Auswertung (f-E-Diagramm):
#align(center)[#image("images/Auswertung f-E-Diagramm.png", width: 60%)]

// Zeichnung

grün scheint einem Fehler zu unterliegen und wird nicht verwendet.


#v(2em)
== Ergebnis:

$
  E(f) & = 7.89 dot 10^(-22) J/(T H z) dot f - 1.00 dot 10^(-19) J \
       & = underbrace(7.89 dot 10^(-34) J/(H z), "h gemessen") dot f - 1.00 dot 10^(-19) J \
$

$=>$ Das Ergebnis für h liegt nahe am Literaturwert von $h = 6.626 dot 10^(-34) "Js"$


#pagebreak()
= Interferenz am Kristallgitter

#v(1em)
#align(center)[#image("images/Interferenz am Kristallgitter.png", width: 70%)]

$
             l & = d sin theta.alt                       && theta.alt: "Glanzwinkel" \
  n dot lambda & = 2 l \
      n lambda & = #text(red)[2] dot d dot sin theta.alt
$

Bragg-Bedingung für Interferenzmaxima an Gitter#underline[ebenen]\
#v(2em)


== Beugung und Interferenz am Kritall
#v(1em)
#grid(
  columns: (60%, 1fr),
  align: horizon,
  [
    #image("images/Beugung und Interferenz am Kristall.png", width: 100%)
  ],
  [
    $
         tan (2 theta.alt) & = a/e \
               2 theta.alt & = arctan a/e \
                 theta.alt & = 1/2 arctan a/e \
                           \
      => quad n dot lambda & = 2 d sin ( 1/2 arctan a/e)
    $
  ],
)

#v(0.5em)
#align(center)[
  #table(
    columns: (15%, 20%, 20%),
    stroke: 0.7pt,
    fill: (x, y) => if y == 0 or x == 0 { silver },
    [U(V)], [$D_1$ (cm)], [$D_2$ (cm)],
    [2500], [3,3], [5,8],
    [3000], [3,0], [5,4],
    [3500], [2,7], [4,9],
    [4000], [2,6], [4,6],
    [4500], [2,4], [4,2],
    [5000], [2,1], [4,0],
  )]

#pagebreak()
== Versuch: Elektronenbeugung
#v(1em)
#align(center)[#image("images/Elektronenbeugung.png", width: 80%)]


Auf dem Schirm entstehen Ringe, die durch die Beugung, also einer interferenzerscheinung, der Elektronen erklärbar sind.\
Es gibt einen inneren und einen äußeren Ring, die durch Beugung an verschiedenen Gitterebenen entstehen.\

*Kristallgitter im Graphit:*

#align(center)[#image("images/Kristallgitter im Graphit.png", width: 70%)]



#grid(
  columns: (1fr, 1fr, 1fr),
  align: top,

  [
    $
      w: 7 & = 1,42 dot 10^(-10) m \
       d_i & -> g_1 \
       d_a & -> g_2 \
    $
  ],
  [
    $
      g_1 & = w + w dot sin 30° \
          & = (1/2 + 1) 2 = 3/2 w \
          & = 2.13 dot 10^(-10) m \
    $
  ],
  [
    $
      g_2 & = w dot sin 60° = sqrt(3)/2 dot w \
          & = 1.23 dot 10^(-10) m
    $
  ],
)


#pagebreak()
== Ergebnis aus den folgenden Diagrammen:

#grid(
  columns: (1fr, 1fr),
  align: horizon,
  [
    #image("images/Diagramm Elektronenbeugung(1).png", width: 80%)
  ],
  [
    $
      => lambda tilde 1/sqrt(E)
    $
  ],
)


#grid(
  columns: (1fr, 1fr),
  align: horizon,
  [
    $
               E & = 1/2 m v^2 \
      => sqrt(E) & = sqrt(m/2) v \
       => lambda & tilde sqrt(2/m) dot 1/v \
    $
  ],
  [
    $
      v & = sqrt((2E)/m) \
        & = sqrt((2U q)/m)
    $
  ],
)





#grid(
  columns: (1fr, 1fr),
  align: horizon,
  [
    #image("images/Diagramm Elektronenbeugung(2).png", width: 80%)
  ],
  [
    $
      lambda tilde 1/v
    $
  ],
)


Bei Betrachtung der Steigung des $1/v$-$lambda$-Diagramms lässt darauf schließen, dass der Faktor $1/m_e$ hier eine Rolle spielt.


#v(1em)
#grid(
  columns: (5%, 1fr, 1fr),
  align: horizon,
  [
    $=>$
  ],
  [
    #image("images/Diagramm Elektronenbeugung(3).png", width: 100%)
  ],
  [
    $
      => lambda = h/p
    $

    $
        p & = m_e dot v: "Implus der Elektronen" \
      [p] & = k g m/s
    $

    $
      h/p : "DeBroglie-Wellenlänge"
    $
  ],
)


#pagebreak()
= Mach-Zehnder-Interferometer

#image("images/Reflexion Spiegel.png", width: 100%)

Je nachdem, ob der halbdurchlässige Spiegel (2) vorhanden ist, oder nicht, beobachtet man auf dem Schirm ein Interferenzmuster oder einfach einen hellen Fleck.

=== Delayed-Choice-Experiment

Schaltet man den Spiegel erst nach Aussendung der Photonen, kurz vor Erreichen des HDS (2), ein oder aus, ergibt sich die gleiche Situation wie oben.\
$=>$ Ob sich die Photonen auf dem Weg wir Wellen oder Teilchen verhalten wird erst bei der Beobachtung, dann aber "rückwirkend" für den gesamten Weg festgelegt.\
Die Entscheidung (Choice) fällt also im Nachgang (delayed)\


=== Materiewellen: Die quantenmechanische Wellenfunktion

Die kopenhagener Deutung beschreibt die Wellenfunktion $Psi$ von Teilchen folgendermaßen:
$
  |Psi|^2 "beschreibt die Aufenthaltswahrscheinlichkeit eines Teilchens"
$
$
  Psi = Psi (arrow(r), t)
$
Statistische Beschreibung:\
Die Aufenthaltswahrscheinlichkeit eines Teilchens wird durch $Psi$ festgelegt. Im Moment einer Messung bricht die Welle zusammen und der Ort des Teilchens (und auch der Weg) liegt fest.\

Interferenzmuster ergeben sich dann durch die Überlagerung aller gemessener Orte von identischen Teilchen.


#pagebreak()
= Zustandspräparation
#v(1em)
#align(center)[#image("images/Zustandspräparation.png", width: 45%)]

Der Gesamtdrehimpuls $j$ des Systems ist eine Erhaltungsgröße.\

H-Atom im Zustand $2s^2 s_(1/2)$ auf Zustand $1s^2 s_(1/2)$ fallen lassen. $quad$
_($""^2:$ Spins |
$s$: Bahnen |
$1/2$: gesamt)_

$quad =>$ keine Drehimpulsänderung im Atom.\
$quad =>$ Kein Drehimpuls wird weggetragen.\

Da Photonen den Drehimpuls 1 haben, ist der $2s^2 s_(1/2) -> 1s^2 s_(1/2)$-Übergang.\

$=>$ Der Übergang ist nur durch Aussendung zweier Photonen möglich. In der Kombination Atom + Photon 1 + Photon 2 muss auch nach dem Übergang der Gesamtdrehimpuls $1/2$ sein.

Das Anregen des $2s^2 S_(1/2)$-Zustandes ist gleichzeitig eine #underline[Präparation]:\
Es wird ein definierter quantenmechanischer Zustand erzeugt.

#v(1em)
=== Nächster Schritt: Experimentelle Auswahl geeigneter "Abregungen"

*1. Präparation:*
#align(center)[#image("images/1. Präparation.png", width: 30%)]


*2. Auswahl:*
#align(center)[#image("images/2. Auswahl.png", width: 70%)]

*3. Präparation:*
#align(center)[#image("images/3. Präparation.png", width: 60%)]


*Verschränkt:*\
#pad(left: 2em)[
  Der Zustand beider Photonen wird durch dieselbe Wellenfunktion $Psi$ beschrieben.\
  Hier: Die Summe der Drehimpulse der Photonen (Polarisation) muss Null ergeben.\
]

#pagebreak()
*4. Messung*\
#pad(left: 2em)[
  Erreicht eines der Photonen einen Detektor und wird dort seine Polarisation gemessen, so bricht $Psi$ zusammen und der Drehimpulszustand beider Photonen wird festgelegt.\
  Achtung: Eigenschaften der Lichtwelle und der quantenmechanischen Wellenfunktion sind nicht identisch:
]

#align(center)[#image("images/4. Zersammenfall.png", width: 60%)]


*$=>$ Konsequenzen:*
#pad(left: 2em)[
  - Die Eigenschaften von P1 und P2 sind im präparierten Zustand nicht definiert. Es können nur Wahrscheinlichkeitsaussagen über die einzelnen Photonen gemacht werden.
  - Die Einzelmessung legt den Zustand beider Photonen (auch über große Entfernungen) instantan fest. (Widerspruch zur Relativitätstheorie)
  - Die Gesamtwellenfunktion $Psi$ ist eine Superposition aller möglichen Einzelzustände beider Photonen.
]

#pagebreak()
= Verschränkung

Gegeben sei der quantenmechanische Zustand $Psi_1$. Geht dieser Zustand in einen Zweiteilchenzustand $Psi_2$ über, so beschreibt $Psi_2$ den Zustand aller daran beteiligten Teilchen. Man nennt diese Teilchen quantenmechanische verschränkt. \
Die Beobachtung einer Eigenschaft eines Teilchen legt instantan die Eigenschaft auch für das andere Teilchen fest.\
$Psi_2$ ist dann "zusammengebrochen" und die Verschränkung anschließend aufgehoben.

#v(1em)
=== Komplementarität
Die Beschreibung von Quantenobjekten gelingt nicht, wenn man sich nur auf seine Wellen- #underline[oder] nur auf seine Teilcheneigenschaften beschränkt. Beide Eigenschaften sind zueinander komplementär: Sie ergänzen sich zur vollständigen Beschreibung des Objekts.


#v(1em)
== Die Heisenbergsche Unschärferelation
$
  Delta x dot Delta p = planck/2
$


#pagebreak()
= Das Elektronenvolt
#v(1em)
#align(center)[#image("images/Elektronenvolt.png", width: 90%)]

$
          W & = q dot U \
  "hier:" W & = e dot U \
    "Ist" U & = 1V, "dann ist" \
          W & = 1.602 dot 10^(-19) C dot 1V \
            & = 1.602 dot 10^(-19) J \
            & = 1 "Elektronenvolt" \
            & = 1 e V
$

== Vermessung des Wasserstoffspektrums

=== Subjektive Methode:

#align(center)[#image("images/Vermessung Wasserstoffspektrum.png", width: 90%)]

$
     alpha & = arctan (a/e) \
  n lambda & = d sin (arctan a/e)
$
$
                n & = 1 \
                e & = (29.7 plus.minus 0.2) c m \
                d & = 0.001/570 m \
       tilde(a)_0 & = (20.2 plus.minus 0.1) c m \
   tilde(a)_"rot" & = (7.7 plus.minus 0.5) c m \
  tilde(a)_"blau" & = (11.3 plus.minus 0.4) c m
$

#pagebreak()
$
  a_"rot" & = tilde(a)_0 - tilde(a)_"rot" = (20.2 - 7.7) c m = 12.5 c m quad quad Delta a_"rot" = (0.1 + 0.5) c m = 0.6 c m \
  a_"blau" & = tilde(a)_0 - tilde(a)_"blau" = (20.2 - 11.3) c m = 8.9 c m quad quad Delta a_"blau" = (0.1 + 0.4) c m = 0.5 c m
$


*Rote Linie:*
$
       lambda_"rot" & = 0.001/570 m dot sin(arctan 12.5/29.7) = 6.81 dot 10^(-7) m = 681 n m \
  lambda_"rot, min" & = 0.001/570 m dot sin(arctan 11.9/29.9) = 6.49 dot 10^(-7) m = 649 n m \
  lambda_"rot, max" & = 0.001/570 m dot sin(arctan 13.1/29.5) = 7.12 dot 10^(-7) m = 712 n m
$

*Blaue Linie:*
$
       lambda_"blau" & = 0.001/570 m dot sin(arctan 8.9/29.7) = 5.04 dot 10^(-7) m = 504 n m \
  lambda_"blau, min" & = 0.001/570 m dot sin(arctan 8.4/29.9) = 4.75 dot 10^(-7) m = 475 n m \
  lambda_"blau, max" & = 0.001/570 m dot sin(arctan 9.4/29.5) = 5.33 dot 10^(-7) m = 533 n m
$


*Berechnet:*

$
   "rot, " n = 3 -> n = 2 & : 656n m \
  "blau, " n = 4 -> n = 2 & : 486 n m
$

$=>$ Im Rahmen der Messungenauigkeit stimmen die Werte überein


#pagebreak()
= Absorptionsspektra
#v(1em)
#align(center)[#image("images/Absorptionsspektra.png", width: 100%)]

1. Lampe emittiert kontinuierliches Lichtspektrum (alle Farben des sichtbaren Lichts enthalten)
2. In farbloser Flamme eines Brenners werden Natriumatome verdampft
3. Das Licht der Lampe durchquert den Natriumdampf.
4. Photonen mit passender Energie bzw. Wellenlänge können dabei Natriumatome anregen.
5. Das bei der Abregung dieser Atome entstehende Licht wird in alle Richtungen abgestrahlt und folgt in der Regel nicht der Bahn des einfallenden Lichts der Lampe
6. Im Spektrum entstehen so dunkle Linien, in denen alle Wellenlängen fehlen (bzw. mit niedriger Intensität einfallen), die auf dem Weg zum Schirm Anregungen bewirkt haben können.\
Diese Linien heißen #underline[Absorptionslinien].

#pagebreak()
= Der unendlich tiefe Potentialtopf
#v(1em)
#align(center)[#image("images/Der unendlich tiefe Potentialtopf.png", width: 100%)]
Zur Berechnung der Energieniveaus $E_n$ und der Wellenfunktion $Psi$ wird eine Gleichung benötigt, die diese Wellenfunktion quantenmechanisch beschreibt. \
Eine mögliche Beschreibung ist die Schrödingergleichung:

klassisch:
$
  H & = underbrace(p^2/(2m), "kin. E.") + underbrace(V (x, t), "pot. E.") "           Impuls: "p = m dot v
$
Schrödinger:
$
  p & -> hat(p) = - i planck partial/(partial x) \
  H & -> hat(H) = - i planck partial/(partial t) \
  x & -> hat(x) = x \
  V & -> hat(V) = V
$

Im stationären Fall ist $hat(H) = E =$ konst.

$
  => hat(H) Psi & = hat(p)^2/(2m) Psi + V(x, t) Psi \
                & = ((-i planck)^2)/(2m) dot partial^2/(partial x^2) dot Psi (x, t) + V (x, t) dot Psi (x,t) \
                & = - planck^2/(2m) dot partial^2/(partial x^2) dot Psi (x, t) + V (x, t) dot Psi (x,t) \
$

Im stationären Fall:
$
  E Psi(x) & = - planck^2/(2m) dot d^2/(d x^2) dot Psi(x) + V(x) dot Psi(x)
$


#pagebreak()
= Die Schrödingergleichung
== Beispiel: Elektron im unendlich tiefen Potentialtopf

#v(1em)
$
  V(x) = cases(0 & "für" 0 < x < l, oo & "sonst")
$

$=>$ Außerhalb von $[0; l]$ kann sich das Elektron nicht aufhalten.

$
  => Psi(x < 0) = Psi(x > l) = 0
$
$
  => E Psi = - planck^2/(2m) dot d^2/(d x^2) Psi
$

*Ansatz:*
$
    Psi(x) & = A sin(k x) + B cos(k x) \
   Psi'(x) & = A k cos(k x) - B k sin(k x) \
  Psi''(x) & = - A k^2 sin(k x) - B k^2 cos(k x)
$

*Einsetzen:*
$
  E A sin(k x) + E B cos(k x) & = planck^2/(2m) A k^2 sin(k x) + planck^2/(2m) B k^2 cos(k x) \
                        E Psi & = planck^2/(2m) k^2 Psi \
  (E - planck^2/(2m) k^2) Psi & = 0 \
                 <=> quad Psi & = 0 or E = (planck^2 k^2)/(2m)
$

*Randbedingungen für $x = 0$ und $x = l$:*
$
      Psi(0) & = A sin(k dot 0) + B cos(k dot 0) = 0 + B limits(=)^"!" 0 \
  <=> quad B & = 0
$
$
            Psi(l) & = A dot sin(k dot l) limits(=)^"!" 0 \
  <=> quad k dot l & = n pi quad quad n in ZZ \
        <=> quad k & = (n pi)/l
$
$
  => Psi(x) = A dot sin((n pi)/l dot x)
$
$
  E_n & = planck^2/(2m) dot ((n pi)/l)^2 \
      & = h^2/(8 pi^2 m) dot (n^2 pi^2)/l^2 \
      & = h^2/(8 m l^2) dot n^2 quad quad => n "bedeutet: Die Energieniveaus sind diskret"
$

#pagebreak()
*Normierung:*\
$Psi^2$ ist die Aufenthaltswahrscheinlichkeitsfunktion.
$
  => integral_0^l Psi^2 d x = 1
$
$
  integral_0^l A^2 sin^2(k x) d x & = integral_0^l A^2 (1/2 - cos(2 k x)/2) d x \
                                  & = A^2/2 integral_0^l (1 - cos(2 k x)) d x \
                                  & = A^2/2 [x - 1/(2k) sin(2 k x)]_0^l \
                                  & = A^2/2 ((l - 1/(2k) dot sin((2 n pi)/l dot l)) - (0 - 0)) \
                                  & = A^2/2 (l - 1/(2k) dot 0) = A^2/2 dot l limits(=)^"!" 1 \
                     <=> quad A^2 & = 2/l \
                       <=> quad A & = sqrt(2/l) quad quad "o.B.d.A. " A > 0
$

*Ergebnis:*
$
  Psi(x) & = sqrt(2/l) dot sin((n pi)/l dot x) \
       E & = h^2/(8 m l^2) dot n^2
$

#v(1em)
*HA:* Diagramm im TR
- $l = 1 angstrom$ (Ångström)
- $1 <= n <= 5$
- h-Serien: Energie der Elektronen auf der y-Achse, auf der x-Achse schwarze Linien nach $n$



#pagebreak()

= Der Franck-Hertz-Versuch
_Kommt im Abi sehr gerne dran – einfach YouTube-Video angucken._

Gas lässt sich bei bestimmter Energie für Elektronen anregen. Wenn ein Elektron in dem Gerät beschleunigt wird, dann verändert sich die Energie des Elektrons über den Verlauf des Raums. Je nachdem, mit welcher Energie das Elektron startet und zu welchem Zeitpunkt es welche Energie erhält, hängt ab, welcher Anteil des Gases, das es durchqueren muss, angeregt werden kann und das Elektron somit abbremsen würde, weshalb es nicht gemessen werden würde.

#grid(
  columns: (4fr, 3fr),
  [
    #align(center)[#image("images/Schaltbild Franck-Hertz-Versuch.jpeg", width: 100%)]

  ],
  [
    #align(center)[#image("images/Aufbau Franck-Hertz-Versuch.jpeg", width: 100%)]
  ],
)

$U_B$: 0–60 V, #h(2em) $U_"gegen" = -2 "V"$

_Herr Tepe sagt "Glühwendel" anstatt von "Glühkathode" und anstatt von "Gitter" "Gitteranode"._

== Durchführung
Eine Glühwendel wird beheizt, um den glühelektrischen Effekt zu erzeugen.
Die dort freiwerdenden Elektronen werden mithilfe einer variablen Beschleunigungsspannung $U_B$ in Richtung der Gitteranode beschleunigt.\
Hinter der Gitteranode liegt eine sogenannte Auffangelektrode. Zwischen Gitter und Elektrode liegt eine Gegenspannung an. Elektronen, die durch das Gitter fliegen und das Gegenfeld $E_2$ überwinden, fließen über die Auffangelektrode ab. Dieser Elektronenstrom $I$ wird gemessen. \
In der Franck-Hertz-Röhre befindet sich ein Gas (z.B. Quecksilber). \
Stoßen Elektronen mit ausreichend hoher Energie auf die Gasatome, so können diese energetisch angeregt werden. Die Elektronen verlieren dabei an kinetischer Energie:
$
  underbrace(E_"kin", "nach Stoß") & = underbrace(E_"kin, 0", "vor Stoß") - E_"Anregung"
$

Erhöht man $U_B$, so wird $E_"kin"$ am Gitter immer größer. Ist $E_"kin" > e^- dot U_G$ dann kommen Elektronen bis zur Auffangelektrode vordringen.\
Findet eine Anregung statt, weil auf dem Weg der Elektronen $E_"kin, 0" > E_"Anregung"$ wird, so geht den Elektronen Energie verloren und sie erreichen die Auffangelektrode nicht mehr. $I$ wird dann kleiner.\
Erhöht man $U_B$ weiter, wird $I$ wieder größer, bis auf den Weg von Wendel zu Gitter die Beschleunigung ausreicht, um ein zweites Mal Gasatome anzuregen.\
Es ergibt sich folgendes Bild:




#pagebreak()

#align(center)[#image("images/Franck-Herz(1).png", width: 70%)]

$
  e^- dot U_B gt.tilde E_"Anregung"
$

#align(center)[#image("images/Franck-Herz(2).png", width: 70%)]


== $U_B$-$I$-Diagramm
#align(center)[
  #canvas({
    import draw: *
    // Franck-Hertz-Kurve (Quecksilber): Maxima im Abstand von ca. 4,9 V
    // Periode: langsamer Anstieg (70 %), dann weicher Abfall (30 %)
    let anstieg = 0.7
    let kurve(u) = {
      if u <= 2 { return 0 } // Gegenspannung: erst ab ca. 2 V fließt Strom
      let s = calc.rem(u - 3.5 + 4.9, 4.9) / 4.9
      let form = if u < 3.5 { 0 } else if s < anstieg {
        (1 - calc.cos(calc.pi * s / anstieg)) / 2
      } else {
        (1 + calc.cos(calc.pi * (s - anstieg) / (1 - anstieg))) / 2
      }
      let einhuellende = 0.3 * calc.pow(u - 2, 1.3)
      einhuellende * (0.35 + 0.65 * form)
    }

    // Diagrammgröße und Achsenbereich -> Umrechnung Datenwerte in Canvas-Koordinaten
    let (breite, hoehe) = (12, 6)
    let (u-max, i-max) = (33, 20)
    let cx(u) = u * breite / u-max
    let cy(i) = i * hoehe / i-max

    // Lage der Maxima numerisch suchen (jeweils um 3,5 V + 0,7 · 4,9 V + n · 4,9 V)
    let maxima = range(5).map(n => {
      let start = 3.5 + anstieg * 4.9 + n * 4.9 - 1
      range(201).map(k => start + k * 0.01).fold(start, (best, u) => if kurve(u) > kurve(best) { u } else { best })
    })

    plot.plot(
      size: (breite, hoehe),
      axis-style: "school-book",
      x-label: $U_B "in V"$,
      y-label: $I "in nA"$,
      x-min: 0,
      x-max: u-max,
      y-min: 0,
      y-max: i-max,
      x-tick-step: 5,
      y-tick-step: none,
      {
        plot.add(kurve, domain: (0, 30), samples: 600, style: (stroke: (paint: green.darken(20%), thickness: 1.5pt)))
      },
    )

    // Gestrichelte Lote von den Maxima auf die x-Achse
    for u in maxima {
      line((cx(u), cy(kurve(u))), (cx(u), 0), stroke: (paint: gray, dash: "dashed", thickness: 0.6pt))
    }

    // Klammern von Berg zu Berg mit ΔE darunter
    for n in range(maxima.len() - 1) {
      let (a, b) = (maxima.at(n), maxima.at(n + 1))
      line((cx(a), 0.15), (cx(a), -0.85), stroke: 0.8pt)
      line((cx(b), 0.15), (cx(b), -0.85), stroke: 0.8pt)
      decorations.brace(
        (cx(a), -0.8),
        (cx(b), -0.8),
        flip: true,
        amplitude: 0.35,
        stroke: black,
      )
      content(((cx(a) + cx(b)) / 2, -1.55), $Delta E$)
    }

    // Eingekreiste Nummern über dem ersten und zweiten Berg
    for (n, u) in maxima.slice(0, 2).enumerate() {
      let mitte = (cx(u), cy(kurve(u)) + 0.55)
      circle(mitte, radius: 0.22, stroke: 0.7pt)
      content(mitte, text(size: 9pt)[#(n + 1)])
    }
  })
]

$
  Delta E = E_"Anregung"
$


#pagebreak()
= Fluoreszenz
\
Bei Anregung in höhere Energiezustände können Zustände mit geringeren Energien übersprungen werden. \
Die Abregung kann dann auch über die Zwischenstufen erfolgen.\
Wird also mit kurzwelliger elektromagnetischer Strahlung angeregt, kann bei der Abregung langwelligere Strahlung emittiert werden.

#align(center)[#image("images/Fluoreszenz.png", width: 70%)]

#pagebreak()
= Röntgenstrahlung
\
Beschleunigte Ladung emittiert elektromagnetische Strahlung.

#align(center)[#image("images/Röntgen.png", width: 70%)]

#v(2em)
Maximale Energie Protonen:
$
       E_"max" & = (h dot c)/ lambda \
  lambda_"min" & = (h dot c)/E_"max" \
               & = (6.626 dot 10^(-34) j s dot 2.998 dot 10^8 m/s)/(35000 e V) \
               & = 3.54 dot 10^(-11) m = 0.0354 n m = 35.4 p m
$

#v(1em)
Treffen Elektronen z.B. auf eine Metalloberfläche, werden sie dort abgelenkt und abgebremst.\
Die Energie der dabei entstehenden Photonen entspricht dabei dem Energieverlust der Elektronen.\
Wird die maximale Energie der Elektronen in #underline[einem] Prozess abgegeben, so haben die Photonen die minimale Wellenlänge:

$
  lambda_"min" = (h dot c)/E_"max"\
$

#pagebreak()
= Spektrum der Röntgenstrahlung



#align(center)[
  #image("images/Röntgengerät.png", width: 100%)

  #grid(
    columns: (1fr, 1fr),
    align: (horizon),
    [
      $
               l & = d sin theta.alt \
        n lambda & = 2 l \
        n lambda & = 2d sin theta.alt \
        n lambda & = 2d sin alpha/2
      $
    ],
    [
      #image("images/bragg-reflexion wiederholung.png", width: 80%)
    ],
  )
]


== Röntgenspektrum

Beim Abbremsen der Elektronen in der Röntgenanode, wird die dabei frei werdende Energie in zufälligen Mengen in Form von Photonen abgegeben.\
Diese Photonen nennt man Bremsstrahlung.\
Das dadurch entstehende Röntgenbremsspektrum ist wegen der zufälligen Energieverteilung kontinuierlich:

#align(center)[#image("images/Röntgenspektrum.png", width: 80%)]

#pagebreak()
= Charakteristische Linien
#align(center)[#image("images/Charakteristische linien.png", width: 80%)]

