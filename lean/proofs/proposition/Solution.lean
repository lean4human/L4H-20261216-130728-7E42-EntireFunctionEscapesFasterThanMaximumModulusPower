import Target
import Erdos514.Transcendence

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  open Erdos514.DirectConstruction in
  have hp : ¬ ∃ p : Polynomial ℂ, ∀ z : ℂ, counterexample z = p.eval z := by
    rintro ⟨p, hp⟩
    have hsmall := (polynomial_littleO p).bound (show (0 : ℝ) < 1 / 2 by norm_num)
    have hbad : ∀ᶠ x : ℝ in Filter.atTop, False := by
      filter_upwards [hsmall, norm_counterexample_real_eventually_ge_one] with x hx hpos
      rw [← hp (x : ℂ)] at hx
      linarith
    exact hbad.exists.choose_spec
  open Erdos514.DirectConstruction in
  obtain ⟨ε, hε, γ, hc, he, htend⟩ := h counterexample differentiable_counterexample hp
  have hevent := Filter.eventually_atTop.1 (htend.eventually_ge_atTop 1)
  obtain ⟨T, hT⟩ := hevent
  obtain ⟨t, ht, hsmall⟩ := Erdos514.DirectConstruction.counterexample_small_ratio hε ⟨hc, he⟩ zero_lt_one T
  exact (not_lt_of_ge (hT t ht)) hsmall
