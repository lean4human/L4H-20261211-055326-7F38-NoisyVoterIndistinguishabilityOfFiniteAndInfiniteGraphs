import Mathlib

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal Topology

def wishpool_target_prop : Prop :=
  let fairCoin : Measure Bool :=
    bernoulliMeasure true false (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval)
  let rootModel (V Ω : Type) [MeasurableSpace Ω] (G : SimpleGraph V)
      [G.LocallyFinite] (hasNeighbor : ∀ v, ∃ w, G.Adj v w)
      (ε : unitInterval) (P : Measure Ω) (root : V) (X : ℕ → Ω → Bool) : Prop :=
    let Coordinate : ℕ × V → Type :=
      fun i => Bool × Bool × ↥(G.neighborSet i.2)
    letI neighborSpace : ∀ v : V, MeasurableSpace ↥(G.neighborSet v) :=
      fun _ => ⊤
    letI coordinateSpace : ∀ i : ℕ × V, MeasurableSpace (Coordinate i) :=
      fun i => inferInstanceAs (MeasurableSpace (Bool × Bool × ↥(G.neighborSet i.2)))
    let neighborLaw (v : V) : Measure ↥(G.neighborSet v) := by
      letI : Nonempty (G.neighborSet v) :=
        ⟨⟨(hasNeighbor v).choose, (hasNeighbor v).choose_spec⟩⟩
      let α := G.neighborSet v
      let p : PMF α := PMF.ofFintype (fun _ => (Fintype.card α : ℝ≥0∞)⁻¹) (by
        rw [Finset.sum_const, nsmul_eq_mul]
        exact ENNReal.mul_inv_cancel (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
          (ENNReal.natCast_ne_top _))
      exact p.toMeasure
    ∃ (input : (i : ℕ × V) → Ω → Coordinate i),
      IsProbabilityMeasure P ∧
      (∀ i, Measurable (input i)) ∧
      iIndepFun input P ∧
      (∀ i, HasLaw (input i)
        ((bernoulliMeasure true false ε).prod (fairCoin.prod (neighborLaw i.2))) P) ∧
      (∀ t ω,
        let opinion : ℕ → V → Ω → Bool :=
          Nat.rec (motive := fun _ => V → Ω → Bool)
            (fun v ω => (input (0, v) ω).2.1)
            (fun s previous v ω =>
              let step := input (s + 1, v) ω
              if step.1 then step.2.1 else previous step.2.2.val ω)
        X t ω = opinion t root ω)
  ∃ (ε : unitInterval), 0 < (ε : ℝ) ∧ (ε : ℝ) < 1 ∧
    ∃ (V W : Type) (G : SimpleGraph V) (H : SimpleGraph W)
      (localFiniteG : G.LocallyFinite) (localFiniteH : H.LocallyFinite),
      letI : G.LocallyFinite := localFiniteG
      letI : H.LocallyFinite := localFiniteH
      Finite V ∧ Infinite W ∧ G.Connected ∧ H.Connected ∧
      (∃ D : ℕ, ∀ v : W, Fintype.card (H.neighborSet v) ≤ D) ∧
      ∃ (rootG : V) (rootH : W)
        (hasNeighborG : ∀ v, ∃ w, G.Adj v w)
        (hasNeighborH : ∀ v, ∃ w, H.Adj v w)
        (ΩG ΩH : Type) (measurableG : MeasurableSpace ΩG)
        (measurableH : MeasurableSpace ΩH),
        letI : MeasurableSpace ΩG := measurableG
        letI : MeasurableSpace ΩH := measurableH
        ∃ (P : Measure ΩG) (Q : Measure ΩH)
          (X : ℕ → ΩG → Bool) (Y : ℕ → ΩH → Bool),
          rootModel V ΩG G hasNeighborG ε P rootG X ∧
          rootModel W ΩH H hasNeighborH ε Q rootH Y ∧
          ¬ ∃ (accept : (t : ℕ) → Set (Fin t → Bool)),
            Tendsto (fun t : ℕ =>
              P {ω | (fun i : Fin t => X (i.val + 1) ω) ∈ accept t}) atTop (𝓝 1) ∧
            Tendsto (fun t : ℕ =>
              Q {ω | (fun i : Fin t => Y (i.val + 1) ω) ∉ accept t}) atTop (𝓝 1)
