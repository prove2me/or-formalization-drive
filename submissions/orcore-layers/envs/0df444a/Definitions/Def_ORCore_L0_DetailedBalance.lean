-- Graph-refinement submission | Definitions.Def_ORCore_L0_DetailedBalance
-- name    : ORCore_L0_DetailedBalance
-- status  : Definition
-- title:
--   DetailedBalance: the shared form of 5 local definitions (5 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 5 definitions of the base
--   snapshot, written in 5 definition files under names such as `DetailedBalance`, `BlockingBalance`,
--   `IsReversible`. Text taken from `KellyStochasticNetworks.DetailedBalance` in
--   `Definitions.Def_KellyStochasticNetworks_Balance`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 5 local definitions (`DetailedBalance`, `BlockingBalance`, `IsReversible`). -/
def DetailedBalance {S : Type*} (π : S → ℝ) (q : S → S → ℝ) : Prop :=
  ∀ j k : S, π j * q j k = π k * q k j

end

end ORCore
