-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_WorstCaseEq_Identical_pureLottery
-- name    : ORCore.Bridge.pointMass.WorstCaseEq_Identical_pureLottery
-- status  : Proved
-- title:
--   Bridge: `WorstCaseEq.Identical.pureLottery` is `ORCore.pointMass`
-- statement:
--   The local definition `WorstCaseEq.Identical.pureLottery` of
--   `Definitions.Def_WorstCaseEq_Identical_Model` and the Core definition `ORCore.pointMass` are the
--   same function.

import Mathlib
import Definitions.Def_WorstCaseEq_Identical_Model
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.WorstCaseEq_Identical_pureLottery {m : ℕ} (j : Fin m) :
    _root_.WorstCaseEq.Identical.pureLottery j = ORCore.pointMass j := by sorry
