import Mathlib

open Polynomial

/-- An admissible path from the origin to the unit circle in the closed unit sublevel set. -/
private def admissiblePath (f : ℂ[X]) (γ : ℝ → ℂ) : Prop :=
  ContinuousOn γ (Set.Icc (0 : ℝ) 1) ∧
    γ 0 = 0 ∧ ‖γ 1‖ = 1 ∧
    ∀ t ∈ Set.Icc (0 : ℝ) 1, ‖f.eval (γ t)‖ ≤ 1

/-- Existence of a rectifiable path, as supplied by the construction in Proposition 9.7. -/
def wishpool_target_prop : Prop :=
  ∀ f : ℂ[X], f.Monic → 1 ≤ f.natDegree →
    (∀ z : ℂ, f.eval z = 0 → ‖z‖ ≤ 1) →
    ∃ γ : ℝ → ℂ, admissiblePath f γ ∧ eVariationOn γ (Set.Icc (0 : ℝ) 1) < ⊤
