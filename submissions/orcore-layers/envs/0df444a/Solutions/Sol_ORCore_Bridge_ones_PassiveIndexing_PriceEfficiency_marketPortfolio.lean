-- Prove2me | solution 1 for ORCore.Bridge.ones.PassiveIndexing_PriceEfficiency_marketPortfolio

import Mathlib
import Definitions.Def_PassiveIndexing_PriceEfficiency_Model
import Definitions.Def_ORCore_L0_ones

open MeasureTheory ProbabilityTheory Matrix

theorem solution (n : ℕ) :
    _root_.PassiveIndexing.PriceEfficiency.marketPortfolio n = ORCore.ones n :=
  rfl
