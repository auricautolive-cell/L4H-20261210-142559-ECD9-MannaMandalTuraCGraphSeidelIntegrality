import Mathlib

open Polynomial
open scoped BigOperators Classical

/- The recursive graph and matrix representations follow the frozen C97B
   statement for the Seidel gap of the same graph family. -/

/-- Vertices of the successive disjoint unions, in reverse creation order. -/
def CGraphSeidelIntegrality.Vertices : List ℕ → Type
  | [] => PEmpty
  | a :: rest => CGraphSeidelIntegrality.Vertices rest ⊕ Fin a

instance CGraphSeidelIntegrality.vertexFintype :
    (rev : List ℕ) → Fintype (CGraphSeidelIntegrality.Vertices rev)
  | [] => inferInstanceAs (Fintype PEmpty)
  | a :: rest => by
      change Fintype (CGraphSeidelIntegrality.Vertices rest ⊕ Fin a)
      letI := CGraphSeidelIntegrality.vertexFintype rest
      infer_instance

/-- Definition 2.3, with the edgeless first block obtained from the empty graph. -/
def CGraphSeidelIntegrality.reverseCGraph :
    (rev : List ℕ) → SimpleGraph (CGraphSeidelIntegrality.Vertices rev)
  | [] => ⊥
  | a :: rest => ((CGraphSeidelIntegrality.reverseCGraph rest).sum (⊤ : SimpleGraph (Fin a)))ᶜ

/-- The real Seidel matrix with the convention in Section 2. -/
noncomputable def CGraphSeidelIntegrality.seidelMatrix {V : Type} (G : SimpleGraph V) : Matrix V V ℝ :=
  Matrix.of (fun _ _ => 1) - 1 - (2 : ℝ) • G.adjMatrix ℝ

/-- Compute the two integer polynomials for the prefix. The list is reversed,
and the sign argument gives the sign inside its last block in the full graph. -/
noncomputable def CGraphSeidelIntegrality.signedPrefixPolynomials :
    List ℕ → Bool → ℤ[X] × ℤ[X]
  | [], _ => (1, 0)
  | a :: rest, lastPositive =>
    let (p, r) := CGraphSeidelIntegrality.signedPrefixPolynomials rest (!lastPositive)
    let d : ℤ := if lastPositive then 1 else -1
    let b : ℤ[X] := X - C (d * ((a : ℤ) - 1))
    (b * p - C (a : ℤ) * r, C (a : ℤ) * p + (b - C (2 * d * (a : ℤ))) * r)

/-- Given the positive block sizes before the last block, classify the allowed
last sizes by integer polynomial divisibility in a range set by the prefix. -/
def CGraphSeidelIntegrality.integralCompletion (sizes : List ℕ) (lastSize : ℕ) : Prop :=
  let (p, r) := CGraphSeidelIntegrality.signedPrefixPolynomials sizes.reverse false
  let bound : ℤ := 2 * (sizes.sum : ℤ)
  ∃ roots : Fin sizes.length → ℤ,
    (∀ i, -bound ≤ roots i ∧ roots i ≤ bound) ∧
    (∏ i, (X - C (roots i))) ∣ (X + 1) * p - C (lastSize : ℤ) * (p + r)

/-- The Seidel-integrality branch of Open Problem 14.1 for Definition 2.3. -/
def wishpool_target_prop : Prop :=
  ∀ (sizes : List ℕ) (lastSize : ℕ), (∀ a ∈ sizes, 0 < a) → 0 < lastSize →
    ((∀ x : ℝ, x ∈ spectrum ℝ
        (CGraphSeidelIntegrality.seidelMatrix
          (CGraphSeidelIntegrality.reverseCGraph (lastSize :: sizes.reverse))) →
        ∃ z : ℤ, x = (z : ℝ)) ↔
      CGraphSeidelIntegrality.integralCompletion sizes lastSize)
