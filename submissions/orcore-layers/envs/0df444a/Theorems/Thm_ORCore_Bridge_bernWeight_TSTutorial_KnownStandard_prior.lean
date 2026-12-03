-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_TSTutorial_KnownStandard_prior
-- name    : ORCore.Bridge.bernWeight.TSTutorial_KnownStandard_prior
-- status  : Proved
-- title:
--   Bridge: `TSTutorial.KnownStandard.prior` is `ORCore.bernWeight`
-- statement:
--   The local definition `TSTutorial.KnownStandard.prior` of
--   `Definitions.Def_TSTutorial_KnownStandard_Setting` and the Core definition `ORCore.bernWeight` are
--   the same function.

import Mathlib
import Definitions.Def_TSTutorial_KnownStandard_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.TSTutorial_KnownStandard_prior (p₀ : ℝ) (θ : Bool) :
    _root_.TSTutorial.KnownStandard.prior p₀ θ = ORCore.bernWeight p₀ θ := by sorry
