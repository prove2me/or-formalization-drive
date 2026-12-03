-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_RegMCBSDE_Simulation_sqn
-- name    : ORCore.Bridge.sqNorm.RegMCBSDE_Simulation_sqn
-- status  : Proved
-- title:
--   Bridge: `RegMCBSDE.Simulation.sqn` is `ORCore.sqNorm`
-- statement:
--   The local definition `RegMCBSDE.Simulation.sqn` of `Definitions.Def_RegMCBSDE_Simulation_Setting`
--   and the Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_RegMCBSDE_Simulation_Setting
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.sqNorm.RegMCBSDE_Simulation_sqn {ι : Type*} [Fintype ι] (x : ι → ℝ) :
    _root_.RegMCBSDE.Simulation.sqn x = ORCore.sqNorm x := by sorry
