import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ r : ℕ, 1 ≤ r → r ≤ 5 →
      let supports :=
        (Finset.univ : Finset (Fin r)).powerset.filter
          (fun S => 1 ≤ S.card ∧ S.card ≤ 3)
      let covers : Finset (Finset (Fin r)) → Prop :=
        fun C => ∀ i : Fin r, ∃ S ∈ C, i ∈ S
      let minimalCovers := supports.powerset.filter
        (fun C => covers C ∧ ∀ D ∈ C.powerset, covers D → D = C)
      ∀ x : Finset (Fin r) → ℝ,
        (∀ S ∈ supports, 0 ≤ x S) →
        (∀ i : Fin r, Finset.sum (supports.filter (fun S => i ∈ S)) x = 1) →
        (∀ C ∈ supports.powerset, covers C →
          (∀ S ∈ C, 0 < x S) → r - 2 ≤ C.card) →
        (1 - Real.exp (-1 : ℝ)) ^ (2 : ℕ) ≤
          Finset.sum minimalCovers (fun C => Finset.prod C x)
