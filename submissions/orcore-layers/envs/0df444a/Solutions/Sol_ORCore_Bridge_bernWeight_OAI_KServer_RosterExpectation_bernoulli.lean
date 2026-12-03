-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.OAI_KServer_RosterExpectation_bernoulli

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_bernWeight

open scoped BigOperators
open Finset

theorem solution (q : ℝ) (b : Bool) :
    _root_.OAI.KServer.RosterExpectation.bernoulli q b = ORCore.bernWeight q b :=
  rfl
