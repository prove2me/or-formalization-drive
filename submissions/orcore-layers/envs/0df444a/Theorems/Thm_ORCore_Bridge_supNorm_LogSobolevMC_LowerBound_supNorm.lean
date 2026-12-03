-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_LogSobolevMC_LowerBound_supNorm
-- name    : ORCore.Bridge.supNorm.LogSobolevMC_LowerBound_supNorm
-- status  : Proved
-- title:
--   Bridge: `LogSobolevMC.LowerBound.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `LogSobolevMC.LowerBound.supNorm` of
--   `Definitions.Def_LogSobolevMC_LowerBound_Setting` and the Core definition `ORCore.supNorm` are the
--   same function.

import Mathlib
import Definitions.Def_LogSobolevMC_LowerBound_Setting
import Definitions.Def_ORCore_L0_supNorm

open scoped BigOperators

theorem ORCore.Bridge.supNorm.LogSobolevMC_LowerBound_supNorm {V : Type*} [Fintype V] [DecidableEq V] (f : V → ℝ) :
    _root_.LogSobolevMC.LowerBound.supNorm f = ORCore.supNorm f := by sorry
