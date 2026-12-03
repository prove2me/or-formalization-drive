-- Graph-refinement submission | Definitions.Def_ORCore_L0_restrictions
-- name    : ORCore_L0_restrictions
-- status  : Definition
-- title:
--   restrictions: the shared form of 2 local definitions (2 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `restrictions`, `restriction`. Text
--   taken from `UnderstandingML.restriction` in `Definitions.Def_UnderstandingML_VC`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`restrictions`, `restriction`). -/
def restrictions {X : Type*} (H : Set (X → Bool)) (C : Finset X) : Set (C → Bool) :=
  {g | ∃ h ∈ H, ∀ c : C, g c = h c}

end

end ORCore
