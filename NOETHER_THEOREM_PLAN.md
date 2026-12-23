# V40.5 Noether-theorem derivation plan

## Goal and claim boundary

The goal is a theorem about the canonical V40.5 action, not a new field or a
physical interpretation:

> For every explicitly declared continuous symmetry of the finite V40.5
> action, an Euler--Lagrange solution has a conserved canonical Noether
> quantity. Where a local bond decomposition exists, the same result is a
> continuity law. A stress-energy tensor is a later translation/readout
> construction, not an input to this theorem.

This project must not claim that a metric, a stress-energy tensor, gravity, or
Einstein's equations follow until their separate construction gates pass.
`LeanMetricDerivation` is a V3.7 optical/readout result and is therefore a
scoped provider, not an unqualified V40.5 premise.

## Existing inputs and discovery results

The discovery preflight for this plan is recorded at
`C19/Workspace/local/research/preflight/LeanNoetherDerivation.md`.

Already available and reusable:

- the V40.5 action, Hamiltonian, and real-coordinate variation interfaces;
- continuous-time power balance;
- phase-pair antisymmetry and directed C19 bond currents;
- finite-region and global flux cancellation;
- first-moment identities for an observer-supplied coordinate;
- the exact finite-volume block-energy/interface-flux theorem in
  `StressEnergyEmergence.lean`;
- the conditional continuum transfer theorem in `ContinuumStress.lean`.

Important compatibility limits:

- `phaseCurrent` is an antisymmetric readout; it is not a Noether current until
  it is proved equal to the canonical momentum contraction for a symmetry;
- the LeanDirac search results contain an explicit counterexample showing that
  native second-order phase charge is not automatically the positive Dirac
  density for arbitrary mixed-frequency data;
- `MomentumBalance.coordinate` is currently the constant-zero placeholder.
  Its moment identities cannot supply physical spatial momentum until a real
  C19 embedding is declared;
- the existing metric theorem assumes a V3.7 optical branch, a homogeneous
  aligned background, a chosen clock, and the outer wave cone. It does not
  vary the V40.5 action with respect to a metric.

## Stages

### Stage 0 — authority and scope lock — PASS

Pin `C19Core` and the consumer to the V40.5 framework lock. Record the exact
action hash, source revision, and allowed Lean foundations. Reject imports that
silently replace V40.5 with V3.7, v40.3, v39, or a metric/tensor register.

### Stage 1 — finite action and real configuration space — PASS/REUSE

Use the existing finite `State`, `Velocity`, Lagrangian, Hamiltonian, and
coordinate-wise real/imaginary variation definitions. The proof interface must
represent complex fields as real coordinates so that no unproved complex
derivative convention enters the theorem.

### Stage 2 — enumerate candidate symmetries — PASS (global phase)

Define transformations and prove their domains before deriving any current:

1. independent global phase rotations of `Psi` and `chi`;
2. common global phase rotation as a derived subgroup;
3. continuous time translation of an autonomous continuous trajectory;
4. finite C19 graph automorphisms that preserve bond endpoints and weights;
5. spatial translations only after a periodic-lattice action is declared.

`Symmetry.lean` now proves that the complete V40.5 Lagrangian is unchanged for
independent unit-modulus global rotations of `Psi` and `chi`, including the
local potential, directed exterior-area bonds, chi spring, and both kinetic
terms. The remaining graph-automorphism and periodic-translation variants are
separate symmetry instances, not assumptions of the phase theorem.

For each additional transformation prove that the complete V40.5 Lagrangian is unchanged,
including the local potential, directed exterior-area bonds, and direct chi
spring. A symmetry is not accepted merely because one term is invariant.

### Stage 3 — infinitesimal generators — PASS (generic interface), PARTIAL (V40.5 instantiation)

`NoetherTheorem.lean` proves the finite-coordinate derivative identity for a
canonical pairing of momentum and generator. `CanonicalMomentum.lean` now
connects the real-coordinate directional derivative of the V40.5 kinetic term
to its explicit `Psi` plus `B`-weighted `chi` canonical kinetic momentum.
The V40.5-specific exponential phase generator and its derivative still need
to be connected to the complete action interface.

Represent each continuous generator as a real tangent vector on the full
`Psi, chi` configuration. Prove the derivative at parameter zero of the
transformed action is zero. This stage produces the exact generator and the
canonical momentum pairing; it must not use a prepared background or a fitted
direction.

### Stage 4 — Euler--Lagrange residual and canonical momentum — PARTIAL (kinetic term proved)

The real-coordinate variation and native acceleration are available upstream,
and the generic residual-to-current contraction is proved. The kinetic part is
now explicit in `CanonicalMomentum.lean`: its directional derivative equals
the sum of the `Psi` momentum and the `B`-weighted `chi` momentum. The missing
item is the corresponding complete-action Euler--Lagrange contraction,
including the potential/force term, for every real/imaginary coordinate.

Define the finite-dimensional Euler--Lagrange residual from the same action and
the canonical momentum `p = partial L / partial qDot`. Prove the chain-rule
identity that contracts the residual with a generator. On an on-shell path,
the residual term vanishes. This is the bridge that turns action invariance
into a conservation theorem.

