-- Prove2me | solution 1 for ORCore.Bridge.supNorm.ModPolicyIter_Conv_supNorm

import Mathlib
import Definitions.Def_ModPolicyIter_Conv_Model
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem solution {S : Type*} [MeasurableSpace S] (v : S → ℝ) :
    _root_.ModPolicyIter.Conv.supNorm v = ORCore.supNorm v :=
  rfl
