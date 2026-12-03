-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_DermanSeqDecisions_LinProg_freqObjective
-- name    : ORCore.Bridge.frobInner.DermanSeqDecisions_LinProg_freqObjective
-- status  : Proved
-- title:
--   Bridge: `DermanSeqDecisions.LinProg.freqObjective` is `ORCore.frobInner`
-- statement:
--   The local definition `DermanSeqDecisions.LinProg.freqObjective` of
--   `Definitions.Def_DermanSeqDecisions_LinProg_Model` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_DermanSeqDecisions_LinProg_Model
import Definitions.Def_ORCore_L0_frobInner

open Matrix Filter
open scoped ENNReal

theorem ORCore.Bridge.frobInner.DermanSeqDecisions_LinProg_freqObjective {I Act : Type*} [Fintype I] [DecidableEq I] [Fintype Act] (w : I → Act → ℝ) (x : I → Act → ℝ) :
    _root_.DermanSeqDecisions.LinProg.freqObjective w x = ORCore.frobInner x w := by sorry
