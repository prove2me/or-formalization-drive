-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.TraceAdopt_LPReform_ind

import Mathlib
import Definitions.Def_TraceAdopt_LPReform_Model
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {n : ℕ} (S : Finset (Fin n)) :
    _root_.TraceAdopt.LPReform.ind S = ORCore.indicatorVec S :=
  rfl
