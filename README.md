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
- an explicit centered-update energy defect and a finite-horizon bound.
- finite-path residual aggregation with an explicit uniform bound.

The centered update is not claimed to conserve the nonlinear Hamiltonian
exactly. The current is a native phase-pair readout, not automatically physical
electric charge. Global conservation, stress-energy, continuum limits, Newton,
and physical particle interpretations remain open gates.

## Reproduce

From a clean checkout with network access:

```text
lake update
lake build
```

The project is pinned to C19Core commit
`0bf8f898a7d44ce08b3eb03e52262fed489e6a40`. The source is intentionally kept
one-way: `C19Core -> LeanNoetherDerivation`; other sector repositories may
depend on this project later, but this project does not depend on them.

## Claim boundary

The highest verified result is `LeanNoether.noether_release_certificate`.
It is a finite-lattice mathematical balance certificate, not a completed
Noether theorem for the continuum and not a claim of experimental physics.
