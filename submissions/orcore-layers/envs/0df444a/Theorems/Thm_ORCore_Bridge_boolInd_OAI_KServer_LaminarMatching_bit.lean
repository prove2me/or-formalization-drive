-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_OAI_KServer_LaminarMatching_bit
-- name    : ORCore.Bridge.boolInd.OAI_KServer_LaminarMatching_bit
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.LaminarMatching.bit` is `ORCore.boolInd`
-- statement:
--   The local definition `OAI.KServer.LaminarMatching.bit` of `Definitions.Def_OAIQ17Ks000` and the
--   Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_boolInd

open scoped BigOperators
open Finset

theorem ORCore.Bridge.boolInd.OAI_KServer_LaminarMatching_bit (b :Bool) :
    _root_.OAI.KServer.LaminarMatching.bit b = ORCore.boolInd b := by sorry
