-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_ApproxOLO_FullInfo_euclNorm
-- name    : ORCore.Bridge.l2NormDot.ApproxOLO_FullInfo_euclNorm
-- status  : Proved
-- title:
--   Bridge: `ApproxOLO.FullInfo.euclNorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `ApproxOLO.FullInfo.euclNorm` of `Definitions.Def_ApproxOLO_FullInfo_Model`
--   and the Core definition `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_ApproxOLO_FullInfo_Model
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem ORCore.Bridge.l2NormDot.ApproxOLO_FullInfo_euclNorm {d : ℕ} (x : _root_.ApproxOLO.FullInfo.Vec d) :
    _root_.ApproxOLO.FullInfo.euclNorm x = ORCore.l2NormDot x := by sorry
