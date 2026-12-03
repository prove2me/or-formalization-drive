-- Prove2me | solution 1 for ORCore.Bridge.support.LassoDantzig_Oracle_supp

import Mathlib
import Definitions.Def_LassoDantzig_Oracle_Model
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory

theorem solution {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Oracle.supp β = ORCore.support β :=
  rfl
