-- Prove2me | solution 1 for ORCore.Bridge.sumOn.LeightonRao_Product_piSum

import Mathlib
import Definitions.Def_LeightonRao_Product_Setting
import Definitions.Def_ORCore_L0_sumOn

theorem solution {V : Type} [Fintype V] [DecidableEq V] (π : V → ℝ) (U : Finset V) :
    _root_.LeightonRao.Product.piSum π U = ORCore.sumOn π U :=
  rfl
