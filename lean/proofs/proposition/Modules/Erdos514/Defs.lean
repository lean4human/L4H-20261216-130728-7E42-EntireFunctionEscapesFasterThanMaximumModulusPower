import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

-- SPDX-License-Identifier: Apache-2.0
-- Adapted from Sven Hardy Benson's erdos-514, revision c4cb3f9abe37ab1c70eea24221b282c58f26b3eac.
-- The repository LICENSE contains the Apache License, Version 2.0.

/-!
# Definitions for Erdős Problem 514

The four definitions below are copied with unchanged bodies from
FormalConjectures/ErdosProblems/514.lean, as submitted in
google-deepmind/formal-conjectures#8514 (Apache-2.0, The Formal Conjectures Authors).
Ported via the supplied Palomar project.
-/


open Filter

namespace Erdos514

/-- A continuous path escaping to infinity. -/
def IsPathToInfinity (γ : ℝ → ℂ) : Prop :=
  Continuous γ ∧ Tendsto (fun t ↦ ‖γ t‖) atTop atTop

/-- Maximum modulus on the circle of radius r. -/
noncomputable def maxModulus (f : ℂ → ℂ) (r : ℝ) : ℝ :=
  ⨆ z : {z : ℂ // ‖z‖ = r}, ‖f z‖

/-- Infinite order, expressed by arbitrarily large maximum-modulus values. -/
def IsOfInfiniteOrder (f : ℂ → ℂ) : Prop :=
  ∀ C : ℝ, ∃ᶠ r in atTop, Real.exp (r ^ C) < maxModulus f r

/-- Finite order along each escaping path on which the modulus tends to infinity. -/
def HasFiniteOrderOnAsymptoticPaths (f : ℂ → ℂ) : Prop :=
  ∀ γ, IsPathToInfinity γ → Tendsto (fun t ↦ ‖f (γ t)‖) atTop atTop →
    ∃ C : ℝ, ∀ᶠ t in atTop, ‖f (γ t)‖ ≤ Real.exp (‖γ t‖ ^ C)

end Erdos514
