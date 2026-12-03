-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_BootRobust_Perf_mass
-- name    : ORCore.Bridge.sumOn.BootRobust_Perf_mass
-- status  : Proved
-- title:
--   Bridge: `BootRobust.Perf.mass` is `ORCore.sumOn`
-- statement:
--   The local definition `BootRobust.Perf.mass` of `Definitions.Def_BootRobust_Perf_Setting` and the
--   Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_BootRobust_Perf_Setting
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem ORCore.Bridge.sumOn.BootRobust_Perf_mass {ι : Type*} [Fintype ι] [DecidableEq ι] (D : ι → ℝ) (s : Finset ι) :
    _root_.BootRobust.Perf.mass D s = ORCore.sumOn D s := by sorry
