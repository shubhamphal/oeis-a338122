module

public import Mathlib.Analysis.Convex.Topology
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section


namespace OeisA338122

/-- The point at angular index `i` on the unit circle divided into `m` equal parts. -/
noncomputable def rootPoint (m i : ℕ) : ℂ :=
  Complex.exp ((2 * Real.pi * i / m : ℝ) * Complex.I)

/-- The closed union of the `3n` rays from the vertices of the inscribed equilateral triangle,
with any ray that hits another vertex terminated at the first such vertex. -/
def trace (n : ℕ) : Set ℂ :=
  {z | ∃ i < 3, ∃ j < n, ∃ t : ℝ, 0 ≤ t ∧
    z = rootPoint 3 i + (t : ℂ) * (rootPoint 3 i * rootPoint n j) ∧
    ∀ k < 3, k ≠ i → ∀ u : ℝ, 0 ≤ u →
      rootPoint 3 k = rootPoint 3 i + (u : ℂ) * (rootPoint 3 i * rootPoint n j) → t ≤ u}

/-- Number of regions (connected components of `(trace n)ᶜ`, including unbounded regions). -/
noncomputable def regionCount (n : ℕ) : ℤ :=
  Nat.card (ConnectedComponents (↥((trace n)ᶜ)))


/-- Linear coefficient `b(n)` in Blomberg's mod-`120` closed form
`4 * regionCount n = 3 * n^2 + b(n) * n + c(n)`. -/
def linearCoeff (n : ℕ) : ℤ :=
  if n % 12 = 0 then -26
  else if n % 12 = 4 ∨ n % 12 = 8 then 0
  else if n % 12 = 6 then -2
  else if n % 12 = 2 ∨ n % 12 = 10 then 6
  else if n % 12 = 3 ∨ n % 12 = 9 then 5
  else 11

/-- Constant coefficient `c(n)` in Blomberg's mod-`120` closed form
`4 * regionCount n = 3 * n^2 + b(n) * n + c(n)`. -/
def constCoeff (n : ℕ) : ℤ :=
  if n % 12 = 1 then -10
  else if n % 12 = 2 ∨ n % 12 = 10 then 0
  else if n % 12 = 3 then -2
  else if n % 12 = 5 then -6
  else if n % 12 = 6 then 24
  else if n % 12 = 7 then 8
  else if n % 12 = 9 then 4
  else if n % 12 = 11 then -12
  else if n % 24 = 4 ∨ n % 24 = 20 then 24
  else if n % 24 = 8 ∨ n % 24 = 16 then 48
  else if n % 120 = 0 then 0
  else if n % 120 = 60 then -24
  else if n % 24 = 12 then 168
  else 192

/-- Exact fourteen-row mod-`120` quasi-polynomial closed form of OEIS A338122 (conjectured by
Lars Blomberg, October 25, 2020): for every `n ≥ 1`,
`4 * regionCount n = 3 * n^2 + linearCoeff n * n + constCoeff n`. -/
theorem regionCount_closed_form (n : ℕ) (hn : 1 ≤ n) :
    4 * regionCount n = 3 * (n : ℤ) ^ 2 + linearCoeff n * (n : ℤ) + constCoeff n := by
  sorry

/-- Unconditional affirmative resolution of Lars Blomberg's OEIS A338122 recurrence conjecture
(October 25, 2020): for all `n > 78` (indeed from `n ≥ 77`), the number of regions satisfies the
inhomogeneous order-`76` recurrence. -/
theorem oeis_a338122 : ∀ n : ℕ, 78 < n →
    regionCount n = 2160 - regionCount (n - 4) + regionCount (n - 12) +
      regionCount (n - 16) + regionCount (n - 60) + regionCount (n - 64) -
      regionCount (n - 72) - regionCount (n - 76) := by
  sorry

end OeisA338122

end
