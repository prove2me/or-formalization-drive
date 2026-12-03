-- Graph-refinement submission | Definitions.Def_ORCore_L0_pointMass
-- name    : ORCore_L0_pointMass
-- status  : Definition
-- title:
--   pointMass: the shared form of 13 local definitions (13 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 13 definitions of the base
--   snapshot, written in 13 definition files under names such as `pureLottery`, `CharVec`, `chi`,
--   `pointMass`. Text taken from `BlottoLP.Flow.pureMixed` in `Definitions.Def_BlottoLP_Flow_ZeroSum`.

import Mathlib

open Finset

namespace ORCore

noncomputable section

/-- Shared form of 13 local definitions (`pureLottery`, `CharVec`, `chi`, `pointMass`). -/
def pointMass {α : Type*} [DecidableEq α] (a : α) : α → ℝ :=
  fun a' => if a' = a then 1 else 0

end

end ORCore
