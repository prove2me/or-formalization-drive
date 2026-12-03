-- Prove2me | solution 1 for ORCore.Bridge.frobSq.InputSparsity_Embed_frobSq

import Mathlib
import Definitions.Def_InputSparsity_Embed_SparseEmbedding
import Definitions.Def_ORCore_L0_frobSq

open Matrix

theorem solution {m n : ℕ} (M : Matrix (Fin m) (Fin n) ℝ) :
    _root_.InputSparsity.Embed.frobSq M = ORCore.frobSq M :=
  rfl
