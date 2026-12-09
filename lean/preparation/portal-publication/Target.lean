import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

noncomputable def AraiAQ.binaryEffect {dA dB : ℕ}
    (E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) (i : Fin 2) :
    Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ :=
  ![E, 1 - E] i

def AraiAQ.blockPositive {dA dB : ℕ}
    (E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : Prop :=
  ∀ (a : Fin dA → ℂ) (b : Fin dB → ℂ),
    0 ≤ RCLike.re
      (dotProduct (star (fun ij : Fin dA × Fin dB => a ij.1 * b ij.2))
        (Matrix.mulVec E (fun ij : Fin dA × Fin dB => a ij.1 * b ij.2)))

def AraiAQ.IsDovm {dA dB : ℕ}
    (E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : Prop :=
  ∀ i, (AraiAQ.binaryEffect E i).IsHermitian ∧ AraiAQ.blockPositive (AraiAQ.binaryEffect E i)

noncomputable def AraiAQ.leastEigenvalue {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℂ} (hA : A.IsHermitian) : ℝ :=
  sInf (Set.range hA.eigenvalues)

noncomputable def AraiAQ.greatestEigenvalue {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℂ} (hA : A.IsHermitian) : ℝ :=
  sSup (Set.range hA.eigenvalues)

def AraiAQ.IsAdvantageQuantum {dA dB : ℕ}
    (E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) (hE : AraiAQ.IsDovm E) : Prop :=
  ∃ i, AraiAQ.leastEigenvalue (hE i).1 < 0 ∧
    1 + AraiAQ.leastEigenvalue (hE i).1 < AraiAQ.greatestEigenvalue (hE i).1 ∧
    AraiAQ.greatestEigenvalue (hE i).1 < 1

def AraiAQ.InMeasurementDomain {dA dB : ℕ}
    (E ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : Prop :=
  ρ.PosSemidef ∧ trace ρ = 1 ∧ ∀ i, 0 ≤ (trace (ρ * AraiAQ.binaryEffect E i)).re

noncomputable def AraiAQ.copyState {ι : Type*} (n : ℕ) (ρ : Matrix ι ι ℂ) :
    Matrix (Fin n → ι) (Fin n → ι) ℂ :=
  fun x y => ∏ k : Fin n, ρ (x k) (y k)

def AraiAQ.IsPOVM {ι : Type} [Fintype ι] [DecidableEq ι]
    (N : Fin 2 → Matrix ι ι ℂ) : Prop :=
  (∀ i, (N i).PosSemidef) ∧ ∑ i, N i = 1

def AraiAQ.QuantumSimulable {dA dB : ℕ}
    (E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) (n : ℕ) : Prop :=
  ∃ N : Fin 2 → Matrix (Fin n → Fin dA × Fin dB) (Fin n → Fin dA × Fin dB) ℂ,
    AraiAQ.IsPOVM N ∧ ∀ ρ, AraiAQ.InMeasurementDomain E ρ →
      ∀ i, (trace (AraiAQ.copyState n ρ * N i)).re = (trace (ρ * AraiAQ.binaryEffect E i)).re

/-- Arai's Theme B question on the trace-one part of the measurement domain. -/
def wishpool_target_prop : Prop :=
  ∀ dA dB : ℕ, 1 ≤ dA → 1 ≤ dB → ∀ E : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ,
    ∀ hE : AraiAQ.IsDovm E, AraiAQ.IsAdvantageQuantum E hE → ∀ n : ℕ, ¬ AraiAQ.QuantumSimulable E n
