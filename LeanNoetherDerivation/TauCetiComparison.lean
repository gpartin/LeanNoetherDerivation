/-
Copyright (c) 2027 Greg D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
-/
import LeanNoetherDerivation.PhaseContraction
import TauCeti.Geometry.Symplectic.Hamiltonian.Noether

/-! A real finite-coordinate realization of the unchanged C19 Lagrangian.
The classical continuous-time Euler–Lagrange equation in native variations is
identified with the Fréchet equation used by the independent TauCeti theorem.
No assertion about exact continuous charge conservation for arbitrary
discrete Verlet histories is made here. -/

namespace LeanNoether.TauCetiComparison
noncomputable section
open LeanDirac BigOperators ContinuousLinearMap
variable {Site : Type} [Fintype Site]

/-- Field, site, component and real/imaginary coordinate, in that order. -/
abbrev Index (S : Type) := Fin 2 × S × Fin 3 × Fin 2
abbrev E (S : Type) := Coordinate (Index S)

def readComplex (q : E Site) (b : Fin 2) (s : Site) (j : Fin 3) : ℂ :=
  (q (b, s, j, 0) : ℂ) + (q (b, s, j, 1) : ℂ) * Complex.I

def asState (q : E Site) : State Site := ⟨readComplex q 0, readComplex q 1⟩
def asVelocity (v : E Site) : Velocity Site := ⟨readComplex v 0, readComplex v 1⟩

theorem state_line (q d : E Site) (ε : ℝ) :
    asState (q + ε • d) = stateLine (asState q) (asState d) ε := by
  unfold asState stateLine
  congr 1 <;> funext s j <;>
    simp [readComplex, c3Line, c3Add, c3ScaleReal, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Complex.ofReal_add, Complex.ofReal_mul] <;> ring

theorem velocity_line (v d : E Site) (ε : ℝ) :
    asVelocity (v + ε • d) = velocityLineV40_5 (asVelocity v) (asVelocity d) ε := by
  unfold asVelocity velocityLineV40_5
  congr 1 <;> funext s j <;>
    simp [readComplex, c3Line, c3Add, c3ScaleReal, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Complex.ofReal_add, Complex.ofReal_mul] <;> ring

/-- The Lagrangian on the real coordinate product is definitionally the
complete native action, specialized only to the standard coefficients. -/
def nativeL (g : C19Lattice Site) (_ : ℝ) (x : E Site × E Site) : ℝ :=
  substrateC19Lagrangian chi0 1 (asState x.1) (asVelocity x.2) g

theorem nativeL_normalized (g : C19Lattice Site) (t : ℝ) (q v : E Site) :
    nativeL g t (q,v) =
      normalizedSubstrateC19Lagrangian (asState q) (asVelocity v) g := by
  exact (normalized_substrate_action_uses_equal_grade_kinetic_weight
    (asState q) (asVelocity v) g).symm

set_option maxHeartbeats 1000000 in
theorem nativeL_differentiable (g : C19Lattice Site) (t : ℝ) :
    Differentiable ℝ (nativeL g t) := by
  unfold nativeL substrateC19Lagrangian substrateLagrangian substratePotential
    substrateSitePotential substrateRadialWell exteriorAreaBond substrateChiSpringBond
    LeanDirac.kinetic asState asVelocity
  simp [density, Fin.sum_univ_three, wedge, difference, readComplex,
    Complex.normSq, Complex.mul_re, Complex.mul_im]
  fun_prop

/-- The unit kinetic metric has its literal finite real coordinate dot product
as the native canonical momentum. -/
theorem canonical_eq_dot (v d : E Site) :
    canonicalKineticMomentum 1 (asVelocity v) (asVelocity d) = dot v d := by
  simp [canonicalKineticMomentum, psiCanonicalMomentum, chiCanonicalMomentum,
    asVelocity, readComplex, c3RealPair, dot, Fintype.sum_prod_type,
    Fin.sum_univ_two, Complex.mul_re, Complex.mul_im, Complex.star_def]

def momentumLinear (v : E Site) : E Site →ₗ[ℝ] ℝ where
  toFun d := dot v d
  map_add' x y := dot_add_right v x y
  map_smul' r x := dot_smul_right r v x

def momentum (v : E Site) : E Site →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap (momentumLinear v)

@[simp] theorem momentum_apply (v d : E Site) : momentum v d = dot v d := rfl

def momentumMap : E Site →L[ℝ] (E Site →L[ℝ] ℝ) :=
  LinearMap.toContinuousLinearMap
    { toFun := momentum
      map_add' := by
        intro x y
        ext d
        change dot (x + y) d = dot x d + dot y d
        exact dot_add_left x y d
      map_smul' := by
        intro r x
        ext d
        change dot (r • x) d = r * dot x d
        exact dot_smul_left r x d }

@[simp] theorem momentumMap_apply (v : E Site) : momentumMap v = momentum v := rfl

