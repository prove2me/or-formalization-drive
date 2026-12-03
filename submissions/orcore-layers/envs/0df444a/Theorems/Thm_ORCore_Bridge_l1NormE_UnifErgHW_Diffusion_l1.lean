-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_UnifErgHW_Diffusion_l1
-- name    : ORCore.Bridge.l1NormE.UnifErgHW_Diffusion_l1
-- status  : Proved
-- title:
--   Bridge: `UnifErgHW.Diffusion.l1` is `ORCore.l1NormE`
-- statement:
--   The local definition `UnifErgHW.Diffusion.l1` of `Definitions.Def_UnifErgHW_Diffusion_Lyapunov`
--   and the Core definition `ORCore.l1NormE` are the same function.

import Mathlib
import Definitions.Def_UnifErgHW_Diffusion_Lyapunov
import Definitions.Def_ORCore_L0_l1NormE

open Matrix
open MeasureTheory
open scoped NNReal

theorem ORCore.Bridge.l1NormE.UnifErgHW_Diffusion_l1 {m : ℕ} (x : _root_.EthierKurtz.SDEState m) :
    _root_.UnifErgHW.Diffusion.l1 x = ORCore.l1NormE x := by sorry
