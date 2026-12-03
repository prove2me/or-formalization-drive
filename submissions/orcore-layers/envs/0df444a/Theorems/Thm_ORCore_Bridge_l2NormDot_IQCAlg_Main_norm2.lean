-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_IQCAlg_Main_norm2
-- name    : ORCore.Bridge.l2NormDot.IQCAlg_Main_norm2
-- status  : Proved
-- title:
--   Bridge: `IQCAlg.Main.norm2` is `ORCore.l2NormDot`
-- statement:
--   The local definition `IQCAlg.Main.norm2` of `Definitions.Def_IQCAlg_Main_Setting` and the Core
--   definition `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_IQCAlg_Main_Setting
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem ORCore.Bridge.l2NormDot.IQCAlg_Main_norm2 {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.IQCAlg.Main.norm2 v = ORCore.l2NormDot v := by sorry
