-- Graph-refinement submission | Definitions.Def_ORCore_L1_IsMixed
-- name    : ORCore_L1_IsMixed
-- status  : Definition
-- title:
--   IsMixed: the shared form of 2 local definitions (2 files, 24 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsMixed`, `IsMixedProfile`. Text
--   taken from `AGT.IsMixedProfile` in `Definitions.Def_agt_games`.

import Mathlib
import Definitions.Def_ORCore_L0_IsDist

open Finset

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsMixed`, `IsMixedProfile`). -/
def IsMixed {ι : Type*} {S : ι → Type*} [∀ i, Fintype (S i)] (σ : ∀ i, S i → ℝ) : Prop :=
  ∀ i, ORCore.IsDist (σ i)

end

end ORCore