private theorem line_deriv {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : F → ℝ) (x d : F) (hf : DifferentiableAt ℝ f x) :
    HasDerivAt (fun ε : ℝ => f (x + ε • d)) (fderiv ℝ f x d) 0 := by
  have hl : HasDerivAt (fun ε : ℝ => x + ε • d) d 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const d).const_add x
  have hF : HasFDerivAt f (fderiv ℝ f x) (x + (0 : ℝ) • d) := by
    simpa using hf.hasFDerivAt
  exact hF.comp_hasDerivAt 0 hl

/-- The Fréchet slice in the independent theorem is the native canonical
momentum; prove this by agreement on every real coordinate direction. -/
theorem velocity_fderiv (g : C19Lattice Site) (t : ℝ) (q v : E Site) :
    fderiv ℝ (fun u => nativeL g t (q,u)) v = momentum v := by
  apply ContinuousLinearMap.ext
  intro d
  have hf : DifferentiableAt ℝ (fun u => nativeL g t (q,u)) v :=
    ((nativeL_differentiable g t).comp (by fun_prop)) v
  have hF := line_deriv (fun u => nativeL g t (q,u)) v d hf
  have hK := (kinetic_velocity_hasDerivAt_v40_5 1 (asVelocity v) (asVelocity d)).sub_const
    (substrateC19Potential chi0 (asState q) g)
  rw [canonical_eq_dot] at hK
  have hK' : HasDerivAt (fun ε : ℝ => nativeL g t (q, v + ε • d)) (dot v d) 0 := by
    simpa [nativeL, substrateC19Lagrangian, substrateLagrangian,
      substrateC19Potential, velocity_line] using hK
  exact hF.unique hK'

/-- The configuration slice of the very same action gives the negative full
native potential variation, including all directed area and spring bonds. -/
theorem configuration_fderiv (g : C19Lattice Site) (t : ℝ) (q v d : E Site) :
    fderiv ℝ (fun y => nativeL g t (y,v)) q d =
      -substratePotentialFirstVariation chi0 (asState q) (asState d) (c19Bond g) := by
  have hf : DifferentiableAt ℝ (fun y => nativeL g t (y,v)) q :=
    ((nativeL_differentiable g t).comp (by fun_prop)) q
  have hF := line_deriv (fun y => nativeL g t (y,v)) q d hf
  have hP := (substrate_potential_hasDerivAt chi0 (asState q) (asState d)
    (c19Bond g)).const_sub (LeanDirac.kinetic 1 (asVelocity v))
  have hP' : HasDerivAt (fun ε : ℝ => nativeL g t (q + ε • d,v))
      (-substratePotentialFirstVariation chi0 (asState q) (asState d) (c19Bond g)) 0 := by
    simpa [nativeL, substrateC19Lagrangian, substrateLagrangian, state_line] using hP
  exact hF.unique hP'

/-- Native continuous acceleration equation expressed in the actual kinetic
pairing and native potential first variation, before introducing TauCeti. -/
def nativeForceEquation (g : C19Lattice Site) (q a : E Site) : Prop :=
  ∀ d : E Site, dot a d =
    -substratePotentialFirstVariation chi0 (asState q) (asState d) (c19Bond g)

/-- A continuously differentiable velocity satisfying the native acceleration
equation satisfies the imported Fréchet Euler–Lagrange path condition. -/
theorem native_euler_lagrange (g : C19Lattice Site) (q v : ℝ → E Site)
    (a : E Site) (t : ℝ) (hv : HasDerivAt v a t)
    (hforce : nativeForceEquation g (q t) a) :
    HasDerivAt (fun s => fderiv ℝ (fun u => nativeL g s (q s,u)) (v s))
      (fderiv ℝ (fun y => nativeL g t (y,v t)) (q t)) t := by
  have hm := (momentumMap (Site := Site)).hasFDerivAt.comp_hasDerivAt t hv
  have he : momentum a = fderiv ℝ (fun y => nativeL g t (y,v t)) (q t) := by
    ext d
    rw [momentum_apply, configuration_fderiv]
    exact hforce d
  simp only [momentumMap_apply] at hm
  rw [he] at hm
  simpa only [velocity_fderiv] using hm

def phaseRaw (q : E Site) (i : Index Site) : ℝ :=
  if i.2.2.2 = 0 then -q (i.1, i.2.1, i.2.2.1, 1)
  else q (i.1, i.2.1, i.2.2.1, 0)

def phaseLinear : E Site →ₗ[ℝ] E Site where
  toFun q := phaseRaw q
  map_add' q d := by
    funext i
    by_cases hi : i.2.2.2 = 0 <;> simp [phaseRaw, hi, Pi.add_apply] <;> ring
  map_smul' r q := by
    funext i
    by_cases hi : i.2.2.2 = 0 <;> simp [phaseRaw, hi, Pi.smul_apply, smul_eq_mul] <;> ring

