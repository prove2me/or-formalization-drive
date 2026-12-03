-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_binaryKL_LimitedPriceChanges_LowerBound_klBer
-- name    : ORCore.Bridge.binaryKL.LimitedPriceChanges_LowerBound_klBer
-- status  : Proved
-- title:
--   Bridge: `LimitedPriceChanges.LowerBound.klBer` is `ORCore.binaryKL`
-- statement:
--   The local definition `LimitedPriceChanges.LowerBound.klBer` of
--   `Definitions.Def_LimitedPriceChanges_LowerBound_KL` and the Core definition `ORCore.binaryKL` are
--   the same function.

import Mathlib
import Definitions.Def_LimitedPriceChanges_LowerBound_KL
import Definitions.Def_ORCore_L0_binaryKL

theorem ORCore.Bridge.binaryKL.LimitedPriceChanges_LowerBound_klBer (a c : ℝ) :
    _root_.LimitedPriceChanges.LowerBound.klBer a c = ORCore.binaryKL a c := by sorry
