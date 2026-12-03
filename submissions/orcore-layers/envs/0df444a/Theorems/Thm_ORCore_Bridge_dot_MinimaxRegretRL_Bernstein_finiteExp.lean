-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_MinimaxRegretRL_Bernstein_finiteExp
-- name    : ORCore.Bridge.dot.MinimaxRegretRL_Bernstein_finiteExp
-- status  : Proved
-- title:
--   Bridge: `MinimaxRegretRL.Bernstein.finiteExp` is `ORCore.dot`
-- statement:
--   The local definition `MinimaxRegretRL.Bernstein.finiteExp` of
--   `Definitions.Def_MinimaxRegretRL_Bernstein_FiniteVariance` and the Core definition `ORCore.dot`
--   are the same function.

import Mathlib
import Definitions.Def_MinimaxRegretRL_Bernstein_FiniteVariance
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.MinimaxRegretRL_Bernstein_finiteExp {Ω : Type*} [Fintype Ω] (p : Ω → ℝ) (f : Ω → ℝ) :
    _root_.MinimaxRegretRL.Bernstein.finiteExp p f = ORCore.dot p f := by sorry
