-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.ProductMixAuction_Allocate_indicator

import Mathlib
import Definitions.Def_ProductMixAuction_Allocate_Algorithm
import Definitions.Def_ORCore_L0_indicatorVec

open Finset

theorem solution {n : ℕ} (S : Finset (Fin n)) :
    _root_.ProductMixAuction.Allocate.indicator S = ORCore.indicatorVec S :=
  rfl
