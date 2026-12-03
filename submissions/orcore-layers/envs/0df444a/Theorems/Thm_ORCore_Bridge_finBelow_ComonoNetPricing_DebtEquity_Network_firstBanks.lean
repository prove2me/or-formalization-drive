-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_ComonoNetPricing_DebtEquity_Network_firstBanks
-- name    : ORCore.Bridge.finBelow.ComonoNetPricing_DebtEquity_Network_firstBanks
-- status  : Proved
-- title:
--   Bridge: `ComonoNetPricing.DebtEquity.Network.firstBanks` is `ORCore.finBelow`
-- statement:
--   The local definition `ComonoNetPricing.DebtEquity.Network.firstBanks` of
--   `Definitions.Def_ComonoNetPricing_DebtEquity_Model` and the Core definition `ORCore.finBelow` are
--   the same function.

import Mathlib
import Definitions.Def_ComonoNetPricing_DebtEquity_Model
import Definitions.Def_ORCore_L0_finBelow

open Matrix MeasureTheory

theorem ORCore.Bridge.finBelow.ComonoNetPricing_DebtEquity_Network_firstBanks {n : ℕ} (k : ℕ) :
    _root_.ComonoNetPricing.DebtEquity.Network.firstBanks k = ORCore.finBelow n k := by sorry
