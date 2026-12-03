-- Prove2me | solution 1 for ORCore.Bridge.dot.DeepMFC_FiniteHorizon_dot

import Mathlib
import Definitions.Def_DeepMFC_FiniteHorizon_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {n : ℕ} (u v : Fin n → ℝ) :
    _root_.DeepMFC.FiniteHorizon.dot u v = ORCore.dot u v :=
  rfl
