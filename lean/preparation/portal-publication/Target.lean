import Mathlib

open scoped Matrix BigOperators

noncomputable def mo479815SignedAdj {n : ℕ} (G : SimpleGraph (Fin n))
    (σ : Sym2 (Fin n) → Bool) : Matrix (Fin n) (Fin n) ℝ := by
  classical
  exact fun i j => if G.Adj i j then (if σ s(i,j) then 1 else -1) else 0

private theorem mo479815SignedHermitian {n : ℕ} (G : SimpleGraph (Fin n))
    (σ : Sym2 (Fin n) → Bool) : (mo479815SignedAdj G σ).IsHermitian := by
  classical
  apply Matrix.isHermitian_iff_isSymm.mpr
  ext i j
  simp only [Matrix.transpose_apply, mo479815SignedAdj, G.adj_comm, Sym2.eq_swap]

noncomputable def mo479815UnderlyingAdj {n : ℕ} (G : SimpleGraph (Fin n)) :
    Matrix (Fin n) (Fin n) ℝ := by
  classical
  exact G.adjMatrix ℝ

private theorem mo479815UnderlyingHermitian {n : ℕ} (G : SimpleGraph (Fin n)) :
    (mo479815UnderlyingAdj G).IsHermitian := by
  classical
  exact G.isHermitian_adjMatrix ℝ

noncomputable def mo479815OrderedSpectrum {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ)
    (hM : M.IsHermitian) : Fin n → ℝ :=
  fun i => hM.eigenvalues₀ (Fin.cast (Fintype.card_fin n).symm i)

noncomputable def mo479815Beta {n : ℕ} (G : SimpleGraph (Fin n))
    (σ : Sym2 (Fin n) → Bool) : ℝ :=
  ∑ i : Fin n,
    (mo479815OrderedSpectrum (mo479815SignedAdj G σ) (mo479815SignedHermitian G σ) i -
      mo479815OrderedSpectrum (mo479815UnderlyingAdj G) (mo479815UnderlyingHermitian G) i) ^ 2

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (σ : Sym2 (Fin n) → Bool)
    (u v : Fin n), G.Adj u v →
      mo479815Beta (G.deleteEdges {s(u,v)}) σ ≤ mo479815Beta G σ
