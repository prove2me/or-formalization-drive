-- Prove2me | solution 1 for ORCore.Bridge.total.CachonCoord_Proportional_Model_total

import Mathlib
import Definitions.Def_CachonCoord_Proportional_Game
import Definitions.Def_ORCore_L0_total

open MeasureTheory

theorem solution {n : ℕ} (q : Fin n → ℝ) :
    _root_.CachonCoord.Proportional.Model.total q = ORCore.total q :=
  rfl
