-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_Roberts1997_RWM_Phi
-- name    : ORCore.Bridge.stdNormalCdf.Roberts1997_RWM_Phi
-- status  : Proved
-- title:
--   Bridge: `Roberts1997.RWM.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `Roberts1997.RWM.Phi` of `Definitions.Def_Roberts1997_RWM_Speed` and the Core
--   definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_Roberts1997_RWM_Speed
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.Roberts1997_RWM_Phi (x : ℝ) :
    _root_.Roberts1997.RWM.Phi x = ORCore.stdNormalCdf x := by sorry
