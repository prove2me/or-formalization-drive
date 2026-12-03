-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.ConfoundPromo_LongRun_prior

import Mathlib
import Definitions.Def_ConfoundPromo_LongRun_Model
import Definitions.Def_ORCore_L0_bernWeight

open scoped Classical
open Finset

theorem solution (μ0 : ℝ) (b : Bool) :
    _root_.ConfoundPromo.LongRun.prior μ0 b = ORCore.bernWeight μ0 b :=
  rfl
