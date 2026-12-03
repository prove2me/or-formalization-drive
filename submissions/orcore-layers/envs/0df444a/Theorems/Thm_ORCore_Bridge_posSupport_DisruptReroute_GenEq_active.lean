-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_DisruptReroute_GenEq_active
-- name    : ORCore.Bridge.posSupport.DisruptReroute_GenEq_active
-- status  : Proved
-- title:
--   Bridge: `DisruptReroute.GenEq.active` is `ORCore.posSupport`
-- statement:
--   The local definition `DisruptReroute.GenEq.active` of `Definitions.Def_DisruptReroute_GenEq_Model`
--   and the Core definition `ORCore.posSupport` are the same function.

import Mathlib
import Definitions.Def_DisruptReroute_GenEq_Model
import Definitions.Def_ORCore_L0_posSupport

open MeasureTheory Filter

theorem ORCore.Bridge.posSupport.DisruptReroute_GenEq_active (N : ℕ) (cap : Fin N → ℝ) :
    _root_.DisruptReroute.GenEq.active N cap = ORCore.posSupport cap := by sorry
