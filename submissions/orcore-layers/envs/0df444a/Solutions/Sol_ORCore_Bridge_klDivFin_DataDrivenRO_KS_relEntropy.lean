-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.DataDrivenRO_KS_relEntropy

import Mathlib
import Definitions.Def_DataDrivenRO_KS_Setting
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory

theorem solution {n : ℕ} (q p : Fin n → ℝ) :
    _root_.DataDrivenRO.KS.relEntropy q p = ORCore.klDivFin q p :=
  rfl
