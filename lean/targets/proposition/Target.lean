import Mathlib

/-- Encode the directed graph with one Boolean row for each source vertex. -/
def michelV1AdjacencyRows {n : ℕ} (arc : Fin n → Fin n → Bool) : List (List Bool) :=
  List.ofFn (fun src : Fin n => List.ofFn (fun dst : Fin n => arc src dst))

/-- Each upper-half-plane angle is realized at unit modulus by a compatible matrix. -/
def michelV1FullSpectralAngles {n : ℕ} (arc : Fin n → Fin n → Bool) : Prop :=
  ∀ θ : ℝ, 0 < θ → θ < Real.pi →
    ∃ A : Matrix (Fin n) (Fin n) ℝ,
      (∀ src dst, arc src dst = false → A dst src = 0) ∧
      Complex.exp ((θ : ℂ) * Complex.I) ∈
        spectrum ℂ (A.map (fun x => (x : ℂ)))

/-- Classify full spectral-angle realizability by a computable test on adjacency data. -/
def wishpool_target_prop : Prop :=
  ∃ classify : List (List Bool) → Bool,
    Computable classify ∧
      ∀ (n : ℕ) (arc : Fin n → Fin n → Bool),
        classify (michelV1AdjacencyRows arc) = true ↔ michelV1FullSpectralAngles arc
