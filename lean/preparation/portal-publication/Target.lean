import Mathlib

open scoped ComplexOrder

/-- The three stochastic Lagrangian conditions in Sec. III A 1 at tensor order three. -/
def ZhuMaoYiSigma.IsStochasticLagrangian (d : ℕ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) : Prop :=
  (∀ p ∈ T, ∑ k, p.1 k * p.1 k - ∑ k, p.2 k * p.2 k = 0) ∧
    Module.finrank (ZMod d) T = 3 ∧ (fun _ => 1, fun _ => 1) ∈ T

/-- The entire collection Σ(d). -/
noncomputable def ZhuMaoYiSigma.subspaces (d : ℕ) [NeZero d] :
    Finset (Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) :=
  (Set.toFinite {T | ZhuMaoYiSigma.IsStochasticLagrangian d T}).toFinset

/-- The matrix of r(T) raised to the n-fold tensor power, with three copies of the qudit system. -/
noncomputable def ZhuMaoYiSigma.R (d n : ℕ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ := by
  classical
  exact fun X Y => ∏ j, if ((fun k => X k j), (fun k => Y k j)) ∈ T then 1 else 0

/-- The third tensor power of the density matrix of the pure state Ψ. -/
def ZhuMaoYiSigma.stateCube {d n : ℕ} (Psi : (Fin n → ZMod d) → ℂ) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ :=
  fun X Y => ∏ k, Psi (X k) * star (Psi (Y k))

/-- The trace expectation in Eq. (135). -/
noncomputable def ZhuMaoYiSigma.kappa (d n : ℕ) [NeZero d] (Psi : (Fin n → ZMod d) → ℂ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) : ℂ :=
  (ZhuMaoYiSigma.R d n T * ZhuMaoYiSigma.stateCube Psi).trace

/-- Eq. (138) at j = 1, summed over the entire collection Σ(d). -/
noncomputable def ZhuMaoYiSigma.kappaSigma (d n : ℕ) [NeZero d]
    (Psi : (Fin n → ZMod d) → ℂ) : ℂ := by
  classical
  exact ∑ T ∈ ZhuMaoYiSigma.subspaces d, ZhuMaoYiSigma.kappa d n Psi T

/-- Zhu, Mao and Yi, arXiv:2410.13575v1, Conjecture 2, Eq. (147), full aggregate lower bound. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [Fact d.Prime], d ≠ 2 →
    ∀ (n : ℕ), 0 < n → ∀ (Psi : (Fin n → ZMod d) → ℂ), ∑ x, ‖Psi x‖ ^ 2 = 1 →
      (6 : ℂ) ≤ ZhuMaoYiSigma.kappaSigma d n Psi
