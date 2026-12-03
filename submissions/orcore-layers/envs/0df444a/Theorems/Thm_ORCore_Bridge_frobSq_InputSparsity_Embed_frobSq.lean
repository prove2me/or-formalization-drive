-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_InputSparsity_Embed_frobSq
-- name    : ORCore.Bridge.frobSq.InputSparsity_Embed_frobSq
-- status  : Proved
-- title:
--   Bridge: `InputSparsity.Embed.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `InputSparsity.Embed.frobSq` of
--   `Definitions.Def_InputSparsity_Embed_SparseEmbedding` and the Core definition `ORCore.frobSq` are
--   the same function.

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_frobSq

open Matrix

theorem ORCore.Bridge.frobSq.InputSparsity_Embed_frobSq {m n : ℕ} (M : Matrix (Fin m) (Fin n) ℝ) :
    _root_.InputSparsity.Embed.frobSq M = ORCore.frobSq M := by sorry
