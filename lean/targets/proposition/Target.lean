import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open scoped BigOperators

/-- The real adjacency matrix of the path on n vertices. -/
def BouthatChavezShengRemark43.pathAdj (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of (fun i j => if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then 1 else 0)

theorem BouthatChavezShengRemark43.pathAdjHermitian (n : ℕ) :
    (BouthatChavezShengRemark43.pathAdj n).IsHermitian := by
  classical
  simpa only [BouthatChavezShengRemark43.pathAdj, SimpleGraph.adjMatrix,
    SimpleGraph.pathGraph_adj] using (SimpleGraph.pathGraph n).isHermitian_adjMatrix ℝ

/-- The degree-d complete homogeneous symmetric polynomial at the path spectrum. -/
noncomputable def BouthatChavezShengRemark43.chs (n d : ℕ) : ℝ :=
  MvPolynomial.eval (BouthatChavezShengRemark43.pathAdjHermitian n).eigenvalues
    (MvPolynomial.hsymm (Fin n) ℝ d)

/-- The first expression in Remark 4.3. -/
noncomputable def BouthatChavezShengRemark43.trigForm (n d : ℕ) : ℝ :=
  (2 : ℝ) ^ (n + d) / (n + 1) * ∑ k ∈ Finset.Icc 1 n,
    (-1 : ℝ) ^ (k + 1) * Real.cos (Real.pi * k / (n + 1)) ^ (n - 1 + d) *
      Real.sin (Real.pi * k / (n + 1)) ^ 2

/-- The binomial coefficient extended by zero outside the range of lower indices. -/
def BouthatChavezShengRemark43.binomZ (upper : ℕ) (lower : ℤ) : ℤ :=
  if lower < 0 then 0 else (Nat.choose upper lower.toNat : ℤ)

/-- The second expression in Remark 4.3, summed over its finite integer support. -/
noncomputable def BouthatChavezShengRemark43.bilateralForm (n d : ℕ) : ℤ :=
  ∑ᶠ j : ℤ,
    let lower := (n + 1 : ℤ) * j + (d / 2 : ℕ)
    BouthatChavezShengRemark43.binomZ (n + d - 1) lower -
      BouthatChavezShengRemark43.binomZ (n + d - 1) (lower - 1)

/-- The two displayed identities of Bouthat–Chávez–Sheng, Remark 4.3. -/
def wishpool_target_prop : Prop :=
  ∀ n d : ℕ, 1 ≤ n → 2 ≤ d → Even d →
    BouthatChavezShengRemark43.chs n d = BouthatChavezShengRemark43.trigForm n d ∧
      BouthatChavezShengRemark43.chs n d = (BouthatChavezShengRemark43.bilateralForm n d : ℝ)
