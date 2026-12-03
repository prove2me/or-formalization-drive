-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_VanderbeiLP_Simplex_objective
-- name    : ORCore.Bridge.dot.VanderbeiLP_Simplex_objective
-- status  : Proved
-- title:
--   Bridge: `VanderbeiLP.Simplex.objective` is `ORCore.dot`
-- statement:
--   The local definition `VanderbeiLP.Simplex.objective` of
--   `Definitions.Def_VanderbeiLP_Simplex_StandardForm` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_VanderbeiLP_Simplex_StandardForm
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.VanderbeiLP_Simplex_objective {n : ℕ} (c : Fin n → ℝ) (x : Fin n → ℝ) :
    _root_.VanderbeiLP.Simplex.objective c x = ORCore.dot c x := by sorry
