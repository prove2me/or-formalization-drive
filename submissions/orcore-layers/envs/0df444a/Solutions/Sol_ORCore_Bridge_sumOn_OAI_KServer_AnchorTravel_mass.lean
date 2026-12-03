-- Prove2me | solution 1 for ORCore.Bridge.sumOn.OAI_KServer_AnchorTravel_mass

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators
open Finset

theorem solution {Y : Type*} [MetricSpace Y] [DecidableEq Y] (w : Y → ℝ) (C : Finset Y) :
    _root_.OAI.KServer.AnchorTravel.mass w C = ORCore.sumOn w C :=
  rfl
