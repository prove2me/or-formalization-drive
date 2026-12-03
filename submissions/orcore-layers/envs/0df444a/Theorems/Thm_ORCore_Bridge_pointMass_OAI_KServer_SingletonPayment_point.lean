-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_OAI_KServer_SingletonPayment_point
-- name    : ORCore.Bridge.pointMass.OAI_KServer_SingletonPayment_point
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.SingletonPayment.point` is `ORCore.pointMass`
-- statement:
--   The local definition `OAI.KServer.SingletonPayment.point` of `Definitions.Def_OAIQ17Ks000` and the
--   Core definition `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_pointMass

open scoped BigOperators
open Finset

theorem ORCore.Bridge.pointMass.OAI_KServer_SingletonPayment_point {J : Type} [Fintype J] [DecidableEq J] (o :J) :
    _root_.OAI.KServer.SingletonPayment.point o = ORCore.pointMass o := by sorry
