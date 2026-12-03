-- Graph-refinement submission | Definitions.Def_ORCore_L0_zer
-- name    : ORCore_L0_zer
-- status  : Definition
-- title:
--   zer: the shared form of 3 local definitions (3 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `zer`, `zeroSet`. Text taken from
--   `ThreeOpSplitting.Convergence.zer` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`zer`, `zeroSet`). -/
def zer {H : Type*} [Zero H] (M : H → Set H) : Set H := {x | (0 : H) ∈ M x}

end

end ORCore
