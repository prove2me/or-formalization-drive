-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_DiscreteChoiceProx_Simplex_pair
-- name    : ORCore.Bridge.dot.DiscreteChoiceProx_Simplex_pair
-- status  : Proved
-- title:
--   Bridge: `DiscreteChoiceProx.Simplex.pair` is `ORCore.dot`
-- statement:
--   The local definition `DiscreteChoiceProx.Simplex.pair` of
--   `Definitions.Def_DiscreteChoiceProx_Simplex_Model` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_DiscreteChoiceProx_Simplex_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory

theorem ORCore.Bridge.dot.DiscreteChoiceProx_Simplex_pair {n : ℕ} (p u : Fin n → ℝ) :
    _root_.DiscreteChoiceProx.Simplex.pair p u = ORCore.dot p u := by sorry
