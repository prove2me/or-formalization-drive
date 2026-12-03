-- Prove2me | solution 1 for ORCore.Bridge.sumOn.MultiStoreAssort_SQR_Vs

import Mathlib
import Definitions.Def_MultiStoreAssort_SQR_Model
import Definitions.Def_ORCore_L0_sumOn

theorem solution {n : ℕ} (v : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.MultiStoreAssort.SQR.Vs v S = ORCore.sumOn v S :=
  rfl
