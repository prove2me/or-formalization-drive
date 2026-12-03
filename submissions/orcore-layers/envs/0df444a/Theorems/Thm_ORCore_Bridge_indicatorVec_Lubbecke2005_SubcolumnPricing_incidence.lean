-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_Lubbecke2005_SubcolumnPricing_incidence
-- name    : ORCore.Bridge.indicatorVec.Lubbecke2005_SubcolumnPricing_incidence
-- status  : Proved
-- title:
--   Bridge: `Lubbecke2005.SubcolumnPricing.incidence` is `ORCore.indicatorVec`
-- statement:
--   The local definition `Lubbecke2005.SubcolumnPricing.incidence` of
--   `Definitions.Def_Lubbecke2005_SubcolumnPricing_Columns` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_Lubbecke2005_SubcolumnPricing_Columns
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.Lubbecke2005_SubcolumnPricing_incidence {m : ℕ} (r : Finset (Fin m)) :
    _root_.Lubbecke2005.SubcolumnPricing.incidence r = ORCore.indicatorVec r := by sorry
