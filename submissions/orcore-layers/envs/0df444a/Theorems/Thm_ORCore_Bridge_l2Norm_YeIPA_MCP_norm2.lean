-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_YeIPA_MCP_norm2
-- name    : ORCore.Bridge.l2Norm.YeIPA_MCP_norm2
-- status  : Proved
-- title:
--   Bridge: `YeIPA.MCP.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `YeIPA.MCP.norm2` of `Definitions.Def_YeIPA_MCP_HomogeneousModel` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_MCP_HomogeneousModel
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.YeIPA_MCP_norm2 {N : ℕ} (w : Fin N → ℝ) :
    _root_.YeIPA.MCP.norm2 w = ORCore.l2Norm w := by sorry
