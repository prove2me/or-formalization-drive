-- Prove2me | solution 1 for ORCore.Bridge.IsNearestPoint.LogRegretOCO_OGD_IsProj

import Mathlib
import Definitions.Def_LogRegretOCO_OGD_Model
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem solution {n : ℕ} (P : Set (_root_.LogRegretOCO.OGD.E n)) (y z : _root_.LogRegretOCO.OGD.E n) :
    _root_.LogRegretOCO.OGD.IsProj P y z ↔ ORCore.IsNearestPoint P y z :=
  Iff.rfl
