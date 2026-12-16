import Mathlib
import Erdos514.Defs

-- SPDX-License-Identifier: Apache-2.0
-- Adapted from Sven Hardy Benson's erdos-514, revision c4cb3f9abe37ab1c70eea24221b282c58f26b3eac.
-- The repository LICENSE contains the Apache License, Version 2.0.

/-!
# Direct alternating-exponential construction

The definitions encode the manuscript exactly, with zero-based indexing for
the summands. The predicate below is the precise target. The proof of that target is in
Erdos514.Transcendence, and the public Comparator wrapper is in Solution.
-/


open Filter Polynomial
open scoped BigOperators


namespace Erdos514.DirectConstruction

/-- The paper's λ₀ = 0 and λₙ = 2n(n+1)(λₙ₋₁+n). -/
def coefficient : ℕ → ℕ
  | 0 => 0
  | n + 1 => 2 * (n + 1) * (n + 2) * (coefficient n + (n + 1))

/-- Zero-based sign: the first term has positive sign. -/
def sign (n : ℕ) : ℂ := if n % 2 = 0 then 1 else -1

/-- Zero-based term n corresponds to term n+1 in the paper. -/
noncomputable def term (n : ℕ) (z : ℂ) : ℂ :=
  Complex.exp ((coefficient (n + 1) : ℂ) *
    (sign n * z - ((n : ℂ) + 3 / 2)))

/-- The series; summability and differentiability are proof obligations. -/
noncomputable def counterexample (z : ℂ) : ℂ := ∑' n : ℕ, term n z

end Erdos514.DirectConstruction
