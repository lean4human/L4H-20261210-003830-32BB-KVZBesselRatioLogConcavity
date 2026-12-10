import Mathlib

noncomputable def kvzModifiedBesselI (ν z : ℝ) : ℝ :=
  ∑' k : ℕ, (z / 2) ^ ((2 * k : ℕ) + ν) /
    ((k.factorial : ℝ) * Real.Gamma (k + ν + 1))

def wishpool_target_prop : Prop :=
  ∀ ν1 ν2 a1 a2 : ℝ, 0 < ν2 → ν2 ≤ ν1 → 0 < a1 → a1 ≤ a2 →
    ConcaveOn ℝ (Set.Ioi 0)
      (fun x => Real.log (kvzModifiedBesselI ν1 (a1 * x) / kvzModifiedBesselI ν2 (a2 * x)))
