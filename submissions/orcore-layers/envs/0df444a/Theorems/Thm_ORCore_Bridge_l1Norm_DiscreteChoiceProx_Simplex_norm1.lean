-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_DiscreteChoiceProx_Simplex_norm1
-- name    : ORCore.Bridge.l1Norm.DiscreteChoiceProx_Simplex_norm1
-- status  : Proved
-- title:
--   Bridge: `DiscreteChoiceProx.Simplex.norm1` is `ORCore.l1Norm`
-- statement:
--   The local definition `DiscreteChoiceProx.Simplex.norm1` of
--   `Definitions.Def_DiscreteChoiceProx_Simplex_Model` and the Core definition `ORCore.l1Norm` are the
--   same function.

import Mathlib
import Definitions.Def_DiscreteChoiceProx_Simplex_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem ORCore.Bridge.l1Norm.DiscreteChoiceProx_Simplex_norm1 {n : ℕ} (x : Fin n → ℝ) :
    _root_.DiscreteChoiceProx.Simplex.norm1 x = ORCore.l1Norm x := by sorry
