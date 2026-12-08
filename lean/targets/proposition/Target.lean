import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset

open scoped BigOperators

/-- A nonempty finite set in which every element is the sum of two elements of the set. -/
def BanakhRavskyProblem9.decomposable (D : Finset ℝ) : Prop :=
  D.Nonempty ∧ ∀ x ∈ D, ∃ y ∈ D, ∃ w ∈ D, x = y + w

/-- The least cardinality of a nonempty zero-sum subset, or `D.card + 1` if none exists. -/
noncomputable def BanakhRavskyProblem9.z (D : Finset ℝ) : ℕ := by
  classical
  let sizes := (D.powerset.filter (fun T => T.Nonempty ∧ (∑ x ∈ T, x) = 0)).image Finset.card
  exact (insert (D.card + 1) sizes).min' (Finset.insert_nonempty _ _)

/-- The set in Example 3, embedded from the integers into the reals. -/
def BanakhRavskyProblem9.exampleSet (n : ℕ) : Finset ℝ :=
  let powers := (Finset.range n).image (fun k => (2 : ℤ) ^ k)
  let translates := (Finset.range n).image (fun k => (2 : ℤ) ^ k - (2 : ℤ) ^ n + 1)
  (powers ∪ translates).map ⟨Int.cast, Int.cast_injective⟩

/-- The real dilation `D · r`, including zero and negative values of `r`. -/
noncomputable def BanakhRavskyProblem9.dilate (D : Finset ℝ) (r : ℝ) : Finset ℝ := by
  classical
  exact D.image (fun x => x * r)

/-- Banakh and Ravsky, arXiv:1903.03577v3, §1, Problem 9. -/
def wishpool_target_prop : Prop :=
  ∀ (D : Finset ℝ) (n : ℕ),
    BanakhRavskyProblem9.decomposable D →
    2 ≤ n →
    BanakhRavskyProblem9.z D = n →
    (n : ℝ) = (D.card : ℝ) / 2 →
    ∃ r : ℝ, D = BanakhRavskyProblem9.dilate (BanakhRavskyProblem9.exampleSet n) r
