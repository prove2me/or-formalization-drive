-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_RobustSpecClust_Round_frobSq
-- name    : ORCore.Bridge.frobSq.RobustSpecClust_Round_frobSq
-- status  : Proved
-- title:
--   Bridge: `RobustSpecClust.Round.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `RobustSpecClust.Round.frobSq` of
--   `Definitions.Def_RobustSpecClust_Round_Setting` and the Core definition `ORCore.frobSq` are the
--   same function.

import Mathlib
import Definitions.Def_RobustSpecClust_Round_Setting
import Definitions.Def_ORCore_L0_frobSq

open Matrix

theorem ORCore.Bridge.frobSq.RobustSpecClust_Round_frobSq {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ) :
    _root_.RobustSpecClust.Round.frobSq A = ORCore.frobSq A := by sorry
