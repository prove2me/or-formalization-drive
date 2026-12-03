-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.MeanFieldPDE_Classical_frob

import Mathlib
import Definitions.Def_MeanFieldPDE_Classical_Setting
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal

theorem solution {d : ℕ} (M : Matrix (Fin d) (Fin d) ℝ) :
    _root_.MeanFieldPDE.Classical.frob M = ORCore.hsNorm M :=
  rfl
