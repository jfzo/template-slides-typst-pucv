// =============================================================
// plantilla.typ — Plantilla de diapositivas para cursos (16:9)
// Uso: #import "plantilla.typ": *  y luego #show: presentacion.with(...)
// =============================================================

// ---------- 1. Paleta de colores (ajustar aquí) ----------
#let paleta = (
  primario: rgb("#24588D"),  // títulos, encabezados (azul oscuro PUCV)
  acento:   rgb("#E73A34"),  // línea bajo el título, resaltados (rojo PUCV)
  texto:    rgb("#222222"),  // cuerpo de texto
  suave:    rgb("#6B7280"),  // pie de página, notas
  caja:     rgb("#ECE5E0"),  // fondo de cajas y bloques de código (beige PUCV)
  fondo:    white,
)

// ---------- 2. Tipografía (ajustar aquí) ----------
#let fuente = ("Fira Sans", "Inter", "DejaVu Sans")
#let fuente-codigo = ("DejaVu Sans Mono", "Fira Mono")

// ---------- 3. Dimensiones ----------
#let tamano-titulo = 30pt
#let tamano-cuerpo = 20pt
#let tamano-pie = 10pt

// ---------- 4. Plantilla principal ----------
#let presentacion(
  titulo: "",
  autor: "",
  curso: "",
  body,
) = {
  set document(title: titulo, author: autor)

  set page(
    width: 13.333in,
    height: 7.5in,
    fill: paleta.fondo,
    margin: (x: 0.9in, top: 0.85in, bottom: 0.9in),
    footer: context {
      set text(size: tamano-pie, fill: paleta.suave)
      grid(
        columns: (1fr, auto),
        [#curso #h(0.5em) · #h(0.5em) #autor],
        counter(page).display("1 / 1", both: true),
      )
    },
    footer-descent: 0.35in,
  )
  

  set text(font: fuente, size: tamano-cuerpo, fill: paleta.texto, lang: "es")
  set par(justify: false, leading: 0.65em, spacing: 1.1em)
  set list(indent: 0.2em, body-indent: 0.6em, spacing: 0.8em,
           marker: (text(fill: paleta.acento)[●], text(fill: paleta.primario)[–]))
  set enum(indent: 0.2em, body-indent: 0.6em, spacing: 0.8em)

  // Código: bloques con fondo suave y fuente monoespaciada
  show raw: set text(font: fuente-codigo, size: 16pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: paleta.caja,
    inset: (x: 14pt, y: 10pt),
    radius: 4pt,
    it,
  )

  // Enlaces en color primario
  show link: set text(fill: paleta.primario)

  // Diapositiva: "== Título" inicia una nueva diapositiva
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(below: 0.9em, width: 100%)[
      #text(size: tamano-titulo, weight: "bold", fill: paleta.primario)[#it.body]
      #v(0.15em)
      #line(length: 100%, stroke: 2.5pt + paleta.acento)
    ]
  }

  // Sección: "= Nombre" inicia una diapositiva de sección
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    align(horizon)[
      #block(width: 100%)[
        #line(length: 2.2in, stroke: 5pt + paleta.acento)
        #v(0.3em)
        #text(size: 44pt, weight: "bold", fill: paleta.primario)[#it.body]
      ]
    ]
  }

  // Encabezados de nivel 3 dentro de una diapositiva
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.5em)[
    #text(size: 22pt, weight: "bold", fill: paleta.primario)[#it.body]
  ]

  body
}

// ---------- 5. Componentes ----------

// Portada
#let portada(titulo, subtitulo: none, autor: "", fecha: "", institucion: "", logo: none, logo-ancho: 1.3in) = {
  pagebreak(weak: true)
  set page(footer: none)
  if logo != none {
    place(top + right, dx: 0in, dy: -0.35in)[#image(logo, width: logo-ancho)]
  }
  align(horizon)[
    #line(length: 3in, stroke: 6pt + paleta.acento)
    #v(0.4em)
    #text(size: 48pt, weight: "bold", fill: paleta.primario)[#titulo]
    #if subtitulo != none [
      #v(0.2em)
      #text(size: 24pt, fill: paleta.suave)[#subtitulo]
    ]
    #v(1.8em)
    #text(size: 20pt)[#autor]
    #linebreak()
    #text(size: 16pt, fill: paleta.suave)[#institucion #if fecha != "" [· #fecha]]
  ]
}

// Caja destacada con borde de acento
#let caja(titulo: none, color: paleta.acento, body) = block(
  width: 100%,
  fill: paleta.caja,
  inset: (x: 16pt, y: 12pt),
  radius: (right: 4pt),
  stroke: (left: 4pt + color),
  [
    #if titulo != none [#text(weight: "bold", fill: color)[#titulo] \ ]
    #body
  ],
)

// Dos columnas con proporción configurable
#let columnas(ratio: (1fr, 1fr), gutter: 1.5em, ..contenido) = grid(
  columns: ratio,
  gutter: gutter,
  ..contenido.pos(),
)

// Resaltado de texto en color de acento
#let destacar(body) = text(weight: "bold", fill: paleta.acento, body)

// Figura centrada con pie. Acepta cualquier contenido: imágenes,
// tablas o dibujos (p. ej. canvas de CeTZ).
#let figura(caption: none, ancho: 80%, body) = figure(
  block(width: ancho, align(center, body)),
  caption: if caption != none {
    text(size: 13pt, fill: paleta.suave)[#caption]
  },
  gap: 0.7em,
)

// Pie de cita o fuente, debajo de figuras o tablas
#let fuente-nota(body) = align(left)[
  #v(0.3em)
  #text(size: 12pt, fill: paleta.suave)[#body]
]
