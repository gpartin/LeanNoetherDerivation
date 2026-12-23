# LeanPool handoff (not submitted)

Proposed project card: **C19Noether**

Repository: `gpartin/LeanNoetherDerivation`

Dependency: `gpartin/C19Core` at commit
`0bf8f898a7d44ce08b3eb03e52262fed489e6a40`.

This is a new project, not a port of Newton/Klein–Gordon/Dirac. Its card
should be one-to-one with this repository and should import C19Core only.
Consumers may later import its balance identities; no consumer is required for
the card’s correctness.

The current source proves finite v40.5 algebraic balance identities, exact
reverse-edge/global and finite-region phase-current balance, an exact discrete
first-moment law, and conditional continuous-time/continuum-transfer
interfaces. It also exposes the v40.5 Lagrangian/Hamiltonian pair and the exact
centered-step Hamiltonian increment/conservation condition. It keeps the
nonlinear centered-update defect explicit and does not claim unconditional
nonlinear-Verlet Hamiltonian conservation, a full continuum stress-energy
tensor, Newton, or physical charge. The integrated finite certificate is
explicitly labeled discrete/scoped. `ContinuumStress.lean` adds only a typed
conditional stress-energy limit interface; it does not assert a physical
scaling or convergence result. A LeanPool submission must
use a clean checkout and the Git-pinned lakefile; no local path dependency or
`.lake` cache belongs in the submission.

Submission remains gated on owner review of the public repository and card.
