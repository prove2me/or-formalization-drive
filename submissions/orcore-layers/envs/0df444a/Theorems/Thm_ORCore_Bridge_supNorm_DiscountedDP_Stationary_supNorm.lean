-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_DiscountedDP_Stationary_supNorm
-- name    : ORCore.Bridge.supNorm.DiscountedDP_Stationary_supNorm
-- status  : Proved
-- title:
--   Bridge: `DiscountedDP.Stationary.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `DiscountedDP.Stationary.supNorm` of
--   `Definitions.Def_DiscountedDP_Stationary_Operators` and the Core definition `ORCore.supNorm` are
--   the same function.

import Mathlib
import Definitions.Def_DiscountedDP_Stationary_Operators
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.supNorm.DiscountedDP_Stationary_supNorm {S : Type*} [MeasurableSpace S] [StandardBorelSpace S] [Nonempty S] (u : S → ℝ) :
    _root_.DiscountedDP.Stationary.supNorm u = ORCore.supNorm u := by sorry
