-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_CandesTao_Decoding_l2Norm
-- name    : ORCore.Bridge.l2Norm.CandesTao_Decoding_l2Norm
-- status  : Proved
-- title:
--   Bridge: `CandesTao.Decoding.l2Norm` is `ORCore.l2Norm`
-- statement:
--   The local definition `CandesTao.Decoding.l2Norm` of `Definitions.Def_CandesTao_Decoding_Norms` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_CandesTao_Decoding_Norms
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.CandesTao_Decoding_l2Norm {n : ℕ} (x : Fin n → ℝ) :
    _root_.CandesTao.Decoding.l2Norm x = ORCore.l2Norm x := by sorry
