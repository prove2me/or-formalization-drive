-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.OAI_KServer_ChangingDomains_transposeSide

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_restrictTo

open scoped BigOperators
open Finset

theorem solution {J : Type*} [Fintype J] [DecidableEq J] (A : Finset J) (a : J → ℝ) :
    _root_.OAI.KServer.ChangingDomains.transposeSide A a = ORCore.restrictTo A a :=
  rfl
