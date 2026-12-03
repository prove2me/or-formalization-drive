-- Prove2me | solution 1 for ORCore.Bridge.dot.TechFinConstr_Selection_expect

import Mathlib
import Definitions.Def_TechFinConstr_Selection_Model
import Definitions.Def_ORCore_L0_dot

open Finset

theorem solution {n : ℕ} (w f : Fin (n + 1) → ℝ) :
    _root_.TechFinConstr.Selection.expect w f = ORCore.dot w f :=
  rfl
