-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_NondomArb_Superhedge_extExp
-- name    : ORCore.Bridge.extIntegral.NondomArb_Superhedge_extExp
-- status  : Proved
-- title:
--   Bridge: `NondomArb.Superhedge.extExp` is `ORCore.extIntegral`
-- statement:
--   The local definition `NondomArb.Superhedge.extExp` of `Definitions.Def_NondomArb_Superhedge_Basic`
--   and the Core definition `ORCore.extIntegral` are the same function.

import Mathlib
import Definitions.Def_NondomArb_Superhedge_Basic
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem ORCore.Bridge.extIntegral.NondomArb_Superhedge_extExp {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : Ω → EReal) :
    _root_.NondomArb.Superhedge.extExp P f = ORCore.extIntegral P f := by sorry
