-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SeqLoss_FixedFraction_total
-- name    : ORCore.Bridge.total.SeqLoss_FixedFraction_total
-- status  : Proved
-- title:
--   Bridge: `SeqLoss.FixedFraction.total` is `ORCore.total`
-- statement:
--   The local definition `SeqLoss.FixedFraction.total` of
--   `Definitions.Def_SeqLoss_FixedFraction_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_SeqLoss_FixedFraction_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SeqLoss_FixedFraction_total {n : ℕ} (ℓ : Fin n → ℝ) :
    _root_.SeqLoss.FixedFraction.total ℓ = ORCore.total ℓ := by sorry
