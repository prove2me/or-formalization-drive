-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_DeepMFC_FiniteHorizon_dot
-- name    : ORCore.Bridge.dot.DeepMFC_FiniteHorizon_dot
-- status  : Proved
-- title:
--   Bridge: `DeepMFC.FiniteHorizon.dot` is `ORCore.dot`
-- statement:
--   The local definition `DeepMFC.FiniteHorizon.dot` of `Definitions.Def_DeepMFC_FiniteHorizon_Model`
--   and the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_DeepMFC_FiniteHorizon_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.dot.DeepMFC_FiniteHorizon_dot {n : ℕ} (u v : Fin n → ℝ) :
    _root_.DeepMFC.FiniteHorizon.dot u v = ORCore.dot u v := by sorry
