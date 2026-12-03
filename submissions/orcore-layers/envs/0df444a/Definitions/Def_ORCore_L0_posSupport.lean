-- Graph-refinement submission | Definitions.Def_ORCore_L0_posSupport
-- name    : ORCore_L0_posSupport
-- status  : Definition
-- title:
--   posSupport: the shared form of 11 local definitions (10 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 11 definitions of the base
--   snapshot, written in 10 definition files under names such as `SuppPosR`, `active`, `Mplus`,
--   `Qplus`. Text taken from `DiscreteConvex.CombinatorialB.SuppPosR` in
--   `Definitions.Def_DiscreteConvex_CombinatorialB_SuppPosR`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 11 local definitions (`SuppPosR`, `active`, `Mplus`, `Qplus`). -/
def posSupport {V : Type*} [Fintype V] (x : V → ℝ) : Finset V :=
  Finset.univ.filter (fun i => 0 < x i)

end

end ORCore
