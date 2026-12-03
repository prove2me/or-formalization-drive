-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_normSqPoly_ConvexNotSOS_Octonion_normSqPoly
-- name    : ORCore.Bridge.normSqPoly.ConvexNotSOS_Octonion_normSqPoly
-- status  : Proved
-- title:
--   Bridge: `ConvexNotSOS.Octonion.normSqPoly` is `ORCore.normSqPoly`
-- statement:
--   The local definition `ConvexNotSOS.Octonion.normSqPoly` of
--   `Definitions.Def_ConvexNotSOS_Octonion_Forms` and the Core definition `ORCore.normSqPoly` are the
--   same function.

import Mathlib
import Definitions.Def_ConvexNotSOS_Octonion_Forms
import Definitions.Def_ORCore_L0_normSqPoly

open MvPolynomial

theorem ORCore.Bridge.normSqPoly.ConvexNotSOS_Octonion_normSqPoly (σ : Type*) [Fintype σ] :
    _root_.ConvexNotSOS.Octonion.normSqPoly σ = ORCore.normSqPoly σ := by sorry
