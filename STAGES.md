# LeanNoetherDerivation stages

This is a new, standalone derivation project. It is not a Newton, Dirac,
Klein–Gordon, Maxwell, lensing, or dark-energy extension. Its dependency is
one-way: the locked `C19Core` v40.5 action is imported, and sector-specific
projects may consume these balance identities later.

## Stage 1 — authority and finite-state interfaces — PASS

Use the pinned C19Core commit `0bf8f898a7d44ce08b3eb03e52262fed489e6a40`.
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

## Stage 5 — finite-region and first-moment interfaces — PASS (scoped)

Provide outgoing/incoming region-flux notation, empty/full-region zero-flux
lemmas, C19 reverse displacement, and center-of-charge scaling identities.
The global region-sum cancellation is deliberately not promoted until its
finite-support/reindexing assumptions are formalized. See `BoundaryFlux.lean`
and `MomentumBalance.lean`.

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

## Open gates

- Derive the full Euler–Lagrange time derivative of the nonlinear v40.5
  Hamiltonian in a finite periodic lattice.
- Prove global and finite-region charge conservation from an explicit finite
  reindexing equivalence, rather than only the local residual/update identity.
- Derive a translation generator and stress/energy-momentum tensor from the
  same action.
- Establish any continuum limit or physical identification only after the
  operational observer and unit-scale gates are separately proven.

No stage in this repository proves Newton, general relativity, Maxwell closure,
the physical electron, or an SI unit calibration.
