# LeanNoetherDerivation stages

This is a new, standalone derivation project. It is not a Newton, Dirac,
Klein–Gordon, Maxwell, lensing, or dark-energy extension. Its dependency is
one-way: the locked `C19Core` v40.5 action is imported, and sector-specific
projects may consume these balance identities later.

The top-down execution plan for the actual Noether theorem is in
[`NOETHER_THEOREM_PLAN.md`](NOETHER_THEOREM_PLAN.md). This stage ledger records
what is already proved; the plan distinguishes the finite action theorem from
the still-open continuum stress-energy construction.

## Stage 1 — authority and finite-state interfaces — PASS

Use the local C19Core v40.5 extension at commit
`c5d82485f2fa01bc00cbea40fa033fe6f7405cb3` while the public pin is prepared.
Expose finite-site coordinates, the native Hamiltonian, C19 bonds, and the
centered-update variables without changing the action. `Definitions.lean` and
`NativeBalance.lean` complete this stage.

## Stage 2 — exact algebraic energy identities — PASS

Prove the quadratic kinetic increment, the work-energy identity, the explicit
potential remainder, and the finite-horizon absolute defect bound. The result
is an exact identity for the defect, not a claim that nonlinear centered
Verlet exactly conserves the Hamiltonian. See `Energy.lean` and
`CenteredDefect.lean`.

## Stage 3 — phase pairing and directed bond current — PASS

Define the real/imaginary phase pairing, prove antisymmetry under endpoint
exchange, and instantiate the current on the directed C19 bond. Reverse-bond
weights and current reversal are proved from C19Core geometry. See
`PhaseCharge.lean` and `BondCurrent.lean`.

## Stage 4 — local continuity residual — PASS

Define the site divergence and an explicit charge update. For nonzero native
timestep, Lean proves that the update has zero local continuity residual. This
is a discrete bookkeeping identity; it is not a claim that an arbitrary
readout is the physical electric charge. See `Continuity.lean`.

## Stage 5 — finite-region, global, and first-moment balances — PASS (finite)

Provide outgoing/incoming region-flux notation, empty/full-region zero-flux
lemmas, C19 reverse displacement, and exact finite reindexing over the reverse
edge equivalence. `GlobalConservation.lean` proves closed-lattice cancellation
of the antisymmetric current, global charge-update conservation, and the exact
finite-region balance. `MomentBalance.lean` proves the discrete first spatial
moment identity for any observer-supplied site coordinate. See
`BoundaryFlux.lean`, `GlobalConservation.lean`, `MomentBalance.lean`, and
`MomentumBalance.lean`.

## Stage 6 — release audit certificate — PASS

`Audit.lean` integrates the action constants, nonnegative native Hamiltonian,
reverse-current law, and centered-defect identity. The highest current claim
is this finite v40.5 balance layer.

## Stage 7 — finite path aggregation — PASS (scoped)

`PathBounds.lean` sums the one-step residual over a finite path, proves the
successor recurrence, absolute-value bound, uniform `N * r` estimate, and the
zero-total result when every step satisfies the exact-work premise. This is an
aggregation contract for later conservation proofs; it does not assert that
the nonlinear centered update has zero residual without that premise.

## Stage 8 — continuous-time power identity — PASS (conditional interface)

`ContinuousEnergy.lean` proves the exact power cancellation when the
potential directional rate is the Euler–Lagrange negative work term, and the
standard calculus theorem that a differentiable energy curve with zero
derivative is constant. This is the continuous-time action result. It does
not promote the centered nonlinear update to an exactly energy-conserving
integrator; its discrete defect remains the result in Stage 2.

## Stage 8a — explicit v40.5 action pair and centered Hamiltonian condition — PASS

`ActionBalance.lean` exposes the locked v40.5 Lagrangian as `L = T - U` and
the Hamiltonian as `H = T + U`. It also proves the exact one-step Hamiltonian
increment for the centered update. Exact discrete conservation is equivalent
to the work residual being `-h^2 * normSq acceleration`; a zero work residual
alone is not sufficient.

## Stage 9 — continuum transfer — PASS (conditional theorem)

`ContinuumLimit.lean` proves that an exact family of finite balance identities
has equal limits whenever both sides converge. It is a reusable limit bridge,
not a proof that the v40.5 lattice has the required convergence, operational
units, or a continuum stress tensor.

## Stage 10 — translation/stress-energy boundary — PARTIAL (finite interface strengthened)

