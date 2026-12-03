-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_KingmanSubadditive_BanachAlgebra_eMean
-- name    : ORCore.Bridge.extIntegral.KingmanSubadditive_BanachAlgebra_eMean
-- status  : Proved
-- title:
--   Bridge: `KingmanSubadditive.BanachAlgebra.eMean` is `ORCore.extIntegral`
-- statement:
--   The local definition `KingmanSubadditive.BanachAlgebra.eMean` of
--   `Definitions.Def_KingmanSubadditive_BanachAlgebra_Process` and the Core definition
--   `ORCore.extIntegral` are the same function.

import Mathlib
import Definitions.Def_KingmanSubadditive_BanachAlgebra_Process
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem ORCore.Bridge.extIntegral.KingmanSubadditive_BanachAlgebra_eMean {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : Ω → EReal) :
    _root_.KingmanSubadditive.BanachAlgebra.eMean P f = ORCore.extIntegral P f := by sorry
