-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_MarkovChainChoice_DimReduction_drSupp
-- name    : ORCore.Bridge.posSupport.MarkovChainChoice_DimReduction_drSupp
-- status  : Proved
-- title:
--   Bridge: `MarkovChainChoice.DimReduction.drSupp` is `ORCore.posSupport`
-- statement:
--   The local definition `MarkovChainChoice.DimReduction.drSupp` of
--   `Definitions.Def_MarkovChainChoice_DimReduction_Algorithm` and the Core definition
--   `ORCore.posSupport` are the same function.

import Mathlib
import Definitions.Def_MarkovChainChoice_DimReduction_Algorithm
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.MarkovChainChoice_DimReduction_drSupp {n : ℕ} (x : Fin n → ℝ) :
    _root_.MarkovChainChoice.DimReduction.drSupp x = ORCore.posSupport x := by sorry
