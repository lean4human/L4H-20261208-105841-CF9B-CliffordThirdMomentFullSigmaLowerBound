-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Quantum.Magic.CliffordThirdMomentSigmaRefutation

open D5.S3.Quantum.Magic.CliffordThirdMomentSigmaRefutation
open D5.S3.Quantum.Magic.CliffordThirdMomentAggregateRefutation
open scoped ComplexOrder

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro bound
  let : Fact (Nat.Prime 5) := ⟨by decide⟩
  have lower := bound 5 (by decide) 2 (by decide) psi normalized_psi
  change (6 : ℂ) ≤ kappaSigma 5 2 psi at lower
  rw [kappaSigma, sigmaSubspaces_five, ← kappaIso, kappa_iso, Complex.le_def] at lower
  norm_num at lower
