import Mathlib

def wishpool_target_prop : Prop :=
  let Diagram := List (ℕ × ℕ × ℕ)
  let Triple := List ℕ × List ℕ × List ℕ
  let validDiagram : Diagram → Prop := fun d =>
    d.Pairwise (fun a b => a.1 > b.1) ∧
      ∀ block ∈ d, block.1 % 2 = 1
  let validTriple : Triple → Prop := fun t =>
    t.1.Pairwise (fun a b => a > b) ∧
      (∀ a ∈ t.1, 0 < a) ∧
      t.2.1.Pairwise (fun a b => a ≥ b) ∧
      (∀ b ∈ t.2.1, b % 4 = 2) ∧
      t.2.2.Pairwise (fun a b => a > b) ∧
      (∀ c ∈ t.2.2, c % 6 = 3)
  let diagramWeight : Diagram → ℕ := fun d =>
    (d.map (fun block => block.1 * (block.2.1 + 1 + block.2.2))).sum
  let tripleWeight : Triple → ℕ := fun t => t.1.sum + t.2.1.sum + t.2.2.sum
  ∃ (toTriple : Diagram → Triple) (toDiagram : Triple → Diagram),
    Computable toTriple ∧ Computable toDiagram ∧
      (∀ d : Diagram, validDiagram d →
        validTriple (toTriple d) ∧
          tripleWeight (toTriple d) = diagramWeight d ∧
          toDiagram (toTriple d) = d) ∧
      ∀ t : Triple, validTriple t →
        validDiagram (toDiagram t) ∧
          diagramWeight (toDiagram t) = tripleWeight t ∧
          toTriple (toDiagram t) = t
