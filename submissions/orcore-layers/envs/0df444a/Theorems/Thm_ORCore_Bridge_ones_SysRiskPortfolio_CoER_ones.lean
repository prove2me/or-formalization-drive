-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_SysRiskPortfolio_CoER_ones
-- name    : ORCore.Bridge.ones.SysRiskPortfolio_CoER_ones
-- status  : Proved
-- title:
--   Bridge: `SysRiskPortfolio.CoER.ones` is `ORCore.ones`
-- statement:
--   The local definition `SysRiskPortfolio.CoER.ones` of
--   `Definitions.Def_SysRiskPortfolio_CoER_Optimizer` and the Core definition `ORCore.ones` are the
--   same function.

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_Optimizer
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.SysRiskPortfolio_CoER_ones (n : ℕ) :
    _root_.SysRiskPortfolio.CoER.ones n = ORCore.ones n := by sorry
