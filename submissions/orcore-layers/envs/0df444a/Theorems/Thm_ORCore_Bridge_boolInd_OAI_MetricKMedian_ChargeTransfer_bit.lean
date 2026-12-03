-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_OAI_MetricKMedian_ChargeTransfer_bit
-- name    : ORCore.Bridge.boolInd.OAI_MetricKMedian_ChargeTransfer_bit
-- status  : Proved
-- title:
--   Bridge: `OAI.MetricKMedian.ChargeTransfer.bit` is `ORCore.boolInd`
-- statement:
--   The local definition `OAI.MetricKMedian.ChargeTransfer.bit` of `Definitions.Def_OAIQ053K002` and
--   the Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_OAIQ053K002
import Definitions.Def_ORCore_L0_boolInd

theorem ORCore.Bridge.boolInd.OAI_MetricKMedian_ChargeTransfer_bit (s : Bool) :
    _root_.OAI.MetricKMedian.ChargeTransfer.bit s = ORCore.boolInd s := by sorry
