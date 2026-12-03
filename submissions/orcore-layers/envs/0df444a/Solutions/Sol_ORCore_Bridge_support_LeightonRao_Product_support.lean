-- Prove2me | solution 1 for ORCore.Bridge.support.LeightonRao_Product_support

import Mathlib
import Definitions.Def_LeightonRao_Product_Setting
import Definitions.Def_ORCore_L0_support

theorem solution {V : Type} [Fintype V] [DecidableEq V] (π : V → ℝ) :
    _root_.LeightonRao.Product.support π = ORCore.support π :=
  rfl
