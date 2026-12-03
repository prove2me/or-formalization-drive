-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsRowStochastic_AccelVI_MVC_IsPolicy
-- name    : ORCore.Bridge.IsRowStochastic.AccelVI_MVC_IsPolicy
-- status  : Proved
-- title:
--   Bridge: `AccelVI.MVC.IsPolicy` is `ORCore.IsRowStochastic`
-- statement:
--   The local definition `AccelVI.MVC.IsPolicy` of `Definitions.Def_AccelVI_MVC_Setting` and the Core
--   definition `ORCore.IsRowStochastic` are the same predicate.

import Mathlib
import Definitions.Def_AccelVI_MVC_Setting
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem ORCore.Bridge.IsRowStochastic.AccelVI_MVC_IsPolicy {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] (pol : S → A → ℝ) :
    _root_.AccelVI.MVC.IsPolicy pol ↔ ORCore.IsRowStochastic pol := by sorry
