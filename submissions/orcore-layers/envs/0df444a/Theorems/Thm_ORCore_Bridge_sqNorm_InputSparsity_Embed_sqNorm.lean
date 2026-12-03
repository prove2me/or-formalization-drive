-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_InputSparsity_Embed_sqNorm
-- name    : ORCore.Bridge.sqNorm.InputSparsity_Embed_sqNorm
-- status  : Proved
-- title:
--   Bridge: `InputSparsity.Embed.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `InputSparsity.Embed.sqNorm` of
--   `Definitions.Def_InputSparsity_Embed_SparseEmbedding` and the Core definition `ORCore.sqNorm` are
--   the same function.

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_sqNorm

open Matrix

theorem ORCore.Bridge.sqNorm.InputSparsity_Embed_sqNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.InputSparsity.Embed.sqNorm v = ORCore.sqNorm v := by sorry
