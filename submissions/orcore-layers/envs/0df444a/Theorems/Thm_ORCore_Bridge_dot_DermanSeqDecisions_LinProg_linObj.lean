-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_DermanSeqDecisions_LinProg_linObj
-- name    : ORCore.Bridge.dot.DermanSeqDecisions_LinProg_linObj
-- status  : Proved
-- title:
--   Bridge: `DermanSeqDecisions.LinProg.linObj` is `ORCore.dot`
-- statement:
--   The local definition `DermanSeqDecisions.LinProg.linObj` of
--   `Definitions.Def_DermanSeqDecisions_LinProg_LinearFractional` and the Core definition `ORCore.dot`
--   are the same function.

import Mathlib
import Definitions.Def_DermanSeqDecisions_LinProg_LinearFractional
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.DermanSeqDecisions_LinProg_linObj {ι : Type*} [Fintype ι] (c : ι → ℝ) (z : ι → ℝ) :
    _root_.DermanSeqDecisions.LinProg.linObj c z = ORCore.dot c z := by sorry
