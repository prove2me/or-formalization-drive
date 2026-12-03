-- Prove2me | solution 1 for ORCore.Bridge.finBelow.MultiStoreAssort_SMR_prefixSet

import Mathlib
import Definitions.Def_MultiStoreAssort_SMR_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem solution (n j : ℕ) :
    _root_.MultiStoreAssort.SMR.prefixSet n j = ORCore.finBelow n j :=
  rfl
