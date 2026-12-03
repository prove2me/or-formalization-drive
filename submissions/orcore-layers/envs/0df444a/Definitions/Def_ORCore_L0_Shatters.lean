-- Graph-refinement submission | Definitions.Def_ORCore_L0_Shatters
-- name    : ORCore_L0_Shatters
-- status  : Definition
-- title:
--   Shatters: the shared form of 2 local definitions (2 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `Shatters`. Text taken from
--   `UnderstandingML.Shatters` in `Definitions.Def_UnderstandingML_VC`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`Shatters`). -/
def Shatters {X : Type*} (H : Set (X → Bool)) (C : Finset X) : Prop :=
  ∀ g : C → Bool, ∃ h ∈ H, ∀ c : C, h c = g c

end

end ORCore
