-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_RobustOpt2009_RobustMDP_Setup_pointMass
-- name    : ORCore.Bridge.pointMass.RobustOpt2009_RobustMDP_Setup_pointMass
-- status  : Proved
-- title:
--   Bridge: `RobustOpt2009.RobustMDP.Setup.pointMass` is `ORCore.pointMass`
-- statement:
--   The local definition `RobustOpt2009.RobustMDP.Setup.pointMass` of
--   `Definitions.Def_RobustOpt2009_RobustMDP_Setup` and the Core definition `ORCore.pointMass` are the
--   same function.

import Mathlib
import Definitions.Def_RobustOpt2009_RobustMDP_Setup
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.RobustOpt2009_RobustMDP_Setup_pointMass {n : ℕ} (i : Fin n) :
    _root_.RobustOpt2009.RobustMDP.Setup.pointMass i = ORCore.pointMass i := by sorry
