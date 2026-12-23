module

public import LeanNoetherDerivation.GlobalConservation
public import LeanNoetherDerivation.MomentBalance
public import LeanNoetherDerivation.ContinuousEnergy
public import LeanNoetherDerivation.ContinuumLimit
public import LeanNoetherDerivation.ActionBalance
public import LeanNoetherDerivation.ContinuumStress
public import LeanNoetherDerivation.StressEnergyEmergence
public import LeanNoetherDerivation.Symmetry
public import LeanNoetherDerivation.NoetherTheorem
public import LeanNoetherDerivation.CanonicalMomentum
public import LeanNoetherDerivation.PhaseContraction

@[expose] public section

namespace LeanNoether

open LeanDirac
open Filter Topology

variable {Site : Type} [Fintype Site]

/-! Release-facing integration certificates.  These certify the scope of the
new balance layer without asserting continuum, Newton, or Dirac closure. -/

structure NoetherReleaseCertificate (Site : Type) : Prop where
  constants : chi0 = 19 ∧ chiKineticNormalization = 1 ∧ kappa = 19
  hamiltonian_nonnegative : ∀ [Fintype Site]
    (state : State Site) (velocity : Velocity Site)
    (geometry : C19Lattice Site),
    0 ≤ nativeEnergy state velocity geometry
  current_antisymmetric : ∀ [Fintype Site]
    (geometry : C19Lattice Site) (state : State Site)
    (edge : C19Edge Site),
    c19BondCurrent geometry state (reverseC19Edge geometry edge) =
      -c19BondCurrent geometry state edge
  centered_defect_explicit : ∀ [Fintype Site]
    (U : Coordinate Site → ℝ) (h : ℝ)
    (old now a : Coordinate Site),
    centeredDefect U h old now a =
      potentialIncrement U now (centeredPosition h old now a) +
        h * dot a (centeredVelocity h old now) -
        h ^ 2 * normSq a / 2

theorem noether_release_certificate : NoetherReleaseCertificate Site where
  constants := v40_5_constants_in_scope
  hamiltonian_nonnegative := by
    intro inst state velocity geometry
    exact nativeEnergy_nonnegative state velocity geometry
  current_antisymmetric := by
    intro inst geometry state edge
    exact c19BondCurrent_reverse geometry state edge
  centered_defect_explicit := by
    intro inst U h old now a
    exact centeredDefect_eq_energy_difference U h old now a

theorem noether_current_pair_cancels
    (geometry : C19Lattice Site) (state : State Site)
    (edge : C19Edge Site) :
    c19BondCurrent geometry state edge +
      c19BondCurrent geometry state (reverseC19Edge geometry edge) = 0 := by
  exact c19_current_reverse_pair geometry state edge

theorem noether_global_balance_certificate
    (geometry : C19Lattice Site) (state : State Site)
    (h : ℝ) (charge : Site → ℝ) (inside : finiteRegion Site) :
    (∑ site : Site, divergence geometry state site) = 0 ∧
      (∑ site : Site, chargeUpdate geometry state h charge site) =
        (∑ site : Site, charge site) ∧
      regionChargeRate geometry state inside =
        -regionFlux geometry state inside := by
  refine ⟨sum_divergence_zero geometry state,
    global_charge_conserved geometry state h charge, ?_⟩
  exact finite_region_charge_rate_eq_neg_flux geometry state inside

theorem noether_first_moment_certificate
    (geometry : C19Lattice Site) (state : State Site)
    (position charge : Site → ℝ) (h : ℝ) :
    chargeMoment position (chargeUpdate geometry state h charge) -
      chargeMoment position charge =
        h * positionBondMoment geometry state position := by
  exact charge_moment_update_balance geometry state position charge h

theorem noether_continuous_power_certificate
    (v a : Coordinate Site) (potentialRate : ℝ)
    (heuler : potentialRate = -dot a v) :
    continuousPowerResidual v a potentialRate = 0 := by
  exact continuousPowerResidual_zero_of_euler_lagrange v a potentialRate heuler

