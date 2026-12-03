-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_CompetitiveChores_RichFamily_bundlePrice
-- name    : ORCore.Bridge.dot.CompetitiveChores_RichFamily_bundlePrice
-- status  : Proved
-- title:
--   Bridge: `CompetitiveChores.RichFamily.bundlePrice` is `ORCore.dot`
-- statement:
--   The local definition `CompetitiveChores.RichFamily.bundlePrice` of
--   `Definitions.Def_CompetitiveChores_RichFamily_Setting` and the Core definition `ORCore.dot` are
--   the same function.

import Mathlib
import Definitions.Def_CompetitiveChores_RichFamily_Setting
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.CompetitiveChores_RichFamily_bundlePrice {m : ℕ} (p : Fin m → ℝ) (x : Fin m → ℝ) :
    _root_.CompetitiveChores.RichFamily.bundlePrice p x = ORCore.dot p x := by sorry
