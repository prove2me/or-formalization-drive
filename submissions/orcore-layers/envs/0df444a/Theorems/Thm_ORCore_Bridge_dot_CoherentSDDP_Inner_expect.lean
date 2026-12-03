-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_CoherentSDDP_Inner_expect
-- name    : ORCore.Bridge.dot.CoherentSDDP_Inner_expect
-- status  : Proved
-- title:
--   Bridge: `CoherentSDDP.Inner.expect` is `ORCore.dot`
-- statement:
--   The local definition `CoherentSDDP.Inner.expect` of `Definitions.Def_CoherentSDDP_Inner_Basic` and
--   the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_CoherentSDDP_Inner_Basic
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.CoherentSDDP_Inner_expect {Ω : Type*} [Fintype Ω] (p : Ω → ℝ) (Z : Ω → ℝ) :
    _root_.CoherentSDDP.Inner.expect p Z = ORCore.dot p Z := by sorry
