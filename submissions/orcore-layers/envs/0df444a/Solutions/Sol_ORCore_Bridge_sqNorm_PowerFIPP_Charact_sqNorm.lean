-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.PowerFIPP_Charact_sqNorm

import Mathlib
import Definitions.Def_PowerFIPP_Charact_Calculus
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory Filter Topology Matrix
open scoped NNReal ENNReal

theorem solution {n : ℕ} (u : Fin n → ℝ) :
    _root_.PowerFIPP.Charact.sqNorm u = ORCore.sqNorm u :=
  rfl
