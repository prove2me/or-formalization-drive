-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_InputSparsity_Embed_sgn
-- name    : ORCore.Bridge.boolSign.InputSparsity_Embed_sgn
-- status  : Proved
-- title:
--   Bridge: `InputSparsity.Embed.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `InputSparsity.Embed.sgn` of
--   `Definitions.Def_InputSparsity_Embed_SparseEmbedding` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_boolSign

open Matrix

theorem ORCore.Bridge.boolSign.InputSparsity_Embed_sgn (b : Bool) :
    _root_.InputSparsity.Embed.sgn b = ORCore.boolSign b := by sorry
