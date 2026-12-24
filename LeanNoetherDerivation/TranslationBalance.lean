module

public import LeanNoetherDerivation.StressEnergyEmergence

@[expose] public section

namespace LeanNoether

open BigOperators
open LeanDirac
open C19Core.CoarseGraining

noncomputable section

variable {Site Edge Block : Type} [Fintype Site] [Fintype Edge] [Fintype Block]

/-! ### Spatial-translation moment balance

The finite-volume stress precursor already supplies an antisymmetric interface
power.  This file records the corresponding translation moment in a form that
does not identify block labels with physical coordinates.  The position map is
an explicit observer readout; no metric or new native field is introduced.
-/

def blockMoment (position : Block -> ℝ) (p : Partition Site Block)
    (q v : State Site) (bond : Edge -> Bond Site) : ℝ :=
  ∑ b, position b * blockEnergy p q v bond b

def translationFlux (position : Block -> ℝ) (p : Partition Site Block)
    (q v : State Site) (bond : Edge -> Bond Site) (b : Block) : ℝ :=
  ∑ c, (position c - position b) * blockFlux p q v bond b c

theorem translation_flux_pair_identity
    (position : Block -> ℝ)
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge -> Bond Site) :
    (∑ b, position b * (-(∑ c, blockFlux p q v bond b c))) =
      (1 / 2 : ℝ) * (∑ b, translationFlux position p q v bond b) := by
  classical
  have hanti : ∀ b c, blockFlux p q v bond b c =
      -blockFlux p q v bond c b := fun b c => blockFlux_antisymmetric p q v bond b c
  unfold translationFlux
  simp only [Finset.sum_sub_distrib, sub_mul]
  have hswap : (∑ b, ∑ c, position b * blockFlux p q v bond b c) =
      -(∑ b, ∑ c, position c * blockFlux p q v bond b c) := by
    calc
      (∑ b, ∑ c, position b * blockFlux p q v bond b c) =
          ∑ c, ∑ b, position b * blockFlux p q v bond b c := by
            rw [Finset.sum_comm]
      _ = ∑ c, ∑ b, position b * (-blockFlux p q v bond c b) := by
            apply Finset.sum_congr rfl
            intro c hc
            apply Finset.sum_congr rfl
            intro b hb
            rw [hanti]
      _ = -(∑ c, ∑ b, position b * blockFlux p q v bond c b) := by
            simp_rw [mul_neg]
            simp only [Finset.sum_neg_distrib]
      _ = -(∑ b, ∑ c, position c * blockFlux p q v bond b c) := by
            rw [Finset.sum_comm]
  rw [show (∑ b, ∑ c, position b * blockFlux p q v bond b c) =
      -(∑ b, ∑ c, position c * blockFlux p q v bond b c) from hswap]
  simp_rw [mul_neg]
  rw [Finset.sum_neg_distrib]
  simp_rw [Finset.mul_sum]
  rw [hswap]
  ring

theorem translation_flux_is_moment_rate
    (position : Block -> ℝ)
    (p : Partition Site Block) (q v : State Site)
    (bond : Edge -> Bond Site) :
    (∑ b, position b * (-(∑ c, blockFlux p q v bond b c))) =
      (1 / 2 : ℝ) * (∑ b, translationFlux position p q v bond b) :=
  translation_flux_pair_identity position p q v bond

theorem translation_flux_zero_for_constant_readout
    (r : ℝ) (p : Partition Site Block)
    (q v : State Site) (bond : Edge -> Bond Site) :
    ∀ b, translationFlux (fun _ => r) p q v bond b = 0 := by
  intro b
  unfold translationFlux
  simp

end
end LeanNoether