### Stage 5 — global phase Noether theorem — PARTIAL (kinetic bridge proved)

The generic conservation theorem is proved in `NoetherTheorem.lean`, the
global phase action symmetry is proved in `Symmetry.lean`, and the kinetic
canonical-momentum bridge is proved in `CanonicalMomentum.lean`. The remaining
V40.5-specific work is to include the potential/force variation and prove the
Euler--Lagrange phase contraction for a native trajectory. Until that is done,
the phase-pair readout remains a candidate current rather than a proved
Noether charge.

For each proved global phase symmetry, define

`J_xi(t) = <canonical momentum(t), generator_xi(state(t))>`.

Prove, for every differentiable Euler--Lagrange trajectory, that
`d J_xi / dt = 0`. Then prove the independent-Psi, independent-chi, and common
phase specializations. Only after this theorem passes may an existing phase
pair or charge readout be called a Noether charge, and only to the extent that
an explicit equality with `J_xi` is proved.

### Stage 6 — time-translation Noether energy — REQUIRED, OPEN

Use autonomy of the V40.5 Lagrangian to prove conservation of the canonical
Hamiltonian along continuous Euler--Lagrange solutions. Reuse the existing
continuous power identity. State separately that the centered update has an
explicit work defect and is not an exactly energy-conserving discrete
integrator.

### Stage 7 — local lattice continuity laws — REQUIRED, PARTIAL

Decompose the global phase theorem over C19 bonds. Prove that the canonical
charge rate is a site divergence, that directed bond currents are
antisymmetric, and that internal bonds cancel. Reuse the existing finite-region
and block-energy proofs, but prove equality to the canonical phase current
rather than assuming it.

### Stage 8 — discrete spatial symmetries and momentum — REQUIRED FOR MOMENTUM,
OPEN

For a declared periodic C19 graph, define the finite translation/automorphism
action and prove action invariance. Derive the associated discrete momentum or
first-moment balance. Replace the current zero coordinate placeholder with a
proved site embedding or explicitly restrict the theorem to graph momentum.
Do not call a graph automorphism a continuous spatial translation.

### Stage 9 — native finite-volume stress-energy readout — PARTIAL

The block-energy/interface-flux conservation theorem is complete. Add a
declared cell volume and coordinate embedding, then define the readout
components:

- `T00`: normalized block energy;
- `T0a`/`Ta0`: oriented interface-energy flux;
- `Tab`: spatial momentum/traction flux from the translation variation.

Prove the finite-volume divergence law from the action. The metric's local
coefficients may provide an operational scaling for this readout, but they may
not be inserted as a native field or treated as a source equation.

### Stage 10 — continuum stress-energy limit — CONDITIONAL, OPEN

Construct a concrete refinement family with fixed physical source geometry,
resolved wavelengths, and observer scales while lattice spacing tends to zero.
Prove componentwise convergence of the normalized readouts and apply the
existing `ScaledStressEnergyFamily` theorem. If convergence cannot be proved,
retain only the finite-volume theorem and report the continuum gate as open.

### Stage 11 — audit and release boundary — REQUIRED

Compile the full project and audit every production declaration. Check that no
custom axiom or `sorryAx` is used, that all theorem reports preserve their
dependencies, and that the final README distinguishes:

- exact finite Noether theorem;
- discrete-time defect identity;
- finite-volume stress-energy precursor;
- conditional continuum tensor theorem;
- unproved physical interpretations.

## Feasibility assessment

### Feasible now

The global phase and continuous-time energy theorems are high-feasibility
algebraic goals. The action is finite, autonomous, and built from norm and
bond terms whose phase invariance can be checked directly. The existing
variation and power identities cover much of the required infrastructure.

The finite local continuity and block-energy results are also feasible because
they use finite sums and antisymmetric C19 bonds.

### Feasible but requires new structure

Discrete spatial momentum and the finite-volume `T0a` readout require a real
periodic graph action and a nontrivial site-to-coordinate map. These are
mathematical additions to the proof interface, not changes to the V40.5 action.

### Not yet justified

A full continuum rank-two stress-energy tensor is not currently guaranteed.
It requires a concrete scaling family, spatial momentum-flux theorem, and
componentwise convergence. The existing conditional theorem cannot be used as
if those hypotheses had already been constructed.

### Recommended execution order

Complete Stages 2--6 first. They produce the actual Noether theorem with no
metric assumptions. Then complete Stage 7, repair the coordinate/translation
interface in Stage 8, and only then attempt Stages 9--10. This prevents the
stress-energy construction from becoming circular by importing the optical
metric or by naming an arbitrary block flux a tensor component.

## Minimal success claim

The first publishable milestone is:

> V40.5 has an action-derived global phase Noether charge and a conserved
> continuous-time Hamiltonian, with exact finite-region and block-interface
> continuity laws.

That milestone does not claim a physical stress-energy tensor, general
relativity, or an experimentally calibrated metric.
