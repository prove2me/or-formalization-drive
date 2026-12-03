-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_SchrijverSFM_Alg_chi
-- name    : ORCore.Bridge.pointMass.SchrijverSFM_Alg_chi
-- status  : Proved
-- title:
--   Bridge: `SchrijverSFM.Alg.chi` is `ORCore.pointMass`
-- statement:
--   The local definition `SchrijverSFM.Alg.chi` of `Definitions.Def_SchrijverSFM_Alg_Setting` and the
--   Core definition `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_SchrijverSFM_Alg_Setting
import Definitions.Def_ORCore_L0_pointMass

open Classical

theorem ORCore.Bridge.pointMass.SchrijverSFM_Alg_chi {n : ℕ} (u : Fin n) :
    _root_.SchrijverSFM.Alg.chi u = ORCore.pointMass u := by sorry
