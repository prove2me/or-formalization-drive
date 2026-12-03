-- Prove2me | solution 1 for ORCore.Inventory.add_baseStockOrder

import Mathlib
import Definitions.Def_ORCore_Inventory

theorem solution
    (S x : ℝ) : x + ORCore.Inventory.baseStockOrder S x = max S x := by
  unfold ORCore.Inventory.baseStockOrder
  rcases le_total S x with h | h
  · rw [max_eq_right (by linarith), max_eq_right h]; ring
  · rw [max_eq_left (by linarith), max_eq_left h]; ring
