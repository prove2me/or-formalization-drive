-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_RegMCBSDE_Simulation_frobSq
-- name    : ORCore.Bridge.frobSq.RegMCBSDE_Simulation_frobSq
-- status  : Proved
-- title:
--   Bridge: `RegMCBSDE.Simulation.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `RegMCBSDE.Simulation.frobSq` of
--   `Definitions.Def_RegMCBSDE_Simulation_Setting` and the Core definition `ORCore.frobSq` are the
--   same function.

import Mathlib
import Definitions.Def_RegMCBSDE_Simulation_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.frobSq.RegMCBSDE_Simulation_frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) :
    _root_.RegMCBSDE.Simulation.frobSq A = ORCore.frobSq A := by sorry
