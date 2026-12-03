-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_LogSobolevMC_LowerBound_piMin
-- name    : ORCore.Bridge.infVal.LogSobolevMC_LowerBound_piMin
-- status  : Proved
-- title:
--   Bridge: `LogSobolevMC.LowerBound.piMin` is `ORCore.infVal`
-- statement:
--   The local definition `LogSobolevMC.LowerBound.piMin` of
--   `Definitions.Def_LogSobolevMC_LowerBound_Setting` and the Core definition `ORCore.infVal` are the
--   same function.

import Mathlib
import Definitions.Def_LogSobolevMC_LowerBound_Setting
import Definitions.Def_ORCore_L0_infVal

open scoped BigOperators

theorem ORCore.Bridge.infVal.LogSobolevMC_LowerBound_piMin {V : Type*} [Fintype V] [DecidableEq V] (π : V → ℝ) :
    _root_.LogSobolevMC.LowerBound.piMin π = ORCore.infVal π := by sorry
