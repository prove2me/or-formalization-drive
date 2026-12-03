-- Prove2me | solution 1 for ORCore.Bridge.dot.OptInapprox_Bal2Sat_dot

import Mathlib
import Definitions.Def_OptInapprox_Bal2Sat_Setting
import Definitions.Def_ORCore_L0_dot

open Finset

theorem solution {d : ℕ} (u v : Fin d → ℝ) :
    _root_.OptInapprox.Bal2Sat.dot u v = ORCore.dot u v :=
  rfl
