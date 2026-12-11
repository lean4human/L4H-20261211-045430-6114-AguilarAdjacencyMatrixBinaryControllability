import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 0 < n → G.Connected →
    let A : Matrix (Fin n) (Fin n) ℝ := fun i j => if G.Adj i j then 1 else 0
    let p := A.charpoly
    p.Splits → p.roots.Nodup →
      ∃ b : Fin n → ℝ,
        (∀ i, b i = 0 ∨ b i = 1) ∧
          Submodule.span ℝ (Set.range (fun k : Fin n => (A ^ k.val).mulVec b)) = ⊤
