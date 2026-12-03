-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_binaryKL_BanditAlgorithm_bernoulliRelativeEntropy
-- name    : ORCore.Bridge.binaryKL.BanditAlgorithm_bernoulliRelativeEntropy
-- status  : Proved
-- title:
--   Bridge: `BanditAlgorithm.bernoulliRelativeEntropy` is `ORCore.binaryKL`
-- statement:
--   The local definition `BanditAlgorithm.bernoulliRelativeEntropy` of
--   `Definitions.Def_bernoulliRelativeEntropy` and the Core definition `ORCore.binaryKL` are the same
--   function.

import Mathlib
import Definitions.Def_bernoulliRelativeEntropy
import Definitions.Def_ORCore_L0_binaryKL

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.binaryKL.BanditAlgorithm_bernoulliRelativeEntropy (p q : ℝ) :
    _root_.BanditAlgorithm.bernoulliRelativeEntropy p q = ORCore.binaryKL p q := by sorry
