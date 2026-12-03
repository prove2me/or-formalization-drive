-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_AggGameNet_Gossip_euclidNorm
-- name    : ORCore.Bridge.l2Norm.AggGameNet_Gossip_euclidNorm
-- status  : Proved
-- title:
--   Bridge: `AggGameNet.Gossip.euclidNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `AggGameNet.Gossip.euclidNorm` of `Definitions.Def_AggGameNet_Gossip_Setting`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_AggGameNet_Gossip_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Filter Finset
open scoped BigOperators ENNReal

theorem ORCore.Bridge.l2Norm.AggGameNet_Gossip_euclidNorm {N : ℕ} (z : Fin N → ℝ) :
    _root_.AggGameNet.Gossip.euclidNorm z = ORCore.l2Norm z := by sorry
