-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsCadlag
-- name    : ORCore_L0_IsCadlag
-- status  : Definition
-- title:
--   IsCadlag: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsCadlag`. Text taken from
--   `KurtzProtter91.Integrals.IsCadlag` in `Definitions.Def_KurtzProtter91_Integrals_Skorohod`.

import Mathlib

open Filter Topology
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsCadlag`). -/
def IsCadlag {E : Type*} [TopologicalSpace E] (x : NNReal → E) : Prop :=
  (∀ t : NNReal, ContinuousWithinAt x (Set.Ici t) t) ∧
    ∀ t : NNReal, 0 < t → ∃ a : E, Tendsto x (𝓝[<] t) (𝓝 a)

end

end ORCore
