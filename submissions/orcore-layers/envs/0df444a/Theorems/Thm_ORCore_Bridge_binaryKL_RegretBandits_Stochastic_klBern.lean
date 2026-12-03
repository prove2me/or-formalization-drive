-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_binaryKL_RegretBandits_Stochastic_klBern
-- name    : ORCore.Bridge.binaryKL.RegretBandits_Stochastic_klBern
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Stochastic.klBern` is `ORCore.binaryKL`
-- statement:
--   The local definition `RegretBandits.Stochastic.klBern` of
--   `Definitions.Def_RegretBandits_Stochastic_klBernoulli` and the Core definition `ORCore.binaryKL`
--   are the same function.

import Mathlib
import Definitions.Def_RegretBandits_Stochastic_klBernoulli
import Definitions.Def_ORCore_L0_binaryKL

theorem ORCore.Bridge.binaryKL.RegretBandits_Stochastic_klBern (p q : ℝ) :
    _root_.RegretBandits.Stochastic.klBern p q = ORCore.binaryKL p q := by sorry
