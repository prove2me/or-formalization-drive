-- Graph-refinement submission | Definitions.Def_ORCore_L0_SubsetSumYes
-- name    : ORCore_L0_SubsetSumYes
-- status  : Definition
-- title:
--   SubsetSumYes: the shared form of 2 local definitions (2 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `SubsetSumYes`, `KnapsackYes`. Text
--   taken from `ProjSchedTW.Complexity.SubsetSumYes` in
--   `Definitions.Def_ProjSchedTW_Complexity_Encoding`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`SubsetSumYes`, `KnapsackYes`). -/
def SubsetSumYes (s : List ℕ) (M : ℕ) : Prop :=
  ∃ A : Finset (Fin s.length), ∑ i ∈ A, s.get i = M

end

end ORCore
