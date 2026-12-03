-- Prove2me | solution 1 for ORCore.Bridge.boolInd.OAI_KServer_LaminarMatching_bit

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_boolInd

open scoped BigOperators
open Finset

theorem solution (b :Bool) :
    _root_.OAI.KServer.LaminarMatching.bit b = ORCore.boolInd b :=
  rfl
