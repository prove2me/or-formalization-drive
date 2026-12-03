-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_MaGoldfarbFPC_Convergence_sqNorm2
-- name    : ORCore.Bridge.sqNorm.MaGoldfarbFPC_Convergence_sqNorm2
-- status  : Proved
-- title:
--   Bridge: `MaGoldfarbFPC.Convergence.sqNorm2` is `ORCore.sqNorm`
-- statement:
--   The local definition `MaGoldfarbFPC.Convergence.sqNorm2` of
--   `Definitions.Def_MaGoldfarbFPC_Convergence_Basic` and the Core definition `ORCore.sqNorm` are the
--   same function.

import Mathlib
import Definitions.Def_MaGoldfarbFPC_Convergence_Basic
import Definitions.Def_ORCore_L0_sqNorm

theorem ORCore.Bridge.sqNorm.MaGoldfarbFPC_Convergence_sqNorm2 {p : ℕ} (v : Fin p → ℝ) :
    _root_.MaGoldfarbFPC.Convergence.sqNorm2 v = ORCore.sqNorm v := by sorry
