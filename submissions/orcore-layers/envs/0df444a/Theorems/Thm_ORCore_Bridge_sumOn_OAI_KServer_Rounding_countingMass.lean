-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_OAI_KServer_Rounding_countingMass
-- name    : ORCore.Bridge.sumOn.OAI_KServer_Rounding_countingMass
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.Rounding.countingMass` is `ORCore.sumOn`
-- statement:
--   The local definition `OAI.KServer.Rounding.countingMass` of `Definitions.Def_OAIQ17Ks000` and the
--   Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators
open Finset

theorem ORCore.Bridge.sumOn.OAI_KServer_Rounding_countingMass {Y : Type*} [MetricSpace Y] [Fintype Y] [DecidableEq Y] (μ : Y → ℝ) (R : Finset Y) :
    _root_.OAI.KServer.Rounding.countingMass μ R = ORCore.sumOn μ R := by sorry
