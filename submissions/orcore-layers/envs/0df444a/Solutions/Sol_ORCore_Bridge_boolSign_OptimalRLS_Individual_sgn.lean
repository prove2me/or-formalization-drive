-- Prove2me | solution 1 for ORCore.Bridge.boolSign.OptimalRLS_Individual_sgn

import Mathlib
import Definitions.Def_OptimalRLS_Individual_Model
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory ProbabilityTheory
open scoped InnerProductSpace ENNReal

theorem solution (b : Bool) :
    _root_.OptimalRLS.Individual.sgn b = ORCore.boolSign b :=
  rfl
