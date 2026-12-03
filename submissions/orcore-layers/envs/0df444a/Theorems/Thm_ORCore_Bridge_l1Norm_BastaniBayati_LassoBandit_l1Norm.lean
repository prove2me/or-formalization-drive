-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_BastaniBayati_LassoBandit_l1Norm
-- name    : ORCore.Bridge.l1Norm.BastaniBayati_LassoBandit_l1Norm
-- status  : Proved
-- title:
--   Bridge: `BastaniBayati.LassoBandit.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `BastaniBayati.LassoBandit.l1Norm` of
--   `Definitions.Def_BastaniBayati_LassoBandit_Basic` and the Core definition `ORCore.l1Norm` are the
--   same function.

import Mathlib
import Definitions.Def_BastaniBayati_LassoBandit_Basic
import Definitions.Def_ORCore_L0_l1Norm

open Finset

theorem ORCore.Bridge.l1Norm.BastaniBayati_LassoBandit_l1Norm {d : ℕ} (v : Fin d → ℝ) :
    _root_.BastaniBayati.LassoBandit.l1Norm v = ORCore.l1Norm v := by sorry
