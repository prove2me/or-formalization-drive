-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.BastaniBayati_LassoBandit_l1Norm

import Mathlib
import Definitions.Def_BastaniBayati_LassoBandit_Basic
import Definitions.Def_ORCore_L0_l1Norm

open Finset

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.BastaniBayati.LassoBandit.l1Norm v = ORCore.l1Norm v :=
  rfl
