module

public import LeanNoetherDerivation.Continuity

@[expose] public section

namespace LeanNoether

open LeanDirac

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

end LeanNoether
