#import "plantilla.typ": *
#import "@preview/cetz:0.3.4"


#show: presentacion.with(
  titulo: "Aprendizaje Automático — Clase 1",
  autor: "JZ",
  curso: "EST-852 Machine Learning",
)

#portada(
  "Métodos de kernel y SVM",
  subtitulo: "Clase 7 · Preparación de sesión",
  autor: "JZ",
  institucion: "Instituto de Estadística, PUCV",
  fecha: "2026",
  logo: "logo-ies.png",
)

== Objetivos de la clase

- Entender el *truco del kernel* y por qué evita calcular $phi(x)$ explícitamente.
- Derivar el problema dual del margen blando.
- Implementar un SVM en Python y en R.

#v(0.6em)
#caja(titulo: "Idea clave")[
  Un kernel $K(x, x') = ⟨phi(x), phi(x')⟩$ calcula un producto interno en un espacio de mayor dimensión sin construir $phi$.
]

= Parte I: Teoría

== Margen máximo

#columnas[
  #h(0pt)
  Un hiperplano $w^top x + b = 0$ separa las clases con margen $2 / norm(w)$.

  Maximizar el margen equivale a minimizar $norm(w)^2 / 2$ sujeto a restricciones lineales.
][
  #caja(titulo: "Restricción", color: paleta.primario)[
    $ y_i (w^top x_i + b) >= 1 $
  ]
]

== Implementación en Python

```python
from sklearn.svm import SVC
modelo = SVC(kernel="rbf", C=1.0, gamma="scale")
modelo.fit(X_train, y_train)
print(modelo.score(X_test, y_test))
```

== Implementación en R

```r
library(e1071)
modelo <- svm(y ~ ., data = train, kernel = "radial", cost = 1)
mean(predict(modelo, test) == test$y)
```

#fuente-nota[Fuente de ejemplo: documentación de scikit-learn y e1071.]

= Parte II: Práctica

== Comparación de kernels

#table(
  columns: (1fr, 1fr, 2fr),
  inset: 9pt,
  stroke: 0.5pt + paleta.suave,
  fill: (x, y) => if y == 0 { paleta.primario } else { none },
  table.header(
    text(fill: white, weight: "bold")[Kernel],
    text(fill: white, weight: "bold")[Parámetros],
    text(fill: white, weight: "bold")[Cuándo usarlo],
  ),
  [Lineal], [$C$], [Datos alta dimensión, muchas variables],
  [Polinomial], [$d, C$], [Interacciones de orden fijo],
  [RBF], [$gamma, C$], [Frontera no lineal sin conocimiento previo],
)

== Ejemplo de figura

#figura(caption: [Logo del Instituto de Estadística, ejemplo de figura con pie.], ancho: 35%)[
  #image("logo-ies.png", width: 100%)
]

== Preguntas

#destacar[¿Qué pasa con el margen si $C$ tiende a infinito?]

#v(1em)
Gracias.


== Arquitectura de la red

#figura(caption: [Red neuronal densa con 4 entradas, 4 neuronas ocultas y 2 neuronas de salida.], ancho: 75%)[
  #cetz.canvas(length: 2cm, {
    import cetz.draw: *

    let n = (4, 4, 2)   // neuronas por capa
    let sep = 2.6       // separación horizontal entre capas
    let alto = 0.9      // separación vertical entre neuronas
    let r = 0.32        // radio de cada neurona

    // Posición (capa, índice) con las neuronas centradas verticalmente
    let p = (c, i) => {
      let k = n.at(c)
      ((c * sep), ((k - 1) / 2 - i) * alto)
    }

    // Conexiones entre capas consecutivas
    // Rótulo de peso: se ubica al 35 % de la conexión, desde la neurona de origen
    let rotulo-peso = (p0, p1, texto) => {
      let q = (
        p0.at(0) + 0.35 * (p1.at(0) - p0.at(0)),
        p0.at(1) + 0.35 * (p1.at(1) - p0.at(1)),
      )
      content(q, text(size: 9pt, fill: paleta.primario, texto), fill: white, padding: 0.05)
    }

    // Entrada -> capa oculta: pesos w^(1)_(a b)
    for a in range(4) {
      for b in range(4) {
        let p0 = p(0, a)
        let p1 = p(1, b)
        line(p0, p1, stroke: 0.4pt + paleta.suave)
        rotulo-peso(p0, p1, $w_(#(a + 1)#(b + 1))^((1))$)
      }
    }
    // Capa oculta -> salida: pesos w^(2)_(a b)
    for a in range(4) {
      for b in range(2) {
        let p0 = p(1, a)
        let p1 = p(2, b)
        line(p0, p1, stroke: 0.4pt + paleta.suave)
        rotulo-peso(p0, p1, $w_(#(a + 1)#(b + 1))^((2))$)
      }
    }

    // Neuronas
    for c in range(3) {
      for i in range(n.at(c)) {
        let relleno = if c == 0 { paleta.caja } else if c == 1 { paleta.primario } else { paleta.acento }
        circle(p(c, i), radius: r, fill: relleno, stroke: paleta.primario + 0.8pt)
      }
    }

    // Etiquetas de entrada y salida
    let entradas = ($x_1$, $x_2$, $x_3$, $x_4$)
    let salidas = ($y_1$, $y_2$)
    for i in range(4) {
      content((p(0, i).at(0) - 0.7, p(0, i).at(1)), text(size: 14pt, entradas.at(i)))
    }
    for i in range(2) {
      content((p(2, i).at(0) + 0.7, p(2, i).at(1)), text(size: 14pt, salidas.at(i)))
    }

    // Títulos de capa
    content((p(0, 0).at(0), -2.4), text(size: 16pt, fill: paleta.primario, weight: "bold")[Entrada])
    content((p(1, 0).at(0), -2.4), text(size: 16pt, fill: paleta.primario, weight: "bold")[Capa oculta])
    content((p(2, 0).at(0), -2.4), text(size: 16pt, fill: paleta.primario, weight: "bold")[Salida])
  })
]