theorem noether_continuum_transfer_certificate
    {left right : ℕ → ℝ} {leftLimit rightLimit : ℝ}
    (hexact : ∀ n, left n = right n)
    (hleft : Tendsto left atTop (𝓝 leftLimit))
    (hright : Tendsto right atTop (𝓝 rightLimit)) :
    leftLimit = rightLimit := by
  exact continuum_limit_of_exact_balance hexact hleft hright

theorem noether_action_pair_certificate
    (state : State Site) (velocity : Velocity Site)
    (geometry : C19Lattice Site) :
    nativeLagrangian state velocity geometry =
        LeanDirac.kinetic chiKineticNormalization velocity -
          substrateC19Potential chi0 state geometry ∧
      nativeEnergy state velocity geometry =
        LeanDirac.kinetic chiKineticNormalization velocity +
          substrateC19Potential chi0 state geometry := by
  exact native_action_pair state velocity geometry

theorem noether_centered_energy_certificate
    (U : Coordinate Site → ℝ) (h : ℝ) (hh : h ≠ 0)
    (old now a : Coordinate Site) :
    pathEnergy U (centeredPosition h old now a)
        (centeredVelocity h now (centeredPosition h old now a)) =
      pathEnergy U now (centeredVelocity h old now) ↔
    centeredDefect U h old now a = -h ^ 2 * normSq a := by
  exact centered_path_energy_conserved_iff U h hh old now a

/-! A single finite certificate collecting the action-level Noether balances.
It is deliberately named finite: it does not assert a continuum stress tensor
or an unconditional discrete-time Hamiltonian invariant. -/

structure FiniteNoetherCertificate (Site : Type) [Fintype Site] : Prop where
  globalPhase : ∀ (geometry : C19Lattice Site) (state : State Site)
    (h : ℝ) (charge : Site → ℝ),
    (∑ site : Site, divergence geometry state site) = 0 ∧
      (∑ site : Site, chargeUpdate geometry state h charge site) =
        (∑ site : Site, charge site)
  finiteRegion : ∀ (geometry : C19Lattice Site) (state : State Site)
    (inside : finiteRegion Site),
    regionChargeRate geometry state inside =
      -regionFlux geometry state inside
  firstMoment : ∀ (geometry : C19Lattice Site) (state : State Site)
    (position charge : Site → ℝ) (h : ℝ),
    chargeMoment position (chargeUpdate geometry state h charge) -
      chargeMoment position charge =
        h * positionBondMoment geometry state position
  actionPair : ∀ (state : State Site) (velocity : Velocity Site)
    (geometry : C19Lattice Site),
    nativeLagrangian state velocity geometry =
        LeanDirac.kinetic chiKineticNormalization velocity -
          substrateC19Potential chi0 state geometry ∧
      nativeEnergy state velocity geometry =
        LeanDirac.kinetic chiKineticNormalization velocity +
          substrateC19Potential chi0 state geometry
  centeredEnergy : ∀ (U : Coordinate Site → ℝ) (h : ℝ)
    (old now a : Coordinate Site), h ≠ 0 →
      (pathEnergy U (centeredPosition h old now a)
          (centeredVelocity h now (centeredPosition h old now a)) =
        pathEnergy U now (centeredVelocity h old now) ↔
      centeredDefect U h old now a = -h ^ 2 * normSq a)

theorem finite_noether_certificate : FiniteNoetherCertificate Site where
  globalPhase := by
    intro geometry state h charge
    exact ⟨sum_divergence_zero geometry state,
      global_charge_conserved geometry state h charge⟩
  finiteRegion := by
    intro geometry state inside
    exact finite_region_charge_rate_eq_neg_flux geometry state inside
  firstMoment := by
    intro geometry state position charge h
    exact charge_moment_update_balance geometry state position charge h
  actionPair := by
    intro state velocity geometry
    exact native_action_pair state velocity geometry
  centeredEnergy := by
    intro U h old now a hh
    exact centered_path_energy_conserved_iff U h hh old now a

