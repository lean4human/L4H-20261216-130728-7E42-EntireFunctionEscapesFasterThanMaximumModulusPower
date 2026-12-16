import Erdos514.SmallRatio

-- SPDX-License-Identifier: Apache-2.0
-- Adapted from Sven Hardy Benson's erdos-514, revision c4cb3f9abe37ab1c70eea24221b282c58f26b3eac.
-- The repository LICENSE contains the Apache License, Version 2.0.

/-!
# Algebraic transcendence and the unconditional negative answer

Use the leading monomial asymptotics for polynomials over ℂ, rather than
merely proving that the witness is not a polynomial function.
-/


open Filter Polynomial Bornology Asymptotics
open scoped Topology BigOperators


namespace Erdos514.DirectConstruction

theorem real_coe_cobounded :
    Tendsto (fun x : ℝ => (x : ℂ)) atTop (cobounded ℂ) := by
  apply tendsto_norm_atTop_iff_cobounded.mp
  simpa [Complex.norm_real, Real.norm_eq_abs] using
    (tendsto_abs_atTop_atTop : Tendsto (fun x : ℝ => |x|) atTop atTop)

/-- Every polynomial is negligible compared to the witness on the real line. -/
theorem polynomial_littleO (p : ℂ[X]) :
    (fun x : ℝ => p.eval (x : ℂ)) =o[atTop]
      (fun x : ℝ => counterexample (x : ℂ)) := by
  have hmono : (fun z : ℂ => p.leadingCoeff * z ^ p.natDegree) =O[cobounded ℂ]
      (fun z : ℂ => z ^ p.natDegree) := by
    apply IsBigO.of_bound ‖p.leadingCoeff‖
    exact Eventually.of_forall (fun z => by rw [norm_mul])
  have hp : (fun x : ℝ => p.eval (x : ℂ)) =O[atTop]
      (fun x : ℝ => (x : ℂ) ^ p.natDegree) :=
    ((Polynomial.isEquivalent_cobounded_leading_monomial (P := p)).isBigO.trans
      hmono).comp_tendsto real_coe_cobounded
  have hpow : (fun x : ℝ => (x : ℂ) ^ p.natDegree) =o[atTop]
      (fun x : ℝ => Real.exp (4 * x)) := by
    refine IsLittleO.of_bound fun c hc => ?_
    filter_upwards [(isLittleO_pow_exp_pos_mul_atTop p.natDegree
      (by norm_num : (0 : ℝ) < 4)).bound hc] with x hx
    change ‖x ^ p.natDegree‖ ≤ c * ‖Real.exp (4 * x)‖ at hx
    simpa only [norm_pow, Complex.norm_real] using hx
  have hexp : (fun x : ℝ => Real.exp (4 * x)) =O[atTop]
      (fun x : ℝ => counterexample (x : ℂ)) := by
    apply IsBigO.of_bound (Real.exp 6)
    refine Eventually.of_forall fun x => ?_
    rw [Real.norm_of_nonneg (Real.exp_pos _).le]
    calc
      Real.exp (4 * x) = Real.exp 6 * Real.exp (4 * (x - 3 / 2)) := by
        rw [← Real.exp_add]
        congr 1
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (real_growth x) (Real.exp_pos _).le
  exact (hp.trans_isLittleO hpow).trans_isBigO hexp

/-- A nonzero complex polynomial has modulus bounded away from zero on
the sufficiently large positive real axis. -/
theorem one_bigO_polynomial {p : ℂ[X]} (hp : p ≠ 0) :
    (fun _ : ℝ => (1 : ℂ)) =O[atTop] (fun x : ℝ => p.eval (x : ℂ)) := by
  have hdeg : (1 : ℂ[X]).degree ≤ p.degree := by
    rw [Polynomial.degree_one, Polynomial.degree_eq_natDegree hp]
    exact_mod_cast Nat.zero_le p.natDegree
  have h := (Polynomial.isBigO_cobounded_of_degree_le hdeg).comp_tendsto real_coe_cobounded
  simpa only [Function.comp_def, Polynomial.eval_one] using h

theorem norm_counterexample_real_eventually_ge_one :
    ∀ᶠ x : ℝ in atTop, 1 ≤ ‖counterexample (x : ℂ)‖ := by
  filter_upwards [eventually_ge_atTop (2 : ℝ)] with x hx
  exact (Real.one_le_exp (by linarith)).trans (real_growth x)

end Erdos514.DirectConstruction