The exact first-moment law is now proven, but a full translation generator or
stress/energy-momentum tensor is not. Such a tensor requires an additional
choice of continuum scaling and a proof of convergence of the moment/current
readouts. It is intentionally not invented as a cube-level register.

`TranslationBalance.lean` now defines the explicit block-coordinate
translation flux and proves its antisymmetric pair identity, including the
zero result for a constant coordinate readout. The continuum and operational
scaling obligations remain open.

## Stage 11 — integrated finite Noether certificate — PASS (finite/scoped)

`Audit.lean` packages the action pair, global phase balance, finite-region
flux balance, first-moment balance, and the exact centered-step conservation
condition in `FiniteNoetherCertificate`. This proves a finite discrete
Noether-style balance certificate. It does not by itself provide a continuum
stress tensor or physical interpretation.

## Stage 12 — typed stress-energy limit interface — PASS (conditional)

`ContinuumStress.lean` exposes the C19 weighted second-moment tensor and a
typed `DiscreteStressEnergyBalance`/`ScaledStressEnergyFamily`. Lean proves
that exact discrete divergence balance plus the declared componentwise
convergence hypotheses implies a divergence-free limiting tensor contraction.
The theorem is conditional because this repository does not yet select a
physical scaling family or prove its compactness/convergence from v40.5.

## Stage 12a — native coarse-graining connection — PASS (native readout)

`CoarseGrainingBridge.lean` connects the C19Core limit work without changing
the action. It proves the exact regional continuous-time energy derivative,
the centered-step regional energy balance with its explicit work defect,
antisymmetric interface power, partition-to-boundary power aggregation, and
the full-region equality with the native v40.5 Hamiltonian. Its
`CoarseGrainedStressEnergyFamily` records an action-derived regional energy
component inside the existing typed stress-energy interface.

This closes the native energy/readout connection only. The spatial tensor,
its divergence, and the required refinement convergence remain explicit
hypotheses; no physical continuum stress tensor is asserted here.

## Stage 12b — exact finite-volume stress-energy precursor — PASS (discrete)

`StressEnergyEmergence.lean` defines block energy and the action-derived
interface flux. Lean proves that each block's energy rate is the negative
sum of its interface fluxes, that the interface flux is antisymmetric, and
that the total flux over a closed partition cancels exactly. This is the
native finite-volume conservation law from which a stress-energy tensor can
be built after choosing coordinates and a refinement map.

It is not yet a four-component continuum tensor: block labels are not silently
identified with spatial axes, and the spatial tensor/divergence convergence
still has to be proved rather than postulated.

## Stage 13 — canonical V40.5 Noether theorem — PASS (global phase, on-shell interface)

`Symmetry.lean` proves invariance of the complete V40.5 Lagrangian under
independent unit-modulus global rotations of the native complex `Psi` and
`chi` fields. `NoetherTheorem.lean` proves the generic finite-coordinate
canonical-pair derivative and conservation identities.

`CanonicalMomentum.lean` now proves the V40.5 kinetic part explicitly: the
directional derivative of the actual `Psi` plus `B`-weighted `chi` kinetic
energy is the real-coordinate canonical kinetic momentum. This is a current
V40.5 result and does not use the older V3.7 compatibility namespace.

`PhaseContraction.lean` proves the remaining action-specific identity: the
common phase tangent `I * (Psi, chi)` has zero contraction with the complete
V40.5 potential first variation, including the sixth-power radial well,
exterior-area bonds, and direct chi spring. Combining that identity with the
kinetic result proves that the full V40.5 Lagrangian has zero directional
variation under the common phase generator. `NoetherTheorem.lean` then supplies
the standard conservation conclusion for a differentiable path satisfying the
Euler--Lagrange contraction.

The scope is explicit: this closes the global-phase Noether theorem at the
action/interface level. It does not add an independent ODE-existence theorem,
and it does not identify the resulting charge with a physical electric charge.

## Open gates

- Derive a translation generator/stress tensor after fixing an operational
- Replace the zero site-coordinate placeholder before claiming spatial
  translation or momentum conservation.
- Instantiate the typed stress-energy family with a concrete v40.5 scaling
  and prove its spatial-divergence convergence; the abstract transfer theorem
  and native energy connection are complete.
- Establish physical charge, continuum units, and sector identifications only
  after those observer and unit-scale gates are separately proven.

No stage in this repository proves Newton, general relativity, Maxwell closure,
the physical electron, or an SI unit calibration.
