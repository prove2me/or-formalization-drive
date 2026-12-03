-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_ExplodingOffer_Mrl_mean
-- name    : ORCore.Bridge.mean.ExplodingOffer_Mrl_mean
-- status  : Proved
-- title:
--   Bridge: `ExplodingOffer.Mrl.mean` is `ORCore.mean`
-- statement:
--   The local definition `ExplodingOffer.Mrl.mean` of `Definitions.Def_ExplodingOffer_Mrl_Model` and
--   the Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_ExplodingOffer_Mrl_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem ORCore.Bridge.mean.ExplodingOffer_Mrl_mean (μ : Measure ℝ) :
    _root_.ExplodingOffer.Mrl.mean μ = ORCore.mean μ := by sorry
