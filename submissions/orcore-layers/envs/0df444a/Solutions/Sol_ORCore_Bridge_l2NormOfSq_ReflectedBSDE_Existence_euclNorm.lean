-- Prove2me | solution 1 for ORCore.Bridge.l2NormOfSq.ReflectedBSDE_Existence_euclNorm

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L1_l2NormOfSq

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.Existence.euclNorm z = ORCore.l2NormOfSq z :=
  rfl
