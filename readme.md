
# Fast & Frictionless X - Keine Zeit für Statik
W-Seminararbeit im Leitfach Physik (Q12/13, 2025/26) im Rahmen von
"Physik von Helden und Superhelden" zum Thema physikalische Analyse der ["Saving the Vatican"-Szene aus Fast X (2023)](https://youtu.be/Ze6sSVVhb0k?t=329)

<br />
Eine komprimierte Version der Arbeit liegt im Stammverzeichnis:

**[Mit dem nativen Browser-Renderer ansehen](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf)** &emsp;&emsp; [Oder über den GitHub PDF-Renderer aufrufen](https://github.com/grn-x/sc-analysis/blob/main/compressed.pdf)

<br />

Eine wilde exemplarische Zusammenstellung an Arbeitsmaterial gibt es auf der GitHub-Pages gehosteten Seite im [`docs` Verzeichnis](https://grn-x.github.io/sc-analysis/) dort gelangt man auch zur finalen **[Berechnungspipeline](https://grn-x.github.io/sc-analysis/results/)**

Die W-Seminar-Präsentation liegt im Ordner darunter und wurde mit `RevealJS` gemacht:
https://grn-x.github.io/sc-analysis/disputation/

## [Inhalt](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A12%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C408.18%2Cnull%5D)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter00_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter00_light.svg">
  <img align="right" width="300" padding="5px" alt="Sequenzen" src="docs/resources/readme/chapter00_light.svg">
</picture>


Die komplette Szene wird in mehrere physikalische Sequenzen zerlegt:


<!--![Fast X Sequences](writeup\latex\resources\00_intro/sequences_blank_3x_nobg.png) -->


In meiner Arbeit betrachte und modelliere ich 1-5.

Um die rollende Bombe am Eintritt in das menschenreiche Zentrum des Vatikans zu hindern, wird Dom in seinem Sportwagen besonders kreativ:
Er versucht die Kugel von der Brücke herunter ins Wasser abzulenken. Dafür steuert er sein Gefährt über eine provisorische Rampe aus Stahlrohren und fliegt gegen den Ausleger eines Baukrans. Dieser gerät daraufhin in Rotation, das tonnenschwere Gewicht stößt auf der anderen Seite gegen die Kugel und lenkt sie ins Wasser.

<br clear="all">

### [Sequenz 1](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A15%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C360.915%2Cnull%5D) 
---
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter01_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter01_light.svg">
  <img align="left" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/readme/chapter01_light.svg">
</picture>
Modelliert wird zuerst der Sprung von der Rampe gegen den Kranausleger strikt 2-dimensional, in Sequenz 1 in XY-Draufsicht. 
Aus gewählten bzw. dem Film abgeschätzten Eingangsparametern wird neben einem Intervall erfolgreicher Auffahrtwinkel auch noch der Einschlagradius und eine Komponente der Flugdauer bestimmt.

<br clear="all">

## [Sequenz 2](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A20%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C767.127%2Cnull%5D)
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter02_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter02_light.svg">
  <img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/readme/chapter02_light.svg">
</picture>
In Sequenz 2 betrachten wir die fehlende XZ-Komponente der eigentlich 3-dimensionalen Flugkurve. Jetzt also in Seitenansicht.

Um die, wenn auch nicht ganz realistische, filmische Realität bestmöglich abzubilden reicht für die Flugparabel nicht nur der bekannte unbeschleunigte Ausdruck des schiefen Wurfs. Vielmehr soll hier zusätzlich eine, wie in der Szene dargestellte, mögliche Beschleunigung in der Luft durch Doms Lachgastriebwerk, oder eine Dezeleration, ebenfalls in der Luft, durch Strömungswiderstände. 
<div align="left" style="float: left; width: 340px; margin: 5px 20px 10px 0;">

  <img width="300" alt="Closed back-lit" src="scripts/cfd/base_model/_renders/render-closed-back-lit.png">

  <img width="300" alt="Opened front" src="scripts/cfd/base_model/_renders/render-opened-front-high.png">

  <img width="300" alt="Opened streamline" src="scripts/cfd/openFoamCase/renders/opened-streamline-side-transparent.png">

  <img width="300" alt="Closed streamline" src="scripts/cfd/openFoamCase/renders/closed-streamline-front-transparent.png">
</div>
<!-- <br clear="right"> -->
Nicht zu vergessen ist dass für eine Kollisionsvorhersage eine Funktion y(x) benötigt wird, dafür muss die aufgestellte x(t) Funktion jeweils aufgelöst, umgekehrt und in y(t) eingesetzt werden. 


Unter Berücksichtigung dieser Faktoren werden die Bewegungsansätze zu Differentialgleichungen und die Lösungswege sowie die resultierenden Formeln nehmen an Komplexität zu. 


#### CFD


Den minimale aerodynamischen Verlustzustand erreicht das Auto in geschlossener Konfiguration, die maximal mögliche Abbrembsung wird vermutlich in vollkommen offenem Zustand erreicht.  

Für diese beiden Maximalzustände wurde das Auto modelliert und in 2 OpenFoam Cases simuliert. In der Pipeline später wird zwischen diesen beiden Werten linear interpoliert um einen realistischen Entscheidungsspielraum beim Thema Abbremsung und Strömungswiderstandswerten zu ermöglichen. 


Die verlinkten Ordner enthalten weitere Resultate aus [Blender](https://github.com/grn-x/sc-analysis/tree/main/scripts/cfd/base_model/_renders) und [ParaView](https://github.com/grn-x/sc-analysis/tree/main/scripts/cfd/openFoamCase/renders)

<!-- Achtung! Bild nicht aus docs readme ressourcen ordner gezogen!
<img align="left" width="300" hspace="20" vspace="5" alt="Sequenzen" src="scripts\cfd\openFoamCase\renders/opened-inlet-Streamlines-transparent-back.png">  -->

<br clear="all">

## [Sequenz 3](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A41%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C641.216%2Cnull%5D)
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter03_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter03_light.svg">
  <img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/readme/chapter03_light.svg">
</picture>
Für die Berechnung der Drehgeschwindigkeit des Kran-Auslegers nach der Kollision werden alle Trägheitsmomente auf einen Punkt äquivalenter Masse reduziert. Der Stoß zwischen Auto und Massepunkt wird nach dem teilelastischen Modell berechnet. Daraus lässt sich die Drehgeschwindigkeit bestimmen. 


<!-- Achtung! Bild nicht aus docs readme ressourcen ordner gezogen! -->
<img align="left" width="300" hspace="20" vspace="5" alt="Sequenzen" src="writeup/latex/resources/seq4/03-fem-screenshot.png" >

Zusätzlich habe ich den Kranauslegers in FreeCAD nachmodelliert und mittels CalculiX analysiert. Eine Interpretation befindet sich in der [Arbeit](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A53%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C710.059%2Cnull%5D).

<br clear="all">

## [Sequenz 4](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A55%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C555.791%2Cnull%5D)
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter04_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter04_light.svg">
  <img align="left" width="400" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/readme/chapter04_light.svg">
</picture>



Nun muss ein kurzer Zwischenschritt eingelegt werden. 
Die Rotation des Krans, wenn Sequenz 1 und 2 erfolgreich waren, haben wir nun. 
Die Startposition sowie Geschwindigkeit der Kugel lässt sich ebenfalls aus dem Film abschätzen. Den Winkel zu erraten, jedoch, unter welchem die rollende Kugel sich über die Brücke bewegen muss um das Gegengewicht des simultan rotierenden Kranes zu treffen ist beinahe unmöglich. 
Wir greifen Dom daher unter die Arme und parametrisieren diesen Wert gar nicht erst. 

Stattdessen berechnen wir den Kugelwinkel selbst, wir sorgen dafür dass sich Kugel und Krangewicht, sofern physikalisch möglich, immer automatisch treffen und die Kugel im bestmöglichen Winkel über die Brücke rollt. 

Dieses Unterfangen gestaltet sich schwieriger als gedacht. 

Wir beschreiben das Geschehen aus der Draufsicht, der einfachkeithalber muss auch zuerst das Bezugssystem transfomiert werden. Es wird um den Kugelursprung gekippt sodass dieser und der Kranmittelpunkt auf einer Horizontalen liegen. 


<img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/NumericApprox-Figure_4-original_system.png" >
<img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/NumericApprox-Figure_1-root-visualized.png" >
<img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/NumericApprox-Figure_3-angle_functions.png" >
<img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/kugel_kran_animation.gif" >



Anhand einiger Definitionen und Gegebenheiten können wir die Kugel durch eine Funktion der Strecke zum Kranumfang in Abhängigkeit vom Winkel beschreiben. Damit haben wir eine Metrik die nach mehreren Umformungen direkt mit der Ortsfunktion des Gewichts als Winkel in Abhängigkeit der Zeit verglichen werden kann. 



Mathematisch ist das eine Gleichung die umgestellt zu einem Nullstellenproblem wird. 

Und hier offenbart sich das nächste Hindernis: Trotz aller Anstrenungen ist die resultierende Funktion nicht analytisch lösbar, da sie keine geschlossene Form annehmen kann. Den Weg des Brute-Forcings habe ich bei der ursprünglichen Entscheidung diese Sequenz zu lösen aktiv vermieden und dennoch muss ich jetzt numerisch weitermachen.

Da in einem Simulationsdurchlauf der fertigen Pipeline am Ende mehrere tausend Parameterkombinationen durchprobiert werden sollen, approximiere ich mit einem Newton-Raphson Hybridverfahren. 
Nach gefundener Nullstelle und damit Gleichungslösung lässt sich der optimale Bahnwinkel berechnen und es kann zur letzten Sequenz fortgeschritten werden. 

Die ursprünglichen Scripte wurden in Python geschrieben und sind [hier](https://github.com/grn-x/sc-analysis/tree/main/scripts/pythonProject) zu finden. Zwischenzeitlich habe ich sie für den finalen Web-Workflow zu JS geportet: 
https://grn-x.github.io/sc-analysis/NumApproxRenderer.html




<br clear="all">

## [Sequenz 5](https://raw.githubusercontent.com/grn-x/sc-analysis/refs/heads/main/compressed.pdf#%5B%7B%22num%22%3A72%2C%22gen%22%3A0%7D%2C%7B%22name%22%3A%22XYZ%22%7D%2C85.039%2C394.446%2Cnull%5D)
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/resources/readme/chapter05_dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/resources/readme/chapter05_light.svg">
  <img align="left" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/readme/chapter05_light.svg">
</picture>

In einem finalen Akt werden alle Parameter und alle Rechnungsergebnisse in der Kollision von Kugel und Kranballast zusammengeführt und in einem Vektorwinkelvergleich auf ein einziges Vorzeichen herunter destilliert das besagt ob die abgelenkte Kugelbombe nun auf Ihrer neuen Bahn ins Wasser fällt oder über die Brücke in den Vatikan rollt und Dom et al. versagen. 

Dieses Werkzeug dient einer flächendeckenden Untersuchung: Anstatt einzelne Werte anzugeben werden Intervalle und Spannen definiert und Interpolationsschritte gegeben. 
Anschließend wird jede Wertekombination ausgerechnet und auf diesem 3-dimensionalem Koordinatensystem aufgetragen. Die Position bzw alle Achsen stehen für die Eingangswerte. Die Farbe und Größe des Punktes verrät Auskunft über den Erfolg dieses speziellen Parametersatzes. 
Mit 3 verfügbaren Achsen können auch nur 3 Eingangswerte in Intervalle überführt werden. Das sind alle Entscheidungen auf die Dom direkt Einfluss hat: 
Die Anfangsgeschwindigkeit, der Rampenwinkel und ob (und wie stark!) das schicke Mobil des edlen Herrs während der Flugphase durch Modifikation des cW Wertes abbremst, konstant bleibt oder beschleunigt. 
<img align="right" width="300" hspace="20" vspace="5" alt="Sequenzen" src="docs/resources/results-preview-aspect.png" >

Für alle anderen Eingangsparameter müssen vorher feste Werte angegeben werden.

An einer noch größer-dimensionalen Darstellung wäre ich sehr interessiert, leider fehlt mir die Fantasie wie soetwas leserlich umsetzbar wäre. Gerne melden :D 

Die finale Pipeline ist unter folgendem Link verfügbar:
https://grn-x.github.io/sc-analysis/results/






<br clear="all">

## Projektbaum
<details>
<summary>Erweitern für den aktuellen Projektbaum</summary>

```
./root
+--- docs
|   +--- .idea
|   |   +--- .gitignore
|   |   +--- docs.iml
|   |   +--- modules.xml
|   |   +--- vcs.xml
|   |   \--- workspace.xml
|   +--- archived
|   |   +--- literatureScans
|   |   |   +--- .gitignore
|   |   |   \--- tipler-268-269.jpg
|   |   +--- onlineArticles
|   |   |   +--- LinearAndQuadraticDrag.pdf
|   |   |   +--- TableOfIntegralsGradshteyn-Ryzhik-7th-2007.pdf
|   |   |   \--- TableOfIntegralsGradshteyn-Ryzhik-p71.png
|   |   +--- Bisektion-wiki.html
|   |   +--- bruteforce-wiki.html
|   |   +--- FastX-FFfandom.html
|   |   +--- FastX-wiki.html
|   |   +--- FiniteDifferenz.html
|   |   +--- GoogleMaps-ViaVittorioAmedeo-II-16.png
|   |   +--- Hernan-Reyes-FFfandom.html
|   |   +--- IMDb-errors-elevation.html
|   |   +--- IMDb-errors-locations.html
|   |   +--- Locations-Turin.html
|   |   +--- MetrischerRaum-wiki.html
|   |   +--- Newtonverfahren.html
|   |   +--- Nos-wiki.html
|   |   +--- PiazzaDelPopolo-wiki.html
|   |   +--- PiazzaSanCarlo-wiki.html
|   |   +--- PonteVittorioEmanuele-II-rome-wiki.html
|   |   +--- PonteVittorioEmanuele-I-turin-english-wiki.html
|   |   +--- PonteVittorioEmanuele-I-turin-Italian-wiki.html
|   |   +--- Quirinal-wiki.html
|   |   +--- RomeHeightMap.html
|   |   +--- SpanischeTreppe-wiki.html
|   |   +--- TorreDeiCapocci-wiki.html
|   |   \--- WegZeitGesetz-wiki.html
|   +--- demo
|   |   +--- calcs.html
|   |   +--- matterjsPreviewTest.html
|   |   \--- plotlyPreviewTest.html
|   +--- disputation
|   |   +--- imports
|   |   |   +--- components
|   |   |   |   \--- playback.js
|   |   |   +--- controllers
|   |   |   |   +--- autoanimate.js
|   |   |   |   +--- backgrounds.js
|   |   |   |   +--- controls.js
|   |   |   |   +--- focus.js
|   |   |   |   +--- fragments.js
|   |   |   |   +--- jumptoslide.js
|   |   |   |   +--- keyboard.js
|   |   |   |   +--- location.js
|   |   |   |   +--- notes.js
|   |   |   |   +--- overlay.js
|   |   |   |   +--- overview.js
|   |   |   |   +--- plugins.js
|   |   |   |   +--- pointer.js
|   |   |   |   +--- printview.js
|   |   |   |   +--- progress.js
|   |   |   |   +--- scrollview.js
|   |   |   |   +--- slidecontent.js
|   |   |   |   +--- slidenumber.js
|   |   |   |   \--- touch.js
|   |   |   +--- katex
|   |   |   |   \--- dist
|   |   |   |       +--- contrib
|   |   |   |       |   +--- auto-render.js
|   |   |   |       |   +--- auto-render.min.js
|   |   |   |       |   +--- auto-render.mjs
|   |   |   |       |   +--- copy-tex.js
|   |   |   |       |   +--- copy-tex.min.js
|   |   |   |       |   +--- copy-tex.mjs
|   |   |   |       |   +--- mathtex-script-type.js
|   |   |   |       |   +--- mathtex-script-type.min.js
|   |   |   |       |   +--- mathtex-script-type.mjs
|   |   |   |       |   +--- mhchem.js
|   |   |   |       |   +--- mhchem.min.js
|   |   |   |       |   +--- mhchem.mjs
|   |   |   |       |   +--- render-a11y-string.js
|   |   |   |       |   +--- render-a11y-string.min.js
|   |   |   |       |   \--- render-a11y-string.mjs
|   |   |   |       +--- fonts
|   |   |   |       |   +--- KaTeX_AMS-Regular.ttf
|   |   |   |       |   +--- KaTeX_AMS-Regular.woff
|   |   |   |       |   +--- KaTeX_AMS-Regular.woff2
|   |   |   |       |   +--- KaTeX_Caligraphic-Bold.ttf
|   |   |   |       |   +--- KaTeX_Caligraphic-Bold.woff
|   |   |   |       |   +--- KaTeX_Caligraphic-Bold.woff2
|   |   |   |       |   +--- KaTeX_Caligraphic-Regular.ttf
|   |   |   |       |   +--- KaTeX_Caligraphic-Regular.woff
|   |   |   |       |   +--- KaTeX_Caligraphic-Regular.woff2
|   |   |   |       |   +--- KaTeX_Fraktur-Bold.ttf
|   |   |   |       |   +--- KaTeX_Fraktur-Bold.woff
|   |   |   |       |   +--- KaTeX_Fraktur-Bold.woff2
|   |   |   |       |   +--- KaTeX_Fraktur-Regular.ttf
|   |   |   |       |   +--- KaTeX_Fraktur-Regular.woff
|   |   |   |       |   +--- KaTeX_Fraktur-Regular.woff2
|   |   |   |       |   +--- KaTeX_Main-Bold.ttf
|   |   |   |       |   +--- KaTeX_Main-Bold.woff
|   |   |   |       |   +--- KaTeX_Main-Bold.woff2
|   |   |   |       |   +--- KaTeX_Main-BoldItalic.ttf
|   |   |   |       |   +--- KaTeX_Main-BoldItalic.woff
|   |   |   |       |   +--- KaTeX_Main-BoldItalic.woff2
|   |   |   |       |   +--- KaTeX_Main-Italic.ttf
|   |   |   |       |   +--- KaTeX_Main-Italic.woff
|   |   |   |       |   +--- KaTeX_Main-Italic.woff2
|   |   |   |       |   +--- KaTeX_Main-Regular.ttf
|   |   |   |       |   +--- KaTeX_Main-Regular.woff
|   |   |   |       |   +--- KaTeX_Main-Regular.woff2
|   |   |   |       |   +--- KaTeX_Math-BoldItalic.ttf
|   |   |   |       |   +--- KaTeX_Math-BoldItalic.woff
|   |   |   |       |   +--- KaTeX_Math-BoldItalic.woff2
|   |   |   |       |   +--- KaTeX_Math-Italic.ttf
|   |   |   |       |   +--- KaTeX_Math-Italic.woff
|   |   |   |       |   +--- KaTeX_Math-Italic.woff2
|   |   |   |       |   +--- KaTeX_SansSerif-Bold.ttf
|   |   |   |       |   +--- KaTeX_SansSerif-Bold.woff
|   |   |   |       |   +--- KaTeX_SansSerif-Bold.woff2
|   |   |   |       |   +--- KaTeX_SansSerif-Italic.ttf
|   |   |   |       |   +--- KaTeX_SansSerif-Italic.woff
|   |   |   |       |   +--- KaTeX_SansSerif-Italic.woff2
|   |   |   |       |   +--- KaTeX_SansSerif-Regular.ttf
|   |   |   |       |   +--- KaTeX_SansSerif-Regular.woff
|   |   |   |       |   +--- KaTeX_SansSerif-Regular.woff2
|   |   |   |       |   +--- KaTeX_Script-Regular.ttf
|   |   |   |       |   +--- KaTeX_Script-Regular.woff
|   |   |   |       |   +--- KaTeX_Script-Regular.woff2
|   |   |   |       |   +--- KaTeX_Size1-Regular.ttf
|   |   |   |       |   +--- KaTeX_Size1-Regular.woff
|   |   |   |       |   +--- KaTeX_Size1-Regular.woff2
|   |   |   |       |   +--- KaTeX_Size2-Regular.ttf
|   |   |   |       |   +--- KaTeX_Size2-Regular.woff
|   |   |   |       |   +--- KaTeX_Size2-Regular.woff2
|   |   |   |       |   +--- KaTeX_Size3-Regular.ttf
|   |   |   |       |   +--- KaTeX_Size3-Regular.woff
|   |   |   |       |   +--- KaTeX_Size3-Regular.woff2
|   |   |   |       |   +--- KaTeX_Size4-Regular.ttf
|   |   |   |       |   +--- KaTeX_Size4-Regular.woff
|   |   |   |       |   +--- KaTeX_Size4-Regular.woff2
|   |   |   |       |   +--- KaTeX_Typewriter-Regular.ttf
|   |   |   |       |   +--- KaTeX_Typewriter-Regular.woff
|   |   |   |       |   \--- KaTeX_Typewriter-Regular.woff2
|   |   |   |       +--- katex.css
|   |   |   |       +--- katex.js
|   |   |   |       +--- katex.min.css
|   |   |   |       +--- katex.min.js
|   |   |   |       +--- katex.mjs
|   |   |   |       +--- katex-swap.css
|   |   |   |       +--- katex-swap.min.css
|   |   |   |       \--- README.md
|   |   |   +--- plugin
|   |   |   |   +--- highlight
|   |   |   |   |   +--- highlight.esm.js
|   |   |   |   |   +--- highlight.js
|   |   |   |   |   +--- monokai.css
|   |   |   |   |   +--- plugin.js
|   |   |   |   |   \--- zenburn.css
|   |   |   |   +--- markdown
|   |   |   |   |   +--- markdown.esm.js
|   |   |   |   |   +--- markdown.js
|   |   |   |   |   \--- plugin.js
|   |   |   |   +--- math
|   |   |   |   |   +--- katex.js
|   |   |   |   |   +--- math.esm.js
|   |   |   |   |   +--- math.js
|   |   |   |   |   +--- mathjax2.js
|   |   |   |   |   +--- mathjax3.js
|   |   |   |   |   \--- plugin.js
|   |   |   |   +--- notes
|   |   |   |   |   +--- notes.esm.js
|   |   |   |   |   +--- notes.js
|   |   |   |   |   +--- plugin.js
|   |   |   |   |   \--- speaker-view.html
|   |   |   |   +--- search
|   |   |   |   |   +--- plugin.js
|   |   |   |   |   +--- search.esm.js
|   |   |   |   |   \--- search.js
|   |   |   |   \--- zoom
|   |   |   |       +--- plugin.js
|   |   |   |       +--- zoom.esm.js
|   |   |   |       \--- zoom.js
|   |   |   +--- theme
|   |   |   |   +--- fonts
|   |   |   |   |   +--- league-gothic
|   |   |   |   |   |   +--- league-gothic.css
|   |   |   |   |   |   +--- league-gothic.eot
|   |   |   |   |   |   +--- league-gothic.ttf
|   |   |   |   |   |   +--- league-gothic.woff
|   |   |   |   |   |   \--- LICENSE
|   |   |   |   |   \--- source-sans-pro
|   |   |   |   |       +--- LICENSE
|   |   |   |   |       +--- source-sans-pro.css
|   |   |   |   |       +--- source-sans-pro-italic.eot
|   |   |   |   |       +--- source-sans-pro-italic.ttf
|   |   |   |   |       +--- source-sans-pro-italic.woff
|   |   |   |   |       +--- source-sans-pro-regular.eot
|   |   |   |   |       +--- source-sans-pro-regular.ttf
|   |   |   |   |       +--- source-sans-pro-regular.woff
|   |   |   |   |       +--- source-sans-pro-semibold.eot
|   |   |   |   |       +--- source-sans-pro-semibold.ttf
|   |   |   |   |       +--- source-sans-pro-semibold.woff
|   |   |   |   |       +--- source-sans-pro-semibolditalic.eot
|   |   |   |   |       +--- source-sans-pro-semibolditalic.ttf
|   |   |   |   |       \--- source-sans-pro-semibolditalic.woff
|   |   |   |   +--- beige.css
|   |   |   |   +--- black.css
|   |   |   |   +--- black-contrast.css
|   |   |   |   +--- blood.css
|   |   |   |   +--- dracula.css
|   |   |   |   +--- league.css
|   |   |   |   +--- moon.css
|   |   |   |   +--- night.css
|   |   |   |   +--- serif.css
|   |   |   |   +--- simple.css
|   |   |   |   +--- sky.css
|   |   |   |   +--- solarized.css
|   |   |   |   +--- white.css
|   |   |   |   +--- white_contrast_compact_verbatim_headers.css
|   |   |   |   \--- white-contrast.css
|   |   |   +--- utils
|   |   |   |   +--- color.js
|   |   |   |   +--- constants.js
|   |   |   |   +--- device.js
|   |   |   |   +--- loader.js
|   |   |   |   \--- util.js
|   |   |   +--- config.js
|   |   |   +--- index.js
|   |   |   +--- readme.md
|   |   |   +--- reset.css
|   |   |   +--- reveal.css
|   |   |   +--- reveal.esm.js
|   |   |   +--- reveal.esm.js.map
|   |   |   +--- reveal.js
|   |   |   \--- reveal.js.map
|   |   +--- presentation
|   |   |   +--- index.html
|   |   |   \--- main.js
|   |   +--- resources
|   |   |   +--- media
|   |   |   |   +--- 00_intro_sequences.png
|   |   |   |   +--- 00_sketch-initial.excalidraw
|   |   |   |   +--- GoogleMaps-Emanuele_I.png
|   |   |   |   +--- GoogleMaps-Emanuele_II.png
|   |   |   |   +--- ScreenShotBehindTheScenesBridge1.png
|   |   |   |   +--- seq2-sketch_detailed.png
|   |   |   |   +--- seq3-dom-nitro_boost.png
|   |   |   |   +--- seq3-dom-nitro_boost-airborne.png
|   |   |   |   +--- seq3-render-closed-back-lit.png
|   |   |   |   +--- seq3-render-opened-front-high.png
|   |   |   |   +--- seq3-screenshot-geogebra.png
|   |   |   |   +--- seq3-sketch.png
|   |   |   |   +--- seq4-fem-screenshot.png
|   |   |   |   +--- seq4-sketch.png
|   |   |   |   +--- seq5-angles.png
|   |   |   |   +--- seq5-sketch.png
|   |   |   |   +--- seq5-sketch-untransformed.png
|   |   |   |   \--- seq6-sketch.png
|   |   |   +--- anim_closed.mp4
|   |   |   +--- anim_opened-cropped.mp4
|   |   |   +--- num_approx_anim.gif
|   |   |   \--- readme.md
|   |   +--- CaptionParser.js
|   |   +--- detectEnv.html
|   |   +--- index.html
|   |   +--- LocEnvEval.js
|   |   +--- main.js
|   |   \--- revealSamples.html
|   +--- resources
|   |   +--- anim_closed.mp4
|   |   +--- anim_opened.mp4
|   |   +--- kugel_kran_animation.gif
|   |   +--- kugel_kran_animation-realistic.gif
|   |   +--- NumericApprox-Figure_1-root-bare.png
|   |   +--- NumericApprox-Figure_1-root-visualized.png
|   |   +--- NumericApprox-Figure_2-rotated_system.png
|   |   +--- NumericApprox-Figure_3-angle_functions.png
|   |   +--- NumericApprox-Figure_4-original_system.png
|   |   +--- results_preview.png
|   |   +--- results-preview-aspect.png
|   |   +--- sequences_1x_light_nobg.excalidraw.svg
|   |   +--- seqz_4_1x_light_nobg.excalidraw.svg
|   |   \--- seqz_5_1x_light_nobg.excalidraw.svg
|   +--- results
|   |   +--- embedd
|   |   |   \--- approx_mtd
|   |   |       +--- CraneBallPort.js
|   |   |       \--- index.html
|   |   +--- index.html
|   |   +--- main.js
|   |   \--- styles.css
|   +--- CraneBallPort.js
|   +--- index.html
|   +--- NumApproxRenderer.html
|   +--- README.md
|   +--- script.js
|   \--- styles.css
+--- ignore
|   +--- fastx
|   |   +--- allExcalidraw
|   |   |   +--- Untitled-2025-09-16-2308.excalidraw
|   |   |   +--- Untitled-2025-09-16-2316.excalidraw
|   |   |   +--- Untitled-2025-09-17-0002.excalidraw
|   |   |   +--- Untitled-2025-09-17-0027.excalidraw
|   |   |   +--- Untitled-2025-09-17-0034.excalidraw
|   |   |   +--- Untitled-2025-09-17-0034.png
|   |   |   +--- Untitled-2025-09-17-0034-duplicate.excalidraw
|   |   |   +--- Untitled-2025-09-17-0035.excalidraw.svg
|   |   |   \--- Untitled-2025-09-17-0036.excalidraw.png
|   |   +--- ressources
|   |   |   \--- MIT8_01F16_L29v02_360p.mp4
|   |   +--- exported_links_22-9-2025_23-45-41.html
|   |   +--- exported_links_22-9-2025_23-45-41.txt
|   |   \--- exported_links_22-9-2025_23-45-41-light.html
|   +--- fastX-graphics
|   |   +--- frame_03_0117.xcf
|   |   \--- frame_04_0174.xcf
|   +--- tenet
|   |   +--- excerpt.mp4
|   |   +--- excerpt_lossless.mp4
|   |   +--- excerpt_vitated.mp4
|   |   +--- Tenet.mp4
|   |   +--- Tenet-Mumbai_Bungee_Jump-4K.mp4
|   |   +--- Tenet-shortened.mp4
|   |   \--- Tenet-shortened_audio_compressed.mp4
|   +--- Fast X (2023) - Dom Saves The Vatican Scene.mp4
|   +--- FastX23-DomSavesTheVatican.mp4
|   \--- prevwexp.mp4
+--- rw-params
|   +--- fastX
|   |   +--- exported_links_13-5-2025_15-42-34.html
|   |   \--- FastX-compressed-inRoma.mp4
|   \--- tenet
|       +--- assets
|       |   +--- compilation_tenet_dark_bg.excalidraw.png
|       |   +--- compilation_tenet_light_nobg.excalidraw.svg
|       |   +--- readme.md
|       |   +--- VardhamTower-Hemer-south_view--shree-vardhan-south-elevation.png
|       |   +--- VardhamTower-Hemer-west_view--shree-vardhan-bhulabhai-desai-marg-warden-road.png
|       |   +--- VardhamTower-Hemer-west_view--shree-vardhan-upper-floors-behind-geeta-building.png
|       |   +--- VardhamTower-maps-east_view.png
|       |   +--- VardhamTower-maps-north_view.png
|       |   +--- VardhamTower-maps-north-west_view.png
|       |   +--- VardhamTower-maps-south_view.png
|       |   +--- VardhamTower-maps-south-east_view.png
|       |   +--- VardhamTower-osm_buildings-maps-environment.png
|       |   +--- VardhamTower-satellite-maps.png
|       |   +--- VardhamTower-satellite-maps-environment.png
|       |   \--- VardhamTower-Tenet-west_view-aerial.png
|       +--- datapoints_tenet.json
|       \--- Tenet-compressed-Breaking_into_Sanjay_Singh's_house.mp4
+--- scripts
|   +--- cad
|   |   +--- fem
|   |   |   +--- render
|   |   |   |   +--- Screenshot.png
|   |   |   |   +--- Screenshot-displacement-x-stretch-length.png
|   |   |   |   +--- Screenshot-displacement-y.png
|   |   |   |   \--- Screenshot-displacement-z-bend.png
|   |   |   \--- solver-temp
|   |   |       \--- FEMMeshNetgen.inp
|   |   +--- boom-lattice.20251110-070931.FCBak
|   |   +--- boom-lattice.FCStd
|   |   +--- boom-lattice_copy.FCStd
|   |   +--- boom-lattice-preFEM.FCStd
|   |   \--- dpr-boom-lattice.FCStd
|   +--- cfd
|   |   +--- base_model
|   |   |   +--- _renders
|   |   |   |   +--- bloat
|   |   |   |   |   +--- .gitignore
|   |   |   |   |   +--- hellcat_render1.png
|   |   |   |   |   +--- hellcat_render2-cycles.png
|   |   |   |   |   +--- hellcat_render3-cycles.png
|   |   |   |   |   +--- hellcat_render4-cycles.png
|   |   |   |   |   +--- hellcat_render5-cycles.png
|   |   |   |   |   +--- hellcat_render6-cycles.png
|   |   |   |   |   +--- hellcat_render7-cycles.png
|   |   |   |   |   \--- hellcat_render8-cycles.png
|   |   |   |   +--- blender-opened_screenshot-scene.png
|   |   |   |   +--- render-closed-back-lit.png
|   |   |   |   +--- render-closed-font-dark.png
|   |   |   |   +--- render-opened-front-high.png
|   |   |   |   \--- render-opened-front-low-dark.png
|   |   |   +--- refined
|   |   |   |   +--- bloat
|   |   |   |   |   +--- .gitignore
|   |   |   |   |   +--- dodge_charger_srt_hellcat.glb
|   |   |   |   |   +--- HellcatSRT_organized.blend
|   |   |   |   |   +--- HellcatSRT_organized.blend1
|   |   |   |   |   +--- HellcatSRT_organized_closed.stl
|   |   |   |   |   +--- HellcatSRT_organized1.blend
|   |   |   |   |   +--- HellcatSRT_organized2_closed_render.blend
|   |   |   |   |   +--- HellcatSRT-opened.glb
|   |   |   |   |   +--- HellcatSRT-opened.mtl
|   |   |   |   |   +--- HellcatSRT-opened.obj
|   |   |   |   |   +--- HellcatSRT-opened.stl
|   |   |   |   |   +--- HellcatSRT-opened_fixed.stl
|   |   |   |   |   +--- HellcatSRT-opened1.stl
|   |   |   |   |   \--- simplify_HellcatSRT_organized_closed.stl
|   |   |   |   +--- carClosedCfd.stl
|   |   |   |   +--- carOpenedCfd.stl
|   |   |   |   \--- credits.md
|   |   |   \--- smoothened
|   |   |       +--- bloat
|   |   |       |   +--- textures
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_BadgeA_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_CalliperBadgeA_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Grille1A_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Grille2A_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Grille4A_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorBase_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorBaseOpacity_baseColor.png
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorColor1_0_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorColor1_1_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorColor1_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorColor1Opacity_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_InteriorTillingColourZoneA_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Lights_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_2_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_3_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_4_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_5_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_6_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_7_baseColor.jpeg
|   |   |       |   |   +--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_8_baseColor.jpeg
|   |   |       |   |   \--- 020_Dodge_Charger_SRT_Hellcat_Wheel2A_9_baseColor.jpeg
|   |   |       |   +--- .gitignore
|   |   |       |   +--- carClosedCfd-misrotated.stl
|   |   |       |   +--- carClosedCfd-nonremeshed.stl
|   |   |       |   +--- carClosedCfd-non-smoothed-misoriented.stl
|   |   |       |   +--- carClosedCfd-pre_online-repair.stl
|   |   |       |   +--- coarse_Dodge_Charger_SRT_Hellcat.stl
|   |   |       |   +--- license.txt
|   |   |       |   +--- scene.bin
|   |   |       |   +--- scene.gltf
|   |   |       |   +--- simpleCarCfd.stl
|   |   |       |   \--- simpleCarCfd_online-fixed.stl
|   |   |       \--- carClosedCfd.stl
|   |   +--- openFoamCase
|   |   |   +--- carClosedCfd
|   |   |   |   +--- lesFiles
|   |   |   |   |   +--- Allrun
|   |   |   |   |   +--- controlDict
|   |   |   |   |   +--- functions
|   |   |   |   |   +--- fvSchemes
|   |   |   |   |   +--- fvSolution
|   |   |   |   |   \--- momentumTransport
|   |   |   |   +--- car
|   |   |   |   |   +--- 0
|   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   +--- polyMesh
|   |   |   |   |   |   |   +--- cellLevel
|   |   |   |   |   |   |   \--- pointLevel
|   |   |   |   |   |   +--- k
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 500
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- constant
|   |   |   |   |   |   +--- geometry
|   |   |   |   |   |   |   +--- car.stl
|   |   |   |   |   |   |   \--- README
|   |   |   |   |   |   +--- polyMesh
|   |   |   |   |   |   |   +--- boundary
|   |   |   |   |   |   |   +--- cellLevel
|   |   |   |   |   |   |   +--- faces
|   |   |   |   |   |   |   +--- level0Edge
|   |   |   |   |   |   |   +--- neighbour
|   |   |   |   |   |   |   +--- owner
|   |   |   |   |   |   |   +--- pointLevel
|   |   |   |   |   |   |   +--- points
|   |   |   |   |   |   |   \--- surfaceIndex
|   |   |   |   |   |   +--- momentumTransport
|   |   |   |   |   |   \--- physicalProperties
|   |   |   |   |   +--- postProcessing
|   |   |   |   |   |   +--- cutPlane
|   |   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   \--- 500
|   |   |   |   |   |   |       \--- yNormal.vtk
|   |   |   |   |   |   +--- forceCoeffs
|   |   |   |   |   |   |   \--- 0
|   |   |   |   |   |   |       \--- forceCoeffs.dat
|   |   |   |   |   |   \--- streamlines
|   |   |   |   |   |       +--- 0
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       \--- 500
|   |   |   |   |   |           +--- tracks.vtk
|   |   |   |   |   |           \--- tracks_initiall.vtk
|   |   |   |   |   +--- processor0
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor1
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor2
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor3
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor4
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor5
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor6
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor7
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- system
|   |   |   |   |   |   +--- blockMeshDict
|   |   |   |   |   |   +--- controlDict
|   |   |   |   |   |   +--- cutPlane
|   |   |   |   |   |   +--- decomposeParDict
|   |   |   |   |   |   +--- forceCoeffs
|   |   |   |   |   |   +--- functions
|   |   |   |   |   |   +--- fvSchemes
|   |   |   |   |   |   +--- fvSolution
|   |   |   |   |   |   +--- snappyHexMeshDict
|   |   |   |   |   |   \--- streamlines
|   |   |   |   |   +--- Allclean
|   |   |   |   |   +--- Allrun
|   |   |   |   |   \--- carClosedCfd.foam
|   |   |   |   +--- .gitignore
|   |   |   |   +--- Allclean
|   |   |   |   +--- Allrun
|   |   |   |   \--- paraviewstate.pvsm
|   |   |   +--- carOpenedCfd
|   |   |   |   +--- lesFiles
|   |   |   |   |   +--- Allrun
|   |   |   |   |   +--- AllrunZone.Identifier
|   |   |   |   |   +--- controlDict
|   |   |   |   |   +--- controlDictZone.Identifier
|   |   |   |   |   +--- functions
|   |   |   |   |   +--- functionsZone.Identifier
|   |   |   |   |   +--- fvSchemes
|   |   |   |   |   +--- fvSchemesZone.Identifier
|   |   |   |   |   +--- fvSolution
|   |   |   |   |   +--- fvSolutionZone.Identifier
|   |   |   |   |   +--- momentumTransport
|   |   |   |   |   \--- momentumTransportZone.Identifier
|   |   |   |   +--- car
|   |   |   |   |   +--- 0
|   |   |   |   |   |   +--- 0dpr
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   +--- polyMesh
|   |   |   |   |   |   |   +--- cellLevel
|   |   |   |   |   |   |   \--- pointLevel
|   |   |   |   |   |   +--- k
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 100
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 150
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 200
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 250
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 300
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 350
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 400
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 450
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 50
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- 500
|   |   |   |   |   |   +--- uniform
|   |   |   |   |   |   |   \--- time
|   |   |   |   |   |   +--- nut
|   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   +--- p
|   |   |   |   |   |   +--- phi
|   |   |   |   |   |   \--- U
|   |   |   |   |   +--- constant
|   |   |   |   |   |   +--- geometry
|   |   |   |   |   |   |   +--- carClosedCfd_ran.stl
|   |   |   |   |   |   |   \--- car.stl
|   |   |   |   |   |   +--- polyMesh
|   |   |   |   |   |   |   +--- boundary
|   |   |   |   |   |   |   +--- cellLevel
|   |   |   |   |   |   |   +--- cellProc
|   |   |   |   |   |   |   +--- faces
|   |   |   |   |   |   |   +--- level0Edge
|   |   |   |   |   |   |   +--- neighbour
|   |   |   |   |   |   |   +--- owner
|   |   |   |   |   |   |   +--- pointLevel
|   |   |   |   |   |   |   +--- points
|   |   |   |   |   |   |   \--- surfaceIndex
|   |   |   |   |   |   +--- momentumTransport
|   |   |   |   |   |   \--- physicalProperties
|   |   |   |   |   +--- postProcessing
|   |   |   |   |   |   +--- cutPlane
|   |   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 100
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 150
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 200
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 250
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 300
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 350
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 400
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 450
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 50
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   \--- 500
|   |   |   |   |   |   |       \--- yNormal.vtk
|   |   |   |   |   |   +--- forceCoeffs
|   |   |   |   |   |   |   \--- 0
|   |   |   |   |   |   |       \--- forceCoeffs.dat
|   |   |   |   |   |   +--- streamlines
|   |   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 100
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 150
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 200
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 250
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 300
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 350
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 400
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 450
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   +--- 50
|   |   |   |   |   |   |   |   \--- tracks.vtk
|   |   |   |   |   |   |   \--- 500
|   |   |   |   |   |   |       \--- tracks.vtk
|   |   |   |   |   |   \--- tracks-inlet-500.vtk
|   |   |   |   |   +--- postProcessing-backup
|   |   |   |   |   |   +--- cutPlane
|   |   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 100
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 150
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 200
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 250
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 300
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 350
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 400
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 450
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   +--- 50
|   |   |   |   |   |   |   |   \--- yNormal.vtk
|   |   |   |   |   |   |   \--- 500
|   |   |   |   |   |   |       \--- yNormal.vtk
|   |   |   |   |   |   +--- forceCoeffs
|   |   |   |   |   |   |   \--- 0
|   |   |   |   |   |   |       \--- forceCoeffs.dat
|   |   |   |   |   |   \--- streamlines
|   |   |   |   |   |       +--- 0
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 100
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 150
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 200
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 250
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 300
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 350
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 400
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 450
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       +--- 50
|   |   |   |   |   |       |   \--- tracks.vtk
|   |   |   |   |   |       \--- 500
|   |   |   |   |   |           \--- tracks.vtk
|   |   |   |   |   +--- processor0
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor1
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor2
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor3
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor4
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor5
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor6
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- processor7
|   |   |   |   |   |   +--- 0
|   |   |   |   |   |   |   +--- include
|   |   |   |   |   |   |   |   +--- fixedInlet
|   |   |   |   |   |   |   |   +--- frontBackUpperPatches
|   |   |   |   |   |   |   |   \--- initialConditions
|   |   |   |   |   |   |   +--- k
|   |   |   |   |   |   |   +--- nut
|   |   |   |   |   |   |   +--- nuTilda
|   |   |   |   |   |   |   +--- p
|   |   |   |   |   |   |   +--- phi
|   |   |   |   |   |   |   \--- U
|   |   |   |   |   |   \--- constant
|   |   |   |   |   |       \--- polyMesh
|   |   |   |   |   |           +--- boundary
|   |   |   |   |   |           +--- cellProcAddressing
|   |   |   |   |   |           +--- faceProcAddressing
|   |   |   |   |   |           +--- faces
|   |   |   |   |   |           +--- neighbour
|   |   |   |   |   |           +--- owner
|   |   |   |   |   |           +--- pointProcAddressing
|   |   |   |   |   |           \--- points
|   |   |   |   |   +--- system
|   |   |   |   |   |   +--- blockMeshDict
|   |   |   |   |   |   +--- controlDict
|   |   |   |   |   |   +--- cutPlane
|   |   |   |   |   |   +--- decomposeParDict
|   |   |   |   |   |   +--- forceCoeffs
|   |   |   |   |   |   +--- functions
|   |   |   |   |   |   +--- fvSchemes
|   |   |   |   |   |   +--- fvSolution
|   |   |   |   |   |   +--- snappyHexMeshDict
|   |   |   |   |   |   \--- streamlines
|   |   |   |   |   +--- Allclean
|   |   |   |   |   +--- Allrun
|   |   |   |   |   \--- CarOpenedCfd.foam
|   |   |   |   +--- .gitignore
|   |   |   |   +--- Allclean
|   |   |   |   +--- Allrun
|   |   |   |   +--- New Text Document.txt
|   |   |   |   \--- paraviewstate.pvsm
|   |   |   \--- renders
|   |   |       +--- anim_closed.mp4
|   |   |       +--- anim_opened.mp4
|   |   |       +--- closed-streamline-back-transparent.png
|   |   |       +--- closed-streamline-front-transparent.png
|   |   |       +--- closed-streamline-side-transparent.png
|   |   |       +--- closed-veloc-slice_side.png
|   |   |       +--- opened-inlet-Streamlines-transparent-back.png
|   |   |       +--- opened-snappyHexPressure.png
|   |   |       +--- opened-snappyHexVeloc.png
|   |   |       +--- opened-streamline-back.png
|   |   |       +--- opened-streamline-front.png
|   |   |       \--- opened-streamline-side-transparent.png
|   |   +--- Johannes.png
|   |   \--- parea.txt
|   +--- ps
|   |   +--- frames [...]
|   |   +--- frames_write_up
|   |   +--- desktop_extractFrames.ps1
|   |   +--- extractFrameIntervals.ps1
|   |   +--- extractFrames.ps1
|   |   +--- frame_03_0117.png
|   |   +--- frame_04_0112.png
|   |   +--- frame_04_0124.png
|   |   +--- frame_04_0126.png
|   |   +--- frame_04_0151.png
|   |   \--- frame_04_0174.png
|   \--- pythonProject
|       +--- .idea
|       |   +--- inspectionProfiles
|       |   |   \--- profiles_settings.xml
|       |   +--- .gitignore
|       |   +--- misc.xml
|       |   +--- modules.xml
|       |   +--- pythonProject.iml
|       |   +--- vcs.xml
|       |   \--- workspace.xml
|       +--- .venv [...]
|       +--- ignore
|       |   +--- golden_section.py
|       |   +--- kollision_analyse.png
|       |   +--- kollision_analyse_neu.png
|       |   \--- newton_raphson.py
|       +--- .gitignore
|       +--- DEPRECATED--reduced_golden_section.py
|       +--- fastX-br.py
|       +--- kugel_kran_animation-realistic.gif
|       +--- kugel_kran_animation-unrealistic.gif
|       +--- newton_raphson.py
|       \--- webp-to-png.py
+--- sketches
|   +--- fastX
|   |   +--- sequence-descriptions
|   |   |   +--- sequences2-geometry.excalidraw
|   |   |   +--- sequences3-geometry.excalidraw
|   |   |   +--- sequences4-geometry.excalidraw
|   |   |   +--- sequences5-geometry.excalidraw
|   |   |   +--- sequences6-geometry.excalidraw
|   |   |   \--- temp.excalidraw
|   |   +--- fastX_dark_bg.excalidraw.png
|   |   +--- fastX_light_nobg.excalidraw.svg
|   |   +--- seq3_Bahnkurven.ggb
|   |   +--- seq5_Bahndistanz.ggb
|   |   +--- seq5_rot-to-trans.ggb
|   |   +--- sequences_1x_light_nobg.excalidraw.svg
|   |   +--- sequences_3x_dark_bg.excalidraw.png
|   |   +--- seqz_4_1x_light_nobg.excalidraw.svg
|   |   +--- seqz_4_3x_dark_bg.excalidraw.png
|   |   +--- seqz_5_1x_light_nobg.excalidraw.svg
|   |   \--- seqz_5_3x_dark_bg.excalidraw.png
|   \--- tenet
|       +--- tenet_dark_bg.excalidraw.png
|       \--- tenet_light_nobg.excalidraw.svg
+--- writeup
|   \--- latex
|       +--- build
|       |   +--- .gitignore
|       |   +--- literature.aux.bbl
|       |   +--- literature.aux.blg
|       |   +--- literature.bbl
|       |   +--- literature.blg
|       |   +--- main.aux
|       |   +--- main.bbl
|       |   +--- main.bcf
|       |   +--- main.blg
|       |   +--- main.lof
|       |   +--- main.log
|       |   +--- main.out
|       |   +--- main.run.xml
|       |   +--- main.tex.bbl
|       |   +--- main.tex.blg
|       |   +--- main.toc
|       |   \--- texput.log
|       +--- chapters
|       |   +--- 2_ramp_angle.tex
|       |   +--- 3_curve.tex
|       |   +--- 3_curve_a_dgl.tex
|       |   +--- 4_cfd.tex
|       |   +--- 4_fem.tex
|       |   +--- 4_impact.tex
|       |   +--- 5_deflection.tex
|       |   +--- 6_success.tex
|       |   +--- anti_titlepage.tex
|       |   +--- bibliography.tex
|       |   +--- intro.tex
|       |   +--- intro_scenes.tex
|       |   \--- titlepage.tex
|       +--- resources
|       |   +--- 00_intro
|       |   |   +--- sequences.excalidraw
|       |   |   \--- sequences_blank_3x_nobg.png
|       |   +--- seq2
|       |   |   +--- 00_xy-angle_dom-pov.png
|       |   |   +--- sequences2-sketch_detailed.excalidraw
|       |   |   +--- sequences2-sketch_simple.excalidraw
|       |   |   +--- sketch-detailed.png
|       |   |   \--- sketch-simple.png
|       |   +--- seq3
|       |   |   +--- cheapCFDcollage.png
|       |   |   +--- dom-airborne-exhaust-nitroflames-lool.png
|       |   |   +--- dom-nitro_boost.png
|       |   |   +--- qualitativeAcceleration.excalidraw
|       |   |   +--- qualitativeAcceleration.png
|       |   |   +--- sequences3-sketch.excalidraw
|       |   |   \--- sketch.png
|       |   +--- seq4
|       |   |   +--- 00_sketch.excalidraw
|       |   |   +--- 00_sketch.png
|       |   |   +--- 01_sketch_boom.excalidraw
|       |   |   +--- 01_sketch_boom.png
|       |   |   +--- 02_sketch_weight.excalidraw
|       |   |   +--- 02_sketch_weight.png
|       |   |   +--- 03-fem-screenshot.png
|       |   |   \--- 03-fem-screenshot-2.png
|       |   +--- seq5
|       |   |   +--- 00_sketch-initial.excalidraw
|       |   |   +--- 00_sketch-initial.png
|       |   |   +--- 01_sketch-approx.excalidraw
|       |   |   +--- 01_sketch-approx.png
|       |   |   +--- 05_sketch-sphere.excalidraw
|       |   |   +--- 05_sketch-sphere.png
|       |   |   +--- 06_sketch-density.excalidraw
|       |   |   +--- 06_sketch-density.png
|       |   |   +--- 07_sketch-collision.excalidraw
|       |   |   +--- 07_sketch-collision.png
|       |   |   +--- 08_sketch-difference.excalidraw
|       |   |   \--- 08_sketch-difference.png
|       |   +--- seq6
|       |   |   +--- 00-sketch-result.png
|       |   |   \--- 01-placeholderresult.png
|       |   +--- z_candidates
|       |   |   +--- .gitignore
|       |   |   +--- frame_0028.png
|       |   |   +--- frame_0030.png
|       |   |   +--- frame_0045.png
|       |   |   +--- frame_0068.png
|       |   |   +--- frame_0091.png
|       |   |   \--- frame_0095.png
|       |   +--- anti-titelblatt.pdf
|       |   +--- titelblatt.pdf
|       |   \--- titelblatt-empty.pdf
|       +--- header.tex
|       +--- literature.bib
|       +--- main.pdf
|       +--- main.synctex.gz
|       +--- main.tex
|       \--- texput.log
+--- .gitignore
+--- readme.md
+--- toc.md
\--- tree-selective.ps1

            
```
</details>


### Bisherige Skizzen:
<details>
<summary>Veraltet</summary>

### Tenet Ein- und Ausbruch
![Tenet](sketches/tenet/tenet_dark_bg.excalidraw.png)
### Tenet Gebäude Analyse
![Tenet Buildings](rw-params/tenet/assets/compilation_tenet_dark_bg.excalidraw.png)
### Bildquellen
[Markdown Datei](rw-params/tenet/assets/readme.md)
### Kennziffern
[Attribute wichtiger Objekte](rw-params/tenet/datapoints_tenet.json)
</details>

---

### Gegenwärtiger Bearbeitungsgegenstand

#### Fast X Saving Rome Sequenzübersicht



#### Fast X Kausalkette 
![Fast X](sketches/fastX/fastX_dark_bg.excalidraw.png)


<!-- TODO insert geometry descriptions once finished -->

### Literaturquellen
[Provisorische Liste einiger in der Recherche verwendeter Quellen](rw-params/fastX/exported_links_13-5-2025_15-42-34.html) <!--TODO needs updating -->