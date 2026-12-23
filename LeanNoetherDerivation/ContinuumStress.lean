module

public import LeanNoetherDerivation.ContinuumLimit
public import C19Core.Extensions.Stencil

@[expose] public section

namespace LeanNoether

open BigOperators
open Filter Topology
open LeanDirac

/-! ### Typed stress balance and continuum transfer

The native finite theorem supplies a scalar first-moment flux.  A continuum
stress-energy statement needs an explicit family of tensor readouts and a
scaling limit.  This file makes those data and hypotheses typed instead of
silently identifying a scalar current with a physical stress tensor. -/

abbrev SpatialAxis := Fin 3
abbrev SpacetimeAxis := Fin 4
abbrev SpatialStressTensor := SpatialAxis → SpatialAxis → ℝ
abbrev StressEnergyTensor := SpacetimeAxis → SpacetimeAxis → ℝ

def c19SecondMomentTensor : SpatialStressTensor := fun a b =>
  ∑ n : C19Neighbor,
    c19Weight n * (c19Coord a n : ℝ) * (c19Coord b n : ℝ)

theorem c19_second_moment_tensor_isotropic (a b : SpatialAxis) :
    c19SecondMomentTensor a b = if a = b then 12 else 0 := by
  have h := congrArg (fun z : ℤ => (z : ℝ))
    (c19_second_moment_isotropic a b)
  simp only [c19SecondMoment, Int.cast_sum, Int.cast_mul,
    ← c19_weight_is_integer_weight, mul_assoc] at h
  unfold c19SecondMomentTensor
  by_cases hab : a = b <;> simpa [hab, mul_assoc] using h

structure DiscreteStressEnergyBalance where
  tensor : ℕ → StressEnergyTensor
  divergence : ℕ → SpacetimeAxis → ℝ
  exactBalance : ∀ n a, divergence n a = 0

def stressEnergyResidual (balance : DiscreteStressEnergyBalance)
    (n : ℕ) (a : SpacetimeAxis) : ℝ :=
  balance.divergence n a

theorem discrete_stress_energy_residual_zero
    (balance : DiscreteStressEnergyBalance) (n : ℕ) (a : SpacetimeAxis) :
    stressEnergyResidual balance n a = 0 := by
  exact balance.exactBalance n a

theorem continuum_stress_energy_divergence_free
    (balance : DiscreteStressEnergyBalance)
    (limit : StressEnergyTensor)
    (hlimit : ∀ a,
      Tendsto (fun n => stressEnergyResidual balance n a)
        atTop (𝓝 (∑ b : SpacetimeAxis, limit a b))) :
    ∀ a, (∑ b : SpacetimeAxis, limit a b) = 0 := by
  intro a
  apply continuum_limit_of_zero_balance
    (fun n => discrete_stress_energy_residual_zero balance n a)
  exact hlimit a

structure ScaledStressEnergyFamily where
  balance : ℕ → DiscreteStressEnergyBalance
  limit : StressEnergyTensor
  converges : ∀ a,
    Tendsto (fun n => stressEnergyResidual (balance n) n a)
      atTop (𝓝 (∑ b : SpacetimeAxis, limit a b))

theorem scaled_stress_energy_family_divergence_free
    (family : ScaledStressEnergyFamily) :
    ∀ a, (∑ b : SpacetimeAxis, family.limit a b) = 0 := by
  intro a
  apply continuum_limit_of_zero_balance
    (fun n => discrete_stress_energy_residual_zero (family.balance n) n a)
  exact family.converges a

end LeanNoether
