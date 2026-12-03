-- Prove2me | solution 1 for ORCore.Newsvendor.convexOn_newsboyLoss

import Mathlib
import Definitions.Def_InventoryControl_newsboy

theorem solution
    (co cu : ℝ) (hco : 0 ≤ co) (hcu : 0 ≤ cu) (x : ℝ) :
    ConvexOn ℝ Set.univ (fun S : ℝ => InventoryControl.newsboyLoss co cu S x) := by
  unfold InventoryControl.newsboyLoss
  have h1 : ConvexOn ℝ Set.univ (fun S : ℝ => max (S - x) 0) :=
    ((convexOn_id convex_univ).sub (concaveOn_const x convex_univ)).sup
      (convexOn_const 0 convex_univ)
  have h2 : ConvexOn ℝ Set.univ (fun S : ℝ => max (x - S) 0) :=
    ((convexOn_const x convex_univ).sub (concaveOn_id convex_univ)).sup
      (convexOn_const 0 convex_univ)
  exact (h1.smul hco).add (h2.smul hcu)
