-- Graph-refinement submission | Definitions.Def_ORCore_L0_support
-- name    : ORCore_L0_support
-- status  : Definition
-- title:
--   support: the shared form of 13 local definitions (13 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 13 definitions of the base
--   snapshot, written in 13 definition files under names such as `supp`, `support`, `demandNodes`.
--   Text taken from `LeightonRao.Product.support` in `Definitions.Def_LeightonRao_Product_Setting`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 13 local definitions (`supp`, `support`, `demandNodes`). -/
def support {V : Type} [Fintype V] (π : V → ℝ) : Finset V :=
  Finset.univ.filter (fun u => π u ≠ 0)

end

end ORCore
