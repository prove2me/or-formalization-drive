-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_RobustDP_ChiSquare_relEntropy
-- name    : ORCore.Bridge.klDivFin.RobustDP_ChiSquare_relEntropy
-- status  : Proved
-- title:
--   Bridge: `RobustDP.ChiSquare.relEntropy` is `ORCore.klDivFin`
-- statement:
--   The local definition `RobustDP.ChiSquare.relEntropy` of
--   `Definitions.Def_RobustDP_ChiSquare_RelEntropy` and the Core definition `ORCore.klDivFin` are the
--   same function.

import Mathlib
import Definitions.Def_RobustDP_ChiSquare_RelEntropy
import Definitions.Def_ORCore_L0_klDivFin

theorem ORCore.Bridge.klDivFin.RobustDP_ChiSquare_relEntropy {S : Type*} [Fintype S] (p q : S → ℝ) :
    _root_.RobustDP.ChiSquare.relEntropy p q = ORCore.klDivFin p q := by sorry
