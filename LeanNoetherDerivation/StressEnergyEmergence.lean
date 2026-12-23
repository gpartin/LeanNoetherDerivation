module

public import LeanNoetherDerivation.CoarseGrainingBridge

@[expose] public section

namespace LeanNoether

open BigOperators
open LeanDirac
open C19Core.CoarseGraining

noncomputable section

variable {Site Edge Block : Type} [Fintype Site] [Fintype Edge]

/-! ### Exact finite-volume stress-energy precursor

The action supplies a conservative block energy and an antisymmetric
interface flux.  These are the native finite-volume ingredients from which a
continuum stress-energy tensor may be obtained after a separate coordinate
and refinement construction.  This file proves the native conservation law;
it does not identify arbitrary block labels with physical spatial axes.
-/

def blockEnergy (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) (b : Block) : ℝ :=
  C19Core.CoarseGraining.regionEnergy (p.sites b) q v bond

def blockFlux (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) (b c : Block) : ℝ :=
  C19Core.CoarseGraining.interfacePower (p.sites b) (p.sites c) q v bond

theorem blockFlux_antisymmetric [Fintype Block]
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) (b c : Block) :
    blockFlux p q v bond b c = -blockFlux p q v bond c b := by
  exact C19Core.CoarseGraining.interfacePower_swap (p.sites b) (p.sites c) q v bond

theorem blockEnergy_derivative_eq_negative_flux_divergence [Fintype Block]
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) (b : Block) :
    HasDerivAt
      (fun t : ℝ => blockEnergy p (stateLine q v t)
        (stateLine v (LeanGauge.acceleration q bond) t) bond b)
      (-(∑ c, blockFlux p q v bond b c)) 0 := by
  have hE := coarse_region_energy_derivative (p.sites b) q v bond
  have hF := coarse_partition_interface_power p b q v bond
  unfold blockEnergy blockFlux
  convert hE using 1
  rw [hF]

theorem blockEnergy_centered_balance [Fintype Block]
    (p : Partition Site Block) (h : ℝ) (hh : h ≠ 0)
    (old now : State Site) (bond : Edge → Bond Site) (b : Block) :
    let next := LeanGauge.advance h bond old now
    blockEnergy p next (stepVelocity h now next) bond b -
      blockEnergy p now (stepVelocity h old now) bond b =
        -h * (∑ c, blockFlux p now
          (C19Core.CoarseGraining.centeredVelocity h old now next) bond b c) +
          centeredWorkDefect (p.sites b) h old now next bond := by
  have hE := coarse_region_centered_energy_balance (p.sites b) h hh old now bond
  have hF := coarse_partition_interface_power p b now
    (C19Core.CoarseGraining.centeredVelocity h old now
      (LeanGauge.advance h bond old now)) bond
  dsimp only
  dsimp only at hE
  unfold blockEnergy blockFlux
  rw [← hF] at hE
  exact hE

theorem total_block_flux_zero [Fintype Block]
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) :
    ∑ b, ∑ c, blockFlux p q v bond b c = 0 := by
  have hanti : ∀ b c, blockFlux p q v bond b c =
      -blockFlux p q v bond c b := fun b c => blockFlux_antisymmetric p q v bond b c
  let S : ℝ := ∑ b, ∑ c, blockFlux p q v bond b c
  have hS : S = -S := by
    dsimp [S]
    calc
      ∑ b, ∑ c, blockFlux p q v bond b c =
          ∑ b, ∑ c, blockFlux p q v bond c b := by
            rw [Finset.sum_comm]
      _ = ∑ b, ∑ c, -blockFlux p q v bond b c := by
            apply Finset.sum_congr rfl
            intro b hb
            apply Finset.sum_congr rfl
            intro c hc
            rw [hanti]
      _ = -∑ b, ∑ c, blockFlux p q v bond b c := by
            simp only [Finset.sum_neg_distrib]
  dsimp [S] at hS
  linarith

/-! The exact theorem above is the discrete stress-energy precursor.  A full
rank-two continuum tensor still requires an explicit coordinate embedding of
the block fluxes and a proved refinement limit; those obligations are kept in
the existing `ScaledStressEnergyFamily` interface. -/

theorem action_derived_block_flux_balance [Fintype Block]
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge → Bond Site) :
    (∀ b, ∃ d : ℝ,
      HasDerivAt
        (fun t : ℝ => blockEnergy p (stateLine q v t)
          (stateLine v (LeanGauge.acceleration q bond) t) bond b) d 0 ∧
      d = -(∑ c, blockFlux p q v bond b c)) ∧
      (∑ b, ∑ c, blockFlux p q v bond b c = 0) := by
  constructor
  · intro b
    refine ⟨-(∑ c, blockFlux p q v bond b c), ?_, rfl⟩
    exact blockEnergy_derivative_eq_negative_flux_divergence p q v bond b
  · exact total_block_flux_zero p q v bond

end
end LeanNoether
