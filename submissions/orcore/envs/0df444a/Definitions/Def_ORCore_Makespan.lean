-- Graph-refinement submission | Definitions.Def_ORCore_Makespan
-- name    : ORCore_Makespan
-- status  : Definition
-- title:
--   Machine loads and makespan of an assignment of jobs to parallel machines
-- statement:
--   For jobs $j$ with processing times $p_j$ assigned to machines by $\sigma$, the load of machine $i$
--   is $\sum_{j : \sigma(j) = i} p_j$ and the makespan is the largest load.

import Mathlib

namespace ORCore.Sched

variable {J M : Type*} [Fintype J] [Fintype M] [DecidableEq M]

/-- The total processing time assigned to machine `i`. -/
def machineLoad (p : J → ℝ) (σ : J → M) (i : M) : ℝ := ∑ j with σ j = i, p j

/-- The makespan: the largest machine load. -/
noncomputable def makespan [Nonempty M] (p : J → ℝ) (σ : J → M) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (machineLoad p σ)

end ORCore.Sched
