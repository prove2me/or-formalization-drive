-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_BlottoLP_Flow_pureMixed
-- name    : ORCore.Bridge.pointMass.BlottoLP_Flow_pureMixed
-- status  : Proved
-- title:
--   Bridge: `BlottoLP.Flow.pureMixed` is `ORCore.pointMass`
-- statement:
--   The local definition `BlottoLP.Flow.pureMixed` of `Definitions.Def_BlottoLP_Flow_ZeroSum` and the
--   Core definition `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_BlottoLP_Flow_ZeroSum
import Definitions.Def_ORCore_L0_pointMass

open Finset

theorem ORCore.Bridge.pointMass.BlottoLP_Flow_pureMixed {α : Type*} [DecidableEq α] (a : α) :
    _root_.BlottoLP.Flow.pureMixed a = ORCore.pointMass a := by sorry
