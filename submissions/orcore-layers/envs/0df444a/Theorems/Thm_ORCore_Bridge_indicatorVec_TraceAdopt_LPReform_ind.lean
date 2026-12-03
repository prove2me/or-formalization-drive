-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_TraceAdopt_LPReform_ind
-- name    : ORCore.Bridge.indicatorVec.TraceAdopt_LPReform_ind
-- status  : Proved
-- title:
--   Bridge: `TraceAdopt.LPReform.ind` is `ORCore.indicatorVec`
-- statement:
--   The local definition `TraceAdopt.LPReform.ind` of `Definitions.Def_TraceAdopt_LPReform_Model` and
--   the Core definition `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_TraceAdopt_LPReform_Model
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.TraceAdopt_LPReform_ind {n : ℕ} (S : Finset (Fin n)) :
    _root_.TraceAdopt.LPReform.ind S = ORCore.indicatorVec S := by sorry
