-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.ReflectedBSDE_Existence_euclSq

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.Existence.euclSq z = ORCore.sqNorm z :=
  rfl
