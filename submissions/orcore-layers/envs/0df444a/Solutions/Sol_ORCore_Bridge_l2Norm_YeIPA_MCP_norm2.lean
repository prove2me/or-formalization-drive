-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.YeIPA_MCP_norm2

import Mathlib
import Definitions.Def_YeIPA_MCP_HomogeneousModel
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {N : ℕ} (w : Fin N → ℝ) :
    _root_.YeIPA.MCP.norm2 w = ORCore.l2Norm w :=
  rfl
