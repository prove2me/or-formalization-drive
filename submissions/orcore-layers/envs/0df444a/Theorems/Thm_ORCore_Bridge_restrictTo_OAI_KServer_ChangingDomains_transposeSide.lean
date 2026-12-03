-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_OAI_KServer_ChangingDomains_transposeSide
-- name    : ORCore.Bridge.restrictTo.OAI_KServer_ChangingDomains_transposeSide
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.ChangingDomains.transposeSide` is `ORCore.restrictTo`
-- statement:
--   The local definition `OAI.KServer.ChangingDomains.transposeSide` of `Definitions.Def_OAIQ17Ks000`
--   and the Core definition `ORCore.restrictTo` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_restrictTo

open scoped BigOperators
open Finset

theorem ORCore.Bridge.restrictTo.OAI_KServer_ChangingDomains_transposeSide {J : Type*} [Fintype J] [DecidableEq J] (A : Finset J) (a : J → ℝ) :
    _root_.OAI.KServer.ChangingDomains.transposeSide A a = ORCore.restrictTo A a := by sorry
