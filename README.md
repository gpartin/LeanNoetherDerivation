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

The centered update is not claimed to conserve the nonlinear Hamiltonian
unconditionally: `ActionBalance.lean` proves the exact increment and shows
that conservation requires the centered work residual to equal
`-h^2 * normSq acceleration`. The current is a native phase-pair readout, not
automatically physical electric charge. The new global and regional statements
are finite algebraic identities for that readout. A full stress-energy tensor,
convergence of the native action to a continuum theory, and physical particle
interpretations remain open gates.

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

The highest verified interfaces are
`LeanNoether.noether_global_balance_certificate`,
`LeanNoether.noether_first_moment_certificate`,
`LeanNoether.noether_continuous_power_certificate`, and
`LeanNoether.noether_continuum_transfer_certificate`. They are finite-lattice
identities plus explicitly conditional bridges, not a completed Noether
theorem for the continuum. The integrated
`LeanNoether.finite_noether_certificate` is a finite discrete Noether-style
certificate. `ContinuumStress.lean` proves the corresponding continuum
divergence statement when a declared scaled tensor family has exact discrete
balance and componentwise convergence. It does not silently manufacture that
family or claim experimental physics.
