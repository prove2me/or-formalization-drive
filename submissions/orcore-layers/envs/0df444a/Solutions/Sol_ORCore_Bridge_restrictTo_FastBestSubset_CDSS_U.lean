-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.FastBestSubset_CDSS_U

import Mathlib
import Definitions.Def_FastBestSubset_CDSS_Setting
import Definitions.Def_ORCore_L0_restrictTo

open Filter Topology

theorem solution {p : ℕ} (S : Finset (Fin p)) (β : Fin p → ℝ) :
    _root_.FastBestSubset.CDSS.U S β = ORCore.restrictTo S β :=
  rfl
