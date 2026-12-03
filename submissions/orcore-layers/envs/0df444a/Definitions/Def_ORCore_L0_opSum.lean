-- Graph-refinement submission | Definitions.Def_ORCore_L0_opSum
-- name    : ORCore_L0_opSum
-- status  : Definition
-- title:
--   opSum: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `opSum`. Text taken from
--   `ThreeOpSplitting.Convergence.opSum` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`opSum`). -/
def opSum {H : Type*} [Add H] (A B : H → Set H) (C : H → H) : H → Set H :=
  fun x => {w | ∃ a ∈ A x, ∃ b ∈ B x, w = a + b + C x}

end

end ORCore
