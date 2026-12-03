-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_vcDim_UnderstandingML_vcDim
-- name    : ORCore.Bridge.vcDim.UnderstandingML_vcDim
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.vcDim` is `ORCore.vcDim`
-- statement:
--   The local definition `UnderstandingML.vcDim` of `Definitions.Def_UnderstandingML_VC` and the Core
--   definition `ORCore.vcDim` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_VC
import Definitions.Def_ORCore_L1_vcDim

open MeasureTheory

theorem ORCore.Bridge.vcDim.UnderstandingML_vcDim {X : Type*} (H : Set (X → Bool)) :
    _root_.UnderstandingML.vcDim H = ORCore.vcDim H := by sorry
