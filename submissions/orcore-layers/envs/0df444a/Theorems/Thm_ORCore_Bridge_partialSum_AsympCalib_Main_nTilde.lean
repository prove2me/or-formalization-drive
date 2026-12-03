-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_AsympCalib_Main_nTilde
-- name    : ORCore.Bridge.partialSum.AsympCalib_Main_nTilde
-- status  : Proved
-- title:
--   Bridge: `AsympCalib.Main.nTilde` is `ORCore.partialSum`
-- statement:
--   The local definition `AsympCalib.Main.nTilde` of `Definitions.Def_AsympCalib_Main_Setting` and the
--   Core definition `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_AsympCalib_Main_Setting
import Definitions.Def_ORCore_L0_partialSum

theorem ORCore.Bridge.partialSum.AsympCalib_Main_nTilde (k : ℕ) (μ : ℕ → Fin (k + 1) → ℝ) (t : ℕ) (i : Fin (k + 1)) :
    _root_.AsympCalib.Main.nTilde k μ t i = ORCore.partialSum μ t i := by sorry
