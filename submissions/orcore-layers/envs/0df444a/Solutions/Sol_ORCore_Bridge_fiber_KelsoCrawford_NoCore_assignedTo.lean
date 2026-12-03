-- Prove2me | solution 1 for ORCore.Bridge.fiber.KelsoCrawford_NoCore_assignedTo

import Mathlib
import Definitions.Def_KelsoCrawford_NoCore_Notions
import Definitions.Def_ORCore_L0_fiber

theorem solution {W F : Type} [Fintype W] [DecidableEq W] [Fintype F] [DecidableEq F] (g : W → F) (j : F) :
    _root_.KelsoCrawford.NoCore.assignedTo g j = ORCore.fiber g j :=
  rfl
