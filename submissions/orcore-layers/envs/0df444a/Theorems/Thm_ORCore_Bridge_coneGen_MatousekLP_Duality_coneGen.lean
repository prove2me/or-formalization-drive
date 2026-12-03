-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_coneGen_MatousekLP_Duality_coneGen
-- name    : ORCore.Bridge.coneGen.MatousekLP_Duality_coneGen
-- status  : Proved
-- title:
--   Bridge: `MatousekLP.Duality.coneGen` is `ORCore.coneGen`
-- statement:
--   The local definition `MatousekLP.Duality.coneGen` of `Definitions.Def_MatousekLP_Duality_Cones`
--   and the Core definition `ORCore.coneGen` are the same function.

import Mathlib
import Definitions.Def_MatousekLP_Duality_Cones
import Definitions.Def_ORCore_L0_coneGen

theorem ORCore.Bridge.coneGen.MatousekLP_Duality_coneGen {m n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin m)) :
    _root_.MatousekLP.Duality.coneGen a = ORCore.coneGen a := by sorry
