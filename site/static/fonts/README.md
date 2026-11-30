# Fonts

Served from this folder so the site makes no font requests to third parties.

| File | Font | Licence |
|---|---|---|
| `source-serif-4-*.woff2` | Source Serif 4 (variable, optical sizes), from Fontsource 5.3.1 | SIL OFL 1.1, `LICENSE-SourceSerif4.txt` |
| `jetbrains-mono-*.woff2` | JetBrains Mono (variable), from Fontsource 5.3.0 | SIL OFL 1.1, `LICENSE-JetBrainsMono.txt` |
| `crnt-symbols.woff2` | Subset of DejaVu Sans Mono 2.37 (arrows, operators, letterlike symbols, sub- and superscripts), renamed "CRNT Symbols" | Bitstream Vera licence and public domain, `LICENSE-DejaVu.txt` |
| `crnt-math.woff2` | Subset of Noto Sans Math (script, fraktur and double-struck letters, ℓ, ⬝), renamed "CRNT Math" | SIL OFL 1.1, `LICENSE-NotoSansMath.txt` |

The two subsets fill the gaps in JetBrains Mono for the Unicode used in the Lean files
(∀, →, ℝ, ₀, 𝓝, …). They were made with `fontTools.subset`.
