-- Prove2me | solution 1 for ORCore.Bridge.sumOn.PBElicit_RandThresh_cost

import Mathlib
import Definitions.Def_PBElicit_RandThresh_Setting
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem solution {A : Type*} (c : A → ℝ) (S : Finset A) :
    _root_.PBElicit.RandThresh.cost c S = ORCore.sumOn c S :=
  rfl
