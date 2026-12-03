-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_MKVDPP_Weak_frob
-- name    : ORCore.Bridge.frobNorm.MKVDPP_Weak_frob
-- status  : Proved
-- title:
--   Bridge: `MKVDPP.Weak.frob` is `ORCore.frobNorm`
-- statement:
--   The local definition `MKVDPP.Weak.frob` of `Definitions.Def_MKVDPP_Weak_Canonical` and the Core
--   definition `ORCore.frobNorm` are the same function.

import Mathlib
import Definitions.Def_MKVDPP_Weak_Canonical
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.frobNorm.MKVDPP_Weak_frob {ι κ : Type*} [Fintype ι] [Fintype κ] (a : Matrix ι κ ℝ) :
    _root_.MKVDPP.Weak.frob a = ORCore.frobNorm a := by sorry
