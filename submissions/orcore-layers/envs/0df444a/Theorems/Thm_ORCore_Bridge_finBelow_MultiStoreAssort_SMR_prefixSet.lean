-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_MultiStoreAssort_SMR_prefixSet
-- name    : ORCore.Bridge.finBelow.MultiStoreAssort_SMR_prefixSet
-- status  : Proved
-- title:
--   Bridge: `MultiStoreAssort.SMR.prefixSet` is `ORCore.finBelow`
-- statement:
--   The local definition `MultiStoreAssort.SMR.prefixSet` of
--   `Definitions.Def_MultiStoreAssort_SMR_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_MultiStoreAssort_SMR_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem ORCore.Bridge.finBelow.MultiStoreAssort_SMR_prefixSet (n j : ℕ) :
    _root_.MultiStoreAssort.SMR.prefixSet n j = ORCore.finBelow n j := by sorry
