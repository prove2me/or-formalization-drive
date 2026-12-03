-- Prove2me | solution 1 for ORCore.Bridge.posSupport.DisruptReroute_GenEq_active

import Mathlib
import Definitions.Def_DisruptReroute_GenEq_Model
import Definitions.Def_ORCore_L0_posSupport

open MeasureTheory Filter

theorem solution (N : ℕ) (cap : Fin N → ℝ) :
    _root_.DisruptReroute.GenEq.active N cap = ORCore.posSupport cap :=
  rfl
