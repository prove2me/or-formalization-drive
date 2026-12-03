-- Graph-refinement submission | Definitions.Def_ORCore_L1_toKernel
-- name    : ORCore_L1_toKernel
-- status  : Definition
-- title:
--   toKernel: the Markov kernel of a finite transition function
-- statement:
--   Rung lemma support. A transition function $P$ on a finite state space gives the kernel $a \mapsto
--   \sum_b P(a,b)\,\delta_b$, the object Mathlib uses for Markov chains on general state spaces.

import Mathlib
import Definitions.Def_ORCore_L0_toMeasure

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- The kernel whose row at `a` is the measure of the weights `P a`. -/
def toKernel {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α]
    (P : α → α → ℝ) : Kernel α α :=
  Kernel.ofFunOfCountable fun a => toMeasure (P a)

end

end ORCore
