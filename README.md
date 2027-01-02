# LeanNoetherDerivation

Standalone Lean derivation of finite-lattice balance identities for the
canonical LFM v40.5 substrate action.

The project starts from the pinned `C19Core` action. It does not add a field,
force law, projector, gauge register, or numerical fit. The current release
formalizes:

- the v40.5 native Hamiltonian adapter and its nonnegativity;
- exact finite-dimensional work/energy algebra;
- an antisymmetric phase-pair bond current on directed C19 bonds;
- a local charge-update continuity residual;
- finite-region flux notation and first-moment interfaces;
- an explicit centered-update energy defect and a finite-horizon bound;
- finite-path residual aggregation with an explicit uniform bound.
- exact reverse-edge cancellation on a finite closed C19 lattice;
- global charge-update conservation and finite-region flux balance;
- an exact discrete first-moment/translation balance for observer-supplied
  site coordinates;
- a conditional continuous-time power identity and a conditional theorem for
  transferring exact finite balances to convergent continuum limits.
- the explicit v40.5 Lagrangian/Hamiltonian pair and the exact centered-step
  Hamiltonian increment/conservation condition.
- a single `FiniteNoetherCertificate` collecting the proven finite balances.
- the C19 weighted second-moment tensor and a typed conditional
  stress-energy divergence-free limit interface.
- exact C19Core coarse-grained regional energy, interface-power, and centered
  balance adapters, plus an action-backed stress-energy family wrapper.
- the V40.5 global phase symmetry, its real-coordinate canonical kinetic
  momentum, and the zero phase contraction of the complete potential;
- the resulting global-phase Noether conservation theorem for differentiable
  Euler--Lagrange trajectories.

The centered update is not claimed to conserve the nonlinear Hamiltonian
unconditionally: `ActionBalance.lean` proves the exact increment and shows
that conservation requires the centered work residual to equal
`-h^2 * normSq acceleration`. The current is a native phase-pair readout, not
automatically physical electric charge. The global-phase Noether result is an
action-level theorem conditional on the standard Euler--Lagrange trajectory
interface. It does not claim that the conserved quantity is measured electric
charge. A full spatial stress-energy tensor, convergence of the native action
to a continuum theory, and physical particle interpretations remain open
gates.

## Reproduce

From a clean checkout with network access:

```text
lake update
lake build
```

The public Lake manifest pins C19Core to `08d4e14fc0b26857a08f631224cb58794a5abeae`.
The dependency is one-way from this derivation to C19Core.

## Claim boundary

The highest verified interfaces include
`LeanNoether.noether_v40_5_phase_lagrangian_variation_certificate`,
`LeanNoether.noether_canonical_current_certificate`,
`LeanNoether.noether_global_balance_certificate`,
`LeanNoether.noether_first_moment_certificate`,
`LeanNoether.noether_continuous_power_certificate`, and
`LeanNoether.noether_continuum_transfer_certificate`. Together they establish
the finite V40.5 global-phase Noether theorem at the action/on-shell
interface; they do not establish a continuum Noether theorem or a physical
charge identification. The integrated
`LeanNoether.finite_noether_certificate` is a finite discrete Noether-style
certificate. `ContinuumStress.lean` proves the corresponding continuum
divergence statement when a declared scaled tensor family has exact discrete
balance and componentwise convergence. `CoarseGrainingBridge.lean` ties that
family's energy readout to C19Core's action-derived regional energy and
exposes the exact interface-power identities. It does not silently
manufacture the spatial tensor, convergence family, or claim experimental
physics.

## Spatial-translation extension

`TranslationBalance.lean` adds the next reusable balance layer without adding
any field or force law. For an explicit block-coordinate readout it defines
the translation flux and proves the exact antisymmetric pair identity for the
first spatial moment. Constant coordinate readouts have zero translation
flux. This is a finite action-derived interface for later stress/momentum
work; it is not yet a continuum tensor or a physical momentum identification.

## Accepted independent Noether comparison

[LeanPool cleanup #1825](https://github.com/LeanPool/lean-pool/pull/1825)
accepted the [continuous phase comparison](https://github.com/LeanPool/lean-pool/blob/174604ded865ba82bccac6dccf348b375d045255/LeanPool/GlobalPhaseNoether/TauCetiComparison.lean).
Continuous real coordinates that satisfy the complete native force equation
satisfy the independently defined Tau Ceti Fréchet Euler–Lagrange condition.
The full native common phase tangent has zero independent first-prolongation
Lagrangian variation, and the independent Noether charge equals the native
canonical kinetic phase pairing. The imported theorem therefore gives
constancy of the native phase charge on the stated open preconnected time
interval. The explicitly defined uniform one-site rotation has native phase
charge one at every time (`uniform_unit_charge`), not a separately established
physical particle or electric-charge identification. This accepted formal
comparison is not empirical validation or journal peer review.
## Research paper

[Exact phase-link conservation from a finite two-field lattice action](paper/C19_Noether.pdf) ([editable LaTeX source](paper/C19_Noether.tex)). The manuscript is licensed under CC BY-NC-ND 4.0; the Lean software retains its existing license.

Published manuscript and citation: [DOI 10.5281/zenodo.25642143](https://doi.org/10.5281/zenodo.25642143).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
