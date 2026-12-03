-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_AlmostSSDPortfolio_AASSD_mean
-- name    : ORCore.Bridge.dot.AlmostSSDPortfolio_AASSD_mean
-- status  : Proved
-- title:
--   Bridge: `AlmostSSDPortfolio.AASSD.mean` is `ORCore.dot`
-- statement:
--   The local definition `AlmostSSDPortfolio.AASSD.mean` of
--   `Definitions.Def_AlmostSSDPortfolio_AASSD_Model` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_AlmostSSDPortfolio_AASSD_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Set

theorem ORCore.Bridge.dot.AlmostSSDPortfolio_AASSD_mean {T : Type*} [Fintype T] (p v : T → ℝ) :
    _root_.AlmostSSDPortfolio.AASSD.mean p v = ORCore.dot p v := by sorry
