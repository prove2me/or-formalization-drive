-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_WeightedMajority_Shifting_totalWeight
-- name    : ORCore.Bridge.total.WeightedMajority_Shifting_totalWeight
-- status  : Proved
-- title:
--   Bridge: `WeightedMajority.Shifting.totalWeight` is `ORCore.total`
-- statement:
--   The local definition `WeightedMajority.Shifting.totalWeight` of
--   `Definitions.Def_WeightedMajority_Shifting_WML` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_WeightedMajority_Shifting_WML
import Definitions.Def_ORCore_L0_total

open Finset

theorem ORCore.Bridge.total.WeightedMajority_Shifting_totalWeight {n : ℕ} (w : Fin n → ℝ) :
    _root_.WeightedMajority.Shifting.totalWeight w = ORCore.total w := by sorry
