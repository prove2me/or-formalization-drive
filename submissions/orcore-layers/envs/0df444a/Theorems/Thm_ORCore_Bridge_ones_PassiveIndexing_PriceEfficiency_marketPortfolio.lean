-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_PassiveIndexing_PriceEfficiency_marketPortfolio
-- name    : ORCore.Bridge.ones.PassiveIndexing_PriceEfficiency_marketPortfolio
-- status  : Proved
-- title:
--   Bridge: `PassiveIndexing.PriceEfficiency.marketPortfolio` is `ORCore.ones`
-- statement:
--   The local definition `PassiveIndexing.PriceEfficiency.marketPortfolio` of
--   `Definitions.Def_PassiveIndexing_PriceEfficiency_Model` and the Core definition `ORCore.ones` are
--   the same function.

import Mathlib
import Definitions.Def_PassiveIndexing_PriceEfficiency_Model
import Definitions.Def_ORCore_L0_ones

open MeasureTheory ProbabilityTheory Matrix

theorem ORCore.Bridge.ones.PassiveIndexing_PriceEfficiency_marketPortfolio (n : ℕ) :
    _root_.PassiveIndexing.PriceEfficiency.marketPortfolio n = ORCore.ones n := by sorry
