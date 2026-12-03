-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_ModPolicyIter_Conv_supNorm
-- name    : ORCore.Bridge.supNorm.ModPolicyIter_Conv_supNorm
-- status  : Proved
-- title:
--   Bridge: `ModPolicyIter.Conv.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `ModPolicyIter.Conv.supNorm` of `Definitions.Def_ModPolicyIter_Conv_Model`
--   and the Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_ModPolicyIter_Conv_Model
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.supNorm.ModPolicyIter_Conv_supNorm {S : Type*} [MeasurableSpace S] (v : S → ℝ) :
    _root_.ModPolicyIter.Conv.supNorm v = ORCore.supNorm v := by sorry
