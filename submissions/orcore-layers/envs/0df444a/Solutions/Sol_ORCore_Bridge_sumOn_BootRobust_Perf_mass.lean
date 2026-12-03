-- Prove2me | solution 1 for ORCore.Bridge.sumOn.BootRobust_Perf_mass

import Mathlib
import Definitions.Def_BootRobust_Perf_Setting
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem solution {ι : Type*} [Fintype ι] [DecidableEq ι] (D : ι → ℝ) (s : Finset ι) :
    _root_.BootRobust.Perf.mass D s = ORCore.sumOn D s :=
  rfl
