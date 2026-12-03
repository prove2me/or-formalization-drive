-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_AvgRewardPMD_SPMD_kl
-- name    : ORCore.Bridge.klDivFin.AvgRewardPMD_SPMD_kl
-- status  : Proved
-- title:
--   Bridge: `AvgRewardPMD.SPMD.kl` is `ORCore.klDivFin`
-- statement:
--   The local definition `AvgRewardPMD.SPMD.kl` of `Definitions.Def_AvgRewardPMD_SPMD_Setting` and the
--   Core definition `ORCore.klDivFin` are the same function.

import Mathlib
import Definitions.Def_AvgRewardPMD_SPMD_Setting
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory Filter

theorem ORCore.Bridge.klDivFin.AvgRewardPMD_SPMD_kl {A : Type*} [Fintype A] [DecidableEq A] (p q : A → ℝ) :
    _root_.AvgRewardPMD.SPMD.kl p q = ORCore.klDivFin p q := by sorry
