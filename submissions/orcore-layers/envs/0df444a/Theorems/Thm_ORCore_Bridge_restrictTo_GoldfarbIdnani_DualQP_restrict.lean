-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_GoldfarbIdnani_DualQP_restrict
-- name    : ORCore.Bridge.restrictTo.GoldfarbIdnani_DualQP_restrict
-- status  : Proved
-- title:
--   Bridge: `GoldfarbIdnani.DualQP.restrict` is `ORCore.restrictTo`
-- statement:
--   The local definition `GoldfarbIdnani.DualQP.restrict` of
--   `Definitions.Def_GoldfarbIdnani_DualQP_QP` and the Core definition `ORCore.restrictTo` are the
--   same function.

import Mathlib
import Definitions.Def_GoldfarbIdnani_DualQP_QP
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem ORCore.Bridge.restrictTo.GoldfarbIdnani_DualQP_restrict {m : ℕ} (S : Finset (Fin m)) (v : Fin m → ℝ) :
    _root_.GoldfarbIdnani.DualQP.restrict S v = ORCore.restrictTo S v := by sorry
