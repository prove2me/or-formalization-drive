-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.UnifErgHW_Diffusion_l1

import Mathlib
import Definitions.Def_UnifErgHW_Diffusion_Lyapunov
import Definitions.Def_ORCore_L0_l1NormE

open Matrix
open MeasureTheory
open scoped NNReal

theorem solution {m : ℕ} (x : _root_.EthierKurtz.SDEState m) :
    _root_.UnifErgHW.Diffusion.l1 x = ORCore.l1NormE x :=
  rfl