theorem noether_c19_geometry_moment_certificate (a b : SpatialAxis) :
    c19SecondMomentTensor a b = if a = b then 12 else 0 := by
  exact c19_second_moment_tensor_isotropic a b

theorem noether_continuum_stress_certificate
    (balance : DiscreteStressEnergyBalance)
    (limit : StressEnergyTensor)
    (hlimit : ∀ a,
      Tendsto (fun n => stressEnergyResidual balance n a)
        atTop (𝓝 (∑ b : SpacetimeAxis, limit a b))) :
    ∀ a, (∑ b : SpacetimeAxis, limit a b) = 0 := by
  exact continuum_stress_energy_divergence_free balance limit hlimit

theorem noether_native_block_flux_certificate
    {Block : Type} [Fintype Block]
    (p : C19Core.CoarseGraining.Partition Site Block)
    (q v : State Site) (bond : C19Edge Site → LeanDirac.Bond Site) :
    (∀ b, ∃ d : ℝ,
      HasDerivAt
        (fun t : ℝ => blockEnergy p (stateLine q v t)
          (stateLine v (LeanGauge.acceleration q bond) t) bond b) d 0 ∧
      d = -(∑ c, blockFlux p q v bond b c)) ∧
      (∑ b, ∑ c, blockFlux p q v bond b c = 0) := by
  exact action_derived_block_flux_balance p q v bond

theorem noether_v40_5_phase_action_certificate
    [Fintype Site] [Fintype Edge]
    (chi0Value B : ℝ) (zPsi zChi : ℂ)
    (hzPsi : Complex.normSq zPsi = 1) (hzChi : Complex.normSq zChi = 1)
    (s : State Site) (v : Velocity Site) (bond : Edge → Bond Site) :
    substrateLagrangian chi0Value B (phaseState zPsi zChi s)
      (phaseVelocity zPsi zChi v) bond =
      substrateLagrangian chi0Value B s v bond := by
  exact substrateC19Lagrangian_phase_invariant chi0Value B zPsi zChi
    hzPsi hzChi s v bond

theorem noether_canonical_current_certificate
    {I : Type} [Fintype I]
    (p xi pDot xiDot : ℝ → Coordinate I)
    (hdiff : Differentiable ℝ (fun s => canonicalPair (p s) (xi s)))
    (hderiv : ∀ t, HasDerivAt (fun s => canonicalPair (p s) (xi s)) 0 t) :
    ∀ s t, canonicalPair (p s) (xi s) = canonicalPair (p t) (xi t) := by
  exact noether_current_conserved p xi pDot xiDot hdiff hderiv

theorem noether_v40_5_canonical_momentum_certificate
    {Site : Type} [Fintype Site]
    (B : ℝ) (v direction : Velocity Site) :
    HasDerivAt
      (fun eps : ℝ => LeanDirac.kinetic B
        (velocityLineV40_5 v direction eps))
      (canonicalKineticMomentum B v direction) 0 := by
  exact canonical_momentum_is_kinetic_directional_derivative B v direction

theorem noether_v40_5_phase_potential_contraction_certificate
    [Fintype Site] [Fintype Edge]
    (s : State Site) (bond : Edge → Bond Site) :
    substratePotentialFirstVariation chi0 s (commonPhaseTangent s) bond = 0 := by
  exact substrate_potential_phase_contraction_zero chi0 s bond

theorem noether_v40_5_phase_lagrangian_variation_certificate
    [Fintype Site] [Fintype Edge]
    (s : State Site) (v : Velocity Site) (bond : Edge → Bond Site) :
    HasDerivAt
      (fun eps : ℝ =>
        substrateLagrangian chi0 chiKineticNormalization
          (stateLine s (commonPhaseTangent s) eps)
          (velocityLineV40_5 v (commonPhaseVelocityTangent v) eps)
          bond)
      0 0 := by
  exact substrate_lagrangian_phase_directional_derivative_zero
    chi0 chiKineticNormalization s v bond

end LeanNoether
