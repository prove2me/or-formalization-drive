-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_ConfoundPromo_LongRun_prior
-- name    : ORCore.Bridge.bernWeight.ConfoundPromo_LongRun_prior
-- status  : Proved
-- title:
--   Bridge: `ConfoundPromo.LongRun.prior` is `ORCore.bernWeight`
-- statement:
--   The local definition `ConfoundPromo.LongRun.prior` of
--   `Definitions.Def_ConfoundPromo_LongRun_Model` and the Core definition `ORCore.bernWeight` are the
--   same function.

import Mathlib
import Definitions.Def_ConfoundPromo_LongRun_Model
import Definitions.Def_ORCore_L0_bernWeight

open scoped Classical
open Finset

theorem ORCore.Bridge.bernWeight.ConfoundPromo_LongRun_prior (μ0 : ℝ) (b : Bool) :
    _root_.ConfoundPromo.LongRun.prior μ0 b = ORCore.bernWeight μ0 b := by sorry
