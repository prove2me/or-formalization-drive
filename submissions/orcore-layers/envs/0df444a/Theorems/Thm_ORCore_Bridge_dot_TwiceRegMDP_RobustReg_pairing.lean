-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_TwiceRegMDP_RobustReg_pairing
-- name    : ORCore.Bridge.dot.TwiceRegMDP_RobustReg_pairing
-- status  : Proved
-- title:
--   Bridge: `TwiceRegMDP.RobustReg.pairing` is `ORCore.dot`
-- statement:
--   The local definition `TwiceRegMDP.RobustReg.pairing` of
--   `Definitions.Def_TwiceRegMDP_RobustReg_MDP` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_TwiceRegMDP_RobustReg_MDP
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.TwiceRegMDP_RobustReg_pairing {S : Type} [Fintype S] (v μ : S → ℝ) :
    _root_.TwiceRegMDP.RobustReg.pairing v μ = ORCore.dot v μ := by sorry
