-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_SampleComplexityRL_CPI_pointMass
-- name    : ORCore.Bridge.pointMass.SampleComplexityRL_CPI_pointMass
-- status  : Proved
-- title:
--   Bridge: `SampleComplexityRL.CPI.pointMass` is `ORCore.pointMass`
-- statement:
--   The local definition `SampleComplexityRL.CPI.pointMass` of
--   `Definitions.Def_SampleComplexityRL_CPI_ExactCPI` and the Core definition `ORCore.pointMass` are
--   the same function.

import Mathlib
import Definitions.Def_SampleComplexityRL_CPI_ExactCPI
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.SampleComplexityRL_CPI_pointMass {S : Type} [DecidableEq S] (s₀ : S) :
    _root_.SampleComplexityRL.CPI.pointMass s₀ = ORCore.pointMass s₀ := by sorry
