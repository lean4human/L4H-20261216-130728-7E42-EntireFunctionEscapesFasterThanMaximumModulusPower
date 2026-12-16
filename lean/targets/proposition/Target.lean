import Mathlib

open Filter

noncomputable def erdos514MaximumModulus (f : ℂ → ℂ) (r : ℝ) : ℝ :=
  ⨆ z : {z : ℂ // ‖z‖ = r}, ‖f z‖

def wishpool_target_prop : Prop :=
  ∀ f : ℂ → ℂ, Differentiable ℂ f →
    (¬ ∃ p : Polynomial ℂ, ∀ z : ℂ, f z = p.eval z) →
    ∃ ε : ℝ, 0 < ε ∧
      ∃ γ : ℝ → ℂ, Continuous γ ∧
        Tendsto (fun t ↦ ‖γ t‖) atTop atTop ∧
        Tendsto (fun t ↦ ‖f (γ t)‖ / Real.rpow (erdos514MaximumModulus f ‖γ t‖) ε)
          atTop atTop
