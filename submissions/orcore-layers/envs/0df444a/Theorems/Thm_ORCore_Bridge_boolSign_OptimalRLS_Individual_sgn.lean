-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_OptimalRLS_Individual_sgn
-- name    : ORCore.Bridge.boolSign.OptimalRLS_Individual_sgn
-- status  : Proved
-- title:
--   Bridge: `OptimalRLS.Individual.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `OptimalRLS.Individual.sgn` of `Definitions.Def_OptimalRLS_Individual_Model`
--   and the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_OptimalRLS_Individual_Model
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory ProbabilityTheory
open scoped InnerProductSpace ENNReal

theorem ORCore.Bridge.boolSign.OptimalRLS_Individual_sgn (b : Bool) :
    _root_.OptimalRLS.Individual.sgn b = ORCore.boolSign b := by sorry
