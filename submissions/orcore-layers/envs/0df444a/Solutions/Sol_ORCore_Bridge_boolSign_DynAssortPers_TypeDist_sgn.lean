-- Prove2me | solution 1 for ORCore.Bridge.boolSign.DynAssortPers_TypeDist_sgn

import Mathlib
import Definitions.Def_DynAssortPers_TypeDist_Estimator
import Definitions.Def_ORCore_L0_boolSign

open Finset

theorem solution (b : Bool) :
    _root_.DynAssortPers.TypeDist.sgn b = ORCore.boolSign b :=
  rfl
