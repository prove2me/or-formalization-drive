-- Prove2me | solution 1 for ORCore.Bridge.dot.MinimaxRegretRL_Bernstein_finiteExp

import Mathlib
import Definitions.Def_MinimaxRegretRL_Bernstein_FiniteVariance
import Definitions.Def_ORCore_L0_dot

theorem solution {Ω : Type*} [Fintype Ω] (p : Ω → ℝ) (f : Ω → ℝ) :
    _root_.MinimaxRegretRL.Bernstein.finiteExp p f = ORCore.dot p f :=
  rfl
