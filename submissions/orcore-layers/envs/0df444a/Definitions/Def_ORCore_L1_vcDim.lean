-- Graph-refinement submission | Definitions.Def_ORCore_L1_vcDim
-- name    : ORCore_L1_vcDim
-- status  : Definition
-- title:
--   vcDim: the shared form of 2 local definitions (2 files, 11 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `vcDim`. Text taken from
--   `UnderstandingML.vcDim` in `Definitions.Def_UnderstandingML_VC`.

import Mathlib
import Definitions.Def_ORCore_L0_Shatters

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`vcDim`). -/
def vcDim {X : Type*} (H : Set (X → Bool)) : ℕ∞ :=
  ⨆ (C : Finset X) (_ : ORCore.Shatters H C), (C.card : ℕ∞)

end

end ORCore
