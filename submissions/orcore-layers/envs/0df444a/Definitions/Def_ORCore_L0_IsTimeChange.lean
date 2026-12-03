-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsTimeChange
-- name    : ORCore_L0_IsTimeChange
-- status  : Definition
-- title:
--   IsTimeChange: the shared form of 3 local definitions (3 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `IsTimeChange`. Text taken from
--   `KurtzProtter91.Integrals.IsTimeChange` in `Definitions.Def_KurtzProtter91_Integrals_Skorohod`.

import Mathlib

open Filter Topology
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`IsTimeChange`). -/
def IsTimeChange (l : NNReal → NNReal) : Prop :=
  Continuous l ∧ StrictMono l ∧ Function.Surjective l

end

end ORCore
