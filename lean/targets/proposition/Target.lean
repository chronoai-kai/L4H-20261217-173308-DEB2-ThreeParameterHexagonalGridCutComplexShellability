import Mathlib

/-- Axial cell coordinates for the three pairs of opposite sides.
For positive r, s, t, the lines fixing a + b, b, and a contain r, s, and t
cells on each respective side. When r = 1 the sum bounds are redundant. -/
def chandrakarGridCells (r s t : ℕ) : Finset (ℤ × ℤ) :=
  let aMax : ℤ := (s : ℤ) + (r : ℤ) - 2
  let bMax : ℤ := (t : ℤ) + (r : ℤ) - 2
  let sumMin : ℤ := (r : ℤ) - 1
  ((Finset.Icc 0 aMax).product (Finset.Icc 0 bMax)).filter fun c =>
    sumMin ≤ c.1 + c.2 ∧ c.1 + c.2 ≤ aMax + bMax - sumMin

/-- Cyclic corner offsets from the cell center (3a, a + 2b).
The embedding (x, y) ↦ (x / 2, √3 * y / 2) gives regular unit hexagons. -/
private def chandrakarCornerOffset : Fin 6 → ℤ × ℤ :=
  ![(2, 0), (1, 1), (-1, 1), (-2, 0), (-1, -1), (1, -1)]

private def chandrakarGridCorner (c : ℤ × ℤ) (i : Fin 6) : ℤ × ℤ :=
  let d := chandrakarCornerOffset i
  (3 * c.1 + d.1, c.1 + 2 * c.2 + d.2)

/-- The distinct tiling vertices incident with the selected cells. -/
def chandrakarGridVertices (r s t : ℕ) : Finset (ℤ × ℤ) :=
  (chandrakarGridCells r s t).biUnion fun c =>
    Finset.univ.image (chandrakarGridCorner c)

/-- Edges are consecutive corners of selected cells. The index i + 1 wraps modulo six. -/
def chandrakarThreeParameterHexagonalGrid (r s t : ℕ) :
    SimpleGraph ↥(chandrakarGridVertices r s t) where
  Adj u v :=
    u ≠ v ∧
      ∃ c ∈ chandrakarGridCells r s t, ∃ i : Fin 6,
        (u.val = chandrakarGridCorner c i ∧ v.val = chandrakarGridCorner c (i + 1)) ∨
        (v.val = chandrakarGridCorner c i ∧ u.val = chandrakarGridCorner c (i + 1))
  symm := ⟨by
    intro u v h
    obtain ⟨hne, c, hc, i, hSide⟩ := h
    exact ⟨Ne.symm hne, c, hc, i, hSide.elim Or.inr Or.inl⟩⟩
  loopless := by
    constructor
    intro v h
    exact h.1 rfl

private abbrev chandrakarDisconnectedSet {V : Type*} (G : SimpleGraph V) (k : ℕ) :=
  {T : Finset V // T.card = k ∧ ¬ (G.induce (↑T : Set V)).Connected}

/-- The faces lie in the complements of disconnected induced k-sets. -/
private def chandrakarCutFaces {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : Set (Finset V) :=
  {F | ∃ T : chandrakarDisconnectedSet G k, F ⊆ T.valᶜ}

/-- A shelling enumerates the maximal faces and satisfies the paper's ridge criterion.
The empty enumeration covers the void complex. -/
def chandrakarHasCutShelling {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ (n : ℕ) (facets : Fin n ≃ {F : Finset V // Maximal (· ∈ chandrakarCutFaces G k) F}),
    (∀ i, (facets i).val.card = Fintype.card V - k) ∧
    ∀ ⦃i j⦄, i < j →
      ∃ l < j, ∃ w ∈ (facets j).val \ (facets i).val,
        (facets l).val ∩ (facets j).val = (facets j).val \ {w}

def wishpool_target_prop : Prop :=
  ∀ r s t k : ℕ, 1 ≤ r → 1 ≤ s → 1 ≤ t → 4 ≤ k →
    chandrakarHasCutShelling (chandrakarThreeParameterHexagonalGrid r s t) k
