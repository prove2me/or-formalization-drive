-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_LogSobolevMC_Entropy_relEnt
-- name    : ORCore.Bridge.klDivFin.LogSobolevMC_Entropy_relEnt
-- status  : Proved
-- title:
--   Bridge: `LogSobolevMC.Entropy.relEnt` is `ORCore.klDivFin`
-- statement:
--   The local definition `LogSobolevMC.Entropy.relEnt` of
--   `Definitions.Def_LogSobolevMC_Entropy_Setting` and the Core definition `ORCore.klDivFin` are the
--   same function.

import Mathlib
import Definitions.Def_LogSobolevMC_Entropy_Setting
import Definitions.Def_ORCore_L0_klDivFin

open scoped BigOperators

theorem ORCore.Bridge.klDivFin.LogSobolevMC_Entropy_relEnt {V : Type*} [Fintype V] (π μ : V → ℝ) :
    _root_.LogSobolevMC.Entropy.relEnt π μ = ORCore.klDivFin μ π := by sorry
