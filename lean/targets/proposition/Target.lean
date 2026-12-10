import Mathlib

open scoped BigOperators

noncomputable def entanglementBufferWeight (pg : ℝ) (n k : ℕ) : ℝ :=
  (n.choose k : ℝ) * pg ^ k * (1 - pg) ^ (n - k)

def entanglementBufferAdmissible {n : ℕ} (a b c d : Fin n → ℝ) : Prop :=
  ∀ k f, (1 / 4 : ℝ) ≤ f → f ≤ 1 →
    (0 ≤ c k * (f - 1 / 4) + d k ∧ c k * (f - 1 / 4) + d k ≤ 1) ∧
    (0 ≤ a k * (f - 1 / 4) + b k ∧
      a k * (f - 1 / 4) + b k ≤ (3 / 4) * (c k * (f - 1 / 4) + d k))

noncomputable def entanglementBufferAvailability
    (n : ℕ) (pg pc q gam fnew : ℝ) (a b c d : Fin n → ℝ) : ℝ :=
  let p := pc + q * (1 - (1 - pg) ^ n) * (1 - pc)
  let x := Real.exp gam - (1 - q + q * (1 - pg) ^ n) * (1 - pc)
  let ta := q * (1 - pc) * (a ⬝ᵥ fun k => entanglementBufferWeight pg n (k.val + 1)) / x
  let tb := q * (1 - pc) * (b ⬝ᵥ fun k => entanglementBufferWeight pg n (k.val + 1)) / p
  let tc := q * (1 - pc) * (c ⬝ᵥ fun k => entanglementBufferWeight pg n (k.val + 1)) / x
  let td := q * (1 - pc) * (d ⬝ᵥ fun k => entanglementBufferWeight pg n (k.val + 1)) / p
  let tgen := 1 / (1 - (1 - pg) ^ n)
  let tocc := (1 - ta + tc * (fnew - 1 / 4)) /
    (((1 - ta) * (1 - td) - tb * tc) * p)
  tocc / (tgen + tocc)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ (pg pc gam fnew : ℝ),
    0 < pg → pg ≤ 1 → 0 < pc → pc ≤ 1 → 0 ≤ gam → 1 / 4 < fnew → fnew ≤ 1 →
    ∀ (a b c d : Fin n → ℝ), entanglementBufferAdmissible a b c d → ∀ q : ℝ, 0 ≤ q → q ≤ 1 →
    entanglementBufferAvailability n pg pc 1 gam fnew 0 0 0 0 ≤
      entanglementBufferAvailability n pg pc q gam fnew a b c d
