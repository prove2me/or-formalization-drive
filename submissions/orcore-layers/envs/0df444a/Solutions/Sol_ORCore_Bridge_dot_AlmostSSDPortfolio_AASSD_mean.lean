-- Prove2me | solution 1 for ORCore.Bridge.dot.AlmostSSDPortfolio_AASSD_mean

import Mathlib
import Definitions.Def_AlmostSSDPortfolio_AASSD_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Set

theorem solution {T : Type*} [Fintype T] (p v : T → ℝ) :
    _root_.AlmostSSDPortfolio.AASSD.mean p v = ORCore.dot p v :=
  rfl
