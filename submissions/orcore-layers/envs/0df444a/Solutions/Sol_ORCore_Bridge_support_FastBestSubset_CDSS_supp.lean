-- Prove2me | solution 1 for ORCore.Bridge.support.FastBestSubset_CDSS_supp

import Mathlib
import Definitions.Def_FastBestSubset_CDSS_Setting
import Definitions.Def_ORCore_L0_support

open Filter Topology

theorem solution {p : ℕ} (β : Fin p → ℝ) :
    _root_.FastBestSubset.CDSS.supp β = ORCore.support β :=
  rfl
