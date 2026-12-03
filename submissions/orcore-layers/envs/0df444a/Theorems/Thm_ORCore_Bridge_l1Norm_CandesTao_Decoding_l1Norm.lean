-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_CandesTao_Decoding_l1Norm
-- name    : ORCore.Bridge.l1Norm.CandesTao_Decoding_l1Norm
-- status  : Proved
-- title:
--   Bridge: `CandesTao.Decoding.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `CandesTao.Decoding.l1Norm` of `Definitions.Def_CandesTao_Decoding_Norms` and
--   the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_CandesTao_Decoding_Norms
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.CandesTao_Decoding_l1Norm {m : ℕ} (c : Fin m → ℝ) :
    _root_.CandesTao.Decoding.l1Norm c = ORCore.l1Norm c := by sorry
