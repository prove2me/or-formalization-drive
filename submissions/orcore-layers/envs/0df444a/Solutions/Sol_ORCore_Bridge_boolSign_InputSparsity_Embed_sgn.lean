-- Prove2me | solution 1 for ORCore.Bridge.boolSign.InputSparsity_Embed_sgn

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_boolSign

open Matrix

theorem solution (b : Bool) :
    _root_.InputSparsity.Embed.sgn b = ORCore.boolSign b :=
  rfl
