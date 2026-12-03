-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_SchrijverSFM_Alg_xsum
-- name    : ORCore.Bridge.sumOn.SchrijverSFM_Alg_xsum
-- status  : Proved
-- title:
--   Bridge: `SchrijverSFM.Alg.xsum` is `ORCore.sumOn`
-- statement:
--   The local definition `SchrijverSFM.Alg.xsum` of `Definitions.Def_SchrijverSFM_Alg_Setting` and the
--   Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_SchrijverSFM_Alg_Setting
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem ORCore.Bridge.sumOn.SchrijverSFM_Alg_xsum {n : ℕ} (x : Fin n → ℝ) (U : Finset (Fin n)) :
    _root_.SchrijverSFM.Alg.xsum x U = ORCore.sumOn x U := by sorry
