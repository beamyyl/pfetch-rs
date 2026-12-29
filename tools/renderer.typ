#import "@preview/ansi-render:0.9.1": *

#set page(width: auto, height: auto, margin: .5cm)

// Draw Braille on a terminal grid so fallback fonts cannot show inactive dots.
#show regex("[\u{2800}-\u{28ff}]"): cell => context {
  let bits = str.to-unicode(cell.text) - 0x2800
  let (width, height) = measure([M])
  box(width: width, height: height, baseline: 0.3em, {
    // Unicode numbers the first three rows down each column, then the last row.
    for (i, mask) in (1, 8, 2, 16, 4, 32, 64, 128).enumerate() {
      if calc.rem(calc.floor(bits / mask), 2) == 1 {
        place(top + left, dx: (calc.rem(i, 2) + 0.5) * width / 2,
          dy: (calc.floor(i / 2) + 0.5) * height / 4,
          move(dx: -50%, dy: -50%, circle(radius: width * 0.21, fill: text.fill)))
      }
    }
  })
}

#ansi-render(
  read("./tmp"),
  theme: terminal-themes.putty,
  bold-is-bright: true,
  font: "JetBrains Mono",
  inset: 8pt,
  radius: 5pt,
)
