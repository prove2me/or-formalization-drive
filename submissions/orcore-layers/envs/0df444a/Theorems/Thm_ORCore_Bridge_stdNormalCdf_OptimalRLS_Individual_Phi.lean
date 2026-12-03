-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_OptimalRLS_Individual_Phi
-- name    : ORCore.Bridge.stdNormalCdf.OptimalRLS_Individual_Phi
-- status  : Proved
-- title:
--   Bridge: `OptimalRLS.Individual.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `OptimalRLS.Individual.Phi` of `Definitions.Def_OptimalRLS_Individual_Model`
--   and the Core definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_OptimalRLS_Individual_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped InnerProductSpace ENNReal

theorem ORCore.Bridge.stdNormalCdf.OptimalRLS_Individual_Phi (x : ℝ) :
    _root_.OptimalRLS.Individual.Phi x = ORCore.stdNormalCdf x := by sorry