def phaseCLM : E Site →L[ℝ] E Site := LinearMap.toContinuousLinearMap phaseLinear

@[simp] theorem phaseCLM_apply (q : E Site) : phaseCLM q = phaseRaw q := rfl

theorem phase_state (q : E Site) :
    asState (phaseCLM q) = commonPhaseTangent (asState q) := by
  unfold asState commonPhaseTangent
  congr 1 <;> funext s j <;> apply Complex.ext <;>
    simp [readComplex, phaseRaw, Complex.mul_re, Complex.mul_im]

theorem phase_velocity (v : E Site) :
    asVelocity (phaseCLM v) = commonPhaseVelocityTangent (asVelocity v) := by
  unfold asVelocity commonPhaseVelocityTangent
  congr 1 <;> funext s j <;> apply Complex.ext <;>
    simp [readComplex, phaseRaw, Complex.mul_re, Complex.mul_im]

def phaseGenerator (x : ℝ × E Site) : E Site := phaseCLM x.2

theorem phaseGenerator_hasFDerivAt (x : ℝ × E Site) :
    HasFDerivAt phaseGenerator
      (phaseCLM.comp (ContinuousLinearMap.snd ℝ ℝ (E Site))) x :=
  (phaseCLM (Site := Site)).hasFDerivAt.comp x hasFDerivAt_snd

/-- The full native directional variation already verified in the owner is
the independent theorem's first-prolongation Fréchet variation. -/
theorem native_lagrangianVariation_zero (g : C19Lattice Site) (t : ℝ) (q v : E Site) :
    TauCeti.lagrangianVariation (nativeL g) phaseGenerator t (q,v) = 0 := by
  rw [TauCeti.lagrangianVariation_apply, (phaseGenerator_hasFDerivAt (t,q)).fderiv]
  change fderiv ℝ (nativeL g t) (q,v) (phaseCLM q, phaseCLM v) = 0
  have hF := line_deriv (nativeL g t) (q,v) (phaseCLM q, phaseCLM v)
    (nativeL_differentiable g t (q,v))
  have hn := substrate_lagrangian_phase_directional_derivative_zero chi0 1
    (asState q) (asVelocity v) (c19Bond g)
  have hn' : HasDerivAt
      (fun ε : ℝ => nativeL g t ((q,v) + ε • (phaseCLM q, phaseCLM v))) 0 0 := by
    simpa [nativeL, substrateC19Lagrangian, state_line, velocity_line,
      phase_state, phase_velocity] using hn
  exact hF.unique hn'

/-- Common phase charge is the actual native kinetic pairing with the two
phase tangents, not a positive particle density or the physical electric
charge. -/
def nativeCharge (q v : E Site) : ℝ :=
  canonicalKineticMomentum 1 (asVelocity v) (commonPhaseVelocityTangent (asVelocity q))

theorem charge_identification (g : C19Lattice Site) (q v : E Site) (t : ℝ) :
    TauCeti.noetherCharge (nativeL g) phaseGenerator (fun _ => 0) t (q,v) =
      nativeCharge q v := by
  rw [TauCeti.noetherCharge_apply]
  change fderiv ℝ (fun u => nativeL g t (q,u)) v (phaseCLM q) - 0 = nativeCharge q v
  rw [velocity_fderiv, momentum_apply, sub_zero, ← canonical_eq_dot v (phaseCLM q),
    phase_velocity] <;> rfl

/-- Independent TauCeti continuous Noether theorem, applied to a curve that
solves the native force equation on an open preconnected time interval. -/
theorem native_continuous_phase_charge_conserved (g : C19Lattice Site)
    (q v a : ℝ → E Site) {s : Set ℝ} (hs : IsOpen s) (hp : IsPreconnected s)
    (hq : ∀ t ∈ s, HasDerivAt q (v t) t)
    (hv : ∀ t ∈ s, HasDerivAt v (a t) t)
    (hforce : ∀ t ∈ s, nativeForceEquation g (q t) (a t))
    {t₀ t₁ : ℝ} (h₀ : t₀ ∈ s) (h₁ : t₁ ∈ s) :
    nativeCharge (q t₀) (v t₀) = nativeCharge (q t₁) (v t₁) := by
  have key := TauCeti.noetherCharge_eq_of_eulerLagrange
    (L := nativeL g) (ξ := phaseGenerator) (B := fun _ => 0)
    hs hp hq
    (fun t ht => native_euler_lagrange g q v (a t) t (hv t ht) (hforce t ht))
    (fun t _ => nativeL_differentiable g t (q t,v t))
    (fun t _ => (phaseGenerator_hasFDerivAt (t,q t)).differentiableAt)
    (fun _ _ => differentiableAt_const _)
    (fun t _ => by rw [native_lagrangianVariation_zero]; simp)
    h₀ h₁
  simpa only [charge_identification] using key

end
end LeanNoether.TauCetiComparison
