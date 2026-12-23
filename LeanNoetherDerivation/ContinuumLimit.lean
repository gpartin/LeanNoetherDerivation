module

public import LeanNoetherDerivation.MomentBalance

@[expose] public section

namespace LeanNoether

/-! ### Continuum-transfer interface

The finite identities above are exact.  Passing them to a continuum limit also
requires convergence hypotheses.  This theorem isolates that final analytic
step: if both sides of a family of exact discrete balances converge, their
limits agree.  It deliberately does not assert those limits for v40.5. -/

open Filter Topology

theorem continuum_limit_of_exact_balance
    {left right : ℕ → ℝ} {leftLimit rightLimit : ℝ}
    (hexact : ∀ n, left n = right n)
    (hleft : Tendsto left atTop (𝓝 leftLimit))
    (hright : Tendsto right atTop (𝓝 rightLimit)) :
    leftLimit = rightLimit := by
  have hfun : left = right := funext hexact
  rw [hfun] at hleft
  exact tendsto_nhds_unique hleft hright

theorem continuum_limit_of_zero_balance
    {residual : ℕ → ℝ} {limit : ℝ}
    (hexact : ∀ n, residual n = 0)
    (hresidual : Tendsto residual atTop (𝓝 limit)) :
    limit = 0 := by
  have hzero : (fun _ : ℕ => (0 : ℝ)) = residual := by
    funext n
    symm
    exact hexact n
  have hlimit : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 limit) := by
    rw [hzero]
    exact hresidual
  exact tendsto_nhds_unique hlimit tendsto_const_nhds

end LeanNoether
