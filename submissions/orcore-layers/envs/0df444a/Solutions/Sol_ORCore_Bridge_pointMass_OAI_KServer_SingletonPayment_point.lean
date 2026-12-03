-- Prove2me | solution 1 for ORCore.Bridge.pointMass.OAI_KServer_SingletonPayment_point

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_pointMass

open scoped BigOperators
open Finset

theorem solution {J : Type} [Fintype J] [DecidableEq J] (o :J) :
    _root_.OAI.KServer.SingletonPayment.point o = ORCore.pointMass o :=
  rfl
