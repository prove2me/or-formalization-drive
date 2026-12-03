-- Prove2me | solution 1 for ORCore.Bridge.sumOn.OAI_KServer_Rounding_countingMass

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators
open Finset

theorem solution {Y : Type*} [MetricSpace Y] [Fintype Y] [DecidableEq Y] (μ : Y → ℝ) (R : Finset Y) :
    _root_.OAI.KServer.Rounding.countingMass μ R = ORCore.sumOn μ R :=
  rfl
