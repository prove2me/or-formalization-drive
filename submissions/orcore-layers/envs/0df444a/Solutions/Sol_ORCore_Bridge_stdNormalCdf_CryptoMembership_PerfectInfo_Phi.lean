-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.CryptoMembership_PerfectInfo_Phi

import Mathlib
import Definitions.Def_CryptoMembership_PerfectInfo_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.CryptoMembership.PerfectInfo.Phi x = ORCore.stdNormalCdf x :=
  rfl
