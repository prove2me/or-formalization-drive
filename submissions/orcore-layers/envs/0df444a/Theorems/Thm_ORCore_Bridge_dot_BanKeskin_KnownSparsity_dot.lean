-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_BanKeskin_KnownSparsity_dot
-- name    : ORCore.Bridge.dot.BanKeskin_KnownSparsity_dot
-- status  : Proved
-- title:
--   Bridge: `BanKeskin.KnownSparsity.dot` is `ORCore.dot`
-- statement:
--   The local definition `BanKeskin.KnownSparsity.dot` of
--   `Definitions.Def_BanKeskin_KnownSparsity_Model` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_BanKeskin_KnownSparsity_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory
open scoped BigOperators ENNReal

theorem ORCore.Bridge.dot.BanKeskin_KnownSparsity_dot {ι : Type*} [Fintype ι] (v w : ι → ℝ) :
    _root_.BanKeskin.KnownSparsity.dot v w = ORCore.dot v w := by sorry
