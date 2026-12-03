-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.StochKolmogorov_Extinct_l1

import Mathlib
import Definitions.Def_StochKolmogorov_Extinct_Model
import Definitions.Def_ORCore_L0_l1NormE

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators

theorem solution {n : ℕ} (x : _root_.EthierKurtz.SDEState n) :
    _root_.StochKolmogorov.Extinct.l1 x = ORCore.l1NormE x :=
  rfl
