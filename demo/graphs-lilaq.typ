#import "@preview/lilaq:0.5.0" as lq
#import "@preview/catppuccin:1.0.1": catppuccin, flavors
#show: catppuccin.with(flavors.mocha)

#set page(width: auto, height: auto, margin: 1cm)

#show: lq.theme.moon

= https://typst.app/universe/package/lilaq/
#v(5em)

#grid(
  columns: 2,
  gutter: 5em,
  [```typst
  #lq.diagram(
  lq.plot((0, 1, 2, 3, 4), (3, 5, 4, 2, 3))
)
```],
  [#lq.diagram(
  lq.plot((0, 1, 2, 3, 4), (3, 5, 4, 2, 3))
)],
[
  ```typst
#let xs = (0, 1, 2, 3, 4)

#lq.diagram(
  title: [Precious data],
  xlabel: $x$, 
  ylabel: $y$,

  lq.plot(xs, (3, 5, 4, 2, 3), mark: "s", label: [A]),
  lq.plot(
    xs, x => 2*calc.cos(x) + 3, 
    mark: "o", label: [B]
  )
)
```
],
[
#let xs = (0, 1, 2, 3, 4)

#lq.diagram(
  title: [Precious data],
  xlabel: $x$, 
  ylabel: $y$,

  lq.plot(xs, (3, 5, 4, 2, 3), mark: "s", label: [A]),
  lq.plot(
    xs, x => 2*calc.cos(x) + 3, 
    mark: "o", label: [B]
  )
)
],
[
  ```typst
#let months = ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")

#let precipitation = (56, 41, 53, 42, 60, 67, 81, 62, 56, 49, 48, 54)
#let temperature = (0.5, 1.4, 4.4, 9.7, 14.4, 17.8, 19.8, 19.5, 15.5, 10.4, 5.6, 2.2)


#lq.diagram(
  width: 8cm, 
  title: [Climate of Berlin],
  ylabel: [Temperature in °C],
  xlabel: [Month],
  legend: (position: left + top),
  margin: (top: 20%),

  yaxis: (mirror: false),
  xaxis: (
    ticks: months.map(rotate.with(-90deg, reflow: true)).enumerate(),
    subticks: none
  ),


  lq.yaxis(
    position: right,
    label: [Precipitation in mm],
    lq.bar(
      range(12), precipitation,
      fill: blue.lighten(40%),
      label: [Precipitation]
    ),
  ),
  

  lq.plot(
    range(12), temperature,
    label: [Temperature],
    color: red, stroke: 1pt, mark-size: 6pt,
  )
)
  ```
],
[#let months = ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")

#let precipitation = (56, 41, 53, 42, 60, 67, 81, 62, 56, 49, 48, 54)
#let temperature = (0.5, 1.4, 4.4, 9.7, 14.4, 17.8, 19.8, 19.5, 15.5, 10.4, 5.6, 2.2)


#lq.diagram(
  width: 8cm, 
  title: [Climate of Berlin],
  ylabel: [Temperature in °C],
  xlabel: [Month],
  legend: (position: left + top),
  margin: (top: 20%),

  yaxis: (mirror: false),
  xaxis: (
    ticks: months.map(rotate.with(-90deg, reflow: true)).enumerate(),
    subticks: none
  ),


  lq.yaxis(
    position: right,
    label: [Precipitation in mm],
    lq.bar(
      range(12), precipitation,
      fill: blue.darken(40%),
      label: [Precipitation]
    ),
  ),
  

  lq.plot(
    range(12), temperature,
    label: [Temperature],
    color: red, stroke: 1pt, mark-size: 6pt,
  )
)],
[
  ```typst

#let xs = range(4)

#let ys1 = (1.35, 3, 2.1, 4)
#let ys2 = (1.4, 3.3, 1.9, 4.2)

#let yerr1 = (0.2, 0.3, 0.5, 0.4)
#let yerr2 = (0.3, 0.3, 0.4, 0.7)

#lq.diagram(
  width: 5cm,
  legend: (position: left + top),

  lq.bar(xs, ys1, offset: -0.2, width: 0.4, label: [Left]),
  lq.bar(xs, ys2, offset: 0.2, width: 0.4, label: [Right]),
  
  lq.plot(
    xs.map(x => x - 0.2), ys1, 
    yerr: yerr1,
    color: black,
    stroke: none 
  ),
  lq.plot(
    xs.map(x => x + 0.2), ys2, 
    yerr: yerr2,
    color: black,
    stroke: none 
  )
)

#let xs = range(9)
#let ys = (12, 51, 23, 36, 38, 15, 10, 22, 86)

#lq.diagram(
  width: 9cm,
  xaxis: (subticks: none),

  lq.bar(
    xs, ys
  ),

  ..xs.zip(ys).map(((x, y)) => {
    let align = if y > 12 { top } else { bottom }
    lq.place(x, y, pad(0.2em)[#y], align: align)
  })
)
  ```
],
[
#let xs = range(4)

#let ys1 = (1.35, 3, 2.1, 4)
#let ys2 = (1.4, 3.3, 1.9, 4.2)

#let yerr1 = (0.2, 0.3, 0.5, 0.4)
#let yerr2 = (0.3, 0.3, 0.4, 0.7)

#lq.diagram(
  width: 5cm,
  legend: (position: left + top),

  lq.bar(xs, ys1, offset: -0.2, width: 0.4, label: [Left]),
  lq.bar(xs, ys2, offset: 0.2, width: 0.4, label: [Right]),
  
  lq.plot(
    xs.map(x => x - 0.2), ys1, 
    yerr: yerr1,
    color: black,
    stroke: none 
  ),
  lq.plot(
    xs.map(x => x + 0.2), ys2, 
    yerr: yerr2,
    color: black,
    stroke: none 
  )
)
],
[
  ```typst
#let xs = range(9)
#let ys = (12, 51, 23, 36, 38, 15, 10, 22, 86)

#lq.diagram(
  width: 9cm,
  xaxis: (subticks: none),

  lq.bar(
    xs, ys
  ),

  ..xs.zip(ys).map(((x, y)) => {
    let align = if y > 12 { top } else { bottom }
    lq.place(x, y, pad(0.2em)[#y], align: align)
  })
)
  ```
],
[
#let xs = range(9)
#let ys = (12, 51, 23, 36, 38, 15, 10, 22, 86)

#lq.diagram(
  width: 9cm,
  xaxis: (subticks: none),

  lq.bar(
    xs, ys
  ),

  ..xs.zip(ys).map(((x, y)) => {
    let align = if y > 12 { top } else { bottom }
    lq.place(x, y, pad(0.2em)[#y], align: align)
  })
)]

)