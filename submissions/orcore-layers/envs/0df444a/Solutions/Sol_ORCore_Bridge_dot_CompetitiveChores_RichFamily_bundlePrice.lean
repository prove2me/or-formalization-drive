-- Prove2me | solution 1 for ORCore.Bridge.dot.CompetitiveChores_RichFamily_bundlePrice

import Mathlib
import Definitions.Def_CompetitiveChores_RichFamily_Setting
import Definitions.Def_ORCore_L0_dot

theorem solution {m : ℕ} (p : Fin m → ℝ) (x : Fin m → ℝ) :
    _root_.CompetitiveChores.RichFamily.bundlePrice p x = ORCore.dot p x :=
  rfl
