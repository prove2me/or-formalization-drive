-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.ConstrainedQueueing_MaxThroughput_actVec

import Mathlib
import Definitions.Def_ConstrainedQueueing_MaxThroughput_Model
import Definitions.Def_ORCore_L0_indicatorVec

open scoped ENNReal

theorem solution {N : ℕ} (c : Finset (Fin N)) :
    _root_.ConstrainedQueueing.MaxThroughput.actVec c = ORCore.indicatorVec c :=
  rfl
