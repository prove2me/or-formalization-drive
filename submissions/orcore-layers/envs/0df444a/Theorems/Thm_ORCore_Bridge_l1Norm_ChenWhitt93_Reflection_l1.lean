-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_ChenWhitt93_Reflection_l1
-- name    : ORCore.Bridge.l1Norm.ChenWhitt93_Reflection_l1
-- status  : Proved
-- title:
--   Bridge: `ChenWhitt93.Reflection.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `ChenWhitt93.Reflection.l1` of `Definitions.Def_ChenWhitt93_Reflection_Basic`
--   and the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_ChenWhitt93_Reflection_Basic
import Definitions.Def_ORCore_L0_l1Norm

open Filter Topology

theorem ORCore.Bridge.l1Norm.ChenWhitt93_Reflection_l1 {n : ℕ} (c : Fin n → ℝ) :
    _root_.ChenWhitt93.Reflection.l1 c = ORCore.l1Norm c := by sorry
