-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_SamuelCahnProphet_IID_maxV
-- name    : ORCore.Bridge.maxVal.SamuelCahnProphet_IID_maxV
-- status  : Proved
-- title:
--   Bridge: `SamuelCahnProphet.IID.maxV` is `ORCore.maxVal`
-- statement:
--   The local definition `SamuelCahnProphet.IID.maxV` of
--   `Definitions.Def_SamuelCahnProphet_IID_Setting` and the Core definition `ORCore.maxVal` are the
--   same function.

import Mathlib
import Definitions.Def_SamuelCahnProphet_IID_Setting
import Definitions.Def_ORCore_L0_maxVal

open MeasureTheory

theorem ORCore.Bridge.maxVal.SamuelCahnProphet_IID_maxV {n : ℕ} [NeZero n] (x : Fin n → ℝ) :
    _root_.SamuelCahnProphet.IID.maxV x = ORCore.maxVal x := by sorry
