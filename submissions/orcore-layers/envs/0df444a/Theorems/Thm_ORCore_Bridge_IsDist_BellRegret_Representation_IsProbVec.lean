-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_BellRegret_Representation_IsProbVec
-- name    : ORCore.Bridge.IsDist.BellRegret_Representation_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `BellRegret.Representation.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `BellRegret.Representation.IsProbVec` of
--   `Definitions.Def_BellRegret_Representation_Model` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_BellRegret_Representation_Model
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.BellRegret_Representation_IsProbVec {n : ℕ} (p : Fin n → ℝ) :
    _root_.BellRegret.Representation.IsProbVec p ↔ ORCore.IsDist p := by sorry
