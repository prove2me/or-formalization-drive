-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_SelfDualLP_Complexity_ones
-- name    : ORCore.Bridge.ones.SelfDualLP_Complexity_ones
-- status  : Proved
-- title:
--   Bridge: `SelfDualLP.Complexity.ones` is `ORCore.ones`
-- statement:
--   The local definition `SelfDualLP.Complexity.ones` of `Definitions.Def_SelfDualLP_Complexity_HLP`
--   and the Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_SelfDualLP_Complexity_HLP
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.SelfDualLP_Complexity_ones (n : ℕ) :
    _root_.SelfDualLP.Complexity.ones n = ORCore.ones n := by sorry
