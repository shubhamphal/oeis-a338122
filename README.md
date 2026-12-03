# OEIS A338122: Regions Formed by Equal-Angle Rays from an Equilateral Triangle

Lean 4 formalization of an unconditional affirmative proof of Lars Blomberg's
conjectures on [OEIS A338122](https://oeis.org/A338122) (October 2020), with
companion paper in [`paper/oeis_a338122.pdf`](paper/oeis_a338122.pdf).

## Main Results

Place three points `rootPoint 3 i` (`i ∈ {0, 1, 2}`) at the vertices of an
equilateral triangle inscribed in the unit circle in `ℂ`, emit `n` evenly spaced
rays from each vertex starting along the outward radial direction and stopping
any ray at the first other vertex it meets (`trace n`), and let `regionCount n`
be the number of connected components of `(trace n)ᶜ`. All definitions and
theorems are in `OeisA338122.lean` (namespace `OeisA338122`), importing three
Mathlib modules and depending only on `propext`, `Classical.choice`, and
`Quot.sound`:

- `regionCount_closed_form`: for every `n ≥ 1`,
  `4 * regionCount n = 3 * (n : ℤ) ^ 2 + linearCoeff n * (n : ℤ) + constCoeff n`,
  establishing the exact fourteen-row mod-`120` quasi-polynomial closed form
  (including the drop of `48` regions at every multiple of `60` from sporadic
  pentagon-triangle triple concurrencies).
- `oeis_a338122`: for every `n > 78`,
  `regionCount n = 2160 - regionCount (n - 4) + regionCount (n - 12) + regionCount (n - 16) + regionCount (n - 60) + regionCount (n - 64) - regionCount (n - 72) - regionCount (n - 76)`.

## Repository Layout

- `OeisA338122.lean`: complete self-contained formalization (Mann's theorem for
  six-term vanishing sums of roots of unity, rational three-sine vanishing
  classification, general-position vertical sweep-line region count, pairwise
  and triple concurrency enumeration, and main theorems).
- `Challenge.lean`, `Solution.lean`, `comparator.json`: statement-only
  challenge module, solution entry point, and comparator configuration.
- `formalization.yaml`: project and theorem-alignment metadata.
- `paper/oeis_a338122.tex`, `paper/oeis_a338122.pdf`: companion AMS LaTeX paper.

## Building

Requires Lean `v4.35.0-rc2` (via `elan`):

```sh
lake exe cache get
lake build
```

## License

Apache-2.0 (see `LICENSE`).
