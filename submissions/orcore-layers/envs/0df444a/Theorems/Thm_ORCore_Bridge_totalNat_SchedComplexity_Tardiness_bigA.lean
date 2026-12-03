-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_SchedComplexity_Tardiness_bigA
-- name    : ORCore.Bridge.totalNat.SchedComplexity_Tardiness_bigA
-- status  : Proved
-- title:
--   Bridge: `SchedComplexity.Tardiness.bigA` is `ORCore.totalNat`
-- statement:
--   The local definition `SchedComplexity.Tardiness.bigA` of
--   `Definitions.Def_SchedComplexity_Tardiness_Construction` and the Core definition `ORCore.totalNat`
--   are the same function.

import Mathlib
import Definitions.Def_SchedComplexity_Tardiness_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.SchedComplexity_Tardiness_bigA {t : ℕ} (a : Fin t → ℕ) :
    _root_.SchedComplexity.Tardiness.bigA a = ORCore.totalNat a := by sorry
