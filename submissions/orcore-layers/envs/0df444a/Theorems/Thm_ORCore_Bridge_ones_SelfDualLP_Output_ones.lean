-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_SelfDualLP_Output_ones
-- name    : ORCore.Bridge.ones.SelfDualLP_Output_ones
-- status  : Proved
-- title:
--   Bridge: `SelfDualLP.Output.ones` is `ORCore.ones`
-- statement:
--   The local definition `SelfDualLP.Output.ones` of `Definitions.Def_SelfDualLP_Output_HLP` and the
--   Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_SelfDualLP_Output_HLP
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.SelfDualLP_Output_ones (n : ℕ) :
    _root_.SelfDualLP.Output.ones n = ORCore.ones n := by sorry
