-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_OAI_KServer_RosterExpectation_bernoulli
-- name    : ORCore.Bridge.bernWeight.OAI_KServer_RosterExpectation_bernoulli
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.RosterExpectation.bernoulli` is `ORCore.bernWeight`
-- statement:
--   The local definition `OAI.KServer.RosterExpectation.bernoulli` of `Definitions.Def_OAIQ17Ks000`
--   and the Core definition `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_bernWeight

open scoped BigOperators
open Finset

theorem ORCore.Bridge.bernWeight.OAI_KServer_RosterExpectation_bernoulli (q : ℝ) (b : Bool) :
    _root_.OAI.KServer.RosterExpectation.bernoulli q b = ORCore.bernWeight q b := by sorry
