module

public import LeanNoetherDerivation.ContinuumStress
public import C19Core.Extensions.CoarseGraining

@[expose] public section

namespace LeanNoether

open BigOperators
open Filter Topology
open LeanDirac
open C19Core.CoarseGraining

noncomputable section

variable {Site Edge Block : Type} [Fintype Site] [Fintype Edge]

/-! ### C19Core coarse-graining bridge

These theorems expose the exact C19Core regional identities to the Noether
project.  They supply the native energy and interface part of a future
stress-energy readout; they do not identify a physical continuum tensor or
silently assume convergence of one.
-/

theorem coarse_region_energy_derivative
    (r : Finset Site) (q v : State Site) (bond : Edge → Bond Site) :
    HasDerivAt (fun t : ℝ => regionEnergy r (stateLine q v t)
      (stateLine v (LeanGauge.acceleration q bond) t) bond)
      (-outwardPower r q v bond) 0 := by
  exact C19Core.CoarseGraining.region_energy_hasDerivAt r q v bond

theorem coarse_region_centered_energy_balance
    (r : Finset Site) (h : ℝ) (hh : h ≠ 0)
    (old now : State Site) (bond : Edge → Bond Site) :
    let next := LeanGauge.advance h bond old now
    regionEnergy r next (stepVelocity h now next) bond -
      regionEnergy r now (stepVelocity h old now) bond =
        -h * outwardPower r now
          (C19Core.CoarseGraining.centeredVelocity h old now next) bond +
          centeredWorkDefect r h old now next bond := by
  exact C19Core.CoarseGraining.region_centered_energy_balance r h hh old now bond

theorem coarse_interface_power_antisymmetric
    (r s : Finset Site) (q v : State Site) (bond : Edge → Bond Site) :
    interfacePower r s q v bond = -interfacePower s r q v bond := by
  exact C19Core.CoarseGraining.interfacePower_swap r s q v bond

theorem coarse_partition_interface_power [Fintype Block]
    (p : Partition Site Block) (b : Block) (q v : State Site)
    (bond : Edge → Bond Site) :
    (∑ c, interfacePower (p.sites b) (p.sites c) q v bond) =
      outwardPower (p.sites b) q v bond := by
  exact C19Core.CoarseGraining.sum_interfacePower p b q v bond

theorem coarse_full_region_energy_is_native_hamiltonian
    (q : State Site) (v : State Site) (geometry : C19Lattice Site) :
    regionEnergy Finset.univ q v (c19Bond geometry) =
      nativeEnergy q ⟨v.psi, v.chi⟩ geometry := by
  simpa [nativeEnergy, nativeHamiltonian, LeanDirac.substrateC19Hamiltonian,
    LeanDirac.chi0, LeanDirac.chi_kinetic_normalization_eq_one] using
    (C19Core.CoarseGraining.regionEnergy_univ q v (c19Bond geometry))

/-! A typed package for the remaining, genuinely analytic part of the
continuum stress-energy construction.  The native energy readout is fixed by
the action; only the spatial tensor/divergence convergence is supplied by the
caller. -/

structure CoarseGrainedStressEnergyFamily
    (Site Edge Block : Type) [Fintype Site] [Fintype Edge] where
  family : ScaledStressEnergyFamily
  geometry : C19Lattice Site
  bond : Edge → Bond Site
  region : ℕ → Finset Site
  state : ℕ → State Site
  velocity : ℕ → State Site
  energyReadout : ∀ n,
    (family.balance n).tensor n 0 0 =
      C19Core.CoarseGraining.regionEnergy (region n) (state n) (velocity n) bond

theorem coarse_grained_stress_energy_divergence_free
    (data : CoarseGrainedStressEnergyFamily Site Edge Block) :
    ∀ a, (∑ b : SpacetimeAxis, data.family.limit a b) = 0 := by
  exact scaled_stress_energy_family_divergence_free data.family

end
end LeanNoether
