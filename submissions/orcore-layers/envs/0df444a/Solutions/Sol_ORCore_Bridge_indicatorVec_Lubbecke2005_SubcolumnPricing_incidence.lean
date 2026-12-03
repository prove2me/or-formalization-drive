-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.Lubbecke2005_SubcolumnPricing_incidence

import Mathlib
import Definitions.Def_Lubbecke2005_SubcolumnPricing_Columns
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {m : ℕ} (r : Finset (Fin m)) :
    _root_.Lubbecke2005.SubcolumnPricing.incidence r = ORCore.indicatorVec r :=
  rfl
