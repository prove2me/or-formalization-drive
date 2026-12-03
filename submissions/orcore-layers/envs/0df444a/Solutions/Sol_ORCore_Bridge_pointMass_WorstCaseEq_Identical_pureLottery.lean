-- Prove2me | solution 1 for ORCore.Bridge.pointMass.WorstCaseEq_Identical_pureLottery

import Mathlib
import Definitions.Def_WorstCaseEq_Identical_Model
import Definitions.Def_ORCore_L0_pointMass

theorem solution {m : ℕ} (j : Fin m) :
    _root_.WorstCaseEq.Identical.pureLottery j = ORCore.pointMass j :=
  rfl
