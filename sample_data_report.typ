#set page(width: 210mm, height: 297mm, margin: (x: 18mm, top: 20mm, bottom: 18mm), fill: white)
#set text(font: ("Roboto", "Arial"), size: 10.5pt, fill: rgb("#0f172a"), lang: "ru")
#let accent = rgb("#0d9488")
#let muted = rgb("#64748b")

#let kpi(value, label) = block(
  fill: rgb("#f1f5f9"), radius: 6pt, inset: (x: 12pt, y: 10pt), width: 100%,
)[
  #text(size: 20pt, weight: "bold", fill: accent)[#value] \
  #text(size: 8.5pt, fill: muted)[#label]
]

#grid(columns: (1fr, 1fr), gutter: 8pt,
  [#text(size: 9pt, fill: muted, weight: "bold")[ОТЧЁТ ПО ДАННЫМ] \
   #text(size: 22pt, weight: "bold")[Продажи по филиалам] \
   #text(size: 9pt, fill: muted)[Период: ноябрь 2026 · источник: sales.csv]],
  align(right + bottom)[#text(size: 9pt, fill: muted)[Подготовлено за 4 минуты]]
)

#v(8pt)
#line(length: 100%, stroke: 1pt + rgb("#e2e8f0"))
#v(6pt)

#grid(columns: (1fr, 1fr, 1fr), gutter: 8pt,
  kpi("12,4 млн ₽", "Выручка за месяц"),
  kpi("+8,1 %", "К прошлому месяцу"),
  kpi("1 284", "Заказов"),
)

#v(12pt)
== Структура выручки по филиалам

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    align: (left, right, right, right),
    inset: 7pt,
    stroke: none,
    fill: (_, y) => if y == 0 { rgb("#0f172a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[Филиал],
      text(fill: white, weight: "bold")[Выручка, ₽],
      text(fill: white, weight: "bold")[Заказы],
      text(fill: white, weight: "bold")[Средний чек, ₽],
    ),
    [Санкт-Петербург], [5 120 400], [512], [10 000],
    [Москва], [4 380 900], [438], [10 002],
    [Казань], [1 742 300], [198], [8 799],
    [Новосибирск], [1 156 400], [136], [8 503],
    table.cell(colspan: 4, align: right)[#text(size: 8.5pt, fill: muted)[Дубликаты отброшены: 37 строк · Пропуски: 0]]
  ),
  caption: [Таблица 1. Выручка по филиалам за ноябрь 2026],
)

#v(6pt)
#figure(image("chart.svg", width: 70%), caption: [Рис. 1. Время подготовки отчёта до и после автоматизации])

#v(4pt)
#block(fill: rgb("#f0fdfa"), radius: 6pt, inset: 12pt, width: 100%)[
  #text(size: 9pt, fill: muted, weight: "bold")[ЧТО ВХОДИТ] \
  #text(size: 10pt)[Исходник отчёта (Typst), PDF, скрипт сборки из CSV/Excel, инструкция по запуску и 2 бесплатные правки.]
]
