-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.InputSparsity_Embed_sqNorm

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_sqNorm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.InputSparsity.Embed.sqNorm v = ORCore.sqNorm v :=
  rfl
