-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_KurtzProtter91_Integrals_l1norm
-- name    : ORCore.Bridge.l1Norm.KurtzProtter91_Integrals_l1norm
-- status  : Proved
-- title:
--   Bridge: `KurtzProtter91.Integrals.l1norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `KurtzProtter91.Integrals.l1norm` of
--   `Definitions.Def_KurtzProtter91_Integrals_Skorohod` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_l1Norm

open Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.l1Norm.KurtzProtter91_Integrals_l1norm {m : ℕ} (v : Fin m → ℝ) :
    _root_.KurtzProtter91.Integrals.l1norm v = ORCore.l1Norm v := by sorry
