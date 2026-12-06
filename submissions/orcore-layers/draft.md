# OR Core 草稿：定义文件和定理

这是 Lean 验证和逐个审阅之前的草稿，里面有会被删掉的条目。

Core 的单位是平台上已有的定义文件，整个文件原样复用，不重写。这里是 231 个定义文件和 80 个定理。
这些文件是这样来的：先按重要性挑出 300 个概念，每个概念取一份现成的定义，它所在的文件就整个进 Core。
231 个文件共 2804 个声明，其中被 3 篇以上 work 用到的有 347 个。

每个文件下面先列出它是因为哪些定义被选中的，再给出文件全文（超过 80 行的只显示前 80 行）。“篇”是用到该定义的 work 数。

## 定义文件

### 1. Peng1990_SMP_Stochastic
共 12 个声明，11 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Peng1990.SMP.IsStdBrownian`　第 0 层，19 篇，全局榜 第 11
* `Peng1990.SMP.L2F`　第 0 层，21 篇，领域 stochastic-control 第 1
* `Peng1990.SMP.IsItoIntegral`　第 2 层，21 篇，领域 mean-field-games 第 4
* `Peng1990.SMP.SimpleIntegrand`　第 0 层，21 篇，领域 stochastic-control 第 3
* `Peng1990.SMP.brownianFiltration`　第 1 层，14 篇，全局榜 第 194
* `Peng1990.SMP.SimpleIntegrand.eval`　第 1 层，21 篇，领域 mean-field-games 第 6

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

namespace Peng1990.SMP

variable {Ω : Type*} [mΩ : MeasurableSpace Ω]

/-- A standard `d`-dimensional Wiener process `B = (B¹, …, Bᵈ)` on `(Ω, 𝓕, P)`, time `ℝ≥0`:
each `B t` is measurable, each coordinate is a real Brownian motion (Mathlib's
`IsBrownianReal`: Brownian finite-dimensional laws, `B 0 = 0` a.s., a.s. continuous paths),
and the `d` coordinate processes are mutually independent. -/
structure IsStdBrownian {d : ℕ} (P : Measure Ω) (B : ℝ≥0 → Ω → Fin d → ℝ) : Prop where
  meas : ∀ t, Measurable (B t)
  brownian : ∀ j : Fin d, IsBrownianReal (fun t ω => B t ω j) P
  indep : iIndepFun (fun (j : Fin d) (ω : Ω) (t : ℝ≥0) => B t ω j) P

/-- The natural (uncompleted) filtration `𝓕ᵗ = σ{B(s); 0 ≤ s ≤ t}` of the Wiener process. -/
noncomputable def brownianFiltration {d : ℕ} {P : Measure Ω} {B : ℝ≥0 → Ω → Fin d → ℝ}
    (hB : IsStdBrownian P B) : Filtration ℝ≥0 mΩ :=
  Filtration.natural B (fun t => (hB.meas t).stronglyMeasurable)

/-- `L²_𝓕(0, T; E)`: progressively measurable processes `φ` with `E ∫₀ᵀ |φ(t)|² dt < ∞`
(computed as a lower Lebesgue integral in `ℝ≥0∞`, time integral over `[0, T] ⊂ ℝ`). -/
def L2F {E : Type*} [NormedAddCommGroup E] (𝓕 : Filtration ℝ≥0 mΩ) (P : Measure Ω)
    (T : ℝ≥0) (φ : ℝ≥0 → Ω → E) : Prop :=
  IsStronglyProgressive 𝓕 φ ∧
    ∫⁻ ω, ∫⁻ s in Set.Icc (0 : ℝ) T, ‖φ s.toNNReal ω‖ₑ ^ 2 ∂volume ∂P < ⊤

/-- A simple adapted integrand on `[0, T]`: a partition `0 = t₀ ≤ t₁ ≤ ⋯ ≤ t_r = T` and
square-integrable random variables `ξᵢ`, each `𝓕^{tᵢ}`-measurable; the process is
`Σᵢ ξᵢ 1_{(tᵢ, tᵢ₊₁]}`. -/
structure SimpleIntegrand (𝓕 : Filtration ℝ≥0 mΩ) (P : Measure Ω) (T : ℝ≥0) where
  r : ℕ
  t : Fin (r + 1) → ℝ≥0
  mono : Monotone t
  start : t 0 = 0
  finish : t (Fin.last r) = T
  ξ : Fin r → Ω → ℝ
  meas : ∀ i, StronglyMeasurable[𝓕 (t i.castSucc)] (ξ i)
  sq : ∀ i, ∫⁻ ω, ‖ξ i ω‖ₑ ^ 2 ∂P < ⊤

namespace SimpleIntegrand

variable {𝓕 : Filtration ℝ≥0 mΩ} {P : Measure Ω} {T : ℝ≥0}

/-- The value `Σᵢ ξᵢ(ω) 1_{(tᵢ, tᵢ₊₁]}(s)` of a simple integrand. -/
noncomputable def eval (H : SimpleIntegrand 𝓕 P T) (s : ℝ≥0) (ω : Ω) : ℝ :=
  ∑ i : Fin H.r, if H.t i.castSucc < s ∧ s ≤ H.t i.succ then H.ξ i ω else 0

/-- The elementary stochastic integral `∫₀ᵘ H dW = Σᵢ ξᵢ (W(tᵢ₊₁ ∧ u) − W(tᵢ ∧ u))`. -/
noncomputable def integral (H : SimpleIntegrand 𝓕 P T) (W : ℝ≥0 → Ω → ℝ) (u : ℝ≥0)
    (ω : Ω) : ℝ :=
  ∑ i : Fin H.r, H.ξ i ω * (W (min (H.t i.succ) u) ω - W (min (H.t i.castSucc) u) ω)

end SimpleIntegrand

/-- `J` is an Itô integral process `J(t) = ∫₀ᵗ H dW`, `0 ≤ t ≤ T` (the L² construction of
Ikeda–Watanabe): `H ∈ L²_𝓕(0, T; ℝ)`, `J` is adapted, and some sequence of simple adapted
integrands `Hₘ` satisfies `E ∫₀ᵀ |Hₘ − H|² ds → 0` and, for every `t ∈ [0, T]`,
`E |∫₀ᵗ Hₘ dW − J(t)|² → 0`. -/
def IsItoIntegral (𝓕 : Filtration ℝ≥0 mΩ) (P : Measure Ω) (T : ℝ≥0)
    (W : ℝ≥0 → Ω → ℝ) (H : ℝ≥0 → Ω → ℝ) (J : ℝ≥0 → Ω → ℝ) : Prop :=
  L2F 𝓕 P T H ∧ StronglyAdapted 𝓕 J ∧
    ∃ Hs : ℕ → SimpleIntegrand 𝓕 P T,
      Tendsto (fun m => ∫⁻ ω, ∫⁻ s in Set.Icc (0 : ℝ) T,
          ‖(Hs m).eval s.toNNReal ω - H s.toNNReal ω‖ₑ ^ 2 ∂volume ∂P) atTop (𝓝 0) ∧
      ∀ t ≤ T, Tendsto (fun m => ∫⁻ ω, ‖(Hs m).integral W t ω - J t ω‖ₑ ^ 2 ∂P)
          atTop (𝓝 0)

/-- `x` is an Itô process on `[0, T]` with initial value `ξ`, drift process `a` and diffusion
processes `γ = (γ₁, …, γ_d)` driven by `B = (B¹, …, Bᵈ)`:
`x` is progressive with `sup_{t ≤ T} E|x(t)|² < ∞`, and for every `t ∈ [0, T]`, almost surely,
`x(t) = ξ + ∫₀ᵗ a(s) ds + Σⱼ ∫₀ᵗ γⱼ(s) dBʲ(s)` (componentwise; the stochastic integrals are
Itô integrals in the sense of `IsItoIntegral`, and `a` is Lebesgue integrable on `[0, t]`). -/
def IsItoProcess {ι : Type*} [Fintype ι] {d : ℕ} (𝓕 : Filtration ℝ≥0 mΩ) (P : Measure Ω)
    (T : ℝ≥0) (B : ℝ≥0 → Ω → Fin d → ℝ) (ξ : ι → ℝ) (a : ℝ≥0 → Ω → ι → ℝ)
    (γ : Fin d → ℝ≥0 → Ω → ι → ℝ) (x : ℝ≥0 → Ω → ι → ℝ) : Prop :=
  IsStronglyProgressive 𝓕 x ∧
```
（后面还有 46 行没有显示）

### 2. agt_games
共 10 个声明，9 个被 3 篇以上 work 用到。因为这些定义被选中：

* `AGT.IsLottery`　第 0 层，64 篇，全局榜 第 1，另有 41 个文件里有副本（`IsProbVec`、`IsDist`、`IsSchedule`、`IsDistribution`）
* `AGT.profileProb`　第 0 层，20 篇，全局榜 第 22，另有 2 个文件里有副本（`productMeasure`、`productWeight`、`profileProb`）
* `AGT.expectedPayoff`　第 1 层，17 篇，全局榜 第 29
* `AGT.IsMixedProfile`　第 1 层，18 篇，全局榜 第 44，另有 1 个文件里有副本（`IsMixed`、`IsMixedProfile`）
* `AGT.IsMixedNash`　第 2 层，12 篇，领域 nash-equilibrium 第 5

```lean
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Matrix.Basic

/-!
Basic vocabulary of finite strategic-form games, following Nisan–Roughgarden–
Tardos–Vazirani (eds.), *Algorithmic Game Theory* (Cambridge, 2007),
Chapter 1 (Tardos–Vazirani, "Basic Solution Concepts and Computational
Issues", §§1.2–1.3).

A game is presented by a finite type `ι` of players, a finite strategy type
`S i` for each player `i`, and payoff functions `u : ι → (∀ i, S i) → ℝ`,
where `u i s` is the payoff of player `i` when the players jointly play the
pure strategy vector `s` (§1.2).  We use the payoff-maximizing convention
throughout, as the book does outside its cost-based chapters.

Mixed strategies (§1.3.4) are probability distributions on the finite
strategy sets, played independently; they are represented concretely as
weight functions rather than through a measure-theoretic layer, exactly as
the `IsDist` convention of the Markov-chain series.
-/

namespace AGT

open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {S : ι → Type*} [∀ i, Fintype (S i)]

/-- A **lottery** on a finite type: a nonnegative weight for each element,
summing to `1`.  Used for mixed strategies (§1.3.4). -/
def IsLottery {α : Type*} [Fintype α] (p : α → ℝ) : Prop :=
  (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

/-- A **mixed-strategy profile**: one lottery per player, the players
randomizing independently (§1.3.4). -/
def IsMixedProfile (σ : ∀ i, S i → ℝ) : Prop :=
  ∀ i, IsLottery (σ i)

/-- The probability that independent draws from the profile `σ` produce the
pure strategy vector `s` (§1.3.4). -/
def profileProb (σ : ∀ i, S i → ℝ) (s : ∀ i, S i) : ℝ :=
  ∏ i, σ i (s i)

/-- Player `i`'s **expected payoff** under the mixed profile `σ`: the
expectation of `u i` over the product distribution induced by `σ` (§1.3.4). -/
def expectedPayoff (u : ι → (∀ i, S i) → ℝ) (σ : ∀ i, S i → ℝ) (i : ι) : ℝ :=
  ∑ s : ∀ j, S j, profileProb σ s * u i s

/-- A pure strategy vector `s` is a **dominant strategy solution** if, for
every player `i` and every strategy vector `t`, playing `s i` against `t`'s
opponents is at least as good for `i` as playing `t i` (§1.3.1). -/
def IsDominantSolution (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) : Prop :=
  ∀ i (t : ∀ j, S j), u i t ≤ u i (Function.update t i (s i))

/-- A pure strategy vector `s` is a **pure Nash equilibrium** if no player
can strictly improve their payoff by a unilateral deviation (§1.3.2). -/
def IsPureNash (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) : Prop :=
  ∀ i (t : S i), u i (Function.update s i t) ≤ u i s

/-- A mixed-strategy profile `σ` is a **mixed Nash equilibrium** if it is a
genuine profile of lotteries and no player can raise their expected payoff by
unilaterally switching to any other lottery over their own strategies
(§1.3.4; the object whose existence is Theorem 1.8). -/
def IsMixedNash (u : ι → (∀ i, S i) → ℝ) (σ : ∀ i, S i → ℝ) : Prop :=
  IsMixedProfile σ ∧
    ∀ i (τ : S i → ℝ), IsLottery τ →
      expectedPayoff u (Function.update σ i τ) i ≤ expectedPayoff u σ i

/-- The strategy family of a **two-player matrix game**: player `true` (the
row player) has strategies `Fin m`, player `false` (the column player) has
strategies `Fin n` (§1.4). -/
def matrixGameStrat (m n : ℕ) : Bool → Type :=
  fun b => bif b then Fin m else Fin n

instance matrixGameStrat.instFintype (m n : ℕ) :
    ∀ b, Fintype (matrixGameStrat m n b) := by
  intro b; cases b <;> dsimp [matrixGameStrat] <;> infer_instance

/-- The payoffs of the **two-person zero-sum game** with payoff matrix `A`
```
（后面还有 16 行没有显示）

### 3. SupplyChainTheory_contracts
共 24 个声明，7 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SupplyChainTheory.ContractData`　第 0 层，7 篇，全局榜 第 14
* `SupplyChainTheory.meanDemand`　第 0 层，16 篇，全局榜 第 24，另有 17 个文件里有副本（`mean`、`meanDemand`、`meanOf`、`claimMean`）
* `SupplyChainTheory.ContractData.c`　第 1 层，7 篇，全局榜 第 33
* `SupplyChainTheory.ContractData.p`　第 1 层，6 篇，全局榜 第 109
* `SupplyChainTheory.expSales`　第 0 层，8 篇，领域 newsvendor 第 4，另有 1 个文件里有副本（`expSales`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace SupplyChainTheory

/-- The data of the newsvendor game, Sect. 14.3 (Table 14.3): retail price `r`, per-unit costs
`cs` (supplier) and `cr` (retailer), loss-of-goodwill costs `ps`, `pr`, salvage value `v`, with
`v < cr` and `cs + cr < r`. -/
structure ContractData where
  r : ℝ
  cs : ℝ
  cr : ℝ
  ps : ℝ
  pr : ℝ
  v : ℝ
  cs_nonneg : 0 ≤ cs
  ps_nonneg : 0 ≤ ps
  pr_nonneg : 0 ≤ pr
  v_nonneg : 0 ≤ v
  v_lt_cr : v < cr
  profitable : cs + cr < r

namespace ContractData

/-- `c = cs + cr`. -/
def c (P : ContractData) : ℝ := P.cs + P.cr
/-- `p = ps + pr`. -/
def p (P : ContractData) : ℝ := P.ps + P.pr

end ContractData

/-- (14.1): expected sales `S(Q) = E[min{Q, D}]`. -/
noncomputable def expSales (D : Measure ℝ) (Q : ℝ) : ℝ := ∫ d, min Q d ∂D

/-- (14.3): expected leftover inventory `I(Q) = E[(Q − D)⁺]`. -/
noncomputable def expLeftover (D : Measure ℝ) (Q : ℝ) : ℝ := ∫ d, max (Q - d) 0 ∂D

/-- The mean demand `μ = E[D]`. -/
noncomputable def meanDemand (D : Measure ℝ) : ℝ := ∫ d, d ∂D

/-- (14.5): the retailer's expected profit under a transfer payment `T(Q)`. -/
noncomputable def retailerProfit (P : ContractData) (D : Measure ℝ) (T : ℝ → ℝ) (Q : ℝ) : ℝ :=
  (P.r - P.v + P.pr) * expSales D Q - (P.cr - P.v) * Q - P.pr * meanDemand D - T Q

/-- (14.6): the supplier's expected profit under a transfer payment `T(Q)`. -/
noncomputable def supplierProfit (P : ContractData) (D : Measure ℝ) (T : ℝ → ℝ) (Q : ℝ) : ℝ :=
  P.ps * expSales D Q - P.cs * Q - P.ps * meanDemand D + T Q

/-- (14.7): the supply chain's total expected profit `Π(Q)`. -/
noncomputable def chainProfit (P : ContractData) (D : Measure ℝ) (Q : ℝ) : ℝ :=
  (P.r - P.v + P.p) * expSales D Q - (P.c - P.v) * Q - P.p * meanDemand D

/-- The wholesale price contract, Sect. 14.5: `T_w(Q, w) = wQ`. -/
def wholesaleTransfer (w : ℝ) (Q : ℝ) : ℝ := w * Q

/-- (14.13): the wholesale price at which both players' optimal quantities equal `Q₀`. -/
noncomputable def wholesaleCoordPrice (P : ContractData) : ℝ :=
  P.cs - (P.c - P.v) / (P.r - P.v + P.p) * P.ps

/-- (14.14): `w(Q)`, the wholesale price that makes `Q` optimal for the retailer. -/
noncomputable def wholesaleInducing (P : ContractData) (D : Measure ℝ) (Q : ℝ) : ℝ :=
  (P.r - P.v + P.pr) * (1 - cdf D Q) - (P.cr - P.v)

/-- (14.15): the supplier's profit `πₛ(Q, w(Q))` when she induces the order `Q`. -/
noncomputable def supplierInducedProfit (P : ContractData) (D : Measure ℝ) (Q : ℝ) : ℝ :=
  supplierProfit P D (wholesaleTransfer (wholesaleInducing P D Q)) Q

/-- Increasing generalized failure rate (Sect. 14.5): `Q f(Q) / F̄(Q)` is increasing on `Q > 0`. -/
def IGFR (f : ℝ → ℝ) (D : Measure ℝ) : Prop :=
  MonotoneOn (fun Q => Q * f Q / (1 - cdf D Q)) (Set.Ioi 0)

/-- The buyback contract, Sect. 14.6: `T_b(Q, w, b) = wQ − b I(Q)`. -/
noncomputable def buybackTransfer (D : Measure ℝ) (w b : ℝ) (Q : ℝ) : ℝ := w * Q - b * expLeftover D Q

/-- (14.22): `w(b)`, the coordinating wholesale price for buyback credit `b`. -/
noncomputable def buybackPrice (P : ContractData) (b : ℝ) : ℝ :=
  b + P.cs - (P.c - P.v) * (b + P.ps) / (P.r - P.v + P.p)

/-- (14.25): the retailer's share `λ = (r − v + pr − b) / (r − v + p)` under buyback. -/
```
（后面还有 39 行没有显示）

### 4. AssignmentGame_CoreLP_Game
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `AssignmentGame.CoreLP.primalObj`　第 0 层，25 篇，全局榜 第 12，另有 25 个文件里有副本（`frob`、`frobInner`、`traceInner`、`cost`）
* `AssignmentGame.CoreLP.worth`　第 2 层，3 篇，全局榜 第 173，另有 1 个文件里有副本（`worth`）
* `AssignmentGame.CoreLP.matchings`　第 1 层，3 篇，全局榜 第 205，另有 1 个文件里有副本（`matchings`）
* `AssignmentGame.CoreLP.IsMatching`　第 0 层，3 篇，全局榜 第 230，另有 1 个文件里有副本（`IsMatching`）

```lean
import Mathlib

namespace AssignmentGame.CoreLP

open Finset

variable {M N : Type*} [Fintype M] [Fintype N]

/-- A (partial) matching inside the coalition whose sellers are `A` and whose buyers are `B`:
a set `P` of seller–buyer pairs with every seller in `A`, every buyer in `B`, and no seller and
no buyer occurring in two different pairs. -/
def IsMatching (A : Finset M) (B : Finset N) (P : Finset (M × N)) : Prop :=
  P ⊆ A ×ˢ B ∧ (∀ p ∈ P, ∀ q ∈ P, p.1 = q.1 → p = q) ∧ (∀ p ∈ P, ∀ q ∈ P, p.2 = q.2 → p = q)

/-- The finite set of all matchings inside the coalition `(A, B)`. -/
noncomputable def matchings (A : Finset M) (B : Finset N) : Finset (Finset (M × N)) :=
  open Classical in (A ×ˢ B).powerset.filter (IsMatching A B)

omit [Fintype M] [Fintype N] in
/-- The empty matching lies inside every coalition. -/
theorem empty_mem_matchings (A : Finset M) (B : Finset N) : (∅ : Finset (M × N)) ∈ matchings A B := by
  simp [matchings, IsMatching]

/-- The characteristic function (2.6) of the assignment game with matrix `a`: the worth of the
coalition `S` with `S ∩ M = A` and `S ∩ N = B` is the largest total `∑_{(i,j) ∈ P} a i j` over
matchings `P` inside `(A, B)`. -/
noncomputable def worth (a : M → N → ℝ) (A : Finset M) (B : Finset N) : ℝ :=
  (matchings A B).sup' ⟨∅, empty_mem_matchings A B⟩ (fun P => ∑ p ∈ P, a p.1 p.2)

/-- The core (p. 118, (3.5)–(3.6)): payoff vectors `(u, v)` that distribute exactly the worth of
the all-player coalition `M ∪ N` and give every coalition at least its worth. -/
def core (a : M → N → ℝ) : Set ((M → ℝ) × (N → ℝ)) :=
  {p | ∑ i, p.1 i + ∑ j, p.2 j = worth a univ univ ∧
    ∀ (A : Finset M) (B : Finset N), worth a A B ≤ ∑ i ∈ A, p.1 i + ∑ j ∈ B, p.2 j}

/-- Primal feasibility (3.1): `x i j ≥ 0`, every column sum `∑_i x i j ≤ 1`, every row sum
`∑_j x i j ≤ 1`. -/
def PrimalFeasible (x : M → N → ℝ) : Prop :=
  (∀ i j, 0 ≤ x i j) ∧ (∀ j, ∑ i, x i j ≤ 1) ∧ (∀ i, ∑ j, x i j ≤ 1)

/-- The primal objective (3.2): `z = ∑_i ∑_j a i j * x i j`. -/
def primalObj (a : M → N → ℝ) (x : M → N → ℝ) : ℝ :=
  ∑ i, ∑ j, a i j * x i j

/-- Dual feasibility (3.3): `u i ≥ 0`, `v j ≥ 0`, and `u i + v j ≥ a i j` for all `i, j`. -/
def DualFeasible (a : M → N → ℝ) (p : (M → ℝ) × (N → ℝ)) : Prop :=
  (∀ i, 0 ≤ p.1 i) ∧ (∀ j, 0 ≤ p.2 j) ∧ ∀ i j, a i j ≤ p.1 i + p.2 j

/-- The dual objective (3.4): `w = ∑_i u i + ∑_j v j`. -/
def dualObj (p : (M → ℝ) × (N → ℝ)) : ℝ :=
  ∑ i, p.1 i + ∑ j, p.2 j

/-- An optimal solution of the dual LP: a dual-feasible `(u, v)` minimizing (3.4) among all
dual-feasible vectors. -/
def DualOptimal (a : M → N → ℝ) (p : (M → ℝ) × (N → ℝ)) : Prop :=
  DualFeasible a p ∧ ∀ q, DualFeasible a q → dualObj p ≤ dualObj q

end AssignmentGame.CoreLP
```

### 5. CappedBaseStock_Model
共 36 个声明，26 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CappedBaseStock.DemandLaw`　第 0 层，6 篇，全局榜 第 21
* `CappedBaseStock.Parameters`　第 0 层，6 篇，全局榜 第 94，另有 1 个文件里有副本（`Parameters`、`Params`）
* `CappedBaseStock.mean`　第 1 层，6 篇，领域 lost-sales 第 3
* `CappedBaseStock.demandPathLaw`　第 1 层，6 篇，领域 lost-sales 第 4

```lean
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Order.Filter.ENNReal
import Mathlib.Tactic

/-!
# Periodic-review lost-sales model for the capped base-stock approximation theorem

This file contains definitions, with no admitted facts. Time is zero-based: `t = 0`
is period 1 of the manuscript. The state is immediately before delivery, so an order
placed at `t` first arrives at `t + L`. Both initial inventory and pipeline are zero.

The probability space is the canonical i.i.d. nonnegative demand path together with
an independent uniform `[0,1]` seed. An admissible policy is an arbitrary sequence of
Borel measurable functions of the strict demand history and that private seed. Thus
policies need not be stationary, Markov, bounded, or integrable. This is the standard
Borel realization convention for randomized nonanticipative policies; deterministic
policies simply ignore the seed. Equivalence with formulations on arbitrary private
probability spaces is not proved here. Past orders and states are functions of the same
history and seed. Costs and both policy infima take values in `ℝ≥0∞`, so divergent
expectations and infinite long-run costs are retained as infinity.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal BigOperators

namespace CappedBaseStock

/-- Exactly the paper's distribution assumptions: nonnegative demand, probability
law, finite mean, and strictly positive mean. -/
structure DemandLaw where
  law : Measure ℝ≥0
  probability : IsProbabilityMeasure law
  finiteMean : Integrable (fun d : ℝ≥0 => (d : ℝ)) law
  positiveMean : 0 < ∫ d : ℝ≥0, (d : ℝ) ∂law

attribute [instance] DemandLaw.probability

/-- The (finite real) mean demand. -/
def mean (P : DemandLaw) : ℝ := ∫ d : ℝ≥0, (d : ℝ) ∂P.law

/-- Exactly the lead-time and cost assumptions in the model. -/
structure Parameters where
  L : ℕ
  leadTime_pos : 1 ≤ L
  h : ℝ
  p : ℝ
  holding_pos : 0 < h
  penalty_pos : 0 < p

abbrev DemandPath := ℕ → ℝ≥0
abbrev Sample := DemandPath × ℝ

/-- Canonical i.i.d. demand measure. -/
def demandPathLaw (P : DemandLaw) : Measure DemandPath :=
  Measure.infinitePi (fun _ : ℕ => P.law)

/-- Private uniform seed in the chosen realization of randomized history-dependent
control rules. The whole seed is available to the controller before period 0. -/
def seedLaw : Measure ℝ := volume.restrict (Set.Icc 0 1)

instance seedLaw_probability : IsProbabilityMeasure seedLaw := by
  constructor
  simp [seedLaw, Real.volume_Icc]

/-- Independent product of the complete demand sequence and the private seed. -/
def sampleLaw (P : DemandLaw) : Measure Sample := (demandPathLaw P).prod seedLaw

instance demandPathLaw_probability (P : DemandLaw) : IsProbabilityMeasure (demandPathLaw P) := by
  unfold demandPathLaw
  infer_instance

instance sampleLaw_probability (P : DemandLaw) : IsProbabilityMeasure (sampleLaw P) := by
  unfold sampleLaw
  infer_instance

/-- The demand observations that are available before the order at time `t`. -/
```
（后面还有 184 行没有显示）

### 6. GittinsIndex
共 14 个声明，14 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BanditAlgorithm.MarkovBanditHistory`　第 0 层，3 篇，领域 bandits 第 1
* `BanditAlgorithm.markovChainStep`　第 0 层，7 篇，领域 gittins-index 第 1
* `BanditAlgorithm.MarkovBanditPolicy`　第 1 层，3 篇，领域 bandits 第 2
* `BanditAlgorithm.markovChainMeasure`　第 1 层，5 篇，领域 gittins-index 第 2

```lean
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.Probability.Kernel.Composition.CompProd
import Mathlib.Probability.Kernel.Composition.MeasureCompProd
import Mathlib.Probability.Kernel.Composition.MapComap

/-!
Lattimore & Szepesvári, *Bandit Algorithms* (CUP 2020), §35.4:
the discounted `k`-armed Markov bandit and the Gittins index.

**Single arm.** An arm is a time-homogeneous Markov chain on a measurable state
space `S` with transition kernel `P`, reward function `r : S → ℝ` and discount
factor `α ∈ (0,1)`. `markovChainMeasure P x` is the law `ℙ_x` of the chain
started at `x`, built from the Ionescu–Tulcea kernel `Kernel.trajMeasure`
(we index time from `0`, so the book's `S_t`, `t = 1, 2, …` is our `ω (t-1)`).
Stopping times of the chain are `ℕ∞`-valued maps adapted to the natural
coordinate filtration. The **Gittins index** (fair charge) of a state `x` is
(L&S Eq. (35.9), 0-indexed; the book's `τ ≥ 2` becomes `1 ≤ τ`)

  `g(x) = sup_{τ ≥ 1} E_x[∑_{t<τ} α^t r(S_t)] / E_x[∑_{t<τ} α^t]`,

equivalently the retirement-value characterization `g(x) = inf {γ : v_γ(x) = 0}`
of Eq. (35.8).

**The `k`-armed game** (§35.4.2). `k` chains share the state space `S` and the
kernel `P` (non-restrictive: take disjoint unions). Each round the learner sees
all current states, activates one arm `A_t`, receives `r(S_{A_t}(t))`, and only
the activated chain moves. A policy is a family of Markov kernels from the
history `(S^k × [k])^t × S^k` (past state-vectors and actions, plus the current
state-vector) to arms, mirroring `BanditPolicy`. `markovBanditMeasure P π x t`
is the finite-horizon law of the first `t` rounds; the α-discounted value of a
policy is the discounted series of per-round expected rewards
`∑' t, α^t * E[r(S_{A_{t+1}}(t+1))]`, which avoids any infinite-horizon measure
on the game (each summand only uses the horizon-`(t+1)` marginal; under the
integrability Assumption 35.6 this agrees with the book's
`E[∑_{t=1}^∞ α^{t-1} r(S_{A_t}(t))]` by Fubini). A **Gittins index policy**
activates an arm whose current state has maximal index (ties arbitrary).
-/

open MeasureTheory ProbabilityTheory

/-! ### The single-arm Markov reward process and the Gittins index -/

namespace BanditAlgorithm

section SingleArm

variable {S : Type*} [MeasurableSpace S]

/-- The one-step kernels of the time-homogeneous Markov chain with transition
kernel `P`, in the form consumed by the Ionescu–Tulcea construction: the state
at time `n + 1` is drawn from `P` applied to the state at time `n`. -/
noncomputable def markovChainStep (P : Kernel S S) (n : ℕ) :
    Kernel (Π _i : Finset.Iic n, S) S :=
  P.comap (fun ω ↦ ω ⟨n, Finset.mem_Iic.2 le_rfl⟩) (measurable_pi_apply _)

instance markovChainStep.instIsMarkovKernel (P : Kernel S S) [IsMarkovKernel P] (n : ℕ) :
    IsMarkovKernel (markovChainStep P n) := by
  rw [markovChainStep]; infer_instance

/-- `ℙ_x`: the law of the Markov chain `(S_t)_{t=0,1,2,…}` with transition
kernel `P` started at `S_0 = x` (Ionescu–Tulcea; L&S §35.2 and §35.4.1 —
the book indexes time from `1`, we index from `0`). -/
noncomputable def markovChainMeasure (P : Kernel S S) [IsMarkovKernel P] (x : S) :
    Measure (ℕ → S) :=
  Kernel.trajMeasure (X := fun _ ↦ S) (Measure.dirac x) (markovChainStep P)

/-- The natural filtration of the coordinate process on trajectories:
`𝓕 n = σ(S_0, …, S_n)`. -/
@[reducible]
def trajectoryFiltration (S : Type*) [MeasurableSpace S] (n : ℕ) :
    MeasurableSpace (ℕ → S) :=
  MeasurableSpace.comap (fun ω (i : Finset.Iic n) ↦ ω i.1) inferInstance

/-- A stopping time of the coordinate process on `ℕ → S`: an `ℕ∞`-valued map
(`τ = ⊤` = never stop) such that `{τ ≤ n}` is measurable with respect to the
coordinates up to time `n`, for every `n`. -/
def IsTrajStoppingTime {S : Type*} [MeasurableSpace S] (τ : (ℕ → S) → ℕ∞) : Prop :=
  ∀ n : ℕ, MeasurableSet[trajectoryFiltration S n] {ω | τ ω ≤ (n : ℕ∞)}

/-- The α-discounted reward accumulated strictly before the stopping time `τ`:
```
（后面还有 180 行没有显示）

### 7. Hirsch_model
共 3 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Hirsch.Hpoly`　第 0 层，6 篇，全局榜 第 23
* `Hirsch.Adj`　第 0 层，10 篇，全局榜 第 46
* `Hirsch.DiamLE`　第 1 层，5 篇，全局榜 第 160

```lean
import Mathlib

open scoped RealInnerProductSpace

namespace Hirsch

/-- The **H-polytope** cut out in $\mathbb{R}^d$ by the `n` linear inequalities
$\langle a_i, x\rangle \le b_i$: the set of points satisfying every inequality.
Boundedness and nonemptiness are not part of the definition; theorems assume
them explicitly. -/
def Hpoly {d n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin d)) (b : Fin n → ℝ) :
    Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∀ i, ⟪a i, x⟫ ≤ b i}

/-- Two points `u ≠ v` are **adjacent** on `P` when the segment `[u, v]` is an
extreme subset of `P`. For a polytope the convex extreme subsets are exactly
the faces, so this says `[u, v]` is a face of dimension one — an **edge** —
and its endpoints are then vertices (extreme points) of `P`. -/
def Adj {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) (u v : E) : Prop :=
  u ≠ v ∧ IsExtreme ℝ P (segment ℝ u v)

/-- `DiamLE P B`: every two vertices (extreme points) of `P` are joined by a
walk of `B` steps in the vertex-edge graph of `P`, where each step either
stays put or crosses an edge. Stationary steps make the predicate monotone in
`B`, so this says exactly that the combinatorial diameter of the graph of `P`
is at most `B` (and in particular that the graph is connected). -/
def DiamLE {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) (B : ℕ) : Prop :=
  ∀ u ∈ Set.extremePoints ℝ P, ∀ v ∈ Set.extremePoints ℝ P,
    ∃ w : ℕ → E, w 0 = u ∧ w B = v ∧
      ∀ i < B, w i = w (i + 1) ∨ Adj P (w i) (w (i + 1))

end Hirsch
```

### 8. KellyStochasticNetworks_Wardrop
共 9 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `KellyStochasticNetworks.linkFlow`　第 0 层，7 篇，全局榜 第 30，另有 2 个文件里有副本（`bundleUtility`、`rowVal`、`linkFlow`）
* `KellyStochasticNetworks.wardropFeasible`　第 0 层，4 篇，领域 price-of-anarchy 第 7
* `KellyStochasticNetworks.IsWardropEquilibrium`　第 1 层，4 篇，领域 price-of-anarchy 第 8

```lean
import Mathlib

namespace KellyStochasticNetworks

/-- The flow on link `j` induced by the route flows `x` and the link-route incidence matrix `A`:
`y_j = ∑_r A_{jr} x_r`.  Kelly–Yudovina, *Stochastic Networks*, p. 94. -/
def linkFlow {J R : ℕ} (A : Fin J → Fin R → ℝ) (x : Fin R → ℝ) (j : Fin J) : ℝ :=
  ∑ r, A j r * x r

/-- The feasible route flows: non-negative, and carrying exactly `f σ` between each
source-destination pair `σ`.  The map `s` sends a route to the source-destination pair it
serves, which is the book's incidence matrix `H` (whose column sums are `1`). -/
def wardropFeasible {R Sd : ℕ} (s : Fin R → Fin Sd) (f : Fin Sd → ℝ) : Set (Fin R → ℝ) :=
  {x | (∀ r, 0 ≤ x r) ∧ ∀ σ, (∑ r ∈ Finset.univ.filter (fun r => s r = σ), x r) = f σ}

/-- **Wardrop equilibrium**, Definition 4.2: a feasible vector of route flows such that every
route carrying positive traffic has minimal delay among the routes serving the same
source-destination pair.  The delay on route `r` is `∑_j D_j(y_j) A_{jr}`, the sum of the link
delays along it. -/
def IsWardropEquilibrium {J R Sd : ℕ} (A : Fin J → Fin R → ℝ) (s : Fin R → Fin Sd)
    (D : Fin J → ℝ → ℝ) (f : Fin Sd → ℝ) (x : Fin R → ℝ) : Prop :=
  x ∈ wardropFeasible s f ∧
    ∀ r r' : Fin R, s r' = s r → 0 < x r →
      (∑ j, D j (linkFlow A x j) * A j r) ≤ ∑ j, D j (linkFlow A x j) * A j r'

/-- The objective `∑_j ∫_0^{y_j} D_j(u) du` of the optimization problem in the proof of
Theorem 4.3. -/
noncomputable def wardropObjective {J R : ℕ} (A : Fin J → Fin R → ℝ) (D : Fin J → ℝ → ℝ)
    (x : Fin R → ℝ) : ℝ :=
  ∑ j, ∫ u in (0:ℝ)..(linkFlow A x j), D j u

/-- The mean cost per unit time `W(ν; φ)` of the queueing network of section 4.3.1: a customer
on route `r` costs `w_r` per unit delay, and the mean sojourn time at queue `j` is
`1/(φ_j - λ_j)` with `λ_j = ∑_{r : j ∈ r} ν_r`. -/
noncomputable def queueingCost {J R : ℕ} (A : Fin J → Fin R → ℝ) (w ν : Fin R → ℝ)
    (φ : Fin J → ℝ) : ℝ :=
  ∑ r, w r * ∑ j, A j r * (ν r / (φ j - ∑ r', A j r' * ν r'))

/-- Braess's paradox, Figure 4.4a: links `S→W`, `W→N`, `S→E`, `E→N` and the two routes
`{S→W, W→N}` and `{S→E, E→N}`. -/
def braessIncidenceA : Fin 4 → Fin 2 → ℝ := ![![1, 0], ![1, 0], ![0, 1], ![0, 1]]

/-- The link delays of Figure 4.4a: `10y` on `S→W` and `E→N`, `y + 50` on `W→N` and `S→E`. -/
noncomputable def braessDelayA : Fin 4 → ℝ → ℝ :=
  ![fun y => 10 * y, fun y => y + 50, fun y => y + 50, fun y => 10 * y]

/-- Braess's paradox, Figure 4.4b: the same network with the extra road `W→E` added, and the
third route `{S→W, W→E, E→N}` it creates. -/
def braessIncidenceB : Fin 5 → Fin 3 → ℝ :=
  ![![1, 0, 1], ![1, 0, 0], ![0, 1, 0], ![0, 1, 1], ![0, 0, 1]]

/-- The link delays of Figure 4.4b: those of Figure 4.4a together with `y + 10` on the new
road `W→E`. -/
noncomputable def braessDelayB : Fin 5 → ℝ → ℝ :=
  ![fun y => 10 * y, fun y => y + 50, fun y => y + 50, fun y => 10 * y, fun y => y + 10]

end KellyStochasticNetworks
```

### 9. mm_basic
共 14 个声明，5 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MarkovMixing.IsStationary`　第 1 层，23 篇，全局榜 第 31，另有 15 个文件里有副本（`IsStationary`、`IsStationaryDist`、`IsCentrality`、`IsStationaryDistribution`）
* `MarkovMixing.DetailedBalance`　第 0 层，6 篇，领域 markov-chain 第 5，另有 4 个文件里有副本（`DetailedBalance`、`BlockingBalance`、`IsReversible`）
* `MarkovMixing.Irreducible`　第 0 层，11 篇，领域 markov-chain 第 8，另有 8 个文件里有副本（`IsIrreducible`、`Irreducible`、`ClosedConnected`、`RatesIrreducible`）

```lean
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

/-!
Basic vocabulary of finite Markov chains, following Levin–Peres–Wilmer,
*Markov Chains and Mixing Times*, Chapter 1.

A chain on a finite state space `V` is presented by its transition matrix
`P : Matrix V V ℝ`, acting on the right of row vectors: a distribution `μ`
evolves to `μ ᵥ* P` in one step, and the `t`-step transition probabilities
are the entries of `P ^ t`.
-/

namespace MarkovMixing

noncomputable section

open scoped BigOperators

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A matrix is **stochastic** (a transition matrix) if its entries are
nonnegative and every row sums to `1` (LPW §1.1, Eq. (1.1)). -/
def IsStochastic (P : Matrix V V ℝ) : Prop :=
  (∀ x y, 0 ≤ P x y) ∧ ∀ x, ∑ y, P x y = 1

/-- A **probability distribution** on the finite state space `V`, presented as a
row vector: nonnegative entries summing to `1`. -/
def IsDist (μ : V → ℝ) : Prop :=
  (∀ x, 0 ≤ μ x) ∧ ∑ x, μ x = 1

/-- A distribution `π` is **stationary** for `P` if `π = π P` (LPW §1.1, Eq. (1.4)). -/
def IsStationary (P : Matrix V V ℝ) (π : V → ℝ) : Prop :=
  IsDist π ∧ Matrix.vecMul π P = π

/-- A chain is **irreducible** if any state can reach any other: for all
`x y` there is a `t` with `P^t(x,y) > 0` (LPW §1.3). -/
def Irreducible (P : Matrix V V ℝ) : Prop :=
  ∀ x y : V, ∃ t : ℕ, 0 < (P ^ t) x y

/-- `T(x) = {t ≥ 1 : P^t(x,x) > 0}`, the set of possible return times to `x`
(LPW §1.3). -/
def returnSet (P : Matrix V V ℝ) (x : V) : Set ℕ :=
  {t : ℕ | 1 ≤ t ∧ 0 < (P ^ t) x x}

/-- The **period** of a state `x` is `gcd T(x)` (LPW §1.3).  It is formalized as
the largest natural number dividing every element of `returnSet P x` (which is
the gcd whenever `T(x) ≠ ∅`, and junk-value `0` when `T(x) = ∅`). -/
def period (P : Matrix V V ℝ) (x : V) : ℕ :=
  sSup {d : ℕ | ∀ t ∈ returnSet P x, d ∣ t}

/-- A chain is **aperiodic** if every state has period `1` (LPW §1.3). -/
def Aperiodic (P : Matrix V V ℝ) : Prop :=
  ∀ x : V, period P x = 1

/-- The **lazy version** `Q = (I + P)/2` of a chain (LPW §1.3). -/
def lazy (P : Matrix V V ℝ) : Matrix V V ℝ :=
  (2⁻¹ : ℝ) • (1 : Matrix V V ℝ) + (2⁻¹ : ℝ) • P

/-- A function `h` is **harmonic** for `P` (at every state) if
`h(x) = ∑_y P(x,y) h(y)` (LPW §1.5.4, Eq. (1.28)). -/
def Harmonic (P : Matrix V V ℝ) (h : V → ℝ) : Prop :=
  ∀ x : V, h x = ∑ y, P x y * h y

/-- `π` and `P` are in **detailed balance** if `π(x) P(x,y) = π(y) P(y,x)` for
all `x, y`; a chain admitting such a distribution is called reversible
(LPW §1.6, Eq. (1.30)). -/
def DetailedBalance (P : Matrix V V ℝ) (π : V → ℝ) : Prop :=
  ∀ x y : V, π x * P x y = π y * P y x

/-- The **time reversal** `P̂(x,y) = π(y) P(y,x) / π(x)` of a chain with
stationary distribution `π` (LPW §1.6, Eq. (1.33)). -/
def timeReversal (P : Matrix V V ℝ) (π : V → ℝ) : Matrix V V ℝ :=
  fun x y => π y * P y x / π x

/-- **Simple random walk** on a graph `G`: from `x`, move to a uniformly chosen
neighbor of `x` (LPW §1.4, Eq. (1.13)). -/
def graphWalk (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℝ :=
```
（后面还有 15 行没有显示）

### 10. InertialFB_IFB_ConvexAnalysis
共 5 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `InertialFB.IFB.IsConvexFn`　第 0 层，17 篇，全局榜 第 34，另有 10 个文件里有副本（`EConvex`、`ConvexEpi`、`ConvexFn`、`EpiConvex`）
* `InertialFB.IFB.IsProperFn`　第 0 层，19 篇，全局榜 第 35，另有 14 个文件里有副本（`IsProper`、`IsProperFn`、`EProper`、`IsProperConvex`）
* `InertialFB.IFB.IsSubgradient`　第 0 层，6 篇，全局榜 第 178

```lean
import Mathlib

open Filter Topology

namespace InertialFB.IFB

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- A function `Φ : H → ℝ ∪ {+∞}` (encoded as `EReal`) is *proper* if it never takes the value
`-∞` and is not identically `+∞`. -/
def IsProperFn (Φ : H → EReal) : Prop :=
  (∀ x, Φ x ≠ ⊥) ∧ ∃ x, Φ x ≠ ⊤

/-- An extended-valued function `Φ : H → EReal` is *convex* if its epigraph
`{(x, t) ∈ H × ℝ | Φ x ≤ t}` is a convex subset of `H × ℝ`. -/
def IsConvexFn (Φ : H → EReal) : Prop :=
  Convex ℝ {p : H × ℝ | Φ p.1 ≤ (p.2 : EReal)}

/-- `g` is a subgradient of `Φ` at `u` (that is, `g ∈ ∂Φ(u)`, the convex subdifferential):
`Φ u` is finite from above (`u ∈ dom Φ`) and `Φ u + ⟪g, v - u⟫ ≤ Φ v` for every `v ∈ H`. -/
def IsSubgradient (Φ : H → EReal) (u g : H) : Prop :=
  Φ u ≠ ⊤ ∧ ∀ v : H, Φ u + ((inner ℝ g (v - u) : ℝ) : EReal) ≤ Φ v

/-- Weak convergence `u k ⇀ p` in the Hilbert space `H`: `⟪u k, v⟫ → ⟪p, v⟫` for every `v ∈ H`. -/
def WeakTendsto (u : ℕ → H) (p : H) : Prop :=
  ∀ v : H, Tendsto (fun k => inner ℝ (u k) v) atTop (𝓝 (inner ℝ p v))

/-- A map `F : H → H` is weak-to-weak sequentially continuous: whenever `x k ⇀ p`,
also `F (x k) ⇀ F p`. -/
def WeakSeqContinuous (F : H → H) : Prop :=
  ∀ (x : ℕ → H) (p : H), WeakTendsto x p → WeakTendsto (F ∘ x) (F p)

end InertialFB.IFB
```

### 11. QueueingFundamentals_Foundations_ArrivalProcess
共 3 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `QueueingFundamentals.Foundations.arrivalTime`　第 0 层，18 篇，全局榜 第 40，另有 13 个文件里有副本（`partialSum`、`S`、`arrival`、`nTilde`）
* `QueueingFundamentals.Foundations.IsExpInterarrivals`　第 0 层，5 篇，领域 poisson-process 第 2
* `QueueingFundamentals.Foundations.countingProcess`　第 1 层，5 篇，领域 poisson-process 第 3，另有 1 个文件里有副本（`countingProcess`、`blocks`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace QueueingFundamentals.Foundations

/-- The interarrival times `T 0, T 1, T 2, …` (the book's `T`, "time between successive
arrivals", §1.7, p.18) are measurable, mutually independent, and each exponentially distributed
with rate `lam` (mean `1 / lam`) under the probability measure `μ`. -/
structure IsExpInterarrivals {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (lam : ℝ)
    (T : ℕ → Ω → ℝ) : Prop where
  measurable : ∀ i, Measurable (T i)
  indep : iIndepFun T μ
  law : ∀ i, μ.map (T i) = expMeasure lam

/-- The `n`-th arrival epoch `T 0 + ⋯ + T (n-1)` (the sum of the first `n` interarrival times;
`0` for `n = 0`). -/
def arrivalTime {Ω : Type*} (T : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ :=
  ∑ i ∈ Finset.range n, T i ω

/-- The arrival counting process `N(t)`: the number of arrivals in `[0, t]`, i.e. the number of
`n ≥ 1` whose `n`-th arrival epoch is at most `t` (so `N(0) = 0` when interarrival times are
positive). If infinitely many epochs are `≤ t`, `Set.ncard` returns `0`; for exponential
interarrival times this happens only on a null set. -/
noncomputable def countingProcess {Ω : Type*} (T : ℕ → Ω → ℝ) (t : ℝ) (ω : Ω) : ℕ :=
  {n : ℕ | 1 ≤ n ∧ arrivalTime T n ω ≤ t}.ncard

end QueueingFundamentals.Foundations
```

### 12. MooreLateJobs_Shared_completionTime
共 3 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MooreLateJobs.Shared.IsSchedule`　第 0 层，10 篇，全局榜 第 43，另有 3 个文件里有副本（`ListsJobs`、`IsOrdering`、`IsSchedule`、`IsTourOn`）
* `MooreLateJobs.Shared.completionTime`　第 1 层，7 篇，领域 scheduling 第 2
* `MooreLateJobs.Shared.completionAt`　第 0 层，7 篇，全局榜 第 82

```lean
import Mathlib

namespace MooreLateJobs.Shared

/-- A schedule of the job set `J` (Moore 1968, p. 104): a specific ordering of the jobs of `J`,
encoded as a duplicate-free list whose elements are exactly the jobs of `J`. -/
def IsSchedule {ι : Type*} (J : Finset ι) (l : List ι) : Prop :=
  l.Nodup ∧ ∀ x, x ∈ l ↔ x ∈ J

/-- Completion time of the job in (0-based) position `k` of the sequence `l`: the machine starts
at time `0` and processes the jobs one after another without idle time or interruption (p. 102),
so the `k`-th job completes at the sum of the processing times of the first `k + 1` jobs. -/
def completionAt {ι : Type*} (t : ι → ℝ) (l : List ι) (k : ℕ) : ℝ :=
  ((l.take (k + 1)).map t).sum

/-- Completion time `C_j` of job `j` in the sequence `l` (the completion time at the position of
its first occurrence; sequences in this development are duplicate-free). -/
def completionTime {ι : Type*} [DecidableEq ι] (t : ι → ℝ) (l : List ι) (j : ι) : ℝ :=
  completionAt t l (l.idxOf j)

end MooreLateJobs.Shared
```

### 13. FeinbergLiang_ACOE_MDP
共 25 个声明，15 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FeinbergLiang.ACOE.MDP`　第 0 层，4 篇，全局榜 第 49
* `FeinbergLiang.ACOE.histFin`　第 0 层，6 篇，领域 average-cost 第 1，另有 3 个文件里有副本（`histFin`）
* `FeinbergLiang.ACOE.lastPair`　第 0 层，6 篇，领域 average-cost 第 2，另有 3 个文件里有副本（`lastPair`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal BoundedContinuousFunction

namespace FeinbergLiang.ACOE

/-- A Markov decision process on measurable state space `X` and action space `A`
(Feinberg–Liang 2022, §2, p. 571). The paper's one-step cost `c : X × A → ℝ ∪ {+∞}` is bounded
below; it is encoded as `c(x, a) = lower + cost x a` with a real constant `lower` and
`cost : X → A → ℝ≥0∞` (every bounded-below `ℝ ∪ {+∞}`-valued function has this form).
`q` is the transition probability `q(· | x, a)`. -/
structure MDP (X A : Type*) [MeasurableSpace X] [MeasurableSpace A] where
  /-- a real lower bound of the one-step cost -/
  lower : ℝ
  /-- the one-step cost minus `lower`; the paper's cost is `c(x, a) = lower + cost x a` -/
  cost : X → A → ℝ≥0∞
  /-- the transition probability `q(dy | x, a)` -/
  q : Kernel (X × A) X
  [isMarkov : IsMarkovKernel q]

attribute [instance] MDP.isMarkov

/-- A (randomized, history-dependent) policy `π = (π₀, π₁, …)` (p. 572): `π t` is a regular
transition probability from the histories `H_t = (X × A)^t × X` to `A`. -/
structure Policy (X A : Type*) [MeasurableSpace X] [MeasurableSpace A] where
  /-- the decision rule at epoch `t` -/
  rule : (t : ℕ) → Kernel ((Fin t → X × A) × X) A
  [isMarkov : ∀ t, IsMarkovKernel (rule t)]

attribute [instance] Policy.isMarkov

variable {X A : Type*} [MeasurableSpace X] [MeasurableSpace A]

/-- The stationary policy defined by a measurable map `φ : X → A`: at every epoch the action
`φ(x_t)` is chosen with probability one (p. 572). -/
noncomputable def Policy.ofStationary (φ : X → A) (hφ : Measurable φ) : Policy X A where
  rule _ := Kernel.deterministic (fun h => φ h.2) (hφ.comp measurable_snd)

/-- The history `(x₀, a₀, …, x_t, a_t)`, indexed by `Finset.Iic t`, as a `Fin (t+1)`-tuple. -/
def histFin (t : ℕ) (h : Π _ : Finset.Iic t, X × A) : Fin (t + 1) → X × A :=
  fun j => h ⟨j.val, Finset.mem_Iic.mpr (Nat.lt_succ_iff.mp j.isLt)⟩

lemma measurable_histFin (t : ℕ) : Measurable (histFin (X := X) (A := A) t) :=
  measurable_pi_lambda _ (fun _ => measurable_pi_apply _)

/-- The last state–action pair `(x_t, a_t)` of a history indexed by `Finset.Iic t`. -/
def lastPair (t : ℕ) (h : Π _ : Finset.Iic t, X × A) : X × A :=
  h ⟨t, Finset.mem_Iic.mpr le_rfl⟩

/-- One step of the controlled process: given the history up to `(x_t, a_t)`, the next state is
drawn from `q(· | x_t, a_t)` and then the next action from `π_{t+1}(· | h_{t+1})`. -/
noncomputable def stepKernel (M : MDP X A) (π : Policy X A) (t : ℕ) :
    Kernel (Π _ : Finset.Iic t, X × A) (X × A) :=
  (M.q.comap (lastPair t) (measurable_pi_apply _)) ⊗ₖ
    ((π.rule (t + 1)).comap (fun p => (histFin t p.1, p.2))
      (((measurable_histFin t).comp measurable_fst).prodMk measurable_snd))

instance (M : MDP X A) (π : Policy X A) (t : ℕ) : IsMarkovKernel (stepKernel M π t) := by
  have h1 : IsMarkovKernel (M.q.comap (lastPair (X := X) (A := A) t) (measurable_pi_apply _)) :=
    Kernel.IsMarkovKernel.comap _ _
  have h2 : IsMarkovKernel ((π.rule (t + 1)).comap (fun p : (Π _ : Finset.Iic t, X × A) × X =>
      (histFin t p.1, p.2)) (((measurable_histFin t).comp measurable_fst).prodMk measurable_snd)) :=
    Kernel.IsMarkovKernel.comap _ _
  exact Kernel.IsMarkovKernel.compProd _ _

/-- The law of `(x₀, a₀)`: `x₀ = x` and `a₀ ∼ π₀(· | x)`. -/
noncomputable def initMeasure (π : Policy X A) (x : X) : Measure (X × A) :=
  ((π.rule 0) (fun j => j.elim0, x)).map (fun a => (x, a))

/-- The strategic measure `P^π_x` on trajectories `ω = ((x₀, a₀), (x₁, a₁), …)`, given by the
Ionescu Tulcea theorem (p. 572). -/
noncomputable def pathMeasure (M : MDP X A) (π : Policy X A) (x : X) : Measure (ℕ → X × A) :=
  Kernel.trajMeasure (X := fun _ => X × A) (initMeasure π x) (stepKernel M π)

/-- The nonnegative part of the `N`-horizon discounted cost (2.1):
`v^π_{N,α}(x) = lower · Σ_{t<N} α^t + vN M π N α x`. -/
noncomputable def vN (M : MDP X A) (π : Policy X A) (N : ℕ) (α : ℝ) (x : X) : ℝ≥0∞ :=
  ∫⁻ ω, ∑ t ∈ Finset.range N, ENNReal.ofReal (α ^ t) * M.cost (ω t).1 (ω t).2
    ∂(pathMeasure M π x)
```
（后面还有 84 行没有显示）

### 14. BlackwellDiscreteDP_NearOne_LimitMatrix
共 5 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BlackwellDiscreteDP.NearOne.IsMarkovMatrix`　第 0 层，14 篇，领域 markov-chain 第 3，另有 9 个文件里有副本（`IsStochastic`、`IsMarkovMatrix`、`IsRoutingMatrix`、`Stoch`）
* `BlackwellDiscreteDP.NearOne.limitMatrix`　第 1 层，5 篇，领域 markov-decision-process 第 5
* `BlackwellDiscreteDP.NearOne.cesaroMean`　第 0 层，5 篇，领域 markov-decision-process 第 6

```lean
import Mathlib
open Filter Topology Matrix

namespace BlackwellDiscreteDP.NearOne

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- A **Markov matrix** (stochastic matrix): nonnegative entries and unit row sums.

Blackwell, Discrete Dynamic Programming, Ann. Math. Statist. 33(2):719–726 (1962),
DOI 10.1214/aoms/1177704593, p. 719, §2 and p. 721, Lemma 1. -/
def IsMarkovMatrix (P : Matrix n n ℝ) : Prop :=
  (∀ i j, 0 ≤ P i j) ∧ ∀ i, ∑ j, P i j = 1

/-- The Cesàro mean `(I + P + ⋯ + P^N)/(N + 1)` of the powers of `P`.

Blackwell (1962), p. 721, Lemma 1(a) (printed "I + Q + ⋯ + Q^N/N + 1", which means
(I + Q + ⋯ + Q^N)/(N + 1)). -/
noncomputable def cesaroMean (P : Matrix n n ℝ) (N : ℕ) : Matrix n n ℝ :=
  ((N : ℝ) + 1)⁻¹ • ∑ k ∈ Finset.range (N + 1), P ^ k

/-- The **limit matrix** `Q*` of a square matrix `P`: the limit, as `N → ∞`, of the Cesàro means
`(I + P + ⋯ + P^N)/(N + 1)`, in the entrywise topology of `Matrix n n ℝ`.

Blackwell (1962), p. 721, Lemma 1(a).

**Formalization Note.** `limUnder` returns an arbitrary matrix when the limit does not exist;
the definition does not presuppose existence. That the Cesàro means of a Markov matrix
converge (so `limitMatrix P` is the true limit) is Lemma 1(a), a theorem. -/
noncomputable def limitMatrix (P : Matrix n n ℝ) : Matrix n n ℝ :=
  limUnder atTop (cesaroMean P)

/-- `H(β) = ∑_{k ≥ 0} β^k (P^k − Q*)`, a matrix-valued function of the discount factor.

Blackwell (1962), p. 721, Lemma 1(d).

**Formalization Note.** A real `tsum` of matrices (entrywise topology); it equals `0` if the
series is not summable. Summability for `0 ≤ β < 1` and a Markov matrix `P` is asserted in the
theorem formalizing Lemma 1(d). -/
noncomputable def deviationSum (P : Matrix n n ℝ) (β : ℝ) : Matrix n n ℝ :=
  ∑' k : ℕ, β ^ k • (P ^ k - limitMatrix P)

/-- `H = (I − P + Q*)⁻¹ − Q*` (the deviation matrix of the chain `P`).

Blackwell (1962), p. 721, Lemma 1(d).

**Formalization Note.** `⁻¹` is Mathlib's total matrix inverse (`0` for a singular matrix);
the nonsingularity of `I − P + Q*` for a Markov matrix `P` is part of the theorem formalizing
Lemma 1(d). -/
noncomputable def deviationMatrix (P : Matrix n n ℝ) : Matrix n n ℝ :=
  (1 - P + limitMatrix P)⁻¹ - limitMatrix P

end BlackwellDiscreteDP.NearOne
```

### 15. ThreeOpSplitting_Convergence_MonotoneOperators
共 7 个声明，6 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ThreeOpSplitting.Convergence.IsMonotoneOp`　第 0 层，10 篇，全局榜 第 69，另有 2 个文件里有副本（`IsMonotoneOp`）
* `ThreeOpSplitting.Convergence.IsMaximalMonotone`　第 1 层，10 篇，全局榜 第 92，另有 2 个文件里有副本（`IsMaximalMonotone`）
* `ThreeOpSplitting.Convergence.IsResolvent`　第 0 层，8 篇，全局榜 第 196，另有 1 个文件里有副本（`IsResolvent`）

```lean
import Mathlib

open InnerProductSpace

namespace ThreeOpSplitting.Convergence

/-- A set-valued operator `A : H → 2^H` is monotone if `⟪x - y, u - v⟫ ≥ 0`
whenever `u ∈ A x` and `v ∈ A y`. -/
def IsMonotoneOp {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (A : H → Set H) : Prop :=
  ∀ x y u v : H, u ∈ A x → v ∈ A y → 0 ≤ ⟪x - y, u - v⟫_ℝ

/-- A monotone operator is maximal monotone if its graph is not properly contained in the
graph of another monotone operator. -/
def IsMaximalMonotone {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (A : H → Set H) : Prop :=
  IsMonotoneOp A ∧ ∀ A' : H → Set H, IsMonotoneOp A' → (∀ x, A x ⊆ A' x) → A' = A

/-- The domain `dom(A) = {x | A x ≠ ∅}` of a set-valued operator. -/
def dom {H : Type*} (A : H → Set H) : Set H := {x | (A x).Nonempty}

/-- The set of zeros `zer(M) = {x | 0 ∈ M x}` of a set-valued operator. -/
def zer {H : Type*} [Zero H] (M : H → Set H) : Set H := {x | (0 : H) ∈ M x}

/-- The sum `A + B + C` of two set-valued operators and a single-valued operator:
`(A + B + C) x = {a + b + C x | a ∈ A x, b ∈ B x}`. -/
def opSum {H : Type*} [Add H] (A B : H → Set H) (C : H → H) : H → Set H :=
  fun x => {w | ∃ a ∈ A x, ∃ b ∈ B x, w = a + b + C x}

/-- A single-valued operator `C` is `β`-cocoercive if
`β ‖C x - C y‖² ≤ ⟪C x - C y, x - y⟫` for all `x, y` (the positivity `β > 0` is a separate
hypothesis wherever it is needed). -/
def IsCocoercive {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (β : ℝ) (C : H → H) : Prop :=
  ∀ x y : H, β * ‖C x - C y‖ ^ 2 ≤ ⟪C x - C y, x - y⟫_ℝ

/-- `J` is (a choice of) the resolvent `J_{γA} = (I + γA)⁻¹`: for every `x`,
`γ⁻¹ (x - J x) ∈ A (J x)`, i.e. `x ∈ J x + γ A (J x)`. For maximal monotone `A` and `γ > 0`
such a map exists (Minty) and is unique. -/
def IsResolvent {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (γ : ℝ) (A : H → Set H) (J : H → H) : Prop :=
  ∀ x : H, γ⁻¹ • (x - J x) ∈ A (J x)

end ThreeOpSplitting.Convergence
```

### 16. OAIQWPP000
共 167 个声明，10 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OAI.PettyProjection.Scalar.beta`　第 0 层，20 篇，领域 fixed-point 第 1，另有 3 个文件里有副本（`beta`、`beta8`）
* `OAI.PettyProjection.Scalar.L`　第 1 层，18 篇，领域 fixed-point 第 2
* `OAI.PettyProjection.Scalar.exponent`　第 0 层，18 篇，领域 fixed-point 第 3

```lean
import Mathlib
import Definitions.Def_PettyProjectionVolume

section
-- module Solutions.OAIQW_PettyProjection.Compat
/-! Compatibility with the newer Lean core OpenAI's code was written against: lemmas it uses by
names this environment (Lean 4.33.1, Mathlib 0df444a) does not have yet. Each is the
corresponding `if_pos` / `if_neg` / `dif_pos` / `dif_neg`. -/
namespace OAI.PettyProjection
section OAICompat434
theorem ite_eq_left {α : Sort _} {p : Prop} {_ : Decidable p} {a b : α} (h : p) :
    (if p then a else b) = a := if_pos h
theorem ite_eq_right {α : Sort _} {p : Prop} {_ : Decidable p} {a b : α} (h : ¬p) :
    (if p then a else b) = b := if_neg h
theorem dite_eq_right {α : Sort _} {p : Prop} {_ : Decidable p} {a : p → α} {b : ¬p → α} (h : ¬p) :
    (if hp : p then a hp else b hp) = b h := dif_neg h
end OAICompat434
end OAI.PettyProjection
end

section
-- module Solutions.OAIQW_PettyProjection.SphericalCore
set_option linter.all false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace OAI

universe uι

noncomputable section
open Set MeasureTheory Metric Filter Topology
open scoped ENNReal RealInnerProductSpace Pointwise

namespace PettyProjection.Spherical

abbrev Space (n : ℕ) := EuclideanSpace ℝ (Fin n)
abbrev Sphere (n : ℕ) := sphere (0 : Space n) 1

def surface (n : ℕ) : Measure (Sphere n) :=
  (volume : Measure (Space n)).toSphere

def sigma (n : ℕ) : Measure (Sphere n) :=
  (surface n univ)⁻¹ • surface n

instance surface_finite (n : ℕ) : IsFiniteMeasure (surface n) := by
  unfold surface
  infer_instance

lemma surface_ne_zero (n : ℕ) [NeZero n] : surface n ≠ 0 := by
  exact Measure.toSphere_ne_zero _

instance sigma_probability (n : ℕ) [NeZero n] : IsProbabilityMeasure (sigma n) := by
  constructor
  rw [sigma, Measure.smul_apply, smul_eq_mul]
  exact ENNReal.inv_mul_cancel
    (Measure.measure_univ_ne_zero.mpr (surface_ne_zero n)) (measure_ne_top _ _)

instance surface_open_pos (n : ℕ) : (surface n).IsOpenPosMeasure := by
  unfold surface
  infer_instance

instance sigma_open_pos (n : ℕ) : (sigma n).IsOpenPosMeasure := by
  exact Measure.isOpenPosMeasure_smul _ (ENNReal.inv_ne_zero.mpr (measure_ne_top _ _))

/-- Spherical means in the probability normalization. -/
def mean {n : ℕ} (f : Sphere n → ℝ) : ℝ := ∫ u, f u ∂sigma n

instance sphere_compact (n : ℕ) : CompactSpace (Sphere n) :=
  isCompact_iff_compactSpace.mp (isCompact_sphere (0 : Space n) 1)

lemma norm_coe {n : ℕ} (u : Sphere n) : ‖(u : Space n)‖ = 1 := by
  simpa only [mem_sphere, dist_zero_right] using u.property

/-- Continuous functions are put into the actual spherical L² space. -/
abbrev H (n : ℕ) := Lp ℝ 2 (sigma n)

def toH (n : ℕ) [NeZero n] : C(Sphere n, ℝ) →L[ℝ] H n :=
  ContinuousMap.toLp 2 (sigma n) ℝ
```
（后面还有 3255 行没有显示）

### 17. BellWilliams2001_ThresholdPolicy_Paths
共 6 个声明，6 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BellWilliams2001.ThresholdPolicy.partialSum`　第 0 层，16 篇，领域 heavy-traffic 第 1，另有 9 个文件里有副本（`partialSum`、`A`、`sigma`、`ackAttemptRate`）
* `BellWilliams2001.ThresholdPolicy.IsCadlag`　第 0 层，9 篇，全局榜 第 98，另有 2 个文件里有副本（`IsCadlag`、`IsCadlag01`）
* `BellWilliams2001.ThresholdPolicy.supDist`　第 0 层，7 篇，领域 heavy-traffic 第 3

```lean
import Mathlib

open MeasureTheory Filter Topology
open scoped ENNReal

namespace BellWilliams2001.ThresholdPolicy

/-!
Bell and Williams (2001), Section 1.1 (p. 612–613) and Section 2.1 (p. 613–614): path-space
notation shared by every statement of the mission. Time is real; every path is only ever
evaluated at times `t ≥ 0`, and every condition below quantifies over `t ≥ 0` only.
-/

/-- A path `x : [0,∞) → ℝ` is a **Skorokhod path** (a member of `D`, p. 612): it is right
continuous on `[0,∞)` and has finite left limits on `(0,∞)`. Values at negative times are
ignored. -/
def IsCadlag (x : ℝ → ℝ) : Prop :=
  (∀ t : ℝ, 0 ≤ t → ContinuousWithinAt x (Set.Ici t) t) ∧
  (∀ t : ℝ, 0 < t → ∃ l : ℝ, Tendsto x (𝓝[<] t) (𝓝 l))

/-- Partial sums with the paper's index base: `partialSum x n = ∑_{i=1}^{n} x i`, so
`partialSum x 0 = 0` ((2), (4), p. 613; (178), p. 644). The value `x 0` is never used. -/
def partialSum (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.Icc 1 n, x i

/-- The counting process of a sequence of partial sums,
`N(t) = sup{n ≥ 0 : X(n) ≤ t}` ((3), (5), p. 613–614; (179), p. 644), computed in `ℕ∞`:
it equals `⊤` when infinitely many partial sums are `≤ t`, never a junk value. -/
noncomputable def renewalCount (X : ℕ → ℝ) (t : ℝ) : ℕ∞ :=
  ⨆ (n : ℕ) (_ : X n ≤ t), (n : ℕ∞)

/-- `‖f − g‖_t = sup_{s ∈ [0,t]} |f(s) − g(s)|` ((1), p. 612) for `ℝ^m`-valued paths, with the
paper's norm `|x| = ∑ᵢ |xᵢ|`. The supremum is taken in `[0,∞]`, so it is never a junk value. -/
noncomputable def supDist {m : ℕ} (f g : ℝ → Fin m → ℝ) (t : ℝ) : ℝ≥0∞ :=
  ⨆ (s : ℝ) (_ : s ∈ Set.Icc 0 t), ENNReal.ofReal (∑ i, |f s i - g s i|)

/-- **Uniform convergence on compact time intervals in probability** (p. 613): processes
`Z n` defined on `(Ω, P)` converge u.o.c. in probability to the deterministic path `z` if
`P(‖Z n − z‖_t ≥ ε) → 0` as `n → ∞` for every `ε > 0` and every `t ≥ 0`. -/
def UocInProb {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {m : ℕ}
    (Z : ℕ → Ω → ℝ → Fin m → ℝ) (z : ℝ → Fin m → ℝ) : Prop :=
  ∀ t : ℝ, 0 ≤ t → ∀ ε : ℝ, 0 < ε →
    Tendsto (fun n => P {ω | ENNReal.ofReal ε ≤ supDist (Z n ω) z t}) atTop (𝓝 0)

/-- **Convergence in distribution to a process with continuous paths, in coupling form.**
Processes `Z n` on `(Ω, P)` and `Zlim` on `(Ω', P')`, all `ℝ^m`-valued with time `t ≥ 0`, are
related by: there are a probability space `(Ω'', P'')` and processes `Y n`, `Ylim` on it such that
`Y n` has the law of `Z n` for all large `n` and `Ylim` has the law of `Zlim` (laws of the paths restricted to
`[0,∞)`, on the product σ-algebra, which is the Borel σ-algebra of `D^m`, p. 612), every path of
every `Y n` is a Skorokhod path, and almost surely `Y n → Ylim` uniformly on compact time
intervals. When `Zlim` has continuous paths and the `Z n` have Skorokhod paths this is equivalent
to `Z n ⟹ Zlim` in `D^m` with the `J₁` topology (Skorokhod representation in one direction; a.s.
u.o.c. convergence implies a.s. `J₁` convergence, hence weak convergence, in the other). Only the laws of the `Z n` for large `n` matter, as for weak convergence. -/
def CouplingConverges {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (P : Measure Ω) (P' : Measure Ω') {m : ℕ}
    (Z : ℕ → Ω → ℝ → Fin m → ℝ) (Zlim : Ω' → ℝ → Fin m → ℝ) : Prop :=
  ∃ (Ω'' : Type) (_ : MeasurableSpace Ω'') (P'' : Measure Ω'')
    (Y : ℕ → Ω'' → ℝ → Fin m → ℝ) (Ylim : Ω'' → ℝ → Fin m → ℝ),
    IsProbabilityMeasure P'' ∧
    (∀ᶠ n in atTop, ProbabilityTheory.IdentDistrib (fun ω (t : NNReal) => Y n ω t)
      (fun ω (t : NNReal) => Z n ω t) P'' P) ∧
    ProbabilityTheory.IdentDistrib (fun ω (t : NNReal) => Ylim ω t)
      (fun ω (t : NNReal) => Zlim ω t) P'' P' ∧
    (∀ n ω (i : Fin m), IsCadlag (fun t => Y n ω t i)) ∧
    ∀ᵐ ω ∂P'', ∀ t : ℝ, 0 ≤ t → Tendsto (fun n => supDist (Y n ω) (Ylim ω) t) atTop (𝓝 0)

end BellWilliams2001.ThresholdPolicy
```

### 18. EdmondsMatching65_Polyhedron_Graph
共 4 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EdmondsMatching65.Polyhedron.Graph`　第 0 层，7 篇，全局榜 第 6，另有 5 个文件里有副本（`Graph`）
* `EdmondsMatching65.Polyhedron.incidence`　第 0 层，23 篇，全局榜 第 50，另有 32 个文件里有副本（`IndicatorVec`、`incidenceVector`、`indicator`、`chi`）

```lean
import Mathlib

namespace EdmondsMatching65.Polyhedron

/-- A finite graph in the sense of Edmonds (1965), §1–§2, pp. 125–126: nodes `V`, edges `E`, and for
each edge the unordered pair of nodes it meets. Parallel edges are allowed (the contracted graphs
`Gᵢ` of Theorem (M) have them); loops are excluded. Finiteness is supplied by `[Fintype V]
[Fintype E]` at every use. A simple graph is the case `Function.Injective G.ends`. -/
structure Graph (V E : Type*) where
  /-- the unordered pair of end nodes of an edge -/
  ends : E → Sym2 V
  /-- no edge is a loop: its two ends are different nodes -/
  loopless : ∀ e, ¬ (ends e).IsDiag

variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

/-- A *matching* in `G` (§1, p. 125): a set of edges no two of which meet the same node. -/
def IsMatching (G : Graph V E) (M : Finset E) : Prop :=
  ∀ e ∈ M, ∀ f ∈ M, e ≠ f → ∀ v : V, v ∈ G.ends e → v ∉ G.ends f

/-- The incidence (0–1) vector of a set of edges `M`: `x e = 1` exactly when `e ∈ M`. -/
def incidence (M : Finset E) : E → ℝ :=
  fun e => if e ∈ M then 1 else 0

/-- A *maximum* matching for real edge weights `c` (§1, p. 125: a maximum-weight-sum matching):
a matching whose weight-sum `∑_{e ∈ M} c e` is at least that of every matching of `G`. -/
def IsMaximumMatching (G : Graph V E) (c : E → ℝ) (M : Finset E) : Prop :=
  IsMatching G M ∧ ∀ M' : Finset E, IsMatching G M' → ∑ e ∈ M', c e ≤ ∑ e ∈ M, c e

end EdmondsMatching65.Polyhedron
```

### 19. Cohen2019_Robust_Phi
共 3 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Cohen2019.Robust.Phi`　第 0 层，25 篇，全局榜 第 7，另有 17 个文件里有副本（`Phi`、`stdNormalCDF`、`stdNormalCdf`、`stdCdf`）
* `Cohen2019.Robust.PhiInvReal`　第 1 层，7 篇，领域 gaussian 第 2，另有 4 个文件里有副本（`PhiInvReal`、`gaussQuantile`、`stdQuantile`、`PhiInv`）

```lean
import Mathlib

namespace Cohen2019.Robust

open MeasureTheory ProbabilityTheory

/-- The standard Gaussian CDF `Φ(t) = ℙ(Z ≤ t)`, `Z ∼ 𝒩(0, 1)`.
Cohen, Rosenfeld, Kolter, *Certified Adversarial Robustness via Randomized Smoothing*,
arXiv:1902.02918v2, §3.1, p. 4 ("Φ⁻¹ is the inverse of the standard Gaussian CDF"); used in
(13)–(15), p. 14, and Appendix A.0.1, pp. 15–16 (PDF pages).

**Formalization Note.** `Φ` is Mathlib's `cdf` of `gaussianReal 0 1`. -/
noncomputable def Phi (t : ℝ) : ℝ := cdf (gaussianReal 0 1) t

/-- The real inverse of `Φ` on `(0, 1)`: `Φ⁻¹(p) = inf {t ∈ ℝ : p ≤ Φ(t)}`.
Cohen–Rosenfeld–Kolter, arXiv:1902.02918v2, §3.1, p. 4; Appendix A, pp. 14–16.

**Formalization Note.** For `0 < p < 1` the set is nonempty and bounded below, `Φ` is continuous
and strictly increasing, and `PhiInvReal p` is the unique `t` with `Φ(t) = p`. Outside `(0, 1)`
the value is a Lean junk value (`sInf ∅ = 0` for `p > 1`, `sInf` of a set unbounded below `= 0`
for `p ≤ 0`, and `0` for `p = 1` as well, since `{t | 1 ≤ Φ t} = ∅`); every statement using
`PhiInvReal` assumes `0 < p < 1`. The endpoint values `Φ⁻¹(0) = −∞`, `Φ⁻¹(1) = +∞` are
carried by `PhiInv`. -/
noncomputable def PhiInvReal (p : ℝ) : ℝ := sInf {t : ℝ | p ≤ Phi t}

/-- The extended-real inverse of `Φ` on `[0, 1]`: `Φ⁻¹(p) = −∞` for `p ≤ 0`, `+∞` for `p ≥ 1`,
and `PhiInvReal p` for `0 < p < 1`. Cohen–Rosenfeld–Kolter, arXiv:1902.02918v2, §3.1, p. 4,
eq. (3) and its restatement (7), p. 13 (PDF pages).

**Formalization Note.** The paper evaluates `Φ⁻¹` at the endpoints `p̲A = 1` or `p̄B = 0`, where the
certified radius is `+∞` (p. 4, "R goes to ∞ as p̲A → 1 and p̄B → 0"). Taking values in `EReal`
makes these endpoints the limits `±∞` instead of a junk real `0`. -/
noncomputable def PhiInv (p : ℝ) : EReal :=
  if p ≤ 0 then ⊥ else if 1 ≤ p then ⊤ else ((PhiInvReal p : ℝ) : EReal)

end Cohen2019.Robust
```

### 20. SteinitzExchange_Extension_IntegralBaseSet
共 6 个声明，5 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SteinitzExchange.Extension.pairing`　第 0 层，42 篇，全局榜 第 8，另有 44 个文件里有副本（`dot`、`pairing`、`expect`、`objective`）
* `SteinitzExchange.Extension.toReal`　第 0 层，7 篇，全局榜 第 95，另有 8 个文件里有副本（`castVec`、`toReal`、`EmbedZR`、`realVec`）

```lean
import Mathlib

namespace SteinitzExchange.Extension

/-- The characteristic vector `χ_u ∈ ℤ^V` of `u ∈ V`: `χ_u(v) = 1` if `v = u`, else `0`
(Murota 1996, p. 276, §2.1). -/
def chi {V : Type*} [DecidableEq V] (u : V) : V → ℤ :=
  Pi.single u 1

/-- The embedding `ℤ^V → ℝ^V`, `x ↦ (x(v) : ℝ)_{v ∈ V}`. -/
def toReal {V : Type*} (x : V → ℤ) : V → ℝ :=
  fun v => (x v : ℝ)

/-- The pairing `⟨p, b⟩ = ∑_{v ∈ V} p(v) b(v)` on `ℝ^V` (Murota 1996, p. 276, §2.1). -/
def pairing {V : Type*} [Fintype V] (p b : V → ℝ) : ℝ :=
  ∑ v, p v * b v

/-- `B̄`: the convex hull in `ℝ^V` of a finite set `B ⊆ ℤ^V` (Murota 1996, p. 285, Eq. (4.4)). -/
def hull {V : Type*} (B : Finset (V → ℤ)) : Set (V → ℝ) :=
  convexHull ℝ (toReal '' (B : Set (V → ℤ)))

/-- A finite integral base set (Murota 1996, p. 277, (B1)): a finite nonempty `B ⊆ ℤ^V` such that
for `x, y ∈ B` and `u ∈ supp⁺(x − y)` there is `v ∈ supp⁻(x − y)` with `x − χ_u + χ_v ∈ B`. -/
def IsIntegralBaseSet {V : Type*} [DecidableEq V] (B : Finset (V → ℤ)) : Prop :=
  B.Nonempty ∧
    ∀ x ∈ B, ∀ y ∈ B, ∀ u : V, 0 < (x - y) u →
      ∃ v : V, (x - y) v < 0 ∧ x - chi u + chi v ∈ B

/-- An integral base polytope: the convex hull `B̄'` of some finite integral base set `B'`
(Murota 1996, pp. 277–278, after Theorem 2.1). It is nonempty and contains no integer points
besides those of `B'` (Eq. (2.3)). -/
def IsIntegralBasePolytope {V : Type*} [DecidableEq V] (P : Set (V → ℝ)) : Prop :=
  ∃ B' : Finset (V → ℤ), IsIntegralBaseSet B' ∧ P = hull B'

end SteinitzExchange.Extension
```

### 21. CycleCanceling_MinMean_Network
共 10 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CycleCanceling.MinMean.CircNetwork`　第 0 层，3 篇，全局榜 第 16
* `CycleCanceling.MinMean.IsCirculation`　第 1 层，3 篇，全局榜 第 247

```lean
import Mathlib

namespace CycleCanceling.MinMean

/-- A circulation network (Goldberg–Tarjan 1989, §2, p. 875): a directed graph `G = (V, E)` on a
finite vertex type `V`, whose arc set `E` is symmetric (`(v, w) ∈ E ↔ (w, v) ∈ E`), with a real
capacity `u (v, w)` and a real cost `c (v, w)` on every arc; the cost is antisymmetric on `E`.
Values of `u` and `c` off `E` are never read. -/
structure CircNetwork (V : Type*) [Fintype V] [DecidableEq V] where
  /-- the arc set `E` -/
  E : Finset (V × V)
  /-- capacities `u (v, w)` -/
  u : V → V → ℝ
  /-- costs `c (v, w)` -/
  c : V → V → ℝ
  /-- `G` is symmetric -/
  symm : ∀ v w, (v, w) ∈ E ↔ (w, v) ∈ E
  /-- the cost is antisymmetric on `E` -/
  cost_antisymm : ∀ v w, (v, w) ∈ E → c v w = -c w v

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A circulation (§2, p. 876, constraints (1)–(3)): a real function `f` on arcs with
`f (v, w) ≤ u (v, w)` and `f (v, w) = -f (w, v)` for every `(v, w) ∈ E`, and
`∑_{v ∈ E(w)} f (v, w) = 0` for every vertex `w`, where `E(w) = {v | (w, v) ∈ E}`. -/
def IsCirculation (N : CircNetwork V) (f : V → V → ℝ) : Prop :=
  (∀ v w, (v, w) ∈ N.E → f v w ≤ N.u v w) ∧
  (∀ v w, (v, w) ∈ N.E → f v w = -f w v) ∧
  (∀ w, ∑ v ∈ Finset.univ.filter (fun v => (w, v) ∈ N.E), f v w = 0)

/-- `cost(f) = ½ ∑_{(v,w) ∈ E} c(v, w) f(v, w)` (§2, p. 876). -/
noncomputable def cost (N : CircNetwork V) (f : V → V → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ a ∈ N.E, N.c a.1 a.2 * f a.1 a.2

/-- A minimum-cost circulation: a circulation whose cost is at most that of every circulation. -/
def IsMinCost (N : CircNetwork V) (f : V → V → ℝ) : Prop :=
  IsCirculation N f ∧ ∀ g, IsCirculation N g → cost N f ≤ cost N g

/-- Residual capacity `u_f(v, w) = u(v, w) - f(v, w)` (p. 876). -/
def resCap (N : CircNetwork V) (f : V → V → ℝ) (v w : V) : ℝ :=
  N.u v w - f v w

/-- The arcs of a cycle given by its vertex list `[v₀, v₁, …, v_{l-1}]`: the consecutive pairs
`(v₀, v₁), …, (v_{l-2}, v_{l-1}), (v_{l-1}, v₀)`. -/
def cycleArcs (Γ : List V) : List (V × V) :=
  Γ.zip (Γ.rotate 1)

/-- A residual cycle (p. 876): a simple cycle (nonempty, no repeated vertex) all of whose arcs are
residual arcs, i.e. arcs of `E` with positive residual capacity. -/
def IsResidualCycle (N : CircNetwork V) (f : V → V → ℝ) (Γ : List V) : Prop :=
  Γ ≠ [] ∧ Γ.Nodup ∧ ∀ a ∈ cycleArcs Γ, a ∈ N.E ∧ 0 < resCap N f a.1 a.2

/-- The cost of a cycle: the sum of the costs of its arcs (p. 876). -/
def cycleCost (N : CircNetwork V) (Γ : List V) : ℝ :=
  ((cycleArcs Γ).map (fun a => N.c a.1 a.2)).sum

/-- The mean cost of a cycle: its cost divided by its number of arcs `l = |Γ|` (p. 876). Only
applied to nonempty cycles. -/
noncomputable def meanCost (N : CircNetwork V) (Γ : List V) : ℝ :=
  cycleCost N Γ / (Γ.length : ℝ)

/-- `Γ` is a minimum-mean residual cycle of `f`: a residual cycle whose mean cost is at most the
mean cost of every residual cycle of `f`. -/
def IsMinMeanResidualCycle (N : CircNetwork V) (f : V → V → ℝ) (Γ : List V) : Prop :=
  IsResidualCycle N f Γ ∧ ∀ Γ', IsResidualCycle N f Γ' → meanCost N Γ ≤ meanCost N Γ'

end CycleCanceling.MinMean
```

### 22. DualSSD_Shared_secondPerformance
共 3 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DualSSD.Shared.distFun`　第 0 层，7 篇，全局榜 第 25，另有 3 个文件里有副本（`distFn`、`demandCdf`、`distFun`）
* `DualSSD.Shared.secondPerformance`　第 1 层，3 篇，领域 stochastic-dominance 第 2

```lean
import Mathlib

namespace DualSSD.Shared

open MeasureTheory

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The (right-continuous) cumulative distribution function `F_X(η) = P{X ≤ η}` of a real random
variable `X` on the probability space `(Ω, P)` (Ogryczak–Ruszczyński 2002, §2, p. 61). -/
noncomputable def distFun (P : Measure Ω) (X : Ω → ℝ) (η : ℝ) : ℝ :=
  P.real {ω | X ω ≤ η}

/-- The second performance function (2.1), `F_X^(2)(η) = ∫_{−∞}^η F_X(ξ) dξ`
(Ogryczak–Ruszczyński 2002, §2, p. 62): the area below the distribution function up to `η`,
a Lebesgue (Bochner) integral over `(−∞, η]`. It is finite whenever `E|X| < ∞`; the theorems
that use it all assume `Integrable X P`. -/
noncomputable def secondPerformance (P : Measure Ω) (X : Ω → ℝ) (η : ℝ) : ℝ :=
  ∫ ξ in Set.Iic η, distFun P X ξ

/-- The weak second-degree stochastic dominance relation (2.2) (Ogryczak–Ruszczyński 2002, §2,
p. 62): `X ⪰_SSD Y` iff `F_X^(2)(η) ≤ F_Y^(2)(η)` for all `η ∈ ℝ` (larger outcomes preferred). -/
def SSD (P : Measure Ω) (X Y : Ω → ℝ) : Prop :=
  ∀ η : ℝ, secondPerformance P X η ≤ secondPerformance P Y η

end DualSSD.Shared
```

### 23. ImprovedLinBandits_UCBDelta_armModel
共 6 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ImprovedLinBandits.UCBDelta.bestMean`　第 0 层，30 篇，全局榜 第 27，另有 28 个文件里有副本（`vmax`、`top`、`lamMax`、`rMax`）
* `ImprovedLinBandits.UCBDelta.pullCount`　第 0 层，4 篇，全局榜 第 207，另有 1 个文件里有副本（`pullCount`）

```lean
import Mathlib

namespace ImprovedLinBandits.UCBDelta

/-- `μ_* = max_{1 ≤ i ≤ d} μ_i`, the expected reward of the best arm (Abbasi-Yadkori, Pál,
Szepesvári, NIPS 2011, §6, p. 7). Written as `⨆ i, μ i`, which is the maximum over the finite
type `Fin d` when `0 < d`; every theorem using it assumes `0 < d` (at `d = 0` the value is the
junk `0`). -/
noncomputable def bestMean {d : ℕ} (μ : Fin d → ℝ) : ℝ :=
  ⨆ i, μ i

/-- `Δ_i = μ_* - μ_i`, the gap of arm `i` with respect to the best arm (§6, p. 7). -/
noncomputable def gap {d : ℕ} (μ : Fin d → ℝ) (i : Fin d) : ℝ :=
  bestMean μ - μ i

/-- `N_{i,t}`, the number of rounds among `1, …, t` in which arm `i` was played. Round `s + 1`
plays arm `I (s + 1) ω`; `N_{i,0} = 0`. -/
def pullCount {Ω : Type*} {d : ℕ} (I : ℕ → Ω → Fin d) (i : Fin d) (t : ℕ) (ω : Ω) : ℕ :=
  ((Finset.range t).filter (fun s => I (s + 1) ω = i)).card

/-- `X̄_{i,t}`, the average of the rewards `μ_{I_s} + η_s` received from arm `i` in the rounds
`s ∈ {1, …, t}` with `I_s = i`. When `N_{i,t} = 0` the paper's average is undefined and this
definition returns the junk value `0` (division by zero); every statement using it excludes that
case. -/
noncomputable def empMean {Ω : Type*} {d : ℕ} (μ : Fin d → ℝ) (η : ℕ → Ω → ℝ)
    (I : ℕ → Ω → Fin d) (i : Fin d) (t : ℕ) (ω : Ω) : ℝ :=
  (∑ s ∈ (Finset.range t).filter (fun s => I (s + 1) ω = i), (μ (I (s + 1) ω) + η (s + 1) ω))
    / (pullCount I i t ω : ℝ)

/-- The pseudo-regret `R_n = ∑_{t=1}^n (μ_* - μ_{I_t})` after `n` rounds (§1.2, pp. 2–3, in the
`d`-armed special case of §6, where the decision set is the standard basis). `R_0 = 0`. -/
noncomputable def pseudoRegret {Ω : Type*} {d : ℕ} (μ : Fin d → ℝ) (I : ℕ → Ω → Fin d)
    (n : ℕ) (ω : Ω) : ℝ :=
  ∑ t ∈ Finset.range n, (bestMean μ - μ (I (t + 1) ω))

/-- The confidence width `c_{i,t}` of eq. (3), p. 7, as a function of the pull count
`N = N_{i,t}`:
`√((1 + N) / N² · (1 + 2 log(d (1 + N)^{1/2} / δ)))`.
At `N = 0` the paper's value is `+∞`; here it is the junk value `0` (division by zero), so every
statement using it treats `N = 0` separately. -/
noncomputable def confRadius (d : ℕ) (δ : ℝ) (N : ℕ) : ℝ :=
  Real.sqrt ((1 + (N : ℝ)) / (N : ℝ) ^ 2 *
    (1 + 2 * Real.log ((d : ℝ) * Real.sqrt (1 + (N : ℝ)) / δ)))

end ImprovedLinBandits.UCBDelta
```

### 24. NonconvexSplitting_Shared_LimitingSubdiff
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonconvexSplitting.Shared.IsRegularSubgrad`　第 0 层，15 篇，全局榜 第 36
* `NonconvexSplitting.Shared.LimitingSubdiff`　第 1 层，13 篇，全局榜 第 47

```lean
import Mathlib

open Filter Topology
open scoped InnerProductSpace

namespace NonconvexSplitting.Shared

/-- `v` is a regular (Fréchet) subgradient of the extended-real-valued function `f` at `x`:
`f x < +∞` and, for every `ε > 0`, `f x + ⟪v, z - x⟫ - ε ‖z - x‖ ≤ f z` for all `z` near `x`.
For `f` never equal to `-∞` this is the condition
`liminf_{z → x} (f z - f x - ⟪v, z - x⟫) / ‖z - x‖ ≥ 0` inside (2) of Li–Pong (p. 3). -/
def IsRegularSubgrad {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (x v : X) : Prop :=
  f x ≠ ⊤ ∧ ∀ ε : ℝ, 0 < ε → ∀ᶠ z in 𝓝 x,
    f x + ((⟪v, z - x⟫_ℝ - ε * ‖z - x‖ : ℝ) : EReal) ≤ f z

/-- The limiting subdifferential (2) of Li–Pong (p. 3): `v ∈ ∂f(x)` iff `f x < +∞` and there are
sequences `xs t → x` with `f (xs t) → f x` and `vs t → v`, where each `vs t` is a regular
subgradient of `f` at `xs t`. -/
def LimitingSubdiff {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (x : X) : Set X :=
  {v | f x ≠ ⊤ ∧ ∃ xs vs : ℕ → X,
    Tendsto xs atTop (𝓝 x) ∧ Tendsto (fun t => f (xs t)) atTop (𝓝 (f x)) ∧
    Tendsto vs atTop (𝓝 v) ∧ ∀ t, IsRegularSubgrad f (xs t) (vs t)}

end NonconvexSplitting.Shared
```

### 25. SolutionQuality_SRP_Setting
共 16 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SolutionQuality.SRP.IsIIDSample`　第 0 层，3 篇，领域 stochastic-programming 第 3，另有 2 个文件里有副本（`IsIIDSample`）
* `SolutionQuality.SRP.expectedCost`　第 0 层，4 篇，领域 sample-average-approximation 第 2，另有 2 个文件里有副本（`objective`、`expectedObj`、`expectedCost`）

```lean
import Mathlib

namespace SolutionQuality.SRP

open MeasureTheory ProbabilityTheory Filter

/-- The decision space `ℝ^d` (the paper's `Rⁿ`; the letter `n` is the sample size here). -/
abbrev E (d : ℕ) := EuclideanSpace ℝ (Fin d)

variable {d : ℕ} {Ξ : Type*} [MeasurableSpace Ξ]

/-- Sample mean `f̄_n(x) = (1/n) Σ_{i=1}^n f(x, ξ̃ⁱ)` (p. 5) of the first `n` terms of the
sample path `s`; the paper's `ξ̃ⁱ` is `s (i - 1)`. -/
noncomputable def sampleMean (f : E d → Ξ → ℝ) (s : ℕ → Ξ) (n : ℕ) (x : E d) : ℝ :=
  (1 / (n : ℝ)) * ∑ i ∈ Finset.range n, f x (s i)

/-- The expected cost `E f(x, ξ̃) = ∫ f(x, ξ) dμ(ξ)`, `μ` the distribution of `ξ̃` (p. 1). -/
noncomputable def expectedCost (μ : Measure Ξ) (f : E d → Ξ → ℝ) (x : E d) : ℝ :=
  ∫ s, f x s ∂μ

/-- The optimal value `z* = min_{x ∈ X} E f(x, ξ̃)` of (SP) (p. 1). -/
noncomputable def optValue (μ : Measure Ξ) (f : E d → Ξ → ℝ) (X : Set (E d)) : ℝ :=
  sInf (expectedCost μ f '' X)

/-- The set `X*` of optimal solutions of (SP) (p. 6). -/
def optSet (μ : Measure Ξ) (f : E d → Ξ → ℝ) (X : Set (E d)) : Set (E d) :=
  {x | x ∈ X ∧ ∀ y ∈ X, expectedCost μ f x ≤ expectedCost μ f y}

/-- The optimality gap `μ_x̂ = E f(x̂, ξ̃) − z*` of a candidate solution `x̂` (p. 3). -/
noncomputable def optGap (μ : Measure Ξ) (f : E d → Ξ → ℝ) (X : Set (E d)) (xhat : E d) : ℝ :=
  expectedCost μ f xhat - optValue μ f X

/-- The optimal value `z*_n = min_{x ∈ X} (1/n) Σ_{i=1}^n f(x, ξ̃ⁱ)` of (SP_n) (p. 2). -/
noncomputable def saaValue (f : E d → Ξ → ℝ) (X : Set (E d)) (s : ℕ → Ξ) (n : ℕ) : ℝ :=
  sInf ((fun x => sampleMean f s n x) '' X)

/-- The gap estimator `G_n(x̂) = f̄_n(x̂) − z*_n` of (2) (p. 4), on the sample path `s`. -/
noncomputable def gapEstimate (f : E d → Ξ → ℝ) (X : Set (E d)) (xhat : E d) (s : ℕ → Ξ)
    (n : ℕ) : ℝ :=
  sampleMean f s n xhat - saaValue f X s n

/-- The sample variance
`s²_n(x) = (1/(n−1)) Σ_{i=1}^n [(f(x̂, ξ̃ⁱ) − f(x, ξ̃ⁱ)) − (f̄_n(x̂) − f̄_n(x))]²` (p. 5). -/
noncomputable def sampleVar (f : E d → Ξ → ℝ) (xhat : E d) (s : ℕ → Ξ) (n : ℕ) (x : E d) : ℝ :=
  (1 / ((n : ℝ) - 1)) * ∑ i ∈ Finset.range n,
    ((f xhat (s i) - f x (s i)) - (sampleMean f s n xhat - sampleMean f s n x)) ^ 2

/-- The variance `σ²_x̂(x) = var[f(x̂, ξ̃) − f(x, ξ̃)]` (p. 5). -/
noncomputable def gapVar (μ : Measure Ξ) (f : E d → Ξ → ℝ) (xhat x : E d) : ℝ :=
  variance (fun s => f xhat s - f x s) μ

/-- The standing assumptions (A1)–(A3) of the paper (p. 2):
(A1) `f(·, ξ̃)` is continuous on `X`, w.p.1;
(A2) `E sup_{x ∈ X} f²(x, ξ̃) < ∞`, stated as: `ξ ↦ sup_{x∈X} f(x, ξ)²` has an integrable
majorant `g`;
(A3) `X ≠ ∅` and `X` is compact. -/
structure Assumptions (μ : Measure Ξ) (f : E d → Ξ → ℝ) (X : Set (E d)) : Prop where
  A1 : ∀ᵐ s ∂μ, ContinuousOn (fun x => f x s) X
  A2 : ∃ g : Ξ → ℝ, Integrable g μ ∧ ∀ᵐ s ∂μ, ∀ x ∈ X, f x s ^ 2 ≤ g s
  A3 : X.Nonempty ∧ IsCompact X

/-- `ξ 0, ξ 1, ξ 2, …` (the paper's `ξ̃¹, ξ̃², …`) are i.i.d. random vectors on `(Ω, P)`,
each distributed as `ξ̃`, i.e. with law `μ`. -/
def IsIIDSample {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (μ : Measure Ξ)
    (ξ : ℕ → Ω → Ξ) : Prop :=
  (∀ i, Measurable (ξ i)) ∧ iIndepFun ξ P ∧ ∀ i, P.map (ξ i) = μ

/-- `x*_n` is a (measurable) optimal solution of (SP_n) built on the first sample
`ξ̃¹, …, ξ̃ⁿ` (the Lean `ξ 0, …, ξ (n-1)`), almost surely, for every `n`. -/
def IsSAAMinimizerSeq {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : E d → Ξ → ℝ)
    (X : Set (E d)) (ξ : ℕ → Ω → Ξ) (xn : ℕ → Ω → E d) : Prop :=
  (∀ n, Measurable (xn n)) ∧
    ∀ n, ∀ᵐ ω ∂P, xn n ω ∈ X ∧
      ∀ y ∈ X, sampleMean f (fun i => ξ i ω) n (xn n ω) ≤ sampleMean f (fun i => ξ i ω) n y

/-- `x²*_n` is a (measurable) optimal solution of (SP_n) built on the second sample
`ξ̃^{n+1}, …, ξ̃^{2n}` (the Lean `ξ n, …, ξ (2n-1)`), almost surely, for every `n`
(I2RP step 3′.2, p. 9; A2RP, p. 10). -/
def IsSAAMinimizerSeq₂ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : E d → Ξ → ℝ)
    (X : Set (E d)) (ξ : ℕ → Ω → Ξ) (xn₂ : ℕ → Ω → E d) : Prop :=
```
（后面还有 19 行没有显示）

### 26. CrowdContest_Pooling_Density
共 6 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CrowdContest.Pooling.cdf`　第 0 层，8 篇，领域 newsvendor 第 2，另有 6 个文件里有副本（`cdfOf`、`noiseCDF`、`demandCDF`、`cdf`）
* `CrowdContest.Pooling.IsDensity`　第 0 层，5 篇，全局榜 第 202，另有 3 个文件里有副本（`IsDensity`）

```lean
import Mathlib
import Definitions.Def_LogConcaveOn

open MeasureTheory

namespace CrowdContest.Pooling

/-- `φ : ℝ → ℝ` is a probability density on `ℝ`: measurable, nonnegative, with total
(Lebesgue) integral `1`. Since a non-integrable function has Bochner integral `0`, the condition
`∫ φ = 1` forces `φ` to be integrable. -/
def IsDensity (φ : ℝ → ℝ) : Prop :=
  Measurable φ ∧ (∀ x, 0 ≤ φ x) ∧ ∫ x, φ x = 1

/-- The standing distributional assumption of Hu & Wang (§3, p. 12): the random factor has a
density `ψ` that is symmetric about `0` and log-concave. Log-concavity is the published
`ConvexOptimization.LogConcaveOn` in its power form `ψ x ^ a * ψ y ^ b ≤ ψ (a x + b y)`, which
allows `ψ` to vanish. -/
def IsSymLogConcaveDensity (ψ : ℝ → ℝ) : Prop :=
  IsDensity ψ ∧ (∀ x, ψ (-x) = ψ x) ∧ ConvexOptimization.LogConcaveOn Set.univ ψ

/-- The cumulative distribution function `Ψ(x) = ∫_{(-∞, x]} ψ` of the density `ψ`. -/
noncomputable def cdf (ψ : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∫ t in Set.Iic x, ψ t

/-- The convolution `ψ°(x) = ∫ ψ(t) ψ(x - t) dt`: the density of `ξ¹ + ξ²` for independent
`ξ¹, ξ²` with common density `ψ`. Its cdf is `Ψ° = cdf (convDensity ψ)`. -/
noncomputable def convDensity (ψ : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∫ t, ψ t * ψ (x - t)

/-- The (left-continuous) quantile function `F⁻¹(u) = inf {x | u ≤ F x}` of a distribution
function `F`. For a cdf `F` and `u ∈ (0,1)` the set is nonempty and bounded below; at `u ∉ (0,1)`
the value is a junk value and is never used. -/
noncomputable def quantile (F : ℝ → ℝ) (u : ℝ) : ℝ :=
  sInf {x : ℝ | u ≤ F x}

/-- The expected value of the largest of `n` independent draws from the density `ψ`, written
through the density `n Ψ^{n-1} ψ` of the maximum:
`E(ξ_(n)) = ∫ ξ n Ψ(ξ)^{n-1} ψ(ξ) dξ` (first expression of (A.4), Hu & Wang, OA p. 2). -/
noncomputable def expMax (ψ : ℝ → ℝ) (n : ℕ) : ℝ :=
  ∫ ξ, ξ * (n : ℝ) * cdf ψ ξ ^ (n - 1) * ψ ξ

end CrowdContest.Pooling
```

### 27. MoreauProx_Characterization_GammaZero
共 4 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MoreauProx.Characterization.conj`　第 0 层，8 篇，领域 convex-analysis 第 3，另有 4 个文件里有副本（`conj`）
* `MoreauProx.Characterization.GammaZero`　第 1 层，8 篇，全局榜 第 133，另有 2 个文件里有副本（`IsProperConvexLSC`、`IsGammaZero`、`GammaZero`）

```lean
import Mathlib
open scoped InnerProductSpace

namespace MoreauProx.Characterization

/-- Convexity of a function `φ : H → ]−∞, +∞]` (encoded in `EReal`): its epigraph
`{(x, t) ∈ H × ℝ | φ x ≤ t}` is a convex subset of `H × ℝ`. For functions that never take the
value `⊥` this is the usual convexity inequality with the conventions of `]−∞, +∞]`. -/
def EConvex {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (φ : H → EReal) : Prop :=
  Convex ℝ {p : H × ℝ | φ p.1 ≤ ((p.2 : ℝ) : EReal)}

/-- Moreau §2.a: `Γ₀(H)`, the functions `H → ]−∞, +∞]` that are convex and lower semicontinuous
and not identically `+∞` (the paper's stated equivalent of "upper envelope of a nonempty family
of continuous affine functions, other than the constants ±∞"). -/
def GammaZero {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) : Prop :=
  (∀ x, f x ≠ ⊥) ∧ (∃ x, f x ≠ ⊤) ∧ EConvex f ∧ LowerSemicontinuous f

/-- Moreau (2.2): the dual (conjugate) function `g(y) = sup_{x ∈ H} [(x | y) − f(x)]`,
computed in `EReal` (where `a − ⊤ = ⊥`, so points with `f x = +∞` contribute nothing). -/
noncomputable def conj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) (y : H) : EReal :=
  ⨆ x : H, ((⟪x, y⟫_ℝ : ℝ) : EReal) - f x

/-- Moreau §2.c: `y` is a subgradient of `φ` at `z` when `φ z` is finite and the continuous
affine function `u ↦ (u − z | y) + φ(z)` minorizes `φ` (an affine minorant exact at `z`).
`subgrad φ z` is the set `∂φ(z)`. -/
def subgrad {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (φ : H → EReal) (z : H) : Set H :=
  {y | φ z ≠ ⊥ ∧ φ z ≠ ⊤ ∧ ∀ u : H, φ z + ((⟪u - z, y⟫_ℝ : ℝ) : EReal) ≤ φ u}

end MoreauProx.Characterization
```

### 28. CongestionPoA_AsymSum_Model
共 7 个声明，6 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CongestionPoA.AsymSum.CongestionGame`　第 0 层，4 篇，全局榜 第 64，另有 2 个文件里有副本（`CongestionGame`）
* `CongestionPoA.AsymSum.load`　第 0 层，5 篇，全局榜 第 204，另有 3 个文件里有副本（`load`、`multiplicity`）

```lean
import Mathlib

namespace CongestionPoA.AsymSum

/-- Christodoulou and Koutsoupias, *The Price of Anarchy of Finite Congestion Games*, STOC 2005,
PDF p. 2, Sect. 2: a (finite) congestion game `(N, E, (Σᵢ)_{i∈N}, (f_e)_{e∈E})` on players `ι` and
facilities `E`.

**Formalization Note.** The printed tuple indexes the latencies by `e ∈ M` and calls `f_e` the latency
"associated with facility j"; both are misprints for `e ∈ E`, facility `e`. Latencies are real-valued
functions of the (natural-number) number of users. -/
structure CongestionGame (ι : Type*) (E : Type*) where
  /-- `Σᵢ ⊆ 2^E`: the pure strategies of player `i`, each a set of facilities. -/
  strategies : ι → Finset (Finset E)
  /-- `f_e`: the latency (cost) of facility `e` as a function of its number of users. -/
  latency : E → ℕ → ℝ

variable {ι E : Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

/-- `n_e(A)` (Sect. 2, PDF p. 2): the number of players using facility `e` in the profile `A`. -/
def load (A : ι → Finset E) (e : E) : ℕ := (Finset.univ.filter (fun i => e ∈ A i)).card

/-- The cost of player `i` in the profile `A` (Sect. 2, PDF p. 2):
`cᵢ(A) = Σ_{e∈Aᵢ} f_e(n_e(A))`. -/
noncomputable def cost (G : CongestionGame ι E) (A : ι → Finset E) (i : ι) : ℝ :=
  ∑ e ∈ A i, G.latency e (load A e)

/-- `A` is a pure strategy profile of `G` (Sect. 2, PDF p. 2): `Aᵢ ∈ Σᵢ` for every player `i`. -/
def IsProfile (G : CongestionGame ι E) (A : ι → Finset E) : Prop := ∀ i, A i ∈ G.strategies i

/-- Pure Nash equilibrium (Sect. 2, PDF p. 2): `A` is a pure strategy profile and
`∀ i ∈ N, ∀ S ∈ Σᵢ, cᵢ(A) ≤ cᵢ(A₋ᵢ, S)`, where `(A₋ᵢ, S)` is `A` with `Aᵢ` replaced by `S`.

**Formalization Note.** This is the cost form of the paper; it is the same notion as the payoff-form
`AGT.IsPureNash` of `agt_games` with strategy types `↥(G.strategies i)` and payoffs `u i A = −cᵢ(A)`. -/
def IsPureNash (G : CongestionGame ι E) (A : ι → Finset E) : Prop :=
  IsProfile G A ∧ ∀ i, ∀ S ∈ G.strategies i, cost G A i ≤ cost G (Function.update A i S) i

/-- The social cost `SUM(A) = Σ_{i∈N} cᵢ(A)` (Sect. 2, PDF p. 2): the sum of the players' costs,
`N` times the average social cost. -/
noncomputable def sumCost (G : CongestionGame ι E) (A : ι → Finset E) : ℝ := ∑ i, cost G A i

/-- Linear latencies (Sect. 2, PDF p. 2; §1.1, PDF p. 1): every facility has a latency
`f_e(k) = a_e·k + b_e` with nonnegative constants `a_e` and `b_e`. -/
def IsLinear (G : CongestionGame ι E) : Prop :=
  ∃ a b : E → ℝ, (∀ e, 0 ≤ a e) ∧ (∀ e, 0 ≤ b e) ∧ ∀ e k, G.latency e k = a e * k + b e

end CongestionPoA.AsymSum
```

### 29. LittleCharity_MMS_Setting
共 3 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LittleCharity.MMS.mms`　第 0 层，4 篇，领域 fair-division 第 1
* `LittleCharity.MMS.IsAdditive`　第 0 层，4 篇，领域 fair-division 第 2

```lean
import Mathlib
import Definitions.Def_LittleCharity_EFX_Setting

namespace LittleCharity.MMS

/-- Additive valuations (p. 3): `v_i(S) = ∑_{g ∈ S} v_i({g})`, with values in `ℝ≥0`
(p. 3, `v_i : 2^M → ℝ≥0`). Agent `i` values bundle `S` at `v i S`. -/
def IsAdditive {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ) : Prop :=
  (∀ i S, v i S = ∑ g ∈ S, v i {g}) ∧ ∀ i S, 0 ≤ v i S

/-- Envy-free up to any good (p. 3, property 1): for any two agents `i, j`,
`v_i(X_i) ≥ v_i(X_j \ {g})` for every `g ∈ X_j`. -/
def IsEFX {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Prop :=
  LittleCharity.EFX.IsEFX v X

open Classical in

/-- The maximin share of a finite set `S` partitioned into `k` labelled bundles (p. 4).
Statements using this definition require `0 < k`. -/
noncomputable def mms {m : ℕ} (w : Finset (Fin m) → ℝ) (k : ℕ)
    (S : Finset (Fin m)) : ℝ :=
  ⨆ f : Fin m → Fin k, ⨅ j : Fin k, w (S.filter (fun g => f g = j))

end LittleCharity.MMS
```

### 30. NonconvexSplitting_ADMMKL_KLProperty
共 4 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonconvexSplitting.ADMMKL.IsDesingularizer`　第 0 层，6 篇，领域 nonconvex-optimization 第 4
* `NonconvexSplitting.ADMMKL.KLIneq`　第 2 层，5 篇，领域 nonconvex-optimization 第 5

```lean
import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions
import Definitions.Def_NonconvexSplitting_Shared_LimitingSubdiff
open NonconvexSplitting.Shared

open Filter Topology

namespace NonconvexSplitting.ADMMKL

/-- Condition (ii) of Definition 1 of Li–Pong (p. 5) for given `η`, `V`, `φ`: for every `x ∈ V`
with `f(x̂) < f(x) < f(x̂) + η` and every `v ∈ ∂f(x)` (limiting subdifferential),
`φ'(f(x) - f(x̂)) ‖v‖ ≥ 1`. Quantifying over all `v ∈ ∂f(x)` is the inequality
`φ'(f(x) - f(x̂)) dist(0, ∂f(x)) ≥ 1` with the convention `dist(0, ∅) = +∞`.
Under the two strict bounds `f(x) - f(x̂)` is a finite real number in `(0, η)`. -/
def KLIneq {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (xhat : X) (η : ℝ) (V : Set X) (φ : ℝ → ℝ) : Prop :=
  ∀ x ∈ V, f xhat < f x → f x < f xhat + (η : EReal) →
    ∀ v ∈ LimitingSubdiff f x, 1 ≤ deriv φ (f x - f xhat).toReal * ‖v‖

/-- Condition (i) of Definition 1 of Li–Pong (pp. 4–5) on the desingularizing function:
`φ : [0, η) → ℝ₊` is continuous and concave, `φ(0) = 0`, and `φ` is continuously
differentiable on `(0, η)` with positive derivative. (Values of `φ` outside `[0, η)` are
irrelevant.) -/
def IsDesingularizer (η : ℝ) (φ : ℝ → ℝ) : Prop :=
  ContinuousOn φ (Set.Ico 0 η) ∧ ConcaveOn ℝ (Set.Ico 0 η) φ ∧
    (∀ s ∈ Set.Ico 0 η, 0 ≤ φ s) ∧ φ 0 = 0 ∧
    ContDiffOn ℝ 1 φ (Set.Ioo 0 η) ∧ ∀ s ∈ Set.Ioo 0 η, 0 < deriv φ s

/-- The Kurdyka–Łojasiewicz (KL) property of `f` at `x̂` (Definition 1 of Li–Pong, pp. 4–5):
there are `η > 0`, a neighbourhood `V` of `x̂` and a function `φ` satisfying (i) such that (ii)
holds. The definition is used at points `x̂ ∈ dom ∂f`. -/
def HasKLProperty {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (xhat : X) : Prop :=
  ∃ η : ℝ, 0 < η ∧ ∃ V ∈ 𝓝 xhat, ∃ φ : ℝ → ℝ, IsDesingularizer η φ ∧ KLIneq f xhat η V φ

/-- A KL function (Definition 1 of Li–Pong, p. 5): a proper closed (lower semicontinuous)
function with values in `(-∞, +∞]` that has the KL property at every point of
`dom ∂f = {x | ∂f(x) ≠ ∅}`. -/
def IsKLFunction {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) : Prop :=
  IsProperFn f ∧ LowerSemicontinuous f ∧
    ∀ xhat, (LimitingSubdiff f xhat).Nonempty → HasKLProperty f xhat

end NonconvexSplitting.ADMMKL
```

### 31. ServiceParts_StockLevels_Basic
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ServiceParts.StockLevels.poissonPmf`　第 0 层，11 篇，全局榜 第 84，另有 9 个文件里有副本（`poissonPmf`、`poissonProb`、`poissonWeight`、`poissonPMF`）
* `ServiceParts.StockLevels.fdiff`　第 0 层，4 篇，全局榜 第 97，另有 4 个文件里有副本（`delta`、`fdiff`、`Delta`、`fdiff2`）

```lean
import Mathlib
import Definitions.Def_ServiceParts_Palm_CompoundResupplySystem

namespace ServiceParts.StockLevels

/-- First forward difference of a function on the stock levels `s = 0, 1, …`:
`Δf(s) = f(s + 1) - f(s)` (Muckstadt 2005, p. 53). -/
def fdiff (f : ℕ → ℝ) (s : ℕ) : ℝ := f (s + 1) - f s

/-- Second forward difference `Δ²f(s) = Δf(s + 1) - Δf(s)` (Muckstadt 2005, p. 53). -/
def fdiff2 (f : ℕ → ℝ) (s : ℕ) : ℝ := fdiff f (s + 1) - fdiff f s

/-- The Poisson probability `e^{-a} a^x / x!` of the value `x` for mean `a`
(Muckstadt 2005, p. 52: `p(x|λτ̄)` for simple Poisson demand, with `a = λτ̄`). -/
noncomputable def poissonPmf (a : ℝ) (x : ℕ) : ℝ :=
  Real.exp (-a) * a ^ x / (x.factorial : ℝ)

/-- The fill rate under simple Poisson demand, `F(s) = Σ_{x < s} p(x|a)`
(Muckstadt 2005, p. 52), for stock level `s` and mean lead-time demand `a = λτ̄`. -/
noncomputable def poissonFillRate (a : ℝ) (s : ℕ) : ℝ :=
  ∑ x ∈ Finset.range s, poissonPmf a x

end ServiceParts.StockLevels
```

### 32. BellWilliams2001_ThresholdPolicy_LargeDeviation
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BellWilliams2001.ThresholdPolicy.logMGF`　第 0 层，5 篇，领域 large-deviations 第 1
* `BellWilliams2001.ThresholdPolicy.legendre`　第 0 层，9 篇，全局榜 第 168，另有 4 个文件里有副本（`conj`、`legendre`）

```lean
import Mathlib

open MeasureTheory
open scoped ENNReal

namespace BellWilliams2001.ThresholdPolicy

/-!
Bell and Williams (2001), Appendix A, (177) and (182) (p. 644): the cumulant generating function
and its Legendre–Fenchel transform, both with values in the extended reals.
-/

/-- `Λ(l) = log E[e^{l ζ}]` (177), with values in `(−∞, ∞]`: the expectation is a lower Lebesgue
integral in `[0,∞]` and `ENNReal.log ⊤ = ⊤`, so `Λ(l) = +∞` off the domain of the moment
generating function instead of a junk value. -/
noncomputable def logMGF {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ζ : Ω → ℝ) (l : ℝ) :
    EReal :=
  ENNReal.log (∫⁻ ω, ENNReal.ofReal (Real.exp (l * ζ ω)) ∂P)

/-- The Legendre–Fenchel transform `Λ*(x) = sup_{l ∈ ℝ} (l x − Λ(l))` (182), computed in `EReal`
(so `Λ*(x) ∈ [0, ∞]` may be `+∞`). -/
noncomputable def legendre (Λ : ℝ → EReal) (x : ℝ) : EReal :=
  ⨆ l : ℝ, ((l * x : ℝ) : EReal) - Λ l

end BellWilliams2001.ThresholdPolicy
```

### 33. NonsmoothNewton_Shared_clarkeJac
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonsmoothNewton.Shared.bJac`　第 0 层，3 篇，全局榜 第 102，另有 1 个文件里有副本（`bJac`）
* `NonsmoothNewton.Shared.clarkeJac`　第 1 层，3 篇，全局榜 第 139，另有 1 个文件里有副本（`clarkeJac`）

```lean
import Mathlib
open Filter Topology

namespace NonsmoothNewton.Shared

/-- The B-limit set of Qi–Sun (1993), p. 354: all limits `V = lim_i JF(x_i)` of Fréchet
derivatives along sequences `x_i → x` of points `x_i ∈ D_F` where `F` is differentiable. -/
def bJac {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x : E) : Set (E →L[ℝ] G) :=
  {V | ∃ u : ℕ → E, Tendsto u atTop (𝓝 x) ∧ (∀ k, DifferentiableAt ℝ F (u k)) ∧
    Tendsto (fun k => fderiv ℝ F (u k)) atTop (𝓝 V)}

/-- Clarke's generalized Jacobian, Qi–Sun (1993), Eq. (2.1), p. 354:
`∂F(x) = co { lim_{x_i → x, x_i ∈ D_F} JF(x_i) }`, the convex hull of the B-limit set. -/
def clarkeJac {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x : E) : Set (E →L[ℝ] G) :=
  convexHull ℝ (bJac F x)

end NonsmoothNewton.Shared
```

### 34. StochasticProg_Multistage_Tree
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StochasticProg.Multistage.Tree`　第 0 层，4 篇，全局榜 第 125，另有 1 个文件里有副本（`Tree`）
* `StochasticProg.Multistage.Tree.children`　第 1 层，4 篇，全局榜 第 239，另有 1 个文件里有副本（`children`）

```lean
import Mathlib

namespace StochasticProg.Multistage

/-- A finite scenario tree with `H` stages (Birge & Louveaux Ch. 6, p. 267: "for every stage
`t = 1,...,H` and each scenario at that stage, `k = 1,...,K^t`"). Stages are `Fin H`
(book's `t = 1` is `stage = 0` here). `Node` collects every scenario at every stage into one
finite type, `stage` reports which stage a node belongs to, and `anc` is the book's ancestor
map `a(k)` (p. 288: "`a(k)` is the ancestor scenario of `k` at stage `t-1`"), required only to
raise `stage` by one when applied to a non-root node; its value at the root is never used. A
single distinguished `root` realizes the book's "`j = K^1 = 1`" (p. 289: at `t = 2` there is
exactly one scenario at `t - 1 = 1`). Stage comparisons are stated on `.val : ℕ` throughout to
avoid needing a `Fin H` literal/successor instance that would otherwise require `H ≠ 0`. -/
structure Tree (H : ℕ) where
  Node : Type
  fintypeNode : Fintype Node
  decEqNode : DecidableEq Node
  stage : Node → Fin H
  anc : Node → Node
  anc_stage : ∀ j : Node, (stage j).val ≠ 0 → (stage (anc j)).val + 1 = (stage j).val
  root : Node
  root_stage : (stage root).val = 0
  root_unique : ∀ j : Node, (stage j).val = 0 → j = root

variable {H : ℕ} (T : Tree H)

instance : Fintype T.Node := T.fintypeNode
instance : DecidableEq T.Node := T.decEqNode

/-- The period-`t+1` descendants of a scenario `j` at period `t`, `D^{t+1}(j)` (p. 288). -/
def Tree.children (j : T.Node) : Finset T.Node :=
  Finset.univ.filter (fun k => (T.stage k).val = (T.stage j).val + 1 ∧ T.anc k = j)

end StochasticProg.Multistage
```

### 35. ThreeOpSplitting_ConvexRates_Problem
共 4 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ThreeOpSplitting.ConvexRates.IsProperClosedConvex`　第 0 层，9 篇，全局榜 第 128，另有 1 个文件里有副本（`IsProperClosedConvex`）
* `ThreeOpSplitting.ConvexRates.IsProx`　第 0 层，6 篇，全局榜 第 184

```lean
import Mathlib

open InnerProductSpace

namespace ThreeOpSplitting.ConvexRates

/-- `f : H → (-∞, +∞]` is closed, proper and convex: it never takes the value `-∞`, it is finite
somewhere, it is lower semicontinuous (closed), and its epigraph `{(x, t) | f x ≤ t}` is convex. -/
def IsProperClosedConvex {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) : Prop :=
  (∀ x : H, f x ≠ ⊥) ∧ (∃ x : H, f x ≠ ⊤) ∧ LowerSemicontinuous f ∧
    Convex ℝ {p : H × ℝ | f p.1 ≤ (p.2 : EReal)}

/-- `P` is (a choice of) the proximal map `prox_{γf}`: for every `x`, `P x` minimises
`y ↦ f y + ‖y - x‖² / (2γ)`. For `f` closed, proper, convex and `γ > 0` the minimiser exists and
is unique, so `P` is then determined. -/
def IsProx {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (γ : ℝ) (f : H → EReal) (P : H → H) : Prop :=
  ∀ x y : H, f (P x) + ((‖P x - x‖ ^ 2 / (2 * γ) : ℝ) : EReal) ≤
    f y + ((‖y - x‖ ^ 2 / (2 * γ) : ℝ) : EReal)

/-- `h : H → ℝ` is convex and differentiable and its gradient `∇h` is `β⁻¹`-Lipschitz. -/
def IsSmoothConvex {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (β : ℝ) (h : H → ℝ) : Prop :=
  ConvexOn ℝ Set.univ h ∧ Differentiable ℝ h ∧
    ∀ x y : H, ‖gradient h x - gradient h y‖ ≤ β⁻¹ * ‖x - y‖

/-- The objective `(f + g + h)(x)` of problem (3.1), valued in `(-∞, +∞]`. -/
noncomputable def objective {H : Type*} (f g : H → EReal) (h : H → ℝ) (x : H) : EReal :=
  f x + g x + (h x : EReal)

end ThreeOpSplitting.ConvexRates
```

### 36. CookPvsNP_defs
共 23 个声明，16 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CookPvsNP.Cfg`　第 0 层，15 篇，领域 scheduling 第 5
* `CookPvsNP.PolyTimeComputable`　第 0 层，15 篇，领域 scheduling 第 6

```lean
import Mathlib

/-!
# The P versus NP problem, following S. Cook's Clay Mathematics Institute statement

Definitions for the mission draft. Everything follows S. Cook, *The P versus NP problem*
(official Clay problem description): the one-tape Turing machine of the Appendix, the class `P`
(§1), checking relations and the class `NP` (§1), `coNP` (§2), polynomial-time many-one
reducibility (Definition 3), NP-completeness (Definition 4), and the language Satisfiability (§2),
here in its conjunctive-normal-form version.

Conventions:
* A string over an alphabet `Sym` is a `List Sym`; a language is a `Set (List Sym)`.
* The blank symbol is represented by `none : Option Γ`; the full tape alphabet of a machine whose
  non-blank symbols are `Γ` is `Option Γ`, so the blank is automatically distinct from every input
  symbol.
-/

namespace CookPvsNP

/-- A language over the alphabet `Sym`: a set of finite strings over `Sym`. -/
abbrev Lang (Sym : Type) : Type := Set (List Sym)

/-- Head movements of a Turing machine: one square to the left (`-1`) or right (`+1`). -/
inductive Move where
  | left
  | right
  deriving DecidableEq

/-- A (deterministic, one-tape) Turing machine in the sense of Cook's Appendix, with non-blank tape
symbols `Γ` (the full tape alphabet is `Option Γ`, where `none` is the blank symbol `b`).
It has a finite state set `Q` with three special states `q₀`, `qaccept`, `qreject`
(the latter two distinct) and a transition function `δ`. The value of `δ` on the two halting
states is never used. -/
structure TM (Γ : Type) where
  /-- The finite set of states. -/
  Q : Type
  [finQ : Fintype Q]
  [decQ : DecidableEq Q]
  /-- The initial state. -/
  q₀ : Q
  /-- The accepting state. -/
  qaccept : Q
  /-- The rejecting state. -/
  qreject : Q
  accept_ne_reject : qaccept ≠ qreject
  /-- The transition function: `δ q s = (q', s', h)` means: in state `q` scanning `s`, print `s'`,
  move the head in direction `h`, and enter state `q'`. -/
  δ : Q → Option Γ → Q × Option Γ × Move

attribute [instance] TM.finQ TM.decQ

/-- A configuration `x q y` of a machine (Cook's Appendix): the state `q`, the tape contents `x`
to the left of the head (stored in reverse order, nearest square first), the scanned symbol
(the first symbol of `y`), and the rest of `y` to the right of the head. -/
structure Cfg (Γ Q : Type) where
  state : Q
  left : List (Option Γ)
  head : Option Γ
  right : List (Option Γ)

namespace TM

variable {Γ : Type} (M : TM Γ)

/-- A configuration is halting if its state is `qaccept` or `qreject`. -/
def IsHalting (c : Cfg Γ M.Q) : Prop := c.state = M.qaccept ∨ c.state = M.qreject

instance (c : Cfg Γ M.Q) : Decidable (M.IsHalting c) := by
  unfold IsHalting; infer_instance

/-- One computation step `C → C'` (the four cases of Cook's Appendix); halting configurations are
left unchanged. -/
def step (c : Cfg Γ M.Q) : Cfg Γ M.Q :=
  if M.IsHalting c then c else
    match M.δ c.state c.head with
    | (q', s', Move.right) =>
        { state := q', left := s' :: c.left, head := c.right.headD none, right := c.right.tail }
    | (q', s', Move.left) =>
        match c.left with
```
（后面还有 113 行没有显示）

### 37. ClarkeGradients_Shared_generalizedGradient
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ClarkeGradients.Shared.generalizedGradient`　第 1 层，4 篇，全局榜 第 162
* `ClarkeGradients.Shared.gradientLimits`　第 0 层，4 篇，全局榜 第 195

```lean
import Mathlib

open Filter Topology

namespace ClarkeGradients.Shared

/-- The set of limits `lim ∇f(x + hᵢ)` of Clarke (1975), Definition (1.1): all `ζ` such that
for some sequence `hᵢ → 0`, `f` is differentiable at every `x + hᵢ` and `∇f(x + hᵢ) → ζ`. -/
def gradientLimits {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x : EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  {ζ | ∃ h : ℕ → EuclideanSpace ℝ (Fin n), Tendsto h atTop (𝓝 0) ∧
    (∀ i, DifferentiableAt ℝ f (x + h i)) ∧
    Tendsto (fun i => gradient f (x + h i)) atTop (𝓝 ζ)}

/-- Clarke (1975), Definition (1.1): the *generalized gradient* `∂f(x)` is the convex hull of
the set of limits of the form `lim ∇f(x + hᵢ)`, where `hᵢ → 0`. -/
def generalizedGradient {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x : EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  convexHull ℝ (gradientLimits f x)

end ClarkeGradients.Shared
```

### 38. DiscountedDP_Stationary_Model
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DiscountedDP.Stationary.Hist`　第 0 层，4 篇，全局榜 第 170，另有 5 个文件里有副本（`Hist`、`History`）
* `DiscountedDP.Stationary.IsBM`　第 0 层，3 篇，全局榜 第 263，另有 2 个文件里有副本（`IsBM`、`IsBddPayoff`）

```lean
import Mathlib

namespace DiscountedDP.Stationary

open MeasureTheory ProbabilityTheory

/-- Blackwell's discounted dynamic programming data (Section 3, p. 228).
The state and action types are supplied with nonempty standard Borel structures in statements. -/
structure Problem (S A : Type*) [MeasurableSpace S] [StandardBorelSpace S] [Nonempty S]
    [MeasurableSpace A] [StandardBorelSpace A] [Nonempty A] where
  q : Kernel (S × A) S
  q_markov : IsMarkovKernel q
  r : S × A × S → ℝ
  r_measurable : Measurable r
  r_bounded : ∃ C : ℝ, ∀ x, |r x| ≤ C
  β : ℝ
  β_nonneg : 0 ≤ β
  β_lt_one : β < 1

/-- The history before decision `n+1`: `n` completed state-action pairs and
the current state. The first decision has history `Hist S A 0`. -/
def Hist (S A : Type*) (n : ℕ) := (Fin n → S × A) × S

instance instMeasurableSpaceHist {S A : Type*} [MeasurableSpace S]
    [MeasurableSpace A] (n : ℕ) : MeasurableSpace (Hist S A n) :=
  inferInstanceAs (MeasurableSpace ((Fin n → S × A) × S))

/-- A randomized history-dependent plan: one probability kernel per decision. -/
structure Plan {S A : Type*} [MeasurableSpace S] [MeasurableSpace A] where
  κ : (n : ℕ) → Kernel (Hist S A n) A
  κ_markov : ∀ n, IsMarkovKernel (κ n)

/-- A non-randomized Markov plan, given by measurable state-to-action rules. -/
def MarkovPlan (S A : Type*) [MeasurableSpace S] [MeasurableSpace A] :=
  ℕ → {f : S → A // Measurable f}

/-- A bounded Borel (measurable) real-valued function. -/
def IsBM {S : Type*} [MeasurableSpace S] (u : S → ℝ) : Prop :=
  Measurable u ∧ ∃ C : ℝ, ∀ s, |u s| ≤ C

end DiscountedDP.Stationary
```

### 39. OfflineStochMatch_Attenuation_Setting
共 21 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OfflineStochMatch.Attenuation.bern`　第 0 层，14 篇，全局榜 第 183，另有 15 个文件里有副本（`bern`、`prior`、`binaryCoinMass`、`bitW`）
* `OfflineStochMatch.Attenuation.expAtt`　第 0 层，3 篇，全局榜 第 225，另有 3 个文件里有副本（`expAtt`、`bondPrice`、`decayRatio`）

```lean
import Mathlib
import Definitions.Def_EdmondsMatching65_Polyhedron_Graph

namespace OfflineStochMatch.Attenuation



/-- The weight of the outcome `b` of a Bernoulli coin with success probability `q`:
`q` if `b = true`, `1 - q` if `b = false`. -/
def bern (q : ℝ) (b : Bool) : ℝ := if b then q else 1 - q

/-- The probability weight of a joint outcome `c` of independent Bernoulli coins with success
probabilities `q i`: the product `∏ i, bern (q i) (c i)`. -/
def coinWeight {ι : Type*} [Fintype ι] (q : ι → ℝ) (c : ι → Bool) : ℝ :=
  ∏ i, bern (q i) (c i)

variable {V E : Type} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

/-- `δ(v)`, the set of edges incident to the vertex `v` (§2, p. 7). -/
def incident (G : EdmondsMatching65.Polyhedron.Graph V E) (v : V) : Finset E :=
  Finset.univ.filter (fun f => v ∈ G.ends f)

/-- Feasibility of `y` for LP (3) (p. 7), with `z_e = y_e p_e` (3d) substituted:
(3c) `0 ≤ y_e ≤ 1`; (3a) `∑_{e ∈ δ(v)} y_e p_e ≤ 1`; (3b) `∑_{e ∈ δ(v)} y_e ≤ t_v`, which
imposes nothing when `t_v = ∞`. -/
def LPFeasible (G : EdmondsMatching65.Polyhedron.Graph V E) (p : E → ℝ) (t : V → ℕ∞) (y : E → ℝ) : Prop :=
  (∀ e, 0 ≤ y e ∧ y e ≤ 1) ∧
  (∀ v, ∑ e ∈ incident G v, y e * p e ≤ 1) ∧
  (∀ v (n : ℕ), t v = (n : ℕ∞) → ∑ e ∈ incident G v, y e ≤ (n : ℝ))

/-- The exponential attenuation function `ã_exp(z) = e^{-αz}` (Definition 4, p. 9). -/
noncomputable def expAtt (α z : ℝ) : ℝ := Real.exp (-(α * z))

/-- The linear attenuation function `ã_lin(z) = 1 - αz` (Definition 4, p. 9). -/
def linAtt (α z : ℝ) : ℝ := 1 - α * z

/-- The third function of Definition 4 (p. 9), `ã(z) = (1 - z)/(1 - e^{-(1-z)}) · (1 - 1/e)`,
given its limiting value `1 - 1/e` at `z = 1`, where the printed formula is `0/0`. -/
noncomputable def thirdAtt (z : ℝ) : ℝ :=
  if z = 1 then 1 - Real.exp (-1)
  else (1 - z) / (1 - Real.exp (-(1 - z))) * (1 - Real.exp (-1))

/-- An attenuation function `ã : [0,1] → [0,1]` is *effective* (Definition 3, p. 8, with the
range `[0,1]` of p. 9): `ã(0) = 1`, and `z ↦ ln(1 - x z ã(z))` is convex on `[0,1]` for every
`x ∈ (0,1)`. Condition 1 of Definition 3 (`a(e)` is a function `ã(z_e)` of `z_e = p_e y_e`) is
built into `attProb`. -/
def IsEffective (aT : ℝ → ℝ) : Prop :=
  (∀ z ∈ Set.Icc (0 : ℝ) 1, aT z ∈ Set.Icc (0 : ℝ) 1) ∧ aT 0 = 1 ∧
  ∀ x ∈ Set.Ioo (0 : ℝ) 1,
    ConvexOn ℝ (Set.Icc (0 : ℝ) 1) (fun z => Real.log (1 - x * z * aT z))

/-- The attenuation probabilities `a(e) = ã(p_e y_e)` (p. 9). -/
def attProb (aT : ℝ → ℝ) (p y : E → ℝ) : E → ℝ := fun f => aT (p f * y f)

/-- The state of a run of Algorithm 1: the set of matched vertices and, for each vertex, the number
of probes made so far to edges incident to it. -/
structure RunState (V : Type) where
  /-- the vertices already matched -/
  matched : Finset V
  /-- the number of probes made so far to edges incident to each vertex -/
  probes : V → ℕ

/-- The initial state: nothing matched, no probes made. -/
def initState : RunState V := ⟨∅, fun _ => 0⟩

/-- In state `st`, the edge `f` is *free* (p. 8): both its endpoints are unmatched and have
remaining patience (fewer than `t_v` probes so far). -/
def CanProbe (G : EdmondsMatching65.Polyhedron.Graph V E) (t : V → ℕ∞) (st : RunState V) (f : E) : Prop :=
  ∀ v, v ∈ G.ends f → v ∉ st.matched ∧ ((st.probes v : ℕ∞) < t v)

open Classical in
/-- One step of Algorithm 1 (p. 8) at edge `f`, given the coins `Y`, `A` (decision) and `P`
(activeness): if `f` is free, `Y_f = 1` and `A_f = 1`, then `f` is probed (one probe is added at each
endpoint), and if moreover `P_f = 1` both endpoints become matched. Otherwise nothing changes. -/
noncomputable def step (G : EdmondsMatching65.Polyhedron.Graph V E) (t : V → ℕ∞) (Y A P : E → Bool) (st : RunState V)
    (f : E) : RunState V :=
  if CanProbe G t st f ∧ Y f = true ∧ A f = true then
    { matched := if P f = true then st.matched ∪ Finset.univ.filter (fun v => v ∈ G.ends f)
        else st.matched
      probes := fun v => if v ∈ G.ends f then st.probes v + 1 else st.probes v }
```
（后面还有 56 行没有显示）

### 40. UnderstandingML_Framework
共 17 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `UnderstandingML.empRisk`　第 0 层，3 篇，全局榜 第 186，另有 3 个文件里有副本（`empRisk`）
* `UnderstandingML.iidLaw`　第 0 层，5 篇，全局榜 第 248，另有 3 个文件里有副本（`iidLaw`、`pathLaw`、`P_inf`）

```lean
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Shalev-Shwartz and Ben-David, *Understanding Machine Learning*, Chapters 2–4:
# the statistical learning framework, PAC learning and uniform convergence

Shalev-Shwartz and Ben-David, *Understanding Machine Learning: From Theory to Algorithms*,
Cambridge University Press 2014, doi:10.1017/CBO9781107298019.

**The statistical learning framework (§2.1, §3.2.2).** A domain `Z` of examples, a set `H` of
hypotheses and a loss function `ℓ : H × Z → ℝ₊`. The **risk** of `h` under a distribution `D`
over `Z` is `L_D(h) = E_{z ~ D} ℓ(h, z)` (3.3); the **empirical risk** on a sample
`S = (z₁, …, z_m)` is `L_S(h) = (1/m) ∑ ℓ(h, zᵢ)` (3.4). A training sample is drawn i.i.d.,
`S ~ D^m`. The **ERM** rule returns a hypothesis in `H` minimizing `L_S` (2.4). For binary
classification, `Z = X × {0,1}`, hypotheses are `h : X → {0,1}`, and the 0–1 loss gives the
**true error** `L_{(D,f)}(h) = D({x : h(x) ≠ f(x)})` (2.1) when labels are produced by `f`, or
`L_D(h) = D({(x, y) : h(x) ≠ y})` (3.1) for a joint distribution.

**Learnability.** `H` is **PAC learnable** (Definition 3.1) if there are a sample-complexity
function `m_H : (0,1)² → ℕ` and a learning algorithm such that for every `ε, δ ∈ (0,1)`, every
distribution `D` over `X` and every labeling function `f` for which the realizability
assumption holds (Definition 2.1: some `h⋆ ∈ H` has `L_{(D,f)}(h⋆) = 0`), running the algorithm
on `m ≥ m_H(ε, δ)` i.i.d. examples labeled by `f` returns `h` with `L_{(D,f)}(h) ≤ ε` with
probability at least `1 − δ`. `H` is **agnostic PAC learnable** with respect to `Z` and `ℓ`
(Definition 3.4) if for every distribution `D` over `Z` the algorithm returns `h ∈ H` with
`L_D(h) ≤ min_{h' ∈ H} L_D(h') + ε` with probability at least `1 − δ`. A sample is
**ε-representative** (Definition 4.1) if `|L_S(h) − L_D(h)| ≤ ε` for all `h ∈ H`; `H` has the
**uniform convergence property** (Definition 4.3) if some `m^{UC}_H` makes a sample of
`m ≥ m^{UC}_H(ε, δ)` examples ε-representative with probability at least `1 − δ`.

**Conventions.** A learning algorithm is a function from samples of each size to hypotheses;
"with probability at least `1 − δ`" is stated as an upper bound `δ` on the outer measure of the
failure set under `D^m`; `min_{h' ∈ H} L_D(h') + ε < L_D(h)` is written as `∃ h' ∈ H`,
`L_D(h') + ε < L_D(h)`, which needs no infimum. Measurability of hypotheses and labeling
functions is assumed where the book's Remark 3.1 requires it.
-/

open MeasureTheory

namespace UnderstandingML

/-! ### The general framework: risk, empirical risk, samples and ERM -/

section Framework

variable {Z : Type*} [MeasurableSpace Z] {Hyp : Type*}

/-- The **risk** `L_D(h) = E_{z ~ D}[ℓ(h, z)]` (3.3). -/
noncomputable def risk (loss : Hyp → Z → ℝ) (D : Measure Z) (h : Hyp) : ℝ :=
  ∫ z, loss h z ∂D

/-- The **empirical risk** `L_S(h) = (1/m) ∑ᵢ ℓ(h, zᵢ)` on the sample `S` (3.4). -/
noncomputable def empRisk (loss : Hyp → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : Hyp) : ℝ :=
  (∑ i, loss h (S i)) / m

/-- `D^m`, the law of a sample of `m` i.i.d. examples (§2.3.1). -/
noncomputable def iidLaw (D : Measure Z) (m : ℕ) : Measure (Fin m → Z) :=
  Measure.pi (fun _ ↦ D)

/-- `h` is an **ERM hypothesis** for `S`: `h ∈ argmin_{h' ∈ H} L_S(h')` (2.4). -/
def IsERM (loss : Hyp → Z → ℝ) (H : Set Hyp) {m : ℕ} (S : Fin m → Z) (h : Hyp) : Prop :=
  h ∈ H ∧ ∀ h' ∈ H, empRisk loss S h ≤ empRisk loss S h'

/-- A **learning algorithm**: for each sample size, a map from samples to hypotheses. -/
abbrev Learner (Z Hyp : Type*) := (m : ℕ) → (Fin m → Z) → Hyp

/-- `A` implements the `ERM_H` rule: every output is an ERM hypothesis for its sample. -/
def IsERMLearner (loss : Hyp → Z → ℝ) (H : Set Hyp) (A : Learner Z Hyp) : Prop :=
  ∀ (m : ℕ) (S : Fin m → Z), IsERM loss H S (A m S)

/-- **Agnostic PAC learnability with respect to `Z` and `ℓ`, with sample complexity `mH` and
algorithm `A`** (Definition 3.4): `A` returns hypotheses in `H`, and for every `ε, δ ∈ (0,1)`,
every distribution `D` over `Z` and every `m ≥ mH(ε, δ)`, the probability that
`L_D(A(S)) > min_{h' ∈ H} L_D(h') + ε` is at most `δ`. -/
def IsAgnosticPACWith (loss : Hyp → Z → ℝ) (H : Set Hyp) (A : Learner Z Hyp) (mH : ℝ → ℝ → ℕ) :
    Prop :=
  (∀ (m : ℕ) (S : Fin m → Z), A m S ∈ H) ∧
  ∀ ε δ : ℝ, 0 < ε → ε < 1 → 0 < δ → δ < 1 → ∀ D : Measure Z, IsProbabilityMeasure D →
```
（后面还有 67 行没有显示）

### 41. LittleCharity_EFX_Setting
共 17 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LittleCharity.EFX.IsEFX`　第 0 层，3 篇，全局榜 第 227
* `LittleCharity.EFX.Envies`　第 0 层，4 篇，领域 fair-division 第 3，另有 1 个文件里有副本（`envies`、`Envies`）

```lean
import Mathlib

namespace LittleCharity.EFX

def IsNormalized {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ) : Prop :=
  ∀ i, v i ∅ = 0

def IsMonotoneVal {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ) : Prop :=
  ∀ i S T, S ⊆ T → v i S ≤ v i T

def IsPartialAllocation {n m : ℕ} (X : Fin n → Finset (Fin m)) : Prop :=
  Pairwise (fun i j => Disjoint (X i) (X j))

def pool {n m : ℕ} (X : Fin n → Finset (Fin m)) : Finset (Fin m) :=
  Finset.univ \ Finset.univ.biUnion X

def IsEFX {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j, ∀ g ∈ X j, v i ((X j).erase g) ≤ v i (X i)

def Envies {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (i j : Fin n) : Prop :=
  v i (X i) < v i (X j)

def IsSource {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (j : Fin n) : Prop :=
  ∀ i, ¬ Envies v X i j

noncomputable def sources {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Finset (Fin n) := by
  classical
  exact Finset.univ.filter (fun j => IsSource v X j)

def welfare {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : ℝ :=
  ∑ i, v i (X i)

def Reach {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (s t : Fin n) : Prop :=
  Relation.ReflTransGen (Envies v X) s t

def EnvyAcyclic {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∀ i, ¬ Relation.TransGen (Envies v X) i i

def IsEnvied {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (S : Finset (Fin m)) : Prop :=
  ∃ i, v i (X i) < v i S

def IsMinimalEnviedSubset {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (S Z : Finset (Fin m)) : Prop :=
  Z ⊆ S ∧ IsEnvied v X Z ∧ ∀ Z' ⊂ Z, ∀ j, v j Z' ≤ v j (X j)

def IsMostEnviousAgent {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (S : Finset (Fin m)) (i : Fin n) : Prop :=
  ∃ Z, IsMinimalEnviedSubset v X S Z ∧ v i (X i) < v i Z

def U0Applicable {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∃ g ∈ pool X, ∃ i, IsEFX v (Function.update X i (insert g (X i)))

/-- The successor of a vertex on a listed envy path, if the vertex is not last. -/
def pathNext? {n : ℕ} (p : List (Fin n)) (j : Fin n) : Option (Fin n) :=
  (p.zip p.tail).lookup j

/-- Rule U2's allocation after rotating bundles along its paths and assigning minimal envied
subsets to the terminal agents. The hypotheses of Lemma 7 make the cases unambiguous. -/
noncomputable def u2Allocation {n m ℓ : ℕ} (X : Fin n → Finset (Fin m))
    (t : Fin ℓ → Fin n) (Z : Fin ℓ → Finset (Fin m))
    (p : Fin ℓ → List (Fin n)) : Fin n → Finset (Fin m) := by
  classical
  exact fun j =>
    if h : ∃ a : Fin ℓ, t (finRotate ℓ a) = j then
      Z (Classical.choose h)
    else if h : ∃ a : Fin ℓ, (pathNext? (p a) j).isSome then
      X ((pathNext? (p (Classical.choose h)) j).getD j)
    else X j

end LittleCharity.EFX
```

### 42. HighDimStat_MatrixRank_Core
共 11 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `HighDimStat.MatrixRank.singularValues`　第 0 层，3 篇，全局榜 第 228
* `HighDimStat.MatrixRank.observationOp`　第 1 层，5 篇，全局榜 第 262，另有 1 个文件里有副本（`applyA`、`observationOp`）

```lean
import Mathlib

namespace HighDimStat.MatrixRank

/-- The trace inner product `⟨⟨A, B⟩⟩ := trace(Aᵀ B) = Σⱼ₁ⱼ₂ Aⱼ₁ⱼ₂ Bⱼ₁ⱼ₂` on the matrix space
`ℝ^{d1×d2}` (Eq. (10.1), p. 312). -/
def traceInner {d1 d2 : ℕ} (A B : Matrix (Fin d1) (Fin d2) ℝ) : ℝ :=
  ∑ i, ∑ j, A i j * B i j

/-- The Frobenius norm `|||A|||_F := sqrt(Σⱼ₁ⱼ₂ (Aⱼ₁ⱼ₂)²)` induced by the trace inner product
(p. 312), the Euclidean norm on the vectorized matrix. -/
noncomputable def frobeniusNorm {d1 d2 : ℕ} (A : Matrix (Fin d1) (Fin d2) ℝ) : ℝ :=
  Real.sqrt (∑ i, ∑ j, (A i j) ^ 2)

/-- The `ℓ2`-operator (spectral) norm `|||A|||₂ := sup_{‖v‖₂=1} ‖Av‖₂` of a (possibly
rectangular) real matrix, the dual norm of the nuclear norm (Table 9.1). Realized via the
Rayleigh-type variational characterization, matching the pattern of `HighDimStat.Pca.opNormSymm`
for the symmetric case (chunk `08-pca`), generalized here to a rectangular domain/codomain. -/
noncomputable def opNorm {d1 d2 : ℕ} (A : Matrix (Fin d1) (Fin d2) ℝ) : ℝ :=
  ⨆ v : {v : Fin d2 → ℝ // ∑ j, (v j) ^ 2 = 1}, Real.sqrt (∑ i, (A.mulVec v.1 i) ^ 2)

/-- The singular values of a real matrix `Θ : ℝ^{d1×d2}`, indexed by `Fin d2` and given (in
decreasing order) by the square roots of the eigenvalues of the positive semidefinite Gram
matrix `Θᵀ Θ`. Indexed through `eigenvalues₀` directly via `finCongr (Fintype.card_fin d2)`
rather than Mathlib's `Matrix.IsHermitian.eigenvalues` (which reindexes `eigenvalues₀` along
`Fintype.equivOfCardEq`, a classically-chosen bijection Mathlib proves no order relationship
for): `finCongr (Fintype.card_fin d2) : Fin (Fintype.card (Fin d2)) ≃ Fin d2` is definitionally
`Fin.cast` under the proof `Fintype.card_fin d2 : Fintype.card (Fin d2) = d2`, hence trivially
order-preserving, so the antitonicity of `eigenvalues₀`
(`Matrix.IsHermitian.eigenvalues₀_antitone`) transfers to `singularValues` by construction. When
`d2 > d1`, the indices beyond `d' := min d1 d2` carry the (correct) value zero, so any sum over a
suffix of indices agrees with the book's own sum over `j = r+1, ..., d'`. -/
noncomputable def singularValues {d1 d2 : ℕ} (Θ : Matrix (Fin d1) (Fin d2) ℝ) : Fin d2 → ℝ :=
  fun j => Real.sqrt ((Matrix.posSemidef_conjTranspose_mul_self Θ).1.eigenvalues₀
    ((finCongr (Fintype.card_fin d2)).symm j))

/-- The nuclear norm `|||Θ|||_nuc := Σⱼ σⱼ(Θ)` (Eq. (10.5), p. 313), the sum of the singular
values of `Θ`. -/
noncomputable def nuclearNorm {d1 d2 : ℕ} (Θ : Matrix (Fin d1) (Fin d2) ℝ) : ℝ :=
  ∑ j, singularValues Θ j

/-- The tail sum `Σ_{j=r+1}^{d'} σⱼ(Θ)` of singular values of `Θ` beyond the top `r`, as used
in Proposition 10.6's approximation-error term: the sum of `singularValues Θ j` over indices
`j` (0-indexed) with `r ≤ j`, i.e. the book's 1-indexed `j = r+1, ..., d'`. -/
noncomputable def tailSingularSum {d1 d2 : ℕ} (Θ : Matrix (Fin d1) (Fin d2) ℝ) (r : ℕ) : ℝ :=
  ∑ j ∈ (Finset.univ : Finset (Fin d2)).filter (fun j : Fin d2 => r ≤ (j : ℕ)), singularValues Θ j

/-- The observation operator `Xn(Θ) := (⟨⟨Xᵢ, Θ⟩⟩)ᵢ` of Eq. (10.2)-(10.3), p. 312: given the
design matrices `Xs : Fin n → ℝ^{d1×d2}`, `Xn Xs Θ` is the `n`-vector of trace-inner-product
observations. -/
def observationOp {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ)
    (Θ : Matrix (Fin d1) (Fin d2) ℝ) : Fin n → ℝ :=
  fun i => traceInner (Xs i) Θ

/-- The adjoint observation operator `X*ₙ(u) := Σᵢ uᵢXᵢ` of p. 312: the linear map from `ℝⁿ`
to `ℝ^{d1×d2}` adjoint to `observationOp`. -/
def observationOpAdjoint {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ)
    (u : Fin n → ℝ) : Matrix (Fin d1) (Fin d2) ℝ :=
  ∑ i, u i • Xs i

/-- The restricted strong convexity condition (10.17), p. 318, for the least-squares cost
under nuclear norm regularization, with curvature `κ` and tolerance parameter `c0`:
`‖Xn(Δ)‖₂²/(2n) ≥ κ/2 |||Δ|||_F² − c0(d1+d2)/n |||Δ|||_nuc²` for all `Δ`. -/
def RSCNuclear {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ) (κ c0 : ℝ) : Prop :=
  ∀ Δ : Matrix (Fin d1) (Fin d2) ℝ,
    (∑ i, (observationOp Xs Δ i) ^ 2) / (2 * (n : ℝ)) ≥
      κ / 2 * (frobeniusNorm Δ) ^ 2 - c0 * ((d1 : ℝ) + d2) / (n : ℝ) * (nuclearNorm Δ) ^ 2

/-- The `Φ*`-curvature condition (10.20), p. 320, with curvature `κ` and tolerance `τn`, for
the least-squares cost under nuclear norm regularization (dual norm = operator norm):
`|||(1/n) X*ₙXn(Δ)|||₂ ≥ κ|||Δ|||₂ − τn|||Δ|||_nuc` for all `Δ`. -/
def DualCurvatureNuclear {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ)
    (κ τn : ℝ) : Prop :=
  ∀ Δ : Matrix (Fin d1) (Fin d2) ℝ,
    opNorm ((1 / (n : ℝ)) • observationOpAdjoint Xs (observationOp Xs Δ)) ≥
      κ * opNorm Δ - τn * nuclearNorm Δ

/-- `Θhat` solves the nuclear-norm regularized least-squares program (10.16), p. 319:
`argmin_Θ (1/2n)‖y − Xn(Θ)‖₂² + λₙ|||Θ|||_nuc`. -/
def IsNuclearNormLSSolution {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ)
```
（后面还有 6 行没有显示）

### 43. TwiceRegMDP_R2Bellman_MDP
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TwiceRegMDP.R2Bellman.l2norm`　第 0 层，64 篇，全局榜 第 2，另有 88 个文件里有副本（`eucNorm`、`norm2`、`euclNorm`、`l1`）

```lean
import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_IsTransitionKernel
import Definitions.Def_TwiceRegMDP_RobustReg_MDP

namespace TwiceRegMDP.R2Bellman

open Finset

/-! Finite discounted MDP objects of Derman–Geist–Mannor (arXiv:2110.06267v1, pp. 2–3).
A transition array is `P : S → A → S → ℝ` with `P s a s'` = P(s'|s,a); being a kernel is the
separate hypothesis `FoundationsML.ReinforcementLearning.IsTransitionKernel P` (imported). -/

/-- The ℓ²-norm `‖a‖ = √⟨a, a⟩ = √(∑_z a(z)²)` of a real function on a finite set (p. 2).
Mathlib's own norm on `Z → ℝ` is the sup norm, which is *not* this one. -/
noncomputable def l2norm {Z : Type} [Fintype Z] (a : Z → ℝ) : ℝ :=
  Real.sqrt (∑ z, a z ^ 2)

/-- The q-function of `v`: `q(s,a) = r(s,a) + γ ⟨P(·|s,a), v⟩` (p. 3). -/
noncomputable def qfun {S A : Type} [Fintype S] (γ : ℝ) (P : S → A → S → ℝ)
    (r : S → A → ℝ) (v : S → ℝ) (s : S) (a : A) : ℝ :=
  r s a + γ * ∑ s', P s a s' * v s'

/-- The evaluation Bellman operator `T^π_{(P,r)} v = r^π + γ P^π v` (p. 3):
`[T^π_{(P,r)} v](s) = ∑_a π_s(a) (r(s,a) + γ ∑_{s'} P(s'|s,a) v(s'))`. -/
noncomputable def evalOp {S A : Type} [Fintype S] [Fintype A] (γ : ℝ) (P : S → A → S → ℝ)
    (r : S → A → ℝ) (π : S → A → ℝ) (v : S → ℝ) : S → ℝ :=
  fun s => ∑ a, π s a * qfun γ P r v s a

end TwiceRegMDP.R2Bellman
```

### 44. CustomerVoice_Thresholds_Setting
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CustomerVoice.Thresholds.Model.Standing`　第 0 层，25 篇，全局榜 第 3，另有 28 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace CustomerVoice.Thresholds

structure Model where
  θH : ℝ
  θL : ℝ
  α : ℝ
  γ : ℝ
  k : ℝ
  s : ℝ

def Model.Standing (M : Model) : Prop :=
  0 < M.θL ∧ M.θL < M.θH ∧
  0 < M.α ∧ M.α < 1 ∧
  0 < M.γ ∧ M.γ < 1 ∧
  0 < M.k ∧ 0 < M.s

noncomputable def Model.DeltaH (M : Model) : ℝ :=
  M.γ * (2 * M.s + (1 + M.γ) * M.k) / ((1 - M.γ) * (2 * M.s + M.γ * M.k))

noncomputable def Model.DeltaL (M : Model) : ℝ :=
  (2 * M.s + M.γ * M.k) / (M.γ * M.k)

noncomputable def Model.Delta (M : Model) : ℝ :=
  max M.DeltaH M.DeltaL

noncomputable def Model.LambdaH1 (M : Model) : ℝ :=
  M.γ * (M.s + M.k) / ((1 - M.γ) * M.s)

noncomputable def Model.LambdaH2 (M : Model) : ℝ :=
  (1 + M.γ) / (1 - M.γ)

noncomputable def Model.LambdaL (M : Model) : ℝ :=
  M.s / (M.γ * M.k)

noncomputable def Model.Lambda (M : Model) : ℝ :=
  max (min M.LambdaH1 M.LambdaH2) M.LambdaL

end CustomerVoice.Thresholds
```

### 45. AccelScal_UCRace_Setting
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `AccelScal.UCRace.Tech.Standing`　第 0 层，17 篇，全局榜 第 4，另有 20 个文件里有副本（`Standing`）

```lean
import Mathlib
import Definitions.Def_AccelScal_UCRace_ExponentialRace
import Definitions.Def_AccelScal_UCMonopoly_Setting

noncomputable section

open MeasureTheory

namespace AccelScal.UCRace

structure Tech where
  A : ℝ
  β : ℝ
  η : ℝ
  γ : ℝ

def Tech.Standing (T : Tech) : Prop :=
  0 < T.A ∧ 0 < T.η ∧ 0 ≤ T.β ∧ T.β < 1 ∧
    0 ≤ T.γ ∧ T.γ < 1 ∧ T.β + T.γ < 1 ∧ 1 < T.A * T.η

def Tech.u (T : Tech) (R : ℝ) : ℝ := T.A * R ^ T.β

def Tech.lam (T : Tech) (R : ℝ) : ℝ := T.η * R ^ T.γ

def Tech.Rbar (T : Tech) : ℝ :=
  (T.A * T.η) ^ (1 / (1 - (T.β + T.γ)))

/-- Firm 1 receives its mean payoff if its discovery time is first, and pays until
the first discovery. -/
def payoff1 (T1 T2 : Tech) (r R1 R2 : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ,
    (Real.exp (-r * p.1) * T1.u R1 * (if p.1 < p.2 then 1 else 0)
      - R1 * ∫ t in (0)..(min p.1 p.2), Real.exp (-r * t))
      ∂exponentialRace (T1.lam R1) (T2.lam R2)

/-- Firm 2 wins when the second coordinate is the earlier discovery time. -/
def payoff2 (T1 T2 : Tech) (r R1 R2 : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ,
    (Real.exp (-r * p.2) * T2.u R2 * (if p.2 < p.1 then 1 else 0)
      - R2 * ∫ t in (0)..(min p.1 p.2), Real.exp (-r * t))
      ∂exponentialRace (T1.lam R1) (T2.lam R2)

def BR1 (T1 T2 : Tech) (r R2 : ℝ) : Set ℝ :=
  {R1 | R1 ∈ Set.Icc 1 T1.Rbar ∧
    ∀ R1' ∈ Set.Icc 1 T1.Rbar, payoff1 T1 T2 r R1' R2 ≤ payoff1 T1 T2 r R1 R2}

def BR2 (T1 T2 : Tech) (r R1 : ℝ) : Set ℝ :=
  {R2 | R2 ∈ Set.Icc 1 T2.Rbar ∧
    ∀ R2' ∈ Set.Icc 1 T2.Rbar, payoff2 T1 T2 r R1 R2' ≤ payoff2 T1 T2 r R1 R2}

def IsNash (T1 T2 : Tech) (r R1 R2 : ℝ) : Prop :=
  R1 ∈ BR1 T1 T2 r R2 ∧ R2 ∈ BR2 T1 T2 r R1

def V1 (T1 T2 : Tech) (r R1 R2 : ℝ) : ℝ :=
  (T1.u R1 * T1.lam R1 - R1) / (r + T1.lam R1 + T2.lam R2)

end AccelScal.UCRace
```

### 46. GaussianMatrix_basic
共 6 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `GaussianMatrix.frobSq`　第 0 层，34 篇，全局榜 第 5，另有 39 个文件里有副本（`frobNorm`、`frobSq`、`frob`、`frob2`）

```lean
import Mathlib

/-!
# Standard Gaussian matrices: basic definitions

Shared vocabulary for the "Gaussian Random Matrices" mission series.

* `GaussianMatrix.gaussianMatrix p m` — the law of a `p × m` matrix with independent
  standard normal entries, as the product measure on `Fin p → Fin m → ℝ`. A sample `G` is
  viewed as a matrix via `Matrix.of G`.
* `GaussianMatrix.frobSq`, `frobNorm` — squared Frobenius norm `∑ᵢⱼ Aᵢⱼ²` and its square root.
* `GaussianMatrix.specNorm` — the spectral norm (largest singular value), i.e. Mathlib's
  `ℓ₂ → ℓ₂` operator norm `Matrix.Norms.L2Operator`.
* `GaussianMatrix.sMin` — the smallest singular value of a tall `N × n` matrix,
  `inf { ‖A x‖₂ : ‖x‖₂ = 1 }` (for a wide matrix apply it to the transpose).
* `GaussianMatrix.pinvR` — `Gᵀ (G Gᵀ)⁻¹`, the Moore–Penrose pseudoinverse of a matrix with
  full row rank (Mathlib's `⁻¹` is total, returning `0` on a singular input).
-/

open MeasureTheory ProbabilityTheory
open scoped Matrix Matrix.Norms.L2Operator

namespace GaussianMatrix

/-- The law of a `p × m` standard Gaussian matrix: independent `N(0,1)` entries, as a product
measure on `Fin p → Fin m → ℝ`. `Matrix.of G` is the matrix view of a sample `G`. -/
noncomputable def gaussianMatrix (p m : ℕ) : Measure (Fin p → Fin m → ℝ) :=
  Measure.pi fun _ : Fin p => Measure.pi fun _ : Fin m => gaussianReal 0 1

instance gaussianMatrix_isProbabilityMeasure (p m : ℕ) :
    IsProbabilityMeasure (gaussianMatrix p m) := by
  unfold gaussianMatrix; infer_instance

/-- Squared Frobenius norm `‖A‖_F² = ∑ᵢ ∑ⱼ Aᵢⱼ²`. -/
def frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) : ℝ :=
  ∑ i, ∑ j, A i j ^ 2

/-- Frobenius norm `‖A‖_F = √(∑ᵢⱼ Aᵢⱼ²)`. -/
noncomputable def frobNorm {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) : ℝ :=
  Real.sqrt (frobSq A)

/-- Spectral norm `‖A‖ = max_{‖x‖₂ = 1} ‖A x‖₂` (largest singular value): Mathlib's
`ℓ₂ → ℓ₂` operator norm of a real matrix. -/
noncomputable def specNorm {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m n ℝ) : ℝ := ‖A‖

/-- Smallest singular value of a tall matrix `A : Matrix N n`:
`σ_min(A) = inf { ‖A x‖₂ : x ∈ ℝⁿ, ‖x‖₂ = 1 }` (equal to `0` when `n = 0`, by the real
convention `inf ∅ = 0`). For a wide matrix use `sMin Aᵀ`. -/
noncomputable def sMin {N n : Type*} [Fintype N] [Fintype n] (A : Matrix N n ℝ) : ℝ :=
  ⨅ x : {x : n → ℝ // x ⬝ᵥ x = 1}, Real.sqrt ((A *ᵥ x.1) ⬝ᵥ (A *ᵥ x.1))

/-- Right pseudoinverse `G† = Gᵀ (G Gᵀ)⁻¹` of a matrix `G : Matrix m n`; it is the Moore–Penrose
pseudoinverse whenever `G Gᵀ` is invertible (full row rank), and `0` otherwise. -/
noncomputable def pinvR {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m]
    (G : Matrix m n ℝ) : Matrix n m ℝ :=
  Gᵀ * (G * Gᵀ)⁻¹

end GaussianMatrix
```

### 47. SupplyChainFactoring_Choice_Demand
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SupplyChainFactoring.Choice.Fbar`　第 0 层，17 篇，全局榜 第 9，另有 17 个文件里有副本（`tail`、`Fbar`、`survival`、`Gbar`）

```lean
import Mathlib

open MeasureTheory

namespace SupplyChainFactoring.Choice

/-- Complementary CDF `F̄(x) = P(D > x) = 1 − F(x)` of the demand law `μ` (Kouvelis–Xu 2021, §3.1,
p. 6075). -/
noncomputable def Fbar (μ : Measure ℝ) (x : ℝ) : ℝ := (μ (Set.Ioi x)).toReal

/-- Expected sales `S(q) = E[min(D, q)] = ∫₀^q F̄(ξ) dξ` (p. 6076). -/
noncomputable def S (μ : Measure ℝ) (q : ℝ) : ℝ := ∫ ξ in (0 : ℝ)..q, Fbar μ ξ

/-- `k(q) = S(q) / F̄(q)` (p. 6076). -/
noncomputable def k (μ : Measure ℝ) (q : ℝ) : ℝ := S μ q / Fbar μ q

/-- Failure rate `z(ξ) = f(ξ) / F̄(ξ)` of the demand with density `f` (p. 6075). -/
noncomputable def z (μ : Measure ℝ) (f : ℝ → ℝ) (ξ : ℝ) : ℝ := f ξ / Fbar μ ξ

/-- The demand assumptions of §3.1 (p. 6075): the demand `D` is a nonnegative random variable with
law `μ` and probability density `f`; (i) it has a finite mean and a continuous p.d.f. with
`f(ξ) > 0` on `[0, Z]` (`Z ≤ +∞`), `Z` being the upper end of the support; (ii) its failure rate
`z(ξ) = f(ξ)/F̄(ξ)` is strictly increasing (strict IFR). Continuity of `f` is read on the support
`[0, Z]` (a density that vanishes after a finite `Z` cannot be continuous on all of `ℝ`). -/
structure DemandModel (μ : Measure ℝ) (f : ℝ → ℝ) (Z : EReal) : Prop where
  isProbability : IsProbabilityMeasure μ
  f_nonneg : ∀ x, 0 ≤ f x
  hasDensity : μ = volume.withDensity (fun x => ENNReal.ofReal (f x))
  nonneg : μ (Set.Iio 0) = 0
  finiteMean : Integrable (fun x : ℝ => x) μ
  Z_pos : 0 < Z
  support_le : ∀ x : ℝ, Z ≤ (x : EReal) → μ (Set.Ioi x) = 0
  f_continuousOn : ContinuousOn f {x : ℝ | 0 ≤ x ∧ (x : EReal) ≤ Z}
  f_pos : ∀ x : ℝ, 0 ≤ x → (x : EReal) ≤ Z → 0 < f x
  strictIFR : StrictMonoOn (z μ f) {x : ℝ | 0 ≤ x ∧ (x : EReal) < Z}

end SupplyChainFactoring.Choice
```

### 48. FoundationsML_ReinforcementLearning_IsTransitionKernel
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.IsTransitionKernel`　第 0 层，16 篇，全局榜 第 10

```lean
import Mathlib

namespace FoundationsML.ReinforcementLearning

/-- Definition 17.1 (MDP transition probability; Mohri, Rostamizadeh & Talwalkar, *Foundations
of Machine Learning*, 2nd ed., MIT Press 2018, p. 380, PDF p. 397): `P[s'|s,a]`, a distribution
over destination states `s'`, for every `(s,a) ∈ S × A`.

**Formalization Note.** `P : S → A → S → ℝ` with `IsTransitionKernel P` asserting `P s a` is a
probability distribution over the finite type `S`, for every `(s,a)`. -/
def IsTransitionKernel {S A : Type*} [Fintype S] (P : S → A → S → ℝ) : Prop :=
  ∀ (s : S) (a : A), (∀ s' : S, 0 ≤ P s a s') ∧ ∑ s' : S, P s a s' = 1

end FoundationsML.ReinforcementLearning
```

### 49. StatComplexityDM_LowerBound_History
共 13 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StatComplexityDM.LowerBound.eventMass`　第 0 层，21 篇，全局榜 第 13，另有 26 个文件里有副本（`mass`、`SumOver`、`xSum`、`xsum`）

```lean
import Mathlib
import Definitions.Def_StatComplexityDM_LowerBound_Core
import Definitions.Def_FoundationsRL_GeneralDM_Divergences

namespace StatComplexityDM.LowerBound

open FoundationsRL.GeneralDM

/-- Histories of `t` decision–outcome pairs (§2, p. 9). -/
abbrev History (S Y : Type*) (t : ℕ) := Fin t → S × Y

/-- An adaptive decision kernel indexed by its past (§2, p. 9). -/
def IsAlgorithm {S Y : Type*} [Fintype S] {T : ℕ}
    (alg : (t : Fin T) → History S Y t.val → S → ℝ) : Prop :=
  ∀ t h, IsDist (alg t h)

/-- The past visible at round `t` of a complete history. -/
def historyPrefix {S Y : Type*} {T : ℕ} (h : History S Y T) (t : Fin T) : History S Y t.val :=
  fun i => h ⟨i.val, Nat.lt_trans i.isLt t.isLt⟩

/-- The law `P^{M,p}` of the full adaptive history (§2, p. 9). -/
noncomputable def histLaw {S Y : Type*} {T : ℕ} (m : S → Y → ℝ)
    (alg : (t : Fin T) → History S Y t.val → S → ℝ) (h : History S Y T) : ℝ :=
  ∏ t : Fin T, alg t (historyPrefix h t) (h t).1 * m (h t).1 (h t).2

/-- The mean-reward gap `g^M(π)` of (12), p. 12. -/
noncomputable def rewardGap {S Y : Type*} [Fintype S] [Fintype Y] (rew : Y → ℝ)
    (piStar : (S → Y → ℝ) → S) (m : S → Y → ℝ) (π : S) : ℝ :=
  fM rew m (piStar m) - fM rew m π

/-- Expected decision-distribution regret (1), pp. 5, 90, under the adaptive history law. -/
noncomputable def expRegret {S Y : Type*} [Fintype S] [Fintype Y] {T : ℕ}
    (rew : Y → ℝ) (piStar : (S → Y → ℝ) → S) (m : S → Y → ℝ)
    (alg : (t : Fin T) → History S Y t.val → S → ℝ) : ℝ :=
  ∑ h : History S Y T, histLaw m alg h *
    ∑ t : Fin T, ∑ π : S, alg t (historyPrefix h t) π * rewardGap rew piStar m π

/-- The expected average play distribution `p_M` in App. C.1.3, p. 90. -/
noncomputable def avgPlay {S Y : Type*} [Fintype S] [Fintype Y] {T : ℕ}
    (m : S → Y → ℝ) (alg : (t : Fin T) → History S Y t.val → S → ℝ) (π : S) : ℝ :=
  (1 / (T : ℝ)) * ∑ h : History S Y T,
    histLaw m alg h * ∑ t : Fin T, alg t (historyPrefix h t) π

/-- An event probability in a finite outcome alphabet. -/
noncomputable def eventMass {Y : Type*} (P : Y → ℝ) (A : Finset Y) : ℝ :=
  ∑ y ∈ A, P y

/-- Event likelihood ratio, with positive mass over zero mass valued `+∞`. -/
noncomputable def eventRatio {Y : Type*} (P Q : Y → ℝ) (A : Finset Y) : ENNReal :=
  if eventMass Q A = 0 then
    if eventMass P A = 0 then 0 else ⊤
  else ENNReal.ofReal (eventMass P A / eventMass Q A)

/-- The class-wide density ratio `V(M)` of p. 12, including the lower cutoff `e`. -/
noncomputable def densityRatio {S Y : Type*} [DecidableEq Y]
    (𝓜 : Set (S → Y → ℝ)) : ENNReal :=
  (ENNReal.ofReal (Real.exp 1)) ⊔
    ⨆ m ∈ 𝓜, ⨆ m' ∈ 𝓜, ⨆ π : S, ⨆ A : Finset Y, eventRatio (m π) (m' π) A

/-- The one-sided ratio `V^{M̄}(M)` of App. C.1.3, p. 90. -/
noncomputable def relativeDensityRatio {S Y : Type*} [DecidableEq Y]
    (𝓜 : Set (S → Y → ℝ)) (mbar : S → Y → ℝ) : ENNReal :=
  ⨆ m ∈ 𝓜, ⨆ π : S, ⨆ A : Finset Y, eventRatio (mbar π) (m π) A

/-- The theorem's `C(T) = 2¹¹ log(2T ∧ V(M))` (Theorem 3.2, p. 12). -/
noncomputable def regretConstant {S Y : Type*} [DecidableEq Y] (𝓜 : Set (S → Y → ℝ))
    (T : ℕ) : ℝ :=
  (2 : ℝ) ^ 11 * Real.log ((min ((2 * T : ℕ) : ENNReal) (densityRatio 𝓜)).toReal)

/-- The proof's `C_T = 2⁸(log(2T) ∧ log(V^{M̄}(M) ∨ e))`, p. 90. The cutoff `∨ e` is the
hypothesis `V ≥ e` of Lemma A.13 (98), p. 73, through which the page obtains `C_T`; without it
`C_T → 0` as `V^{M̄}(M) → 1` and the bound fails. -/
noncomputable def historyConstant {S Y : Type*} [DecidableEq Y] (𝓜 : Set (S → Y → ℝ))
    (mbar : S → Y → ℝ) (T : ℕ) : ℝ :=
  (2 : ℝ) ^ 8 * Real.log ((min ((2 * T : ℕ) : ENNReal)
    (relativeDensityRatio 𝓜 mbar ⊔ ENNReal.ofReal (Real.exp 1))).toReal)

end StatComplexityDM.LowerBound
```

### 50. DRLogReg_Reformulation_Core
共 7 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DRLogReg.Reformulation.sgn`　第 0 层，21 篇，全局榜 第 15，另有 25 个文件里有副本（`sgn`、`pm`、`spin`、`signVal`）

```lean
import Mathlib

open MeasureTheory
open scoped ENNReal

namespace DRLogReg.Reformulation

/-!
Objects of Shafieezadeh-Abadeh, Mohajerin Esfahani & Kuhn, *Distributionally Robust Logistic
Regression*, Advances in Neural Information Processing Systems 28 (NIPS 2015), pp. 1–4.

The feature space `(ℝⁿ, ‖·‖)` with an arbitrary norm is a real normed space `V`; the label set
`{−1, +1}` is `Bool` with `sgn true = +1`, `sgn false = −1`; the feature-label space is
`Ξ = V × Bool` with the product σ-algebra. A weight vector `β` is a continuous linear functional
`β : V →L[ℝ] ℝ` (Mathlib's `StrongDual ℝ V`), `⟨β, x⟩` is `β x`, and the dual norm `‖β‖_*` is the
operator norm `‖β‖`.
-/

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The label `y ∈ {−1, +1}` as a real number: `true ↦ +1`, `false ↦ −1`
(Shafieezadeh-Abadeh, Mohajerin Esfahani & Kuhn, NIPS 2015, p. 1). The label `−y` is `!y`. -/
def sgn (y : Bool) : ℝ := if y then 1 else -1

/-- Definition 2 (p. 4), the metric on the feature-label space `Ξ = ℝⁿ × {−1, +1}`:
`d((x, y), (x', y')) = ‖x − x'‖ + κ |y − y'| / 2`, for any norm `‖·‖` and a weight `κ > 0`. -/
noncomputable def featureLabelDist (κ : ℝ) (ξ ξ' : V × Bool) : ℝ :=
  ‖ξ.1 - ξ'.1‖ + κ * |sgn ξ.2 - sgn ξ'.2| / 2

/-- The logloss function `l_β(x, y) = log(1 + exp(−y⟨β, x⟩))` (p. 1). -/
noncomputable def logloss (β : V →L[ℝ] ℝ) (x : V) (y : Bool) : ℝ :=
  Real.log (1 + Real.exp (-(sgn y * β x)))

variable [MeasurableSpace V]

/-- Definition 1 (p. 3), the (type-1) Wasserstein distance `W(Q, P)` with respect to the metric
`featureLabelDist κ` of Definition 2: the infimum of `∫ d(ξ, ξ') Π(dξ, dξ')` over probability
measures `Π` on `Ξ × Ξ` whose first marginal is `Q` and whose second marginal is `P`.
Valued in `[0, ∞]`. -/
noncomputable def wasserstein (κ : ℝ) (Q P : Measure (V × Bool)) : ℝ≥0∞ :=
  ⨅ (π : Measure ((V × Bool) × (V × Bool))) (_ : IsProbabilityMeasure π)
    (_ : π.map Prod.fst = Q) (_ : π.map Prod.snd = P),
    ∫⁻ p, ENNReal.ofReal (featureLabelDist κ p.1 p.2) ∂π

/-- The Wasserstein ball `B_ε(P) := {Q : W(Q, P) ≤ ε}` (p. 3): the probability measures on `Ξ`
within Wasserstein distance `ε` of `P`. -/
def wassersteinBall (κ ε : ℝ) (P : Measure (V × Bool)) : Set (Measure (V × Bool)) :=
  {Q | IsProbabilityMeasure Q ∧ wasserstein κ Q P ≤ ENNReal.ofReal ε}

/-- The empirical distribution `P̂_N = (1/N) ∑_{i=1}^N δ_{(x̂_i, ŷ_i)}` of the training samples
(p. 3); samples are indexed by `Fin N`. -/
noncomputable def empirical {N : ℕ} (xhat : Fin N → V) (yhat : Fin N → Bool) :
    Measure (V × Bool) :=
  (N : ℝ≥0∞)⁻¹ • ∑ i, Measure.dirac (xhat i, yhat i)

/-- The worst-case expected logloss of problem (6) (p. 3) for a fixed `β`:
`sup_{Q ∈ B_ε(P̂_N)} E^Q[l_β(x, y)]`, computed in `[0, ∞]` (the logloss is positive). -/
noncomputable def worstCase (κ ε : ℝ) {N : ℕ} (xhat : Fin N → V) (yhat : Fin N → Bool)
    (β : V →L[ℝ] ℝ) : ℝ≥0∞ :=
  ⨆ Q ∈ wassersteinBall κ ε (empirical xhat yhat),
    ∫⁻ ξ, ENNReal.ofReal (logloss β ξ.1 ξ.2) ∂Q

end DRLogReg.Reformulation
```

### 51. BeckTeboulleMD_EMDA_Setting
共 5 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BeckTeboulleMD.EMDA.bregman`　第 0 层，6 篇，全局榜 第 17，另有 5 个文件里有副本（`bregman`、`bregmanDiv`）

```lean
import Mathlib

namespace BeckTeboulleMD.EMDA

/-- The distance-like function of (3.10), p. 170:
`B_ψ(x, y) = ψ(x) − ψ(y) − ⟨x − y, ∇ψ(y)⟩`, the pairing being the Fréchet derivative of `ψ` at the
**second** argument `y` applied to `x − y`. Lean's `fderiv` is `0` where `ψ` is not differentiable;
every statement using `bregman ψ x y` assumes differentiability of `ψ` at `y`. -/
noncomputable def bregman {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (ψ : E → ℝ) (x y : E) : ℝ :=
  ψ x - ψ y - fderiv ℝ ψ y (x - y)

/-- A run of the subgradient algorithm with nonlinear projections (SANP), (3.11), p. 170, indexed from
`1` as on the page (`x 1` is the starting point `x¹`; `x 0` is unused). For every `k ≥ 1`: the step
size `t k` is positive, the iterate `x k` lies in `X`, `ψ` is differentiable at `x k`, and `x (k + 1)`
minimises `u ↦ ⟨u, f′(x^k)⟩ + (1 / t_k) B_ψ(u, x^k)` over `X`, where `g (x k)` is the subgradient
`f′(x^k)` returned by the oracle, viewed as a continuous linear functional. The predicate encodes the
paper's assumption that the SANP sequence is well defined (p. 171). -/
def IsSANPRun {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (X : Set E) (ψ : E → ℝ) (g : E → E →L[ℝ] ℝ) (t : ℕ → ℝ) (x : ℕ → E) : Prop :=
  ∀ k, 1 ≤ k → 0 < t k ∧ x k ∈ X ∧ DifferentiableAt ℝ ψ (x k) ∧
    ∀ u ∈ X, g (x k) (x (k + 1)) + (1 / t k) * bregman ψ (x (k + 1)) (x k)
      ≤ g (x k) u + (1 / t k) * bregman ψ u (x k)

/-- The relative interior `int Δ = {x ∈ ℝⁿ : x_j > 0 ∀ j, ∑_j x_j = 1}` of the unit simplex
(Section 5, p. 173). The unit simplex `Δ` itself is Mathlib's `stdSimplex ℝ (Fin n)`. -/
def relIntSimplex (n : ℕ) : Set (Fin n → ℝ) :=
  {x | (∀ j, 0 < x j) ∧ ∑ j, x j = 1}

/-- The entropy function `ψ_e(x) = ∑_j x_j ln x_j` of (5.27), p. 173, with `0 ln 0 = 0` (Lean's
`Real.log 0 = 0`). The page sets `ψ_e = +∞` off `Δ`; this formula is total, and every statement
evaluates it only on `Δ`. -/
noncomputable def entropy {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  ∑ j, x j * Real.log (x j)

/-- A run of the entropic descent algorithm (EDA), p. 174, with constant step size `t`, indexed from
`1`: for every `s ≥ 1` and every coordinate `j`,
`x^{s+1}_j = x^s_j e^{−t g_j(x^s)} / ∑_i x^s_i e^{−t g_i(x^s)}`, where `g (x s)` is the subgradient
`f′(x^s)` returned by the oracle. -/
def IsEDARun {n : ℕ} (g : (Fin n → ℝ) → (Fin n → ℝ)) (t : ℝ) (x : ℕ → Fin n → ℝ) : Prop :=
  ∀ s, 1 ≤ s → ∀ j, x (s + 1) j =
    x s j * Real.exp (-(t * g (x s) j)) / ∑ i, x s i * Real.exp (-(t * g (x s) i))

end BeckTeboulleMD.EMDA
```

### 52. SolarNonOwn_BizChoice_ClosedForms
共 35 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SolarNonOwn.BizChoice.Standing`　第 0 层，12 篇，全局榜 第 18，另有 12 个文件里有副本（`Standing`）

```lean
import Mathlib
import Definitions.Def_SolarNonOwn_BizChoice_Model

noncomputable section

namespace SolarNonOwn.BizChoice

/-- The concavity threshold A of p. OA5. -/
def Acon (prm : Params) : ℝ :=
  Real.sqrt (prm.beta * (prm.r + prm.t) /
    (prm.r * (prm.r + prm.beta) + prm.beta * prm.t))

/-- Standing assumptions of §§3–4, pp. 8–15: the model assumptions of §3 together
with `β < r` and `α < A` (p. 15). -/
def Standing (prm : Params) : Prop :=
  ModelAssumptions prm ∧ prm.beta < prm.r ∧ prm.alpha < Acon prm

/-- Appendix A, proof p. OA3: critical panel cost. -/
def C0 (prm : Params) : ℝ := prm.g * (prm.r + prm.beta) / (1 - prm.alpha)

def s0star (prm : Params) (c : ℝ) : ℝ :=
  (prm.g * (prm.r + prm.beta) + c * (1 - prm.alpha)) / (2 * (1 - prm.alpha))

def prof0star (prm : Params) (c : ℝ) : ℝ :=
  (prm.g * (prm.r + prm.beta) - c * (1 - prm.alpha)) ^ 2 /
  (4 * prm.g * (1 - prm.alpha) * (prm.r + prm.beta))

/-- Proof of Lemma 2, p. OA4. -/
def eta1 (prm : Params) (s l : ℝ) : ℝ := ((1 - prm.alpha) * s - l) / prm.beta
def eta2 (l p : ℝ) : ℝ := l / p
def eta3 (prm : Params) (l : ℝ) : ℝ := l / prm.r

/-- Feasible-region boundaries in proof of Proposition 1, p. OA5. -/
def s1 (prm : Params) : ℝ := prm.g * prm.beta / (1 - prm.alpha)
def s2 (prm : Params) : ℝ := prm.g * (prm.r + prm.beta) / (1 - prm.alpha)
def l1 (prm : Params) (s : ℝ) : ℝ := s * (1 - prm.alpha) - prm.g * prm.beta
def l2 (prm : Params) (s : ℝ) : ℝ := prm.r * s * (1 - prm.alpha) / (prm.r + prm.beta)

def A1 (prm : Params) : ℝ :=
  prm.beta * prm.t / (prm.r * (prm.r + prm.beta) + prm.beta * prm.t)
def A2 (prm : Params) : ℝ := prm.beta / (prm.beta + prm.r)

def CA1 (prm : Params) : ℝ :=
  prm.g * (prm.r * prm.alpha * (prm.r + prm.beta) -
    prm.t * prm.beta * (1 - prm.alpha)) /
  (prm.alpha * (1 - prm.alpha) * (prm.r + prm.t * (1 - prm.alpha)))
def CA2 (prm : Params) : ℝ :=
  prm.g * (prm.r ^ 2 + prm.beta * (prm.r + prm.t)) /
  ((1 - prm.alpha) * (prm.r + prm.t))

/-- Case A1, p. OA5. -/
def sA1 (prm : Params) (c : ℝ) : ℝ :=
  (prm.r + prm.beta) * (prm.g * (prm.r + prm.beta) + c * prm.alpha * (1 - prm.alpha)) /
  ((1 - prm.alpha) * ((prm.r + prm.beta) * (1 + prm.alpha) + prm.t * (1 - prm.alpha)))
def lA1 (prm : Params) (c : ℝ) : ℝ :=
  prm.r * (prm.g * (prm.r + prm.beta) + c * prm.alpha * (1 - prm.alpha)) /
  ((prm.r + prm.beta) * (1 + prm.alpha) + prm.t * (1 - prm.alpha))
def profA1 (prm : Params) (c : ℝ) : ℝ :=
  (c ^ 2 * prm.alpha ^ 2 * (1 - prm.alpha) ^ 2 +
    prm.g ^ 2 * (prm.r + prm.beta) ^ 2 -
    2 * c * prm.g * (1 - prm.alpha) * (prm.r + prm.beta + prm.t * (1 - prm.alpha))) /
  (2 * prm.g * (1 - prm.alpha) *
    (prm.r + prm.t + prm.alpha * (prm.r - prm.t) + prm.beta * (1 + prm.alpha)))

/-- Case A2, p. OA5. -/
def denomA2 (prm : Params) : ℝ :=
  prm.r ^ 2 * prm.alpha ^ 2 - prm.beta * (prm.r + prm.t) * (1 - prm.alpha ^ 2)
def sA2 (prm : Params) (c : ℝ) : ℝ :=
  (c * prm.alpha * (prm.r ^ 2 * prm.alpha - prm.beta * (prm.r + prm.t) * (1 - prm.alpha)) -
    prm.g * prm.beta * (prm.r ^ 2 + prm.beta * (prm.r + prm.t))) / denomA2 prm
def lA2 (prm : Params) (c : ℝ) : ℝ :=
  prm.r ^ 2 * (c * prm.alpha ^ 2 * (1 - prm.alpha) - prm.g * prm.beta) / denomA2 prm
def profA2 (prm : Params) (c : ℝ) : ℝ :=
  (2 * c * prm.g * prm.beta * (prm.r + prm.t) * (1 - prm.alpha) -
    c ^ 2 * prm.alpha ^ 2 * (prm.r + prm.t) * (1 - prm.alpha) ^ 2 -
    prm.g ^ 2 * prm.beta * (prm.r ^ 2 + prm.beta * (prm.r + prm.t))) /
  (2 * prm.g * denomA2 prm)

/-- Case A3, p. OA5. -/
def sA3 (prm : Params) : ℝ :=
```
（后面还有 37 行没有显示）

### 53. SuspensionContract_HighCostC2_Setting
共 16 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SuspensionContract.HighCostC2.Params.Standing`　第 0 层，11 篇，全局榜 第 19，另有 13 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace SuspensionContract.HighCostC2

/-- Parameters of the principal–agent model with switching cost (Cao, Sun, Tian, §2, pp. 7–8).
`R` revenue per arrival; `μ` arrival rate when the agent works (the paper's µ); `μlow` base arrival
rate (the paper's µ̲); `b` the agent's effort cost rate; `c` the principal's total cost rate while
the agent works; `K` the switching (set-up) cost; `r`, `ρ` the principal's and the agent's
discount rates. -/
structure Params where
  R : ℝ
  μ : ℝ
  μlow : ℝ
  b : ℝ
  c : ℝ
  K : ℝ
  r : ℝ
  ρ : ℝ

namespace Params

variable (P : Params)

/-- Standing assumptions of §2 (pp. 7–8): `0 ≤ µ̲ < µ`, `0 < b ≤ c`, `K > 0`, `0 < r ≤ ρ`, and
Assumption 1, `RΔµ > c`. (`µ̲ ≥ 0` and `b > 0` are read off the model: a rate and a cost rate.) -/
def Standing : Prop :=
  (0 ≤ P.μlow ∧ P.μlow < P.μ) ∧ (0 < P.b ∧ P.b ≤ P.c) ∧ 0 < P.K ∧ (0 < P.r ∧ P.r ≤ P.ρ) ∧
    P.c < P.R * (P.μ - P.μlow)

/-- `Δµ = µ − µ̲` (p. 7). -/
noncomputable def Δμ : ℝ := P.μ - P.μlow

/-- `β = b/Δµ` (Proposition 1(ii), p. 10). -/
noncomputable def β : ℝ := P.b / P.Δμ

/-- `w̄ = βµ/ρ` (9). -/
noncomputable def wbar : ℝ := P.β * P.μ / P.ρ

/-- `v̲ = µ̲R/r` (8). -/
noncomputable def vlow : ℝ := P.μlow * P.R / P.r

/-- `V̄ = (Rµ − c − (ρ − r)w̄)/r` (10). -/
noncomputable def Vbar : ℝ := (P.R * P.μ - P.c - (P.ρ - P.r) * P.wbar) / P.r

/-- `R̂ = [c/b + (ρ − r)µ/(Δµ(ρ − r − µ)) · (ρ − µ)/ρ] β` (28). When `ρ − r − µ = 0` Lean's
`x / 0 = 0` gives a junk value; this only happens inside Condition 1's first disjunct, never
under Condition 2. -/
noncomputable def Rhat : ℝ :=
  (P.c / P.b + (P.ρ - P.r) * P.μ / (P.Δμ * (P.ρ - P.r - P.μ)) * ((P.ρ - P.μ) / P.ρ)) * P.β

/-- `K̄₂ = V̄ − v̲ − w̄` (K2), p. 23. -/
noncomputable def Kbar2 : ℝ := P.Vbar - P.vlow - P.wbar

/-- Condition 1 (28): `µ ≥ ρ − r` or `R < R̂`. -/
def Condition1 : Prop := P.ρ - P.r ≤ P.μ ∨ P.R < P.Rhat

/-- Condition 2 (p. 21): `µ < ρ − r` and `R ≥ R̂`. -/
def Condition2 : Prop := P.μ < P.ρ - P.r ∧ P.Rhat ≤ P.R

/-- The working-state operator (18):
`(𝒜_I f)(w) = (µ + r)f(w) − µf(w + β) + ρ(w̄ − w)f′(w) − (µR − c) + (ρ − r)w`,
where `f′(w)` is the left derivative (p. 15). -/
noncomputable def AI (f : ℝ → ℝ) (w : ℝ) : ℝ :=
  (P.μ + P.r) * f w - P.μ * f (w + P.β) + P.ρ * (P.wbar - w) * derivWithin f (Set.Iic w) w
    - (P.μ * P.R - P.c) + (P.ρ - P.r) * w

/-- The suspension-state operator (19): `(𝒜_∅ f)(w) = r f(w) − ρ w f′(w) + (ρ − r)w − Rµ̲`,
with `f′(w)` the left derivative (p. 15). -/
noncomputable def A0 (f : ℝ → ℝ) (w : ℝ) : ℝ :=
  P.r * f w - P.ρ * w * derivWithin f (Set.Iic w) w + (P.ρ - P.r) * w - P.R * P.μlow

/-- The optimality condition (20)–(22) of Theorem 1 for a pair `(V_I, V_∅)`: (20) for `w > 0`,
(21) for `w ≥ 0`, and (22). -/
def OptCond (VI V0 : ℝ → ℝ) : Prop :=
  (∀ w, 0 < w → 0 ≤ P.AI VI w ∧ 0 ≤ P.A0 V0 w) ∧
    (∀ w, 0 ≤ w → 0 ≤ VI w - V0 w ∧ VI w - V0 w ≤ P.K) ∧ P.vlow ≤ VI 0 ∧ P.vlow ≤ V0 0

/-- The working-state value function (31), p. 23: the line from `v̲` at `0` to `V̄` at `w̄`,
constant `V̄` for `w ≥ w̄`. (Both branches give `V̄` at `w = w̄`.) -/
noncomputable def VI31 (w : ℝ) : ℝ :=
```
（后面还有 10 行没有显示）

### 54. NonmonotoneSubmod_Shared_Submodular
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonmonotoneSubmod.Shared.Submodular`　第 0 层，15 篇，全局榜 第 20，另有 2 个文件里有副本（`IsSubmodular`、`Submodular`）

```lean
import Mathlib

namespace NonmonotoneSubmod.Shared

/-- Definition 1.1 (Feige–Mirrokni–Vondrák 2011, p. 1133): a set function `f : 2^X → ℝ` on a
finite ground set `X` is submodular if `f (S ∪ T) + f (S ∩ T) ≤ f S + f T` for all `S, T ⊆ X`. -/
def Submodular {X : Type} [Fintype X] [DecidableEq X] (f : Finset X → ℝ) : Prop :=
  ∀ S T : Finset X, f (S ∪ T) + f (S ∩ T) ≤ f S + f T

end NonmonotoneSubmod.Shared
```

### 55. CropMSP_MarketUnc_Model
共 17 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CropMSP.MarketUnc.Params.Standing`　第 0 层，10 篇，全局榜 第 26，另有 10 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace CropMSP.MarketUnc

open MeasureTheory

structure Params where
  a : ℝ
  θ : ℝ
  α : ℝ

noncomputable def tau0 (P : Params) : ℝ := (P.a - (1 - 2 * P.α) * P.θ) / 2
noncomputable def tau (P : Params) (m : ℝ) : ℝ := min 1 (max m (tau0 P))

def Params.Standing (P : Params) : Prop :=
  0 < P.α ∧ P.α < 1 / 2 ∧ 0 < P.θ ∧ 1 + P.θ < P.a ∧ tau0 P < 1

def price (P : Params) (q ε : ℝ) : ℝ := P.a - q + ε
def effPrice (P : Params) (m q ε : ℝ) : ℝ := max m (price P q ε)

noncomputable def lossProb (P : Params) (m q c : ℝ) : ℝ :=
  (volume {ε ∈ Set.Icc (-P.θ) P.θ | effPrice P m q ε ≤ c}).toReal / (2 * P.θ)

def Lucrative (P : Params) (m q c : ℝ) : Prop := lossProb P m q c ≤ P.α
def sowers (P : Params) (m q : ℝ) : Set ℝ :=
  {c ∈ Set.Icc (0 : ℝ) 1 | Lucrative P m q c}

def IsEquilibrium (P : Params) (m q : ℝ) : Prop :=
  q ∈ Set.Icc (0 : ℝ) 1 ∧ (volume (sowers P m q)).toReal = q

def Admissible (P : Params) (m q : ℝ) : Prop :=
  P.a - q - P.θ ≤ m ∧ m ≤ P.a - q + P.θ

noncomputable def expEps (P : Params) (g : ℝ → ℝ) : ℝ :=
  (∫ ε in (-P.θ)..P.θ, g ε) / (2 * P.θ)

noncomputable def farmerSurplus (P : Params) (m q : ℝ) : ℝ :=
  ∫ c in sowers P m q, (expEps P (fun ε => effPrice P m q ε) - c)

noncomputable def expenditure (P : Params) (m q : ℝ) : ℝ :=
  q * expEps P (fun ε => max 0 (m - price P q ε))

noncomputable def consumerSurplus (P : Params) (q : ℝ) : ℝ :=
  expEps P (fun ε => ∫ x in (0 : ℝ)..q, (price P x ε - price P q ε))

noncomputable def netBenefit (P : Params) (m q : ℝ) : ℝ :=
  farmerSurplus P m q - expenditure P m q

noncomputable def netSocialValue (P : Params) (m q : ℝ) : ℝ :=
  farmerSurplus P m q + consumerSurplus P q - expenditure P m q

end CropMSP.MarketUnc
```

### 56. CostlyPriceInterp_MarketEq_Model
共 15 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CostlyPriceInterp.MarketEq.Params.Standing`　第 0 层，9 篇，全局榜 第 28，另有 8 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace CostlyPriceInterp.MarketEq

/-- The primitive data of the Vives–Yang asset market (§3.1, pp. 9–12): the precisions
`tv` (τ_v) of the learnable fundamental ṽ, `txi` (τ_ξ) of the unlearnable part ξ̃, `teps` (τ_ε) of
the private-signal noise ε̃_i, `te` (τ_e) of the idiosyncratic interpretation noise ẽ_i, `tu` (τ_u)
of the common interpretation noise ũ, `teta` (τ_η) the common sophistication level (precision of
η̃_i), and the CARA risk aversion `gam` (γ). -/
structure Params where
  tv : ℝ
  txi : ℝ
  teps : ℝ
  te : ℝ
  tu : ℝ
  teta : ℝ
  gam : ℝ

/-- Standing assumptions (§3.1; Proposition 1; Corollary 1): every precision and γ is positive. -/
def Params.Standing (P : Params) : Prop :=
  0 < P.tv ∧ 0 < P.txi ∧ 0 < P.teps ∧ 0 < P.te ∧ 0 < P.tu ∧ 0 < P.teta ∧ 0 < P.gam

/-- Σ(α): covariance matrix of investor i's signals (s̃_i, s̃_{p,i}, z̃_i)
= (ṽ + ε̃_i, ṽ + (α+1)ũ + ẽ_i, ũ + ẽ_i + η̃_i), when the price signal is s̃_p = ṽ + αũ. -/
noncomputable def sigCov (P : Params) (α : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![1 / P.tv + 1 / P.teps, 1 / P.tv, 0;
     1 / P.tv, 1 / P.tv + (α + 1) ^ 2 / P.tu + 1 / P.te, (α + 1) / P.tu + 1 / P.te;
     0, (α + 1) / P.tu + 1 / P.te, 1 / P.tu + 1 / P.te + 1 / P.teta]

/-- c: covariance of (s̃_i, s̃_{p,i}, z̃_i) with ṽ. -/
noncomputable def sigCovV (P : Params) : Fin 3 → ℝ :=
  ![1 / P.tv, 1 / P.tv, 0]

/-- (β_s, β_p, β_z) := Σ(α)⁻¹ c, the jointly-Gaussian conditional-mean coefficients of (16):
E(ṽ | s̃_i, s̃_{p,i}, z̃_i) = β_s s̃_i + β_p s̃_{p,i} + β_z z̃_i. -/
noncomputable def bayesCoef (P : Params) (α : ℝ) : Fin 3 → ℝ :=
  Matrix.mulVec (sigCov P α)⁻¹ (sigCovV P)

/-- Var(Ṽ | s̃_i, s̃_{p,i}, z̃_i) = (1/τ_v − c·Σ(α)⁻¹c) + 1/τ_ξ (Gaussian conditioning, Ṽ = ṽ + ξ̃). -/
noncomputable def condVarV (P : Params) (α : ℝ) : ℝ :=
  1 / P.tv - dotProduct (sigCovV P) (bayesCoef P α) + 1 / P.txi

/-- Cross-sectional mean of the signals given (ṽ, ũ): the idiosyncratic noises ε̃_i, ẽ_i, η̃_i
average out over the continuum, leaving (ṽ, ṽ + (α+1)ũ, ũ). -/
def avgSignals (α v u : ℝ) : Fin 3 → ℝ :=
  ![v, v + (α + 1) * u, u]

/-- Aggregate demand ∫₀¹ D_i di of (8)–(9) at the price p̃ = a_v ṽ + a_u ũ, with α = a_u / a_v:
the common CARA demand (E(Ṽ|·) − p̃)/(γ Var(Ṽ|·)) evaluated at the averaged signals. -/
noncomputable def aggDemand (P : Params) (av au v u : ℝ) : ℝ :=
  (dotProduct (bayesCoef P (au / av)) (avgSignals (au / av) v u) - (av * v + au * u)) /
    (P.gam * condVarV P (au / av))

/-- A linear financial market equilibrium (§4, p. 17; (11)): price coefficients (a_v, a_u) with
a_v ≠ 0 such that the market clears (9) for every realization (ṽ, ũ). -/
def IsLinearEq (P : Params) (av au : ℝ) : Prop :=
  av ≠ 0 ∧ ∀ v u : ℝ, aggDemand P av au v u = 0

/-- τ_p of (15) (common sophistication τ_η). -/
noncomputable def tauP (P : Params) (α : ℝ) : ℝ :=
  (P.te * P.tu + (P.te + P.tu) * P.teta) / (P.tu + P.te * (α + 1) ^ 2 + α ^ 2 * P.teta)

/-- The closed form of a_v in Proposition 1, as a function of α. -/
noncomputable def avOf (P : Params) (α : ℝ) : ℝ :=
  (P.teps + tauP P α) / (P.tv + P.teps + tauP P α)

/-- The closed form of a_u in Proposition 1, as a function of α. -/
noncomputable def auOf (P : Params) (α : ℝ) : ℝ :=
  tauP P α / (P.tv + P.teps + tauP P α) *
    (P.tu * (P.te + α * P.te + α * P.teta) / (P.te * P.tu + P.te * P.teta + P.tu * P.teta))

/-- f(α), the left-hand side of the cubic (18). -/
noncomputable def cubicF (P : Params) (α : ℝ) : ℝ :=
  (P.te * P.teps + P.teps * P.teta) * α ^ 3 + 2 * P.te * P.teps * α ^ 2
    + (P.te * P.teps + P.te * P.teta + P.tu * P.teps) * α - P.te * P.tu

/-- The cubic (18) as a Mathlib `Cubic`, with coefficients (a, b, c, d). -/
noncomputable def cubic18 (P : Params) : Cubic ℝ :=
  ⟨P.te * P.teps + P.teps * P.teta, 2 * P.te * P.teps,
    P.te * P.teps + P.te * P.teta + P.tu * P.teps, -(P.te * P.tu)⟩
```
（后面还有 6 行没有显示）

### 57. SupplyFlex_SupplierLed_Setting
共 25 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SupplyFlex.SupplierLed.Fbar`　第 0 层，4 篇，全局榜 第 32，另有 3 个文件里有副本（`Fbar`）

```lean
import Mathlib
import Definitions.Def_SupplyChainTheory_contracts

namespace SupplyFlex.SupplierLed

open MeasureTheory
open scoped ENNReal

/-- Model data of §2, pp. 7–8: retail price `r`, regular production cost `c` per unit of input,
expedited supply cost `s` per unit, reliability `p = P(α = 1)`, demand density `f`, and the
right end `abar` of the support `[0, ā)` of demand (`ā = ∞` allowed). -/
structure Model where
  r : ℝ
  c : ℝ
  s : ℝ
  p : ℝ
  f : ℝ → ℝ
  abar : ℝ≥0∞

/-- The support `[0, ā)` of the demand distribution (Assumption 2). -/
def supp (abar : ℝ≥0∞) : Set ℝ := {x | 0 ≤ x ∧ ENNReal.ofReal x < abar}

/-- The law of demand `D`: Lebesgue measure with density `f`. -/
noncomputable def demandLaw (f : ℝ → ℝ) : Measure ℝ :=
  volume.withDensity (fun x => ENNReal.ofReal (f x))

/-- The survival function `F̄(x) = P(D > x) = ∫_x^∞ f`. -/
noncomputable def Fbar (f : ℝ → ℝ) (x : ℝ) : ℝ := ∫ t in Set.Ioi x, f t

/-- `G(q) = F̄(q)[1 − q f(q)/F̄(q)] = F̄(q) − q f(q)`, the left side of (1)–(3). -/
noncomputable def G (f : ℝ → ℝ) (q : ℝ) : ℝ := Fbar f q - q * f q

/-- Assumption 2's IGFR: the generalized failure rate `g(ξ) = ξ f(ξ) / F̄(ξ)` is increasing
(non-decreasing) on the support `[0, ā)`. -/
def IGFR (f : ℝ → ℝ) (abar : ℝ≥0∞) : Prop :=
  MonotoneOn (fun ξ => ξ * f ξ / Fbar f ξ) (supp abar)

/-- Standing assumptions: `c > 0`, `p ∈ (0, 1]`, Assumption 1 (`min{s, r} > c/p`), Assumption 2
(support `[0, ā)` with a positive density there, IGFR), a probability density with finite mean
(Table A1.1), and — added, disclosed — continuity of `f` on `[0, ā)`. -/
structure Model.Std (M : Model) : Prop where
  c_pos : 0 < M.c
  p_pos : 0 < M.p
  p_le_one : M.p ≤ 1
  assm1_s : M.c / M.p < M.s
  assm1_r : M.c / M.p < M.r
  abar_pos : 0 < M.abar
  f_meas : Measurable M.f
  f_pos : ∀ x ∈ supp M.abar, 0 < M.f x
  f_zero : ∀ x, x ∉ supp M.abar → M.f x = 0
  f_int : Integrable M.f ∧ ∫ x, M.f x = 1
  mean_fin : Integrable (fun x => x * M.f x)
  igfr : IGFR M.f M.abar
  f_cont : ContinuousOn M.f (supp M.abar)

/-- The two contracts. -/
inductive Regime
  | priceOnly
  | flex

/-- Admissible guaranteed fractions `b = β̄ = 1 − β`: the price-only contract forces `b = 1`,
the supply-flexibility contract allows any `b ∈ [0, 1]`. -/
def Regime.B : Regime → Set ℝ
  | .priceOnly => {1}
  | .flex => Set.Icc 0 1

/-- Expectation over the disruption `α ∼ Bernoulli(p)`; `α = true` means regular production
succeeds. -/
def Eα (p : ℝ) (h : Bool → ℝ) : ℝ := p * h true + (1 - p) * h false

/-- Supplier's ex-post profit: input `y`, output `α y`, delivery `z`, shortfall expedited at `s`. -/
def supplierExPost (M : Model) (w y z : ℝ) (α : Bool) : ℝ :=
  w * z - M.c * y - M.s * max (z - (if α then y else 0)) 0

/-- Buyer's profit given delivery `z`, in expectation over demand: `r E min(z, D) − w z`. -/
noncomputable def buyerExPost (M : Model) (w z : ℝ) : ℝ :=
  M.r * SupplyChainTheory.expSales (demandLaw M.f) z - w * z

/-- A strategy profile: the supplier's contract `(w, b)`, the buyer's order rule `Q(w, b)`, the
supplier's production rule `Y(w, b, q)` and delivery rule `Z(w, b, q, y, α)`. -/
```
（后面还有 87 行没有显示）

### 58. SingCtrlLevy_Barrier_Levy
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SingCtrlLevy.Barrier.Triplet`　第 0 层，3 篇，全局榜 第 37，另有 2 个文件里有副本（`Design`、`Model`、`Triplet`）

```lean
import Mathlib

namespace SingCtrlLevy.Barrier

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

/-- A Lévy triplet `(γ, σ, Π)`: drift `γ`, Gaussian coefficient `σ`, Lévy measure `Π`
(Noba–Yamazaki, arXiv:2008.03021v3, §2.1, p. 3). -/
structure Triplet where
  /-- the drift coefficient `γ` -/
  γ : ℝ
  /-- the Gaussian coefficient `σ` -/
  σ : ℝ
  /-- the Lévy measure `Π` -/
  levyMeasure : Measure ℝ

/-- The triplet is admissible: `σ ≥ 0`, `Π{0} = 0` and `∫ (1 ∧ z²) Π(dz) < ∞`. -/
def Triplet.IsLevy (T : Triplet) : Prop :=
  0 ≤ T.σ ∧ T.levyMeasure {0} = 0 ∧
    ∫⁻ z, ENNReal.ofReal (min 1 (z ^ 2)) ∂T.levyMeasure < ⊤

/-- The characteristic exponent (p. 3):
`Ψ(u) = -iγu + σ²u²/2 + ∫ (1 - e^{iuz} + iuz 1{|z|<1}) Π(dz)`, so that
`E[e^{iuX_t}] = e^{-tΨ(u)}`. -/
noncomputable def levyExp (T : Triplet) (u : ℝ) : ℂ :=
  -Complex.I * (T.γ : ℂ) * (u : ℂ) + ((T.σ ^ 2 / 2 * u ^ 2 : ℝ) : ℂ)
    + ∫ z, (1 - Complex.exp (Complex.I * (u : ℂ) * (z : ℂ))
        + Complex.I * (u : ℂ) * (z : ℂ) * ((Set.Ioo (-1 : ℝ) 1).indicator (fun _ => (1 : ℂ)) z))
        ∂T.levyMeasure

/-- `X = (X_t)_{t ≥ 0}` is a Lévy process started at `0` with triplet `T` on `(Ω, P)`:
every `X_t` is measurable, `X_0 = 0`, independent and stationary increments, càdlàg paths,
`T` is a Lévy triplet, and `E[e^{iuX_t}] = e^{-tΨ(u)}` for all `t ≥ 0`, `u ∈ ℝ`.
The law `P_x` of the paper is the law of `x + X` under `P`. -/
structure IsLevyWith {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (X : ℝ≥0 → Ω → ℝ) (T : Triplet) : Prop where
  measurable : ∀ t, Measurable (X t)
  zero : ∀ ω, X 0 ω = 0
  indepIncrements : HasIndepIncrements X P
  stationaryIncrements : ∀ s t : ℝ≥0,
    IdentDistrib (fun ω => X (s + t) ω - X s ω) (X t) P P
  rightCont : ∀ ω (t : ℝ≥0), ContinuousWithinAt (fun s => X s ω) (Set.Ici t) t
  leftLim : ∀ ω (t : ℝ≥0), 0 < t → ∃ l : ℝ, Tendsto (fun s => X s ω) (𝓝[<] t) (𝓝 l)
  triplet : T.IsLevy
  charFun : ∀ (t : ℝ≥0) (u : ℝ),
    ∫ ω, Complex.exp (Complex.I * (u : ℂ) * (X t ω : ℂ)) ∂P
      = Complex.exp (-((t : ℝ) : ℂ) * levyExp T u)

/-- Bounded variation paths (p. 3): `σ = 0` and `∫_{|z|<1} |z| Π(dz) < ∞`. -/
def Triplet.BoundedVariation (T : Triplet) : Prop :=
  T.σ = 0 ∧ ∫⁻ z in Set.Ioo (-1 : ℝ) 1, ENNReal.ofReal |z| ∂T.levyMeasure < ⊤

/-- Driftless compound Poisson (§5, p. 21): `Ψ(u) = ∫ (1 - e^{iuz}) Π(dz)` with `Π` finite,
i.e. `σ = 0`, `Π` finite and `γ = ∫_{(-1,1)} z Π(dz)`. -/
def Triplet.DriftlessCP (T : Triplet) : Prop :=
  T.σ = 0 ∧ IsFiniteMeasure T.levyMeasure ∧
    T.γ = ∫ z in Set.Ioo (-1 : ℝ) 1, z ∂T.levyMeasure

/-- Assumption 2(ii) (p. 4): `∃ θ̄ > 0, ∫_{ℝ∖(-1,1)} e^{θ̄|z|} Π(dz) < ∞`. -/
def Assumption2ii (T : Triplet) : Prop :=
  ∃ θ : ℝ, 0 < θ ∧
    ∫⁻ z in (Set.Ioo (-1 : ℝ) 1)ᶜ, ENNReal.ofReal (Real.exp (θ * |z|)) ∂T.levyMeasure < ⊤

/-- The class `Cⁿ_poly` (p. 13): `n`-times continuously differentiable `g` with
`|g(x)| < b₁|x|^M + b₂` for some `b₁, b₂ > 0`, `M ∈ ℕ`. -/
def CPoly (n : ℕ) (g : ℝ → ℝ) : Prop :=
  ContDiff ℝ n g ∧ ∃ b₁ b₂ : ℝ, 0 < b₁ ∧ 0 < b₂ ∧ ∃ M : ℕ, ∀ x, |g x| < b₁ * |x| ^ M + b₂

/-- Assumption 3 (p. 13): if `X` has unbounded variation, then `f ∈ C²(ℝ)` and `f''` has
polynomial growth. -/
def Assumption3 (T : Triplet) (f : ℝ → ℝ) : Prop :=
  ¬ T.BoundedVariation →
    ContDiff ℝ 2 f ∧ ∃ k₁ k₂ : ℝ, ∃ N : ℕ, ∀ x, |iteratedDeriv 2 f x| ≤ k₁ + k₂ * |x| ^ N

/-- The infinitesimal generator (p. 13):
`Lg(x) = γg'(x) + σ²g''(x)/2 + ∫ (g(x+z) - g(x) - g'(x) z 1{|z|<1}) Π(dz)`. -/
noncomputable def gen (T : Triplet) (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  T.γ * deriv g x + T.σ ^ 2 / 2 * deriv (deriv g) x
    + ∫ z, (g (x + z) - g x - deriv g x * z * (Set.Ioo (-1 : ℝ) 1).indicator 1 z) ∂T.levyMeasure
```
（后面还有 2 行没有显示）

### 59. SLPEPricing_Regret_Model
共 29 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SLPEPricing.Regret.r`　第 0 层，5 篇，全局榜 第 38，另有 5 个文件里有副本（`baseProfit`、`revRate`、`revenue`、`cost`）

```lean
import Mathlib

namespace SLPEPricing.Regret

/-! # Perakis & Singhvi, SSRN 3336949, §2–§3 (pp. 8–18): the additive-noise demand model, the
standing assumptions (Assumption 1, Theorem 1's gradient condition, `2 > μ ≥ M`), the SLPE round
schedule and price recursion (Algorithm 1, p. 14, with `d_est` of p. 18), regret (4), LPC (5),
Assumption 2 on a noise realisation, and the concentration event of Lemma 4's proof.

Periods are 0-based (`t = 0, …, T-1` is the paper's `t = 1, …, T`); rounds are 1-based
(`i = 1` is the first round, `Delta μ 1 = 1/2`). -/

/-- Revenue (2), p. 9: `r(p) = p d(p)`. -/
def r (d : ℝ → ℝ) (p : ℝ) : ℝ := p * d p

/-- Lemma 4's constant (p. 17): `M = (1/c)(1/ρ² + K₁/6 + κ/4) + K₁/12 + 4κ`. -/
noncomputable def Mconst (c ρ K₁ κ : ℝ) : ℝ := (1 / c) * (1 / ρ ^ 2 + K₁ / 6 + κ / 4) + K₁ / 12 + 4 * κ

/-- The standing hypotheses of Theorem 1 (pp. 10–12, 16–17), shared by every model statement.
`d` is the unknown demand, `pstar` the revenue-maximising price, `κ` the constant of
Assumption 1, `K₁` a bound on the derivatives of order `≤ 3`, `c` the constant of the gradient
condition, and `μ, ρ` the parameters of SLPE. -/
structure Standing (d : ℝ → ℝ) (pstar κ K₁ c μ ρ : ℝ) : Prop where
  /-- `d` is three times continuously differentiable ("w-differentiable", w ≥ 3). -/
  smooth : ContDiff ℝ 3 d
  /-- Demand is non-increasing on the price range `[0, 1]`. -/
  antitone : AntitoneOn d (Set.Icc 0 1)
  /-- Demand is nonnegative on the price range `[0, 1]`. -/
  nonneg : ∀ p ∈ Set.Icc (0 : ℝ) 1, 0 ≤ d p
  /-- The optimal price is strictly positive ... -/
  pstar_pos : 0 < pstar
  /-- ... and below the upper end of the price range. -/
  pstar_lt_one : pstar < 1
  /-- `pstar` is the unique maximiser of the revenue `r` on `[0, 1]`. -/
  unique_max : ∀ p ∈ Set.Icc (0 : ℝ) 1, p ≠ pstar → r d p < r d pstar
  /-- Assumption 1's constant is positive. -/
  kappa_pos : 0 < κ
  /-- Assumption 1 (p. 10), required on `[-1, 2]`. -/
  assumption1 : ∀ p ∈ Set.Icc (-1 : ℝ) 2, d pstar - κ * (p - pstar) ^ 2 ≤ -(deriv d p) * pstar
  /-- `K₁` bounds `|d^{(k)}|`, `k = 0, …, 3`, on `[-1, 2]`. -/
  K1_bound : ∀ k ≤ 3, ∀ p ∈ Set.Icc (-1 : ℝ) 2, |iteratedDeriv k d p| ≤ K₁
  /-- The constant of the gradient condition is positive. -/
  c_pos : 0 < c
  /-- Theorem 1's gradient condition `|d'(p*)| ≥ (K₁/24 + κ/4)·(1/4) + c/2`. -/
  gradient : (K₁ / 24 + κ / 4) * (1 / 4) + c / 2 ≤ |deriv d pstar|
  /-- The sample-size parameter is positive. -/
  rho_pos : 0 < ρ
  /-- `μ ≥ M`. -/
  mu_ge : Mconst c ρ K₁ κ ≤ μ
  /-- `μ < 2`. -/
  mu_lt : μ < 2

/-! ## The round schedule (deterministic; depends on `μ, ρ, T` only) -/

/-- Half-width `Δ_i` of round `i` (1-based): `Δ_1 = 1/2`, `Δ_{i+1} = μ Δ_i²`.
The value at the unused index `0` is also `1/2`. -/
noncomputable def Delta (μ : ℝ) : ℕ → ℝ
  | 0 => 1 / 2
  | 1 => 1 / 2
  | (i + 2) => μ * Delta μ (i + 1) ^ 2

/-- Number of periods `n_i = ⌈2ρ⁴ log(T)/Δ_i⁴⌉` spent at each of the three prices of round `i`. -/
noncomputable def nRound (μ ρ : ℝ) (T i : ℕ) : ℕ :=
  ⌈2 * ρ ^ 4 * Real.log (T : ℝ) / Delta μ i ^ 4⌉₊

/-- The 0-based period at which round `i` (1-based) starts: `3 ∑_{1 ≤ j < i} n_j`. -/
noncomputable def roundStart (μ ρ : ℝ) (T i : ℕ) : ℕ :=
  3 * ∑ j ∈ Finset.Ico 1 i, nRound μ ρ T j

/-- Round `i`'s estimate `p̃*_i` affects a charged price: round `i + 1` starts before `T`. -/
def UsedRound (μ ρ : ℝ) (T i : ℕ) : Prop :=
  roundStart μ ρ T (i + 1) < T

/-- The number of rounds that charge at least one period: `#{i ≥ 1 : roundStart i < T}`
(searched over `1 ≤ i ≤ T`, which contains every such round once `n_j ≥ 1`). -/
noncomputable def iMax (μ ρ : ℝ) (T : ℕ) : ℕ :=
  ((Finset.Icc 1 T).filter (fun i => roundStart μ ρ T i < T)).card

/-! ## The policy: it sees only `T, μ, ρ`, the two selectors, and the observations -/

```
（后面还有 138 行没有显示）

### 60. RiskEU_OOSUVar_Setting
共 27 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RiskEU.OOSUVar.ones`　第 0 层，12 篇，全局榜 第 39，另有 13 个文件里有副本（`ones`、`d19`、`d6`、`eN`）

```lean
import Mathlib

namespace RiskEU.OOSUVar

open MeasureTheory ProbabilityTheory Matrix

/-- The `N`-vector of ones, `e`. -/
def ones (N : ℕ) : Fin N → ℝ := fun _ => 1

/-- A market of `N` stocks (§3.1, p. 9–10): mean excess returns `mu` (µ), covariance matrix
`Sigma` (Σ), and the investor's risk-aversion coefficient `gamma` (γ). -/
structure Market (N : ℕ) where
  mu : Fin N → ℝ
  Sigma : Matrix (Fin N) (Fin N) ℝ
  gamma : ℝ

namespace Market

variable {N : ℕ} (M : Market N)

/-- Standing assumptions: Assumption 1 (`N ≥ 2`, `T > N + 7`, p. 11), Σ positive definite (p. 9),
and γ > 0 (p. 10). -/
def Standing (T : ℕ) : Prop :=
  2 ≤ N ∧ N + 7 < T ∧ M.Sigma.PosDef ∧ 0 < M.gamma

/-- σ²_g = (eᵀΣ⁻¹e)⁻¹, eq. (6). -/
noncomputable def sigmaG2 : ℝ := (ones N ⬝ᵥ (M.Sigma⁻¹ *ᵥ ones N))⁻¹

/-- µ_g = µᵀΣ⁻¹e (eᵀΣ⁻¹e)⁻¹, eq. (5). -/
noncomputable def muG : ℝ := (M.mu ⬝ᵥ (M.Sigma⁻¹ *ᵥ ones N)) * M.sigmaG2

/-- ψ² = µᵀΣ⁻¹µ − µ_g²/σ²_g, eq. (7). -/
noncomputable def psi2 : ℝ := M.mu ⬝ᵥ (M.Sigma⁻¹ *ᵥ M.mu) - M.muG ^ 2 / M.sigmaG2

/-- The population GMV portfolio w_g = Σ⁻¹e(eᵀΣ⁻¹e)⁻¹, eq. (3). -/
noncomputable def wg : Fin N → ℝ := M.sigmaG2 • (M.Sigma⁻¹ *ᵥ ones N)

/-- The population matrix B = Σ⁻¹(I − e w_gᵀ), eq. (4). -/
noncomputable def B : Matrix (Fin N) (Fin N) ℝ := M.Sigma⁻¹ * (1 - vecMulVec (ones N) M.wg)

/-- The out-of-sample utility of a weight vector `w`, U(w) = wᵀµ − (γ/2) wᵀΣw, eqs. (1), (12),
evaluated with the population µ and Σ. -/
noncomputable def U (w : Fin N → ℝ) : ℝ := w ⬝ᵥ M.mu - M.gamma / 2 * (w ⬝ᵥ (M.Sigma *ᵥ w))

end Market

section Sample

variable {N T : ℕ}

/-- The sample mean µ̂ = (1/T) Σ_t r_t of a data matrix `x` (rows `x t` = r_t), eq. (9). -/
noncomputable def sampleMean (x : Fin T → Fin N → ℝ) : Fin N → ℝ := (T : ℝ)⁻¹ • ∑ t, x t

/-- The sample covariance Σ̂ = (1/T) Σ_t (r_t − µ̂)(r_t − µ̂)ᵀ (normalised by 1/T), eq. (9). -/
noncomputable def sampleCov (x : Fin T → Fin N → ℝ) : Matrix (Fin N) (Fin N) ℝ :=
  (T : ℝ)⁻¹ • ∑ t, vecMulVec (x t - sampleMean x) (x t - sampleMean x)

/-- The sample GMV portfolio ŵ_g = Σ̂⁻¹e(eᵀΣ̂⁻¹e)⁻¹, the sample counterpart of (3). -/
noncomputable def wHatG (x : Fin T → Fin N → ℝ) : Fin N → ℝ :=
  (ones N ⬝ᵥ ((sampleCov x)⁻¹ *ᵥ ones N))⁻¹ • ((sampleCov x)⁻¹ *ᵥ ones N)

/-- B̂ = Σ̂⁻¹(I − e ŵ_gᵀ), the sample counterpart of B in (4). -/
noncomputable def BHat (x : Fin T → Fin N → ℝ) : Matrix (Fin N) (Fin N) ℝ :=
  (sampleCov x)⁻¹ * (1 - vecMulVec (ones N) (wHatG x))

/-- The sample zero-cost portfolio ŵ_z = B̂µ̂, the sample counterpart of (4). -/
noncomputable def wHatZ (x : Fin T → Fin N → ℝ) : Fin N → ℝ := BHat x *ᵥ sampleMean x

end Sample

namespace Market

variable {N T : ℕ} (M : Market N)

/-- The sample mean-variance (SMV) portfolio ŵ* = ŵ_g + (1/γ) ŵ_z, eq. (10). -/
noncomputable def wHatMV (x : Fin T → Fin N → ℝ) : Fin N → ℝ := wHatG x + M.gamma⁻¹ • wHatZ x

/-- The shrinkage portfolio ŵ*(κ) = (1 − κ) ŵ_g + κ ŵ*, eq. (11). -/
noncomputable def wShrink (κ : ℝ) (x : Fin T → Fin N → ℝ) : Fin N → ℝ :=
  (1 - κ) • wHatG x + κ • M.wHatMV x
```
（后面还有 67 行没有显示）

### 61. ChoiceCDLP_MNL_mnlObjective
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ChoiceCDLP.MNL.mnlObjective`　第 0 层，9 篇，全局榜 第 41

```lean
import Mathlib

namespace ChoiceCDLP.MNL

/-- The objective of the single-segment MNL offer-set problem (14) of Liu and van Ryzin (2008,
Proposition 6, p. 300), written for an offer set `S` of the consideration set `ι` (the paper's
`y_j = 1` iff `j ∈ S`): with preference weights `v j`, no-purchase weight `v₀` and scores `w j`,
`f(S) = (∑_{j ∈ S} w_j v_j) / (∑_{j ∈ S} v_j + v₀)`.
When `S = ∅` and `v₀ = 0` the quotient is `0 / 0 = 0` in Lean, the paper's convention
`h(0) := 0` (p. 309). -/
noncomputable def mnlObjective {ι : Type*} (v w : ι → ℝ) (v₀ : ℝ) (S : Finset ι) : ℝ :=
  (∑ j ∈ S, w j * v j) / (∑ j ∈ S, v j + v₀)

end ChoiceCDLP.MNL
```

### 62. FoundationsML_ReinforcementLearning_IsPolicy
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.IsPolicy`　第 0 层，19 篇，全局榜 第 42，另有 10 个文件里有副本（`IsPolicy`、`IsSelKernel`、`IsStationaryRandomized`、`IsUtilityProfile`）

```lean
import Mathlib

namespace FoundationsML.ReinforcementLearning

/-- Definition 17.2 (Policy; Mohri, Rostamizadeh & Talwalkar, *Foundations of Machine
Learning*, 2nd ed., MIT Press 2018, p. 381, PDF p. 398). A (stationary) policy is a mapping
`π : S → Δ(A)`, a probability distribution over actions at each state.

**Formalization Note.** `π : S → A → ℝ` with `IsPolicy π` asserting `π s` is a probability
distribution over the finite type `A`, for every `s`, rather than a `PMF`-valued function —
matches Theorem 17.7's own quantification "for any pair `(s,a)` with `π(s)(a) > 0`" directly. -/
def IsPolicy {S A : Type*} [Fintype A] (π : S → A → ℝ) : Prop :=
  ∀ s : S, (∀ a : A, 0 ≤ π s a) ∧ ∑ a : A, π s a = 1

end FoundationsML.ReinforcementLearning
```

### 63. StochasticBandit
共 5 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BanditAlgorithm.StochasticBandit`　第 0 层，10 篇，全局榜 第 45

```lean
import Mathlib.Probability.Moments.SubGaussian

/-!
Lattimore & Szepesvári, *Bandit Algorithms* (CUP 2020), Chapter 4 (§4.1-§4.5)
and the standing 1-subgaussian assumption of Chapters 6-9 (top of Ch 6, p.91).

A stochastic `k`-armed bandit is a tuple of reward (probability) distributions
on `ℝ`, one per arm, with means `μ i`, optimal mean `μ* = max_i μ i` and
suboptimality gaps `Δ i = μ* - μ i`.
-/

open MeasureTheory ProbabilityTheory NNReal

namespace BanditAlgorithm

/-- A stochastic `k`-armed bandit environment (L&S §4.1): a probability
distribution of rewards for each arm. -/
structure StochasticBandit (k : ℕ) where
  /-- The reward distribution of each arm. -/
  P : Fin k → Measure ℝ
  /-- Each arm's reward distribution is a probability measure. -/
  prob : ∀ i, IsProbabilityMeasure (P i)

attribute [instance] StochasticBandit.prob

/-- The mean reward `μ i` of arm `i`. -/
noncomputable def banditArmMean {k : ℕ} (ν : StochasticBandit k) (i : Fin k) : ℝ :=
  ∫ x, x ∂(ν.P i)

/-- The optimal mean reward `μ* = max_i μ i` (L&S §4.4). -/
noncomputable def banditOptimalMean {k : ℕ} (ν : StochasticBandit k) : ℝ :=
  ⨆ i, banditArmMean ν i

/-- The suboptimality gap `Δ i = μ* - μ i` of arm `i` (L&S §4.5). -/
noncomputable def banditGap {k : ℕ} (ν : StochasticBandit k) (i : Fin k) : ℝ :=
  banditOptimalMean ν - banditArmMean ν i

/-- The environment class `𝓔^k_SG(σ)`: every arm has integrable rewards and
`σ`-subgaussian centered reward `X - μ i` (standing assumption of L&S Ch 6-9;
`σ`-subgaussian = Mathlib's `HasSubgaussianMGF` with variance proxy `σ^2`). -/
def IsSubgaussianBandit {k : ℕ} (σ : ℝ≥0) (ν : StochasticBandit k) : Prop :=
  (∀ i, Integrable id (ν.P i)) ∧
  (∀ i, HasSubgaussianMGF (fun x ↦ x - banditArmMean ν i) (σ ^ 2) (ν.P i))

end BanditAlgorithm
```

### 64. ThreeOpSplitting_Convergence_WeakConvergence
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ThreeOpSplitting.Convergence.WeakTendsto`　第 0 层，13 篇，领域 convex-optimization 第 2，另有 3 个文件里有副本（`WeakTendsto`、`WeakConv`）

```lean
import Mathlib

open InnerProductSpace Filter Topology

namespace ThreeOpSplitting.Convergence

/-- Weak convergence `u k ⇀ x` in a real inner product space:
`⟪u k, y⟫ → ⟪x, y⟫` for every `y`. -/
def WeakTendsto {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (u : ℕ → H) (x : H) : Prop :=
  ∀ y : H, Tendsto (fun k => ⟪u k, y⟫_ℝ) atTop (𝓝 ⟪x, y⟫_ℝ)

end ThreeOpSplitting.Convergence
```

### 65. SennottDP_AvgFinite_Model
共 8 个声明，8 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SennottDP.AvgFinite.MDC`　第 0 层，4 篇，全局榜 第 48，另有 1 个文件里有副本（`MDC`）

```lean
import Mathlib

namespace SennottDP.AvgFinite

open scoped ENNReal NNReal

/-- A Markov decision chain (Sennott, §2.1, p. 16): a countable state space `S`, for each state
`i` a finite nonempty set of actions `A i`, nonnegative finite costs `C i a`, and transition
probabilities `P i a j` with `∑' j, P i a j = 1`. -/
structure MDC (S : Type*) (Act : Type*) [Countable S] where
  /-- the finite action set available in state `i` -/
  A : S → Finset Act
  /-- every action set is nonempty -/
  A_nonempty : ∀ i, (A i).Nonempty
  /-- the (finite, nonnegative) one-step cost -/
  C : S → Act → ℝ≥0
  /-- the transition probability from `i` to `j` under action `a` -/
  P : S → Act → S → ℝ≥0∞
  /-- each row is a probability distribution on `S` -/
  P_sum : ∀ i a, ∑' j, P i a j = 1

variable {S : Type*} {Act : Type*} [Countable S]

/-- A general (history-dependent, randomized) policy for the infinite horizon (§2.2, p. 20).
At time `n` with history `h_n = (i_0, a_0, …, i_{n-1}, a_{n-1}, i_n)` the action is drawn from the
distribution `θ(· | h_n)` on `A_{i_n}`. The history is encoded by the list of past state-action
pairs, **most recent first**, together with the current state: `prob [(i_{n-1},a_{n-1}), …,
(i_0,a_0)] i_n a = θ(a | h_n)`. -/
structure Policy (M : MDC S Act) where
  /-- `prob past i a` is the probability of choosing `a` in current state `i` after `past` -/
  prob : List (S × Act) → S → Act → ℝ≥0∞
  /-- only actions of `A i` are chosen -/
  prob_supp : ∀ past i a, a ∉ M.A i → prob past i a = 0
  /-- the choice is a probability distribution on `A i` -/
  prob_sum : ∀ past i, ∑ a ∈ M.A i, prob past i a = 1

/-- A (deterministic) stationary policy `f` (§2.2, p. 20): a distinguished action `f i ∈ A i` for
every state. -/
structure StationaryPolicy (M : MDC S Act) where
  /-- the action chosen in state `i` -/
  f : S → Act
  /-- the action is admissible -/
  mem : ∀ i, f i ∈ M.A i

open Classical in
/-- A stationary policy regarded as a general policy: it chooses `f i` with probability one. -/
noncomputable def StationaryPolicy.toPolicy {M : MDC S Act} (e : StationaryPolicy M) :
    Policy M where
  prob := fun _ i a => if a = e.f i then 1 else 0
  prob_supp := by
    intro past i a ha
    have : a ≠ e.f i := fun h => ha (h ▸ e.mem i)
    simp [this]
  prob_sum := by
    intro past i
    simp [e.mem i]

open Classical in
/-- Weight of the transition into the state `j` that follows the (most-recent-first) list `rest`:
the initial indicator `1{j = i}` if `rest` is empty, and `P_{k j}(b)` if the last pair of `rest`
is `(k, b)`. -/
noncomputable def prevWeight (M : MDC S Act) (i : S) : List (S × Act) → S → ℝ≥0∞
  | [], j => if j = i then 1 else 0
  | (k, b) :: _, j => M.P k b j

/-- `histProb θ i h` is `P_θ(X_0 = i_0, A_0 = a_0, …, X_t = i_t, A_t = a_t | X_0 = i)` for the list
`h = [(i_t,a_t), …, (i_0,a_0)]` (most recent first) (§2.3, pp. 22–23). -/
noncomputable def histProb {M : MDC S Act} (θ : Policy M) (i : S) : List (S × Act) → ℝ≥0∞
  | [] => 1
  | (j, a) :: rest => histProb θ i rest * prevWeight M i rest j * θ.prob rest j a

/-- The cost of the most recent state-action pair of a history (`0` for the empty list). -/
noncomputable def lastCost (M : MDC S Act) : List (S × Act) → ℝ≥0∞
  | [] => 0
  | (j, a) :: _ => (M.C j a : ℝ≥0∞)

/-- The statistical average cost at time `t`, `E_θ[C(X_t, A_t) | X_0 = i]` (2.6), p. 23: the sum
of `C(i_t, a_t)` against the law of the length-`(t+1)` state-action history. Valued in `[0, ∞]`. -/
noncomputable def expCost {M : MDC S Act} (θ : Policy M) (i : S) (t : ℕ) : ℝ≥0∞ :=
  ∑' h : List (S × Act), if h.length = t + 1 then histProb θ i h * lastCost M h else 0
```
（后面还有 2 行没有显示）

### 66. RegretBandits_Stochastic_klBernoulli
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RegretBandits.Stochastic.klBern`　第 0 层，10 篇，领域 regret 第 3，另有 4 个文件里有副本（`binaryKL`、`klBer`、`klBern`、`kl`）

```lean
import Mathlib

namespace RegretBandits.Stochastic

/-- `kl(p, q) = p ln(p/q) + (1 - p) ln((1 - p)/(1 - q))`, the Kullback–Leibler divergence between
Bernoulli distributions of parameters `p` and `q` (Bubeck and Cesa-Bianchi, arXiv:1204.5721v2,
p. 12). With Lean's conventions `0 * x = 0`, the formula gives the book's values for every
`p ∈ [0, 1]` and `q ∈ (0, 1)`; at `q ∈ {0, 1}`, `p ≠ q`, the book's value is `+∞` and this real
formula returns a junk value, so every statement using it excludes that case. -/
noncomputable def klBern (p q : ℝ) : ℝ :=
  p * Real.log (p / q) + (1 - p) * Real.log ((1 - p) / (1 - q))

end RegretBandits.Stochastic
```

### 67. RWPI_SqrtLasso_transportCost
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RWPI.SqrtLasso.transportCost`　第 0 层，13 篇，领域 distributionally-robust-optimization 第 1

```lean
import Mathlib

open MeasureTheory

namespace RWPI.SqrtLasso

/-- The optimal transport cost (discrepancy) `D_c(P, Q)` of Blanchet, Kang & Murthy, Eq. (7), p. 8:
`D_c(P, Q) = inf { E_π[c(U, W)] : π ∈ 𝒫(Z × Z), π_U = P, π_W = Q }`.
The infimum ranges over probability measures `π` on `Z × Z` whose first marginal is `P` and whose
second marginal is `Q`. The cost `c` is `[0, ∞]`-valued and the expectation is the lower Lebesgue
integral, so an infinite cost and an infinite expected cost are represented as `⊤`. If no such
coupling exists (e.g. `P` or `Q` is not a probability measure) the value is `⊤`. -/
noncomputable def transportCost {Z : Type*} [MeasurableSpace Z] (c : Z → Z → ENNReal)
    (P Q : Measure Z) : ENNReal :=
  ⨅ (π : Measure (Z × Z)) (_ : IsProbabilityMeasure π ∧ π.map Prod.fst = P ∧ π.map Prod.snd = Q),
    ∫⁻ w, c w.1 w.2 ∂π

end RWPI.SqrtLasso
```

### 68. DupacovaWets_Consistency_expect
共 2 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DupacovaWets.Consistency.expect`　第 0 层，9 篇，全局榜 第 51

```lean
import Mathlib
open MeasureTheory
open scoped ENNReal

namespace DupacovaWets.Consistency

/-- Dupačová–Wets (WP-86-41), p. 10, (3.2) and (3.6), with the convention of p. 10:
the expectation `E_Q g = ∫ g dQ` of an extended-real-valued function `g`, set equal to `+∞`
whenever `g` is not bounded above by a summable function (`∫ g⁺ dQ = ∞`), and equal to
`∫ g⁺ dQ - ∫ g⁻ dQ` otherwise (which is `-∞` when `∫ g⁻ dQ = ∞`). -/
noncomputable def expect {Ξ : Type*} [MeasurableSpace Ξ] (Q : Measure Ξ) (g : Ξ → EReal) :
    EReal :=
  if ∫⁻ ξ, (g ξ).toENNReal ∂Q = ∞ then ⊤
  else ((∫⁻ ξ, (g ξ).toENNReal ∂Q : ℝ≥0∞) : EReal) - ((∫⁻ ξ, (-g ξ).toENNReal ∂Q : ℝ≥0∞) : EReal)

/-- The expectation functional `x ↦ E_Q f(x, ·)` on `ℝⁿ`: `Ef = expectFn P f` (3.2) and
`E^ν f(·, ζ) = expectFn (P^ν(·, ζ)) f` (3.6). -/
noncomputable def expectFn {n : ℕ} {Ξ : Type*} [MeasurableSpace Ξ] (Q : Measure Ξ)
    (f : EuclideanSpace ℝ (Fin n) → Ξ → EReal) : EuclideanSpace ℝ (Fin n) → EReal :=
  fun x => expect Q (f x)

end DupacovaWets.Consistency
```

### 69. UnderstandingML_SGD
共 13 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `UnderstandingML.IsProjection`　第 0 层，15 篇，全局榜 第 52，另有 13 个文件里有副本（`IsProj`、`IsNearestPoint`、`IsProjection`、`IsNearest`）

```lean
import Definitions.Def_UnderstandingML_Convex

/-!
# Shalev-Shwartz and Ben-David, *Understanding Machine Learning*, Chapter 14:
# stochastic gradient descent

Shalev-Shwartz and Ben-David, *Understanding Machine Learning: From Theory to Algorithms*,
Cambridge University Press 2014, doi:10.1017/CBO9781107298019, §14.1–§14.5.

**Gradient descent (§14.1).** `w⁽¹⁾ = 0`, `w⁽ᵗ⁺¹⁾ = w⁽ᵗ⁾ − η vₜ` (14.4) with `vₜ = ∇f(w⁽ᵗ⁾)`,
output `w̄ = (1/T) ∑ₜ w⁽ᵗ⁾`.

**Subgradients (Definition 14.4).** `v` is a subgradient of `f` at `w` if
`f(u) ≥ f(w) + ⟨u − w, v⟩` for all `u`; the differential set is `∂f(w)`.

**SGD (§14.3).** `w⁽¹⁾ = 0`; at step `t` a random `vₜ` with `E[vₜ | w⁽ᵗ⁾] ∈ ∂f(w⁽ᵗ⁾)`;
`w⁽ᵗ⁺¹⁾ = w⁽ᵗ⁾ − η vₜ`; output `w̄`. The randomness is modelled as in §14.5: `vₜ = g(w⁽ᵗ⁾, zₜ)`
for a fresh example `zₜ ∼ D` and an oracle `g` whose expectation `E_z g(w, z)` is a subgradient
of `f` at `w`. For learning, `g(w, z)` is a subgradient of `ℓ(·, z)` at `w`, so that
`E_z g(w, z) ∈ ∂L_D(w)` (14.13).

**Projections and strong convexity (§14.4).** The projection of `w` onto a closed convex `H` is
`argmin_{x ∈ H} ‖x − w‖`; the strongly convex variant uses `ηₜ = 1/(λt)` and a projection after
each step.

**Conventions.** Iterates are indexed from `0`, so `gdIterates η v 0` is the book's `w⁽¹⁾` and
`gdIterates η v t` is `w⁽ᵗ⁺¹⁾`; the average over `T` steps is over `t = 0, …, T − 1`. The SGD
iterates driven by a finite sample `S : Fin T → Z` stop updating after `T` steps. The projection
`projOnto H w` is some nearest point when one exists (it is unique for closed convex `H`).
-/

open MeasureTheory
open scoped InnerProductSpace

namespace UnderstandingML

section Subgradients

variable {d : ℕ}

/-- **Definition 14.4**: `v` is a **subgradient** of `f` at `w`, `∀ u, f(u) ≥ f(w) + ⟨u − w, v⟩`. -/
def IsSubgradient (f : Vec d → ℝ) (w v : Vec d) : Prop :=
  ∀ u, f w + ⟪u - w, v⟫_ℝ ≤ f u

/-- The **differential set** `∂f(w)` (Definition 14.4). -/
def subdifferential (f : Vec d → ℝ) (w : Vec d) : Set (Vec d) := {v | IsSubgradient f w v}

/-- A subgradient of the hinge loss at `w` (Example 14.2): `0` if `1 − y⟨w, x⟩ ≤ 0`, else `−y x`. -/
noncomputable def hingeSubgradient (w : Vec d) (z : Vec d × ℝ) : Vec d :=
  if 1 - z.2 * ⟪w, z.1⟫_ℝ ≤ 0 then 0 else -(z.2 • z.1)

/-- **The projection lemma's projection**: `v` is a projection of `w` onto `H`, a point of `H`
closest to `w` (§14.4.1). -/
def IsProjection (H : Set (Vec d)) (w v : Vec d) : Prop :=
  v ∈ H ∧ ∀ x ∈ H, ‖v - w‖ ≤ ‖x - w‖

/-- A projection of `w` onto `H` when one exists (unique for closed convex `H`), else `w`. -/
noncomputable def projOnto (H : Set (Vec d)) (w : Vec d) : Vec d := by
  classical exact if h : ∃ v, IsProjection H w v then Classical.choose h else w

end Subgradients

section Descent

variable {d : ℕ}

/-- The iterates of an update rule `w⁽¹⁾ = 0`, `w⁽ᵗ⁺¹⁾ = w⁽ᵗ⁾ − η vₜ` (14.4), indexed from `0`. -/
noncomputable def gdIterates (η : ℝ) (v : ℕ → Vec d) : ℕ → Vec d
  | 0 => 0
  | t + 1 => gdIterates η v t - η • v t

/-- The averaged output `w̄ = (1/T) ∑_{t < T} w⁽ᵗ⁾` of `T` steps of (14.4). -/
noncomputable def gdAverage (η : ℝ) (v : ℕ → Vec d) (T : ℕ) : Vec d :=
  (T : ℝ)⁻¹ • ∑ t ∈ Finset.range T, gdIterates η v t

end Descent

section SGD

variable {d : ℕ} {Z : Type*} [MeasurableSpace Z]
```
（后面还有 40 行没有显示）

### 70. RetailVariety_Structure_Model
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RetailVariety.Structure.popularSet`　第 0 层，13 篇，全局榜 第 53，另有 18 个文件里有副本（`nbr`、`prefixJobs`、`complete`、`prefixSet`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace RetailVariety.Structure

/-- The most-popular sets `A_i = {1, …, i}` (§3.1, p. 1503). Variant `j` of the paper is
`⟨j - 1, _⟩ : Fin n`, so `A_i` is the set of indices with `val < i`; `A_0 = ∅`, `A_n = N`. -/
def popularSet (n i : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun j : Fin n => j.val < i)

/-- MNL choice probability (1), p. 1499: `q_j(S) = v_j / (∑_{i ∈ S} v_i + v_0)`.
The no-purchase preference `v0` is a separate real number, not a variant. -/
noncomputable def share {n : ℕ} (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n)) (j : Fin n) : ℝ :=
  v j / (∑ i ∈ S, v i + v0)

/-- The critical fractile `z = Φ⁻¹(1 - c/p)` of (6), p. 1502, with `Φ` the standard normal
c.d.f.; written as the least `x` with `Φ(x) ≥ 1 - c/p`. -/
noncomputable def criticalFractile (p c : ℝ) : ℝ :=
  sInf {x : ℝ | 1 - c / p ≤ cdf (gaussianReal 0 1) x}

/-- Independent-population store profit (7), p. 1502:
`π_I(S, v) = (p - c) λ ∑_{j∈S} q_j - (p σ λ^β e^{-z²/2} / √(2π)) ∑_{j∈S} q_j^β`. -/
noncomputable def profitI {n : ℕ} (p c lam σ β : ℝ) (v : Fin n → ℝ) (v0 : ℝ)
    (S : Finset (Fin n)) : ℝ :=
  (p - c) * lam * ∑ j ∈ S, share v v0 S j
    - (p * σ * lam ^ β * Real.exp (-(criticalFractile p c) ^ 2 / 2) / Real.sqrt (2 * Real.pi))
      * ∑ j ∈ S, share v v0 S j ^ β

/-- Trend-following store profit (8), p. 1502: `π_T(S, v) = ∑_{j∈S} (p q_j - c)⁺ λ`. -/
noncomputable def profitT {n : ℕ} (p c lam : ℝ) (v : Fin n → ℝ) (v0 : ℝ)
    (S : Finset (Fin n)) : ℝ :=
  ∑ j ∈ S, max (p * share v v0 S j - c) 0 * lam

/-- `f(δ) = ∑_{j∈S} v_j + δ + v_0`, (9), p. 1503. -/
noncomputable def fDen {n : ℕ} (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n)) (δ : ℝ) : ℝ :=
  ∑ j ∈ S, v j + δ + v0

/-- `g_I(δ)` of (10), p. 1503:
`(p - c) λ (∑_{j∈S} v_j + δ) - (p σ λ^β e^{-z²/2}/√(2π)) (∑_{j∈S} v_j^β + δ^β) f(δ)^{1-β}`. -/
noncomputable def gI {n : ℕ} (p c lam σ β : ℝ) (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n))
    (δ : ℝ) : ℝ :=
  (p - c) * lam * (∑ j ∈ S, v j + δ)
    - (p * σ * lam ^ β * Real.exp (-(criticalFractile p c) ^ 2 / 2) / Real.sqrt (2 * Real.pi))
      * (∑ j ∈ S, v j ^ β + δ ^ β) * fDen v v0 S δ ^ (1 - β)

/-- `g_T(δ)` of (11), p. 1503, with `λ` multiplying both terms:
`λ [∑_{j∈S} (p v_j - c f(δ))⁺ + (p δ - c f(δ))⁺]`. (As printed, `λ` multiplies only the sum.) -/
noncomputable def gT {n : ℕ} (p c lam : ℝ) (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n))
    (δ : ℝ) : ℝ :=
  lam * (∑ j ∈ S, max (p * v j - c * fDen v v0 S δ) 0 + max (p * δ - c * fDen v v0 S δ) 0)

/-- `h_I(δ) = g_I(δ) / f(δ)` (Lemma 1, p. 1503). -/
noncomputable def hI {n : ℕ} (p c lam σ β : ℝ) (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n))
    (δ : ℝ) : ℝ :=
  gI p c lam σ β v v0 S δ / fDen v v0 S δ

/-- `h_T(δ) = g_T(δ) / f(δ)` (Lemma 1, p. 1503). -/
noncomputable def hT {n : ℕ} (p c lam : ℝ) (v : Fin n → ℝ) (v0 : ℝ) (S : Finset (Fin n))
    (δ : ℝ) : ℝ :=
  gT p c lam v v0 S δ / fDen v v0 S δ

end RetailVariety.Structure
```

### 71. ChvatalPolytopes_SeriesParallel_OddCycleLP
共 6 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ChvatalPolytopes.SeriesParallel.primalValue`　第 0 层，16 篇，全局榜 第 54，另有 21 个文件里有副本（`totalDemand`、`total`、`objective`、`primalValue`）

```lean
import Mathlib

namespace ChvatalPolytopes.SeriesParallel

/-- The vertex set `C` **induces an odd circuit** in `H`: the induced subgraph `H[C]` is
isomorphic to the cycle `C_{2k+1}` for some `k ≥ 1` (so `|C| = 2k + 1 ≥ 3`, triangles included,
and `H[C]` has no chords). -/
def InducesOddCircuit {V : Type*} (H : SimpleGraph V) (C : Set V) : Prop :=
  ∃ k : ℕ, 1 ≤ k ∧ Nonempty (H.induce C ≃g SimpleGraph.cycleGraph (2 * k + 1))

/-- `Z(G)` (Chvátal 1975, p. 150): the set of all the subsets of `V` that induce an odd circuit
in `G`, as a finset of finsets of vertices. -/
noncomputable def oddCircuits {V : Type*} [Fintype V] (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter fun C : Finset V => InducesOddCircuit G (C : Set V)

/-- `x ∈ ℝ^V` satisfies the system (7.1) (Chvátal 1975, p. 150):
* `0 ≤ x_u ≤ 1` for `u ∈ V`,
* `x_v + x_w ≤ 1` for every edge `vw ∈ E`,
* `∑_{u ∈ C} x_u ≤ ½(|C| − 1)` for every `C ∈ Z(G)`. -/
def OddCycleFeasible {V : Type*} [Fintype V] (G : SimpleGraph V) (x : V → ℝ) : Prop :=
  (∀ u : V, 0 ≤ x u ∧ x u ≤ 1) ∧
  (∀ v w : V, G.Adj v w → x v + x w ≤ 1) ∧
  (∀ C ∈ oddCircuits G, ∑ u ∈ C, x u ≤ ((C.card : ℝ) - 1) / 2)

/-- The primal objective `∑_{u ∈ V} x_u`. -/
def primalValue {V : Type*} [Fintype V] (x : V → ℝ) : ℝ :=
  ∑ u : V, x u

/-- Feasibility for the linear programming dual of `max ∑ x_u` subject to (7.1), where
`0 ≤ x_u` is treated as a sign constraint (it carries no dual variable). Dual variables:
`y_u` for the row `x_u ≤ 1`, `z_e` for the row of the edge `e`, `w_C` for the row of `C ∈ Z(G)`.
Constraints: `y, z, w ≥ 0` and, for every `u ∈ V`,
`y_u + ∑_{e ∋ u} z_e + ∑_{C ∋ u} w_C ≥ 1`. -/
def DualFeasible {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (y : V → ℝ) (z : G.edgeSet → ℝ) (w : {C : Finset V // C ∈ oddCircuits G} → ℝ) : Prop :=
  (∀ u : V, 0 ≤ y u) ∧ (∀ e : G.edgeSet, 0 ≤ z e) ∧
  (∀ C : {C : Finset V // C ∈ oddCircuits G}, 0 ≤ w C) ∧
  ∀ u : V, 1 ≤ y u + (∑ e : G.edgeSet, if u ∈ (e : Sym2 V) then z e else 0) +
    ∑ C : {C : Finset V // C ∈ oddCircuits G}, if u ∈ C.1 then w C else 0

/-- The dual objective `∑_u y_u + ∑_e z_e + ∑_{C ∈ Z(G)} ½(|C| − 1) w_C`. -/
noncomputable def dualValue {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (y : V → ℝ) (z : G.edgeSet → ℝ) (w : {C : Finset V // C ∈ oddCircuits G} → ℝ) : ℝ :=
  (∑ u : V, y u) + (∑ e : G.edgeSet, z e) +
    ∑ C : {C : Finset V // C ∈ oddCircuits G}, ((C.1.card : ℝ) - 1) / 2 * w C

end ChvatalPolytopes.SeriesParallel
```

### 72. ReflectedRWLDP_SamplePath_Model
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ReflectedRWLDP.SamplePath.alpha`　第 0 层，12 篇，全局榜 第 55，另有 11 个文件里有副本（`alpha`、`beta`、`alphaAVC`、`alpha1`）

```lean
import Mathlib
import Definitions.Def_ReflectedRWLDP_SamplePath_PathSpace
import Definitions.Def_ReflectedRWLDP_SamplePath_LDP

namespace ReflectedRWLDP.SamplePath

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal

/-!
Bazhba, Blanchet, Rhee & Zwart, arXiv:2003.14381v3, §2.1–2.2 (pp. 4–7) and §3 (pp. 9–12): the
reflected random walk `X_{n+1} = [X_n + U_{n+1}]⁺`, Assumptions 2.1–2.3, the speed exponent
`α = 1/(1+p)`, the regeneration times `T_i`, the renewal counting process `N(t)`, the busy-period
areas `W_j`, the area `V_n` of the last busy period, the regenerative mean `λ`, and the processes
`Ȳ_n`, `Z̄_n`, `S̄_n` as random elements of `𝔻[0,1]`.

Indexing: the increments are `U : ℕ → Ω → ℝ` with `U i` the paper's `U_{i+1}`, so the paper's generic
increment `U` (whose law enters every rate function) is `U 0`.
-/

variable {Ω : Type*} [MeasurableSpace Ω]

/-- `E(e^{θV})` as a lower Lebesgue integral in `[0, ∞]` (never a junk value off the domain of the
moment generating function). -/
noncomputable def expMoment (P : Measure Ω) (V : Ω → ℝ) (θ : ℝ) : ℝ≥0∞ :=
  ∫⁻ ω, ENNReal.ofReal (Real.exp (θ * V ω)) ∂P

/-- `θ₊ = sup {θ : E(e^{θV}) < ∞}` (Assumption 2.1), in `EReal` (it may be `+∞`). -/
noncomputable def thetaPlus (P : Measure Ω) (V : Ω → ℝ) : EReal :=
  ⨆ (θ : ℝ) (_ : expMoment P V θ < ⊤), (θ : EReal)

/-- `θ₋ = inf {θ : E(e^{θV}) < ∞}` (Assumption 2.1), in `EReal` (it may be `−∞`). -/
noncomputable def thetaMinus (P : Measure Ω) (V : Ω → ℝ) : EReal :=
  ⨅ (θ : ℝ) (_ : expMoment P V θ < ⊤), (θ : EReal)

/-- The standing assumptions of the paper (§2.1, pp. 4–5) on the increments `U` and the exponent
`p`:
* `U_1, U_2, …` (here `U 0, U 1, …`) are i.i.d. copies of a random variable `U` with
  `µ = E(U) < 0` (integrability is implied by Assumption 2.1 and is stated for definiteness);
* Assumption 2.1: `−∞ ≤ θ₋ < 0 < θ₊ ≤ ∞`;
* Assumption 2.2: `lim_n log P(U ≥ n)/n = −θ₊` and `lim_n log P(−U ≥ n)/n = θ₋` (`n ∈ ℕ`, in `EReal`,
  `log 0 = −∞`);
* Assumption 2.3: `P(U > 0) > 0`;
* `p > 0`. -/
structure Standing (P : Measure Ω) (U : ℕ → Ω → ℝ) (p : ℝ) : Prop where
  isProbability : IsProbabilityMeasure P
  measurable : ∀ i, Measurable (U i)
  indep : iIndepFun U P
  identDistrib : ∀ i, IdentDistrib (U i) (U 0) P P
  integrable : Integrable (U 0) P
  mean_neg : ∫ ω, U 0 ω ∂P < 0
  assumption_2_1 : thetaMinus P (U 0) < 0 ∧ 0 < thetaPlus P (U 0)
  assumption_2_2_upper :
    Tendsto (fun n : ℕ => speedLog (n : ℝ) (P {ω | (n : ℝ) ≤ U 0 ω})) atTop
      (𝓝 (-thetaPlus P (U 0)))
  assumption_2_2_lower :
    Tendsto (fun n : ℕ => speedLog (n : ℝ) (P {ω | (n : ℝ) ≤ -U 0 ω})) atTop
      (𝓝 (thetaMinus P (U 0)))
  assumption_2_3 : 0 < P {ω | 0 < U 0 ω}
  p_pos : 0 < p

/-- `α = 1/(1+p)` (p. 5). -/
noncomputable def alpha (p : ℝ) : ℝ := 1 / (1 + p)

/-- The reflected random walk (Lindley recursion, p. 4) started at `x₀`:
`X_0 = x₀`, `X_{n+1} = [X_n + U_{n+1}]⁺` (here `U n` is the paper's `U_{n+1}`). The paper's chain is
`x₀ = 0`; `P_{xy}` of §4 is the law of the chain with `x₀ = xy`. -/
noncomputable def lindley (x₀ : ℝ) (U : ℕ → Ω → ℝ) : ℕ → Ω → ℝ
  | 0 => fun _ => x₀
  | n + 1 => fun ω => max (lindley x₀ U n ω + U n ω) 0

/-- The regeneration (return-to-zero) times of a path `x` (p. 6): `T_0 = 0` and
`T_i = inf {k > T_{i−1} : x_k = 0}` in `ℕ∞` (`= ∞` when there is no such `k`). -/
noncomputable def retTime (x : ℕ → ℝ) : ℕ → ℕ∞
  | 0 => 0
  | i + 1 => ⨅ (k : ℕ) (_ : retTime x i < (k : ℕ∞)) (_ : x k = 0), (k : ℕ∞)

/-- `N(m) = max {k ≥ 0 : T_k ≤ m}` for an integer time `m`. (The set contains `0` and is finite, since
`T_k ≥ k`.) -/
noncomputable def NcountNat (x : ℕ → ℝ) (m : ℕ) : ℕ :=
```
（后面还有 60 行没有显示）

### 73. SmoothedSimplex_TwoPhase_gaussianInput
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SmoothedSimplex.TwoPhase.exponentialWeights`　第 0 层，6 篇，领域 dynamic-pricing 第 2，另有 6 个文件里有副本（`clockLaw`、`expLaw`、`exponentialWeights`）

```lean
import Mathlib

namespace SmoothedSimplex.TwoPhase

/-- The Euclidean vector carrier of Spielman–Teng, arXiv:cs/0111050v7, §2.1,
printed p. 13, PDF p. 13. Coordinates are indexed from zero in Lean. -/
abbrev Point (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- A Gaussian vector with independent coordinates of standard deviation `σ`, centered
at `c` (Spielman–Teng, §2.4, printed p. 19, PDF p. 19). The variance parameter of
`gaussianReal` is `σ²`. -/
noncomputable def gaussianVector {d : ℕ} (c : Point d) (σ : ℝ) : MeasureTheory.Measure (Point d) :=
  (MeasureTheory.Measure.pi (fun k : Fin d =>
    ProbabilityTheory.gaussianReal (c k) ⟨σ ^ 2, sq_nonneg σ⟩)).map (WithLp.toLp 2)

/-- The independent family of perturbed constraint vectors (Spielman–Teng,
§2.4, printed p. 19, PDF p. 19). -/
noncomputable def gaussianFamily {n d : ℕ} (c : Fin n → Point d) (σ : ℝ) :
    MeasureTheory.Measure (Fin n → Point d) :=
  MeasureTheory.Measure.pi (fun i : Fin n => gaussianVector (c i) σ)

/-- Independent Gaussian vectors obtained from linear images of standard Gaussian
vectors. A lower and upper singular-value bound on each `Lᵢ` is equivalent to the
covariance eigenvalue bounds of Corollary 4.3.3, printed p. 56, PDF p. 56. -/
noncomputable def affineGaussianFamily {n d : ℕ} (c : Fin n → Point d)
    (L : Fin n → Point d →ₗ[ℝ] Point d) : MeasureTheory.Measure (Fin n → Point d) :=
  MeasureTheory.Measure.pi (fun i : Fin n =>
    (ProbabilityTheory.stdGaussian (Point d)).map (fun g => c i + L i g))

/-- Independent rate-one exponentials. Restriction to any `d` selected coordinates,
followed by normalization, gives the uniform simplex law in §5.2,
printed p. 68, PDF p. 68. -/
noncomputable def exponentialWeights (n : ℕ) : MeasureTheory.Measure (Fin n → ℝ) :=
  MeasureTheory.Measure.pi (fun _ : Fin n => ProbabilityTheory.expMeasure 1)

/-- Independent Gaussian perturbations of the constraint vectors and right-hand sides
(Spielman–Teng, Theorem 5.0.1, printed p. 59, PDF p. 59). -/
noncomputable def gaussianInput {n d : ℕ} (c : Fin n → Point d) (b : Fin n → ℝ)
    (σ : ℝ) : MeasureTheory.Measure ((Fin n → Point d) × (Fin n → ℝ)) :=
  (gaussianFamily c σ).prod
    (MeasureTheory.Measure.pi (fun i : Fin n =>
      ProbabilityTheory.gaussianReal (b i) ⟨σ ^ 2, sq_nonneg σ⟩))

/-- Number of independently sampled `d`-subsets. The paper's `3nd ln n` is rounded
up to the next integer (Spielman–Teng, algorithm on printed p. 35, PDF p. 35). -/
noncomputable def sampleCount (n d : ℕ) : ℕ :=
  Nat.ceil (3 * (n : ℝ) * (d : ℝ) * Real.log n)

/-- The space of `d`-subsets of `[n]` (Spielman–Teng, §5.1, printed p. 60,
PDF p. 60). -/
abbrev DSet (n d : ℕ) := {I : Finset (Fin n) // I.card = d}

/-- Independent uniform draws with replacement from the `d`-subsets of `[n]`.
Spielman–Teng, algorithm on printed p. 35, PDF p. 35; the use of independent draws
is visible in the proof of Corollary 5.1.2, printed p. 61, PDF p. 61. -/
noncomputable def sampleLaw (n d : ℕ) :
    MeasureTheory.Measure (Fin (sampleCount n d) → DSet n d) :=
  MeasureTheory.Measure.pi (fun _ : Fin (sampleCount n d) =>
    (1 / (Nat.choose n d : ENNReal)) • (MeasureTheory.Measure.count :
      MeasureTheory.Measure (DSet n d)))

/-- Exponential weights, normalized and shifted, give the uniform law on the
simplex `A_δ = {α : ∑ αᵢ = 1, αᵢ ≥ δ}` for `0 ≤ δ ≤ 1/d`.
Spielman–Teng, definition of `A_δ`, printed p. 68, PDF p. 68. The all-zero
weight vector is null under this law; Lean's zero division selects zero there. -/
noncomputable def simplexCoefficient {d : ℕ} (δ : ℝ) (w : Fin d → ℝ) : Fin d → ℝ :=
  fun i => δ + (1 - (d : ℝ) * δ) * w i / (∑ j, w j)

/-- The uniform law on `A_δ`, represented as normalized independent rate-one
exponentials; the shift and dilation in `simplexCoefficient` preserve normalized
simplex volume. Spielman–Teng, printed p. 68, PDF p. 68. -/
noncomputable def simplexLaw (d : ℕ) (δ : ℝ) : MeasureTheory.Measure (Fin d → ℝ) :=
  (exponentialWeights d).map
    (simplexCoefficient δ)

end SmoothedSimplex.TwoPhase
```

### 74. FoundationsML_ReinforcementLearning_InducedTransition
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.InducedTransition`　第 0 层，13 篇，领域 markov-decision-process 第 3

```lean
import Mathlib

namespace FoundationsML.ReinforcementLearning

/-- The transition-probability matrix induced by a (possibly stochastic) policy `π`
(Mohri, Rostamizadeh & Talwalkar, *Foundations of Machine Learning*, 2nd ed., MIT Press 2018,
p. 385-386, PDF p. 402-403, notation `P_{s,s'} = P[s'|s,π(s)]` used in Proposition 17.9 and
Theorem 17.10): `P_{s,s'} = ∑_{a} π(s)(a) P[s'|s,a]`, the transition probability marginalized
over the mixed action distribution `π(s)`. -/
noncomputable def InducedTransition {S A : Type*} [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (s s' : S) : ℝ :=
  ∑ a : A, π s a * P s a s'

end FoundationsML.ReinforcementLearning
```

### 75. PCSPBLPAff_Symmetric_Setting
共 15 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `PCSPBLPAff.Symmetric.RelStruct`　第 0 层，3 篇，全局榜 第 56

```lean
import Mathlib

namespace PCSPBLPAff.Symmetric

/-- A relational structure with signature `τ` (arities `ar`) on the domain `A`: one relation
`R^A ⊆ A^{ar(R)}` for each symbol `R ∈ τ` (arXiv:1907.04383v3, §2, p. 4). -/
structure RelStruct (τ : Type) (ar : τ → ℕ) (A : Type) where
  rel : (R : τ) → Set (Fin (ar R) → A)

/-- `σ : A → B` is a homomorphism `𝔸 → 𝔹`: `σ(R^A) ⊆ R^B` for all `R ∈ τ`, with `σ` applied
to a tuple component-wise (§2, p. 4). -/
def IsHom {τ : Type} {ar : τ → ℕ} {A B : Type} (𝔸 : RelStruct τ ar A) (𝔹 : RelStruct τ ar B)
    (σ : A → B) : Prop :=
  ∀ R : τ, ∀ t ∈ 𝔸.rel R, σ ∘ t ∈ 𝔹.rel R

/-- `(𝔸, 𝔹)` is a promise template: there is a homomorphism from `𝔸` to `𝔹` (§2, p. 4). -/
def IsPromiseTemplate {τ : Type} {ar : τ → ℕ} {A B : Type} (𝔸 : RelStruct τ ar A)
    (𝔹 : RelStruct τ ar B) : Prop :=
  ∃ σ : A → B, IsHom 𝔸 𝔹 σ

/-- An instance of `PCSP(𝔸, 𝔹)` (§2.1, p. 4): variables `x_1, …, x_n` (as `Fin n`) and
constraints `c_j = (R_j, x̄_j)` for `j : Fin m`, where `R_j = sym j` and `x̄_j = scope j` is a
tuple of variables of arity `ar(R_j)` (a variable may occur several times). -/
structure Instance (τ : Type) (ar : τ → ℕ) where
  n : ℕ
  m : ℕ
  sym : Fin m → τ
  scope : (j : Fin m) → Fin (ar (sym j)) → Fin n

/-- `X` is satisfiable in the structure `𝔸`: some assignment `σ` of the variables sends every
constraint tuple `x̄_j` into `R_j^A` (§2.1, p. 4). -/
def SatIn {τ : Type} {ar : τ → ℕ} {A : Type} (X : Instance τ ar) (𝔸 : RelStruct τ ar A) : Prop :=
  ∃ σ : Fin X.n → A, ∀ j : Fin X.m, σ ∘ X.scope j ∈ 𝔸.rel (X.sym j)

/-- `f : A^L → B` is a polymorphism of `(𝔸, 𝔹)` (§2.2, p. 4): for every relation symbol `R`
and every `L × ar(R)` matrix `M` whose rows `M l` lie in `R^A`, the tuple obtained by
applying `f` to each column lies in `R^B`. -/
def IsPolymorphism {τ : Type} {ar : τ → ℕ} {A B : Type} (𝔸 : RelStruct τ ar A)
    (𝔹 : RelStruct τ ar B) {L : ℕ} (f : (Fin L → A) → B) : Prop :=
  ∀ (R : τ) (M : Fin L → Fin (ar R) → A), (∀ l, M l ∈ 𝔸.rel R) →
    (fun c => f (fun l => M l c)) ∈ 𝔹.rel R

/-- `f : A^L → B` is symmetric: `f(x_1, …, x_L) = f(x_{π(1)}, …, x_{π(L)})` for every
permutation `π ∈ S_L` (§2.2, p. 4). -/
def IsSymmetric {A B : Type} {L : ℕ} (f : (Fin L → A) → B) : Prop :=
  ∀ (π : Equiv.Perm (Fin L)) (x : Fin L → A), f (x ∘ π) = f x

/-- `f` is permutation-invariant within each block of the partition of `[L]` given by the
block labelling `β` (block `b` is `β⁻¹(b)`) (§4, p. 8). -/
def IsBlockSymmetricFor {A B : Type} {L κ : ℕ} (β : Fin L → Fin κ) (f : (Fin L → A) → B) :
    Prop :=
  ∀ π : Equiv.Perm (Fin L), (∀ l, β (π l) = β l) → ∀ x : Fin L → A, f (x ∘ π) = f x

/-- `f` is block-symmetric of width at least `N` (§4, p. 8 and footnote 2): for some partition
of `[L]` into `κ ≥ 1` blocks, every block has at least `N` elements and `f` is invariant under
permutations within each block. -/
def HasWidthAtLeast {A B : Type} {L : ℕ} (f : (Fin L → A) → B) (N : ℕ) : Prop :=
  ∃ (κ : ℕ) (β : Fin L → Fin κ), 0 < κ ∧
    (∀ b, N ≤ (Finset.univ.filter (fun l => β l = b)).card) ∧ IsBlockSymmetricFor β f

/-- `x : Fin L → A` contains each `a` exactly `W a` times (the input
"a, …, a (W_i(a) times) ∀ a ∈ A", p. 7). -/
def HasCounts {A : Type} [DecidableEq A] {L : ℕ} (x : Fin L → A) (W : A → ℕ) : Prop :=
  ∀ a, (Finset.univ.filter (fun l => x l = a)).card = W a

/-- `(w, p)` is a point of the Basic LP polytope `LP_ℚ(X, 𝔸)`, constraints (1)–(5) (§2.3,
p. 5). `p j` is a function on all tuples that vanishes off `R_j^A`; the marginal condition
(5) is imposed for each position `k` of the scope `x̄_j`. -/
def IsLPSol {τ : Type} {ar : τ → ℕ} {A : Type} [Fintype A] [DecidableEq A]
    (X : Instance τ ar) (𝔸 : RelStruct τ ar A) (w : Fin X.n → A → ℚ)
    (p : (j : Fin X.m) → (Fin (ar (X.sym j)) → A) → ℚ) : Prop :=
  (∀ i a, 0 ≤ w i a) ∧
  (∀ j y, 0 ≤ p j y) ∧
  (∀ j y, y ∉ 𝔸.rel (X.sym j) → p j y = 0) ∧
  (∀ i, ∑ a, w i a = 1) ∧
  (∀ j, ∑ y, p j y = 1) ∧
  (∀ (j : Fin X.m) (k : Fin (ar (X.sym j))) (a : A),
    ∑ y ∈ Finset.univ.filter (fun y : Fin (ar (X.sym j)) → A => y k = a), p j y =
      w (X.scope j k) a)

```
（后面还有 42 行没有显示）

### 76. OnlinePrimalDual_OnlineSetCover_SetCoverInstance
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OnlinePrimalDual.OnlineSetCover.SetCoverInstance`　第 0 层，3 篇，领域 online-algorithms 第 1

```lean
import Mathlib

namespace OnlinePrimalDual.OnlineSetCover

/-- Buchbinder & Naor, *The Design of Competitive Online Algorithms via a Primal-Dual Approach*,
FnT TCS 2009, Section 5.1, p. 135-137 (PDF p. 46-48). The (weighted) online set-cover instance:
a finite universe of elements `E`, known to the algorithm in advance (the book's standing
assumption, p. 136: "we assume that the universe of elements `X` is known to the algorithm along
with the family of sets `S`. It is unknown, however, which subset `X′ ⊆ X` of the elements the
algorithm would eventually have to cover"), and a finite family of sets `T` with positive costs
`c`. `elemSets e` is the family of sets containing element `e` (the book's implicit incidence
relation `e ∈ s`), played in the role Chapter 4's `CoveringInstance.S` plays for a constraint's
variables — here the "constraint" is the requirement that element `e` eventually be covered, and
the "primal variables" are the sets. Costs are strengthened from the book's "non-negative" to
strictly positive for the same reason as `Framework.CoveringInstance` (every set's dual weight
`w_s` is compared against `c_s` inside a division-free algebraic bound in this chapter, but the
companion `Framework` mission's algorithms this chapter's own fractional subroutine reuses do
divide by `c_i`; kept positive here too for consistency and to avoid a `c_s = 0` set trivially
absorbing unbounded weight for zero cost). -/
structure SetCoverInstance (E T : Type*) [Fintype E] [Fintype T] [DecidableEq T] where
  /-- `elemSets e` is the finite set of sets `s` with `e ∈ s` ("`s ∋ e`", used throughout
  Section 5.1 as `∑_{s|e∈s} ws`). -/
  elemSets : E → Finset T
  /-- The (positive) cost coefficients `cs` of the sets. -/
  c : T → ℝ
  hc_pos : ∀ t, 0 < c t

end OnlinePrimalDual.OnlineSetCover
```

### 77. EthierKurtz_itoStepSum
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EthierKurtz.itoStepSum`　第 0 层，34 篇，领域 optimal-stopping 第 1，另有 1 个文件里有副本（`itoStepSum`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology BigOperators

namespace EthierKurtz

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The stochastic integral of the elementary integrand, a finite Itô sum. -/
noncomputable def itoStepSum (W : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) (n : ℕ)
    (a : ℕ → Ω → ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range (2 ^ n), a k ω *
    (W (((k : ℝ≥0) + 1) * t / (2 : ℝ≥0) ^ n) ω -
      W ((k : ℝ≥0) * t / (2 : ℝ≥0) ^ n) ω)

end EthierKurtz
```

### 78. PolylogKServer_Rounding_States
共 12 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `PolylogKServer.Rounding.KConfig`　第 0 层，5 篇，全局榜 第 57，另有 5 个文件里有副本（`Cell`、`ActEx`、`KConfig`、`JobType`）

```lean
import Mathlib
import Definitions.Def_PolylogKServer_HST_Tree

/-!
# Randomized k-server states on the leaves of an HST

Bansal, Buchbinder, Mądry, Naor, *A Polylogarithmic-Competitive Algorithm for the k-Server
Problem*, arXiv:1110.1580v1, §5.2, pp. 36–37: configurations (k-subsets of the leaves),
k-server states (probability distributions on configurations), consistency (55), balanced
configurations and states (56), and the balance gap `G(S, x)` (57).

The leaves of `T` are the points of a finite metric space `M` through `e : M ≃ T.Leaf`.
The paper does not define "the cost of changing state `S` to `S′`"; it is taken here to be the
transportation (earthmover) cost between the two distributions, where moving from a
configuration `C` to a configuration `C′` costs the minimum-cost perfect matching of the two
`k`-subsets in the metric of `M`.
-/

namespace PolylogKServer.Rounding

open Finset PolylogKServer.HST

/-- A configuration: a subset of the leaves of size exactly `k` (p. 36). -/
abbrev KConfig (k : ℕ) (M : Type) := {C : Finset M // C.card = k}

/-- A k-server state (p. 36): a probability distribution `μ_S` on configurations, given by its
mass function. -/
def IsKState {k : ℕ} {M : Type} [Fintype M] [DecidableEq M] (S : KConfig k M → ℝ) : Prop :=
  (∀ C, 0 ≤ S C) ∧ ∑ C, S C = 1

/-- The point-mass k-server state at the configuration `C`. -/
def pureState {k : ℕ} {M : Type} [DecidableEq M] (C : KConfig k M) : KConfig k M → ℝ :=
  fun C' => if C' = C then 1 else 0

/-- Consistency (55), p. 36: `∑_{C ∋ i} μ_S(C) = x_i` for every leaf `i`. -/
def Consistent {k : ℕ} {M : Type} [Fintype M] [DecidableEq M] (S : KConfig k M → ℝ)
    (x : M → ℝ) : Prop :=
  ∀ i : M, ∑ C ∈ univ.filter (fun C : KConfig k M => i ∈ C.1), S C = x i

variable {V : Type} [Fintype V] [DecidableEq V]

/-- `x_p = ∑_{i ∈ T(p)} x_i`, the fractional amount of servers on the leaves below `p`. -/
noncomputable def massBelow (T : WTree V) {M : Type} [Fintype M] (e : M ≃ T.Leaf)
    (x : M → ℝ) (p : V) : ℝ := by
  classical
  exact ∑ m, if T.IsAnc p (e m : V) then x m else 0

/-- `n_p(C) = |C ∩ T(p)|`, the number of servers of the configuration `C` on leaves below `p`. -/
noncomputable def countBelow (T : WTree V) {M : Type} (e : M ≃ T.Leaf) (C : Finset M)
    (p : V) : ℕ := by
  classical
  exact (C.filter fun m => T.IsAnc p (e m : V)).card

/-- A configuration `C` is balanced with respect to `x` (p. 36): `n_p(C) ∈ {⌊x_p⌋, ⌈x_p⌉}` for
every node `p`. -/
def ConfigBalanced (T : WTree V) {M : Type} [Fintype M] (e : M ≃ T.Leaf) (x : M → ℝ)
    (C : Finset M) : Prop :=
  ∀ p : V, (countBelow T e C p : ℤ) = ⌊massBelow T e x p⌋ ∨
    (countBelow T e C p : ℤ) = ⌈massBelow T e x p⌉

/-- A k-server state is balanced with respect to `x` (p. 36–37, (56)): every configuration in
its support is balanced with respect to `x`. -/
def Balanced (T : WTree V) {k : ℕ} {M : Type} [Fintype M] [DecidableEq M] (e : M ≃ T.Leaf)
    (x : M → ℝ) (S : KConfig k M → ℝ) : Prop :=
  ∀ C, S C ≠ 0 → ConfigBalanced T e x C.1

/-- The balance gap (57), p. 37:
`G(S, x) = ∑_p W(p) ∑_C μ_S(C) min(|n_p(C) − ⌊x_p⌋|, |n_p(C) − ⌈x_p⌉|)`, the outer sum over the
non-root nodes `p` (those that have an edge to a parent of length `W(p)`; at the root
`n_root(C) = k = x_root` for consistent states, so the root term would vanish). -/
noncomputable def balanceGap (T : WTree V) {k : ℕ} {M : Type} [Fintype M] [DecidableEq M]
    (e : M ≃ T.Leaf) (S : KConfig k M → ℝ) (x : M → ℝ) : ℝ :=
  ∑ p ∈ univ.filter (fun p => p ≠ T.root), T.W p *
    ∑ C, S C * min (|(countBelow T e C.1 p : ℝ) - ⌊massBelow T e x p⌋|)
      (|(countBelow T e C.1 p : ℝ) - ⌈massBelow T e x p⌉|)

/-- The cost of moving the servers from the configuration `C` to the configuration `C'`: the
minimum, over all bijections between the two `k`-subsets (given by labellings `a`, `b` of their
points), of the total distance `∑_i dist (a i) (b i)`. -/
noncomputable def matchCost {k : ℕ} {M : Type} [MetricSpace M] (C C' : KConfig k M) : ℝ := by
```
（后面还有 17 行没有显示）

### 79. NonExclEncroach_Channels_Model
共 31 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonExclEncroach.Channels.Standing`　第 0 层，6 篇，全局榜 第 58，另有 5 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace NonExclEncroach.Channels

noncomputable section

/-! Hotkar & Gilbert, *Supplier Encroachment in a Non-Exclusive Reselling Channel*,
SSRN working paper 3238502, §3–§4. The case formalized is `θ1d = 1` (§4, p. 11), hence
`θ2d = θ12 · θ1d = θ12`; `θ` stands for `θ12` throughout. Wholesale prices and quantities
range over `[0, ∞)`. -/

/-- Market-clearing price of supplier 1's product in the reselling channel, (3.1) at `θ1d = 1`. -/
def p1 (θ q1 q2 y : ℝ) : ℝ := 1 - q1 - θ * q2 - y

/-- Market-clearing price of supplier 2's product, (3.2) at `θ2d = θ`. -/
def p2 (θ q1 q2 y : ℝ) : ℝ := 1 - q2 - θ * q1 - θ * y

/-- Market-clearing price in supplier 1's direct channel, (3.3) at `θ1d = 1`, `θ2d = θ`. -/
def pd (θ q1 q2 y : ℝ) : ℝ := 1 - y - q1 - θ * q2

/-- The reseller's profit `π(q1, q2, w1, w2, y)`, (3.4). -/
def resellerProfit (θ q1 q2 w1 w2 y : ℝ) : ℝ :=
  q1 * (p1 θ q1 q2 y - w1) + q2 * (p2 θ q1 q2 y - w2)

/-- Supplier 1's profit `Π1(q1, q2, w1, y)`, (3.5). -/
def supplier1Profit (θ c q1 q2 w1 y : ℝ) : ℝ := y * (pd θ q1 q2 y - c) + q1 * w1

/-- Supplier 2's profit `Π2(q2, w2)`, (3.6). -/
def supplier2Profit (q2 w2 : ℝ) : ℝ := q2 * w2

/-- The lower bound `c0` on the direct cost (p. 9; Table 2, p. 33). -/
def c0 (θ : ℝ) : ℝ := -((2 - θ) * (8 - θ ^ 2 - θ ^ 3)) / (2 * (8 - 5 * θ ^ 2))

/-- The threshold `c1` (Table 2, p. 33). -/
def c1 (θ : ℝ) : ℝ := (4 * θ - 14 * θ ^ 2 + 5 * θ ^ 3 - θ ^ 4) / (32 - 26 * θ ^ 2)

/-- The threshold `c2` (Table 2, p. 33; (A.5)). -/
def c2 (θ : ℝ) : ℝ :=
  (32 * θ - 80 * θ ^ 2 - 32 * θ ^ 3 - 14 * θ ^ 4 - 8 * θ ^ 5 + 4 * θ ^ 6 - θ ^ 7) /
    (2 * (1 + θ) * (128 - 16 * θ ^ 2 - 13 * θ ^ 4))

/-- The upper bound `c3` on the direct cost (p. 9; Table 2, p. 33; (A.6)). -/
def c3 (θ : ℝ) : ℝ :=
  (384 - 64 * θ + 8 * θ ^ 2 - 24 * θ ^ 3 - 60 * θ ^ 4 + 6 * θ ^ 5 - 9 * θ ^ 6 + θ ^ 7 + θ ^ 8) /
    (2 * (320 - 36 * θ ^ 2 - 42 * θ ^ 4 + θ ^ 6))

/-- `Num1(θ12)`, the numerator of `c2` up to the factor `θ12` (proof of Proposition 5,
Online Technical Appendix p. 16). -/
def num1 (θ : ℝ) : ℝ := 32 - θ * (80 + θ * (32 + θ * (14 + θ * (8 - (4 - θ) * θ))))

/-- The standing assumptions of §3–§4: `θ12 ∈ (0, 1)` and `c0 < c < c3` (p. 9). -/
def Standing (θ c : ℝ) : Prop := 0 < θ ∧ θ < 1 ∧ c0 θ < c ∧ c < c3 θ

/-- The threshold `q̄1(w′2)` of Lemma 1 (p. 15; Table 2). -/
def qbar1 (θ c b : ℝ) : ℝ := (2 * (1 - c) - θ * (1 - b)) / (2 * (1 - θ ^ 2))

/-- Supplier 1's direct quantity `y^III(w′2, q1)`, (4.17). -/
def yIII (θ c b q1 : ℝ) : ℝ :=
  if q1 ≤ qbar1 θ c b then
    (2 * (1 - c) - θ * (1 - b)) / (4 - θ ^ 2) - 2 * (1 - θ ^ 2) / (4 - θ ^ 2) * q1
  else 0

/-- The upper branch of (4.18). -/
def q2conjUpper (θ c b q1 : ℝ) : ℝ :=
  (2 * (1 - b) - θ * (1 - c)) / (4 - θ ^ 2) - 3 * θ / (4 - θ ^ 2) * q1

/-- Supplier 1's rational conjecture `q′2(w′2, q1)`, (4.18). -/
def q2conj (θ c b q1 : ℝ) : ℝ :=
  if q1 ≤ qbar1 θ c b then q2conjUpper θ c b q1 else max ((1 - 2 * θ * q1 - b) / 2) 0

/-- The upper branch of (4.19). -/
def q2IIIUpper (θ c w2 b q1 : ℝ) : ℝ :=
  (2 * (1 - w2) - θ * (1 - c) - 3 * θ * q1) / (4 - θ ^ 2) - θ ^ 2 * (b - w2) / (2 * (4 - θ ^ 2))

/-- The reseller's conditionally optimal order from supplier 2, `q2^III(w2, w′2, q1)`, (4.19). -/
def q2III (θ c w2 b q1 : ℝ) : ℝ :=
  if q1 ≤ qbar1 θ c b then q2IIIUpper θ c w2 b q1 else max ((1 - 2 * θ * q1 - w2) / 2) 0

/-- `w̄(w2, w′2)` (Table 2; Online Technical Appendix p. 6). -/
def wU (θ c w2 b : ℝ) : ℝ :=
```
（后面还有 76 行没有显示）

### 80. LeightonRao_Product_Setting
共 21 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LeightonRao.Product.support`　第 0 层，18 篇，全局榜 第 59，另有 25 个文件里有副本（`supp`、`SuppPosR`、`active`、`support`）

```lean
import Mathlib

namespace LeightonRao.Product

/-- An undirected capacitated network on the finite vertex type `V` (Leighton–Rao, §1.1–1.2,
pp. 788–789). `C u v ≥ 0` is the capacity of the undirected edge `{u, v}`; it is symmetric and
vanishes on the diagonal. The pair `{u, v}` is an edge iff `0 < C u v`. -/
structure Network (V : Type) where
  C : V → V → ℝ
  C_nonneg : ∀ u v, 0 ≤ C u v
  C_symm : ∀ u v, C u v = C v u
  C_self : ∀ u, C u u = 0

variable {V : Type} [Fintype V] [DecidableEq V]

/-- The underlying simple graph: `u ~ v` iff the capacity of `{u, v}` is positive. -/
def Network.graph (N : Network V) : SimpleGraph V :=
  SimpleGraph.fromRel (fun u v => 0 < N.C u v)

/-- Cut capacity `C(U, Ū) = ∑_{u ∈ U} ∑_{v ∉ U} C(u, v)`; each undirected edge across the cut is
counted once. -/
def cutCap (N : Network V) (U : Finset V) : ℝ :=
  ∑ u ∈ U, ∑ v ∈ Uᶜ, N.C u v

/-- The standing assumption of p. 789: the network is connected, i.e. `C(U, Ū) > 0` for every
nonempty proper vertex set `U`. -/
def IsConnectedNet (N : Network V) : Prop :=
  ∀ U : Finset V, U.Nonempty → Uᶜ.Nonempty → 0 < cutCap N U

/-- A concurrent multicommodity flow of value `lam` for the demand matrix `D` (p. 789), in arc
form: one commodity per ordered pair `(s, t)` with `s ≠ t`; `f s t i j ≥ 0` is the amount of
commodity `(s, t)` on the arc `i → j`; commodity `(s, t)` has net outflow `lam * D s t` at `s`,
net inflow `lam * D s t` at `t` and is conserved elsewhere; the diagonal commodities carry
nothing; and on every undirected edge `{i, j}` the total flow in both directions is at most
`C i j`. -/
def IsConcurrentFlow (N : Network V) (D : V → V → ℝ) (f : V → V → V → V → ℝ) (lam : ℝ) :
    Prop :=
  (∀ s t i j, 0 ≤ f s t i j) ∧
  (∀ s t, s ≠ t → ∀ v, ∑ j, f s t v j - ∑ j, f s t j v =
      lam * D s t * ((if v = s then 1 else 0) - (if v = t then 1 else 0))) ∧
  (∀ s, ∀ i j, f s s i j = 0) ∧
  (∀ i j, ∑ s, ∑ t, (f s t i j + f s t j i) ≤ N.C i j)

/-- The (concurrent) max-flow `f` (p. 789): the supremum of the values `lam ≥ 0` for which a
concurrent flow of value `lam` exists. The set contains `0`; it is bounded above as soon as some
commodity of positive demand is separated by a cut (weak duality), which holds for the product
demands of a PMFP with at least two nodes of positive weight. -/
noncomputable def maxFlow (N : Network V) (D : V → V → ℝ) : ℝ :=
  sSup {lam : ℝ | 0 ≤ lam ∧ ∃ f, IsConcurrentFlow N D f lam}

/-- A distance function (p. 796): a nonnegative symmetric length `d u v`; only its values on
edges of the network matter. -/
def IsDistanceFunction (d : V → V → ℝ) : Prop :=
  (∀ u v, 0 ≤ d u v) ∧ ∀ u v, d u v = d v u

/-- The total weight `W = ∑_{e ∈ E} C(e) d(e)` of a distance function (p. 796), each undirected
edge counted once. -/
noncomputable def totalWeight (N : Network V) (d : V → V → ℝ) : ℝ :=
  (1 / 2) * ∑ u, ∑ v, N.C u v * d u v

/-- The length of a walk in the network graph with respect to the distance function `d`. -/
def walkLen (N : Network V) (d : V → V → ℝ) {u v : V} (p : N.graph.Walk u v) : ℝ :=
  (p.darts.map (fun a => d a.fst a.snd)).sum

/-- The shortest-path distance `d(u, v)` in `G` with respect to `d` (p. 796): the infimum of the
lengths of the walks from `u` to `v`. Meaningful when `u` and `v` are connected (the standing
connectivity assumption); it is `0` otherwise. -/
noncomputable def dist (N : Network V) (d : V → V → ℝ) (u v : V) : ℝ :=
  ⨅ p : N.graph.Walk u v, walkLen N d p

/-- The distance `d(T, u) = min_{t ∈ T} d(t, u)` from a vertex set `T` to `u` (it is `0` when
`T = ∅`). -/
noncomputable def distFrom (N : Network V) (d : V → V → ℝ) (T : Finset V) (u : V) : ℝ :=
  ⨅ t : T, dist N d t u

/-- `S` has radius at most `Δ` (Lemma 8 (1)): some centre `c ∈ S` reaches every `y ∈ S` by a walk
that stays inside `S` and has length at most `Δ`. -/
def HasRadiusLE (N : Network V) (d : V → V → ℝ) (S : Finset V) (Δ : ℝ) : Prop :=
  ∃ c ∈ S, ∀ y ∈ S, ∃ p : N.graph.Walk c y, (∀ x ∈ p.support, x ∈ S) ∧ walkLen N d p ≤ Δ

```
（后面还有 45 行没有显示）

### 81. ConvexOptimization_quadraticForms
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ConvexOptimization.quadForm`　第 0 层，8 篇，领域 semidefinite-programming 第 4，另有 4 个文件里有副本（`quadForm`、`quad`、`quadFn`）

```lean
import Mathlib

open scoped RealInnerProductSpace ENNReal
open MeasureTheory

namespace ConvexOptimization

/-- The quadratic function `q(x) = xᵀFx + 2gᵀx + h` (B&V App. B, eq. (B.1)). -/
def quadForm {nn : ℕ} (F : Matrix (Fin nn) (Fin nn) ℝ)
    (g : Fin nn → ℝ) (h : ℝ) (x : Fin nn → ℝ) : ℝ :=
  x ⬝ᵥ F.mulVec x + 2 * (g ⬝ᵥ x) + h

/-- The symmetric block matrix `[[F, g], [gᵀ, h]]` associated to the quadratic
function `x ↦ xᵀFx + 2gᵀx + h` (B&V App. B). -/
def symQuadBlock {nn : ℕ} (F : Matrix (Fin nn) (Fin nn) ℝ)
    (g : Fin nn → ℝ) (h : ℝ) : Matrix (Fin nn ⊕ Unit) (Fin nn ⊕ Unit) ℝ :=
  Matrix.fromBlocks F (fun i _ => g i) (fun _ j => g j) (fun _ _ => h)

end ConvexOptimization
```

### 82. ProjLikeRetr_Retractor_tangentBundle
共 4 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ProjLikeRetr.Retractor.tangentSpace`　第 0 层，6 篇，全局榜 第 60，另有 1 个文件里有副本（`tangentSpace`）

```lean
import Mathlib

namespace ProjLikeRetr.Retractor

/-- §2.1, p. 3: the tangent space `T_M(x)` of `M ⊆ E` at `x`, as a linear subspace of `E`: the
span of the tangent cone of `M` at `x` (for a `C¹` submanifold the tangent cone is already this
subspace). -/
noncomputable def tangentSpace {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (M : Set E) (x : E) : Submodule ℝ E :=
  Submodule.span ℝ (tangentConeAt ℝ M x)

/-- §2.1, p. 3: the normal space `N_M(x)`, the orthogonal complement of `T_M(x)` in `E`. -/
noncomputable def normalSpace {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (M : Set E) (x : E) : Submodule ℝ E :=
  (tangentSpace M x)ᗮ

/-- §2.1, p. 3: the tangent bundle `TM = {(x, u) ∈ E × E : x ∈ M, u ∈ T_M(x)}`. -/
def tangentBundle {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (M : Set E) : Set (E × E) :=
  {p | p.1 ∈ M ∧ p.2 ∈ tangentSpace M p.1}

/-- §2.1, p. 3: the normal bundle `NM = {(x, v) ∈ E × E : x ∈ M, v ∈ N_M(x)}`. -/
def normalBundle {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (M : Set E) : Set (E × E) :=
  {p | p.1 ∈ M ∧ p.2 ∈ normalSpace M p.1}

end ProjLikeRetr.Retractor
```

### 83. ModelRiskOT_Duality_extIntegral
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ModelRiskOT.Duality.extIntegral`　第 0 层，11 篇，全局榜 第 62，另有 6 个文件里有副本（`eExp`、`extIntegral`、`eMean`、`extExp`）

```lean
import Mathlib

namespace ModelRiskOT.Duality

open MeasureTheory

/-- The integral of an extended-real function `φ : X → [-∞, ∞]` against a measure `ν`, as
`∫ φ⁺ dν − ∫ φ⁻ dν` computed in `EReal`, with lower Lebesgue integrals of the positive part
`φ⁺ = max(φ, 0)` and the negative part `φ⁻ = max(−φ, 0)`.

Conventions (Blanchet & Murthy, arXiv:1604.01446v2, pp. 4–6 and footnote 2):
* if exactly one of the two parts is infinite, the value is `+∞` or `−∞` accordingly;
* if both are infinite (the paper's "∞ − ∞"), the value is `⊤ - ⊤ = ⊥` in Mathlib's `EReal`
  (`EReal` subtraction is `a + (-b)` and `⊤ + ⊥ = ⊥`), so such a term never raises a supremum;
* for a `ν`-null-measurable `φ` (e.g. a universally measurable one) `lintegral` agrees with the
  integral against the completion of `ν`, which is how the paper reads `∫ φ dμ` (p. 4). -/
noncomputable def extIntegral {X : Type*} [MeasurableSpace X] (ν : Measure X) (φ : X → EReal) :
    EReal :=
  ((∫⁻ x, (φ x).toENNReal ∂ν : ENNReal) : EReal) - ((∫⁻ x, (-φ x).toENNReal ∂ν : ENNReal) : EReal)

end ModelRiskOT.Duality
```

### 84. WFMFG_Conv_Setting
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WFMFG.Conv.pos`　第 0 层，13 篇，全局榜 第 63，另有 16 个文件里有副本（`Theta`、`pos`、`theta1`、`theta2`）

```lean
import Mathlib
import Definitions.Def_WFMFG_Conv_Simplex
import Definitions.Def_WFMFG_Conv_Multinomial

open Finset

namespace WFMFG.Conv

/-! ### Weights and the weighted empirical measure (p. 5) -/

/-- The weight set `𝕐`: tuples of nonnegative rationals summing to `N`. -/
def Yset (N : ℕ) : Set (Fin N → ℚ) :=
  {y | (∀ l, 0 ≤ y l) ∧ ∑ l, y l = N}

/-- `μ^N_{x,y}[i] = (1/N) ∑_l y^l 𝟙_{x^l = i}` (1.1), computed in `ℚ`. -/
def empQ {d N : ℕ} (x : Fin N → Fin d) (y : Fin N → ℚ) (i : Fin d) : ℚ :=
  (N : ℚ)⁻¹ * ∑ l, if x l = i then y l else 0

/-- The weighted empirical measure `μ^N_{x,y}` (1.1), as a real `d`-tuple. -/
def empMeas {d N : ℕ} (x : Fin N → Fin d) (y : Fin N → ℚ) : Fin d → ℝ :=
  fun i => (empQ x y i : ℝ)

/-! ### Cutoff (2.2), Hamiltonian and optimal feedback (2.11) -/

/-- `φ` is a cutoff of (2.2) with parameters `κ, δ`: a nonnegative, non-increasing, Lipschitz
function on `[0, ∞)`, equal to `κ` on `[0, δ]` and to `0` on `(2δ, ∞)`. -/
def IsCutoff (κ δ : ℝ) (φ : ℝ → ℝ) : Prop :=
  (∀ r, 0 ≤ r → 0 ≤ φ r) ∧ AntitoneOn φ (Set.Ici 0) ∧
    (∃ L, LipschitzOnWith L φ (Set.Ici 0)) ∧
    (∀ r ∈ Set.Icc 0 δ, φ r = κ) ∧ (∀ r, 2 * δ < r → φ r = 0)

/-- Positive part `a_+ = max(a, 0)`. -/
def pos (a : ℝ) : ℝ := max a 0

/-- The Hamiltonian `H(i, u) = -(1/2) ∑_{j ≠ i} (u^i - u^j)_+^2` (2.11); the term `j = i` is 0. -/
noncomputable def ham {d : ℕ} (i : Fin d) (u : Fin d → ℝ) : ℝ :=
  -(1 / 2) * ∑ j, (pos (u i - u j)) ^ 2

/-- The minimizer `a*(i, u)[j] = (u^i - u^j)_+` of (2.11). -/
def astar {d : ℕ} (i : Fin d) (u : Fin d → ℝ) (j : Fin d) : ℝ :=
  pos (u i - u j)

/-! ### The common-noise reweighting (pp. 9, 16) -/

/-- The ratio `k_{x^l} / (N μ^N_{x,y}[x^l])`, treated as `1` when `μ^N_{x,y}[x^l] = 0` (p. 9). -/
def ratioQ {d N : ℕ} (x : Fin N → Fin d) (y : Fin N → ℚ) (k : Fin d → ℕ) (l : Fin N) : ℚ :=
  if empQ x y (x l) = 0 then 1 else (k (x l) : ℚ) / (N * empQ x y (x l))

/-- The reweighted tuple `(y^1 k_{x^1}/(Nμ[x^1]), …, y^N k_{x^N}/(Nμ[x^N]))`. -/
def reweight {d N : ℕ} (x : Fin N → Fin d) (y : Fin N → ℚ) (k : Fin d → ℕ) : Fin N → ℚ :=
  fun l => y l * ratioQ x y k l

/-! ### The normalized Nash system (3.2)–(3.3) -/

/-- The two drift sums of (3.2) applied to an `N`-tuple `w` of functions of `(t, x, y)`:
`∑_m φ(μ[•]) · Δ^m w^l[•] + ∑_{m ≠ l} a*(x^m, w^m_•) · Δ^m w^l[•]`. -/
noncomputable def driftOp {d N : ℕ} (φ : ℝ → ℝ)
    (w : Fin N → ℝ → (Fin N → Fin d) → (Fin N → ℚ) → ℝ) (l : Fin N) (t : ℝ)
    (x : Fin N → Fin d) (y : Fin N → ℚ) : ℝ :=
  (∑ m, ∑ j, φ (empMeas x y j) * (w l t (Function.update x m j) y - w l t x y))
    + ∑ m ∈ univ.erase l, ∑ j,
        astar (x m) (fun j' => w m t (Function.update x m j') y) j *
          (w l t (Function.update x m j) y - w l t x y)

/-- Everything in (3.2) except `d/dt w^{N,l}`:
drift sums `+ H(x^l, w^l_•) + f(x^l, μ) + εN E[(S[x^l]/(Nμ[x^l])) (w^l(t, x, y') - w^l(t, x, y))]`,
with `y'` the reweighted tuple and `S ∼ 𝓜_{N, μ^N_{x,y}}`. -/
noncomputable def nashOp {d N : ℕ} (ε : ℝ) (φ : ℝ → ℝ) (f : Fin d → (Fin d → ℝ) → ℝ)
    (w : Fin N → ℝ → (Fin N → Fin d) → (Fin N → ℚ) → ℝ) (l : Fin N) (t : ℝ)
    (x : Fin N → Fin d) (y : Fin N → ℚ) : ℝ :=
  driftOp φ w l t x y
    + ham (x l) (fun j => w l t (Function.update x l j) y) + f (x l) (empMeas x y)
    + ε * N * multE N (empMeas x y)
        (fun k => (ratioQ x y k l : ℝ) * (w l t x (reweight x y k) - w l t x y))

/-- `w` is a bounded classical solution of the normalized Nash system (3.2)–(3.3) on
`[0, T] × ⟦d⟧^N × 𝕐`. -/
def IsNashSol {d : ℕ} (N : ℕ) (ε T : ℝ) (φ : ℝ → ℝ) (f g : Fin d → (Fin d → ℝ) → ℝ)
    (w : Fin N → ℝ → (Fin N → Fin d) → (Fin N → ℚ) → ℝ) : Prop :=
  (∀ l x, ∀ y ∈ Yset N, ∀ t ∈ Set.Icc 0 T,
```
（后面还有 63 行没有显示）

### 85. SpectralProjGrad_Shared_IsProjOnto
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SpectralProjGrad.Shared.IsProjOnto`　第 0 层，7 篇，领域 stochastic-approximation 第 1

```lean
import Mathlib

namespace SpectralProjGrad.Shared

/-- `P` is the orthogonal (Euclidean) projection onto `Ω ⊆ ℝⁿ`: for every `z`, the point `P z`
lies in `Ω` and is a point of `Ω` nearest to `z` in the Euclidean norm. (For a nonempty closed
convex `Ω` such a nearest point exists and is unique, so this characterizes `P`.) -/
def IsProjOnto {n : ℕ} (Ω : Set (EuclideanSpace ℝ (Fin n)))
    (P : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ z : EuclideanSpace ℝ (Fin n), P z ∈ Ω ∧ ∀ y ∈ Ω, ‖z - P z‖ ≤ ‖z - y‖

end SpectralProjGrad.Shared
```

### 86. SelfScaledIPM_ShortStep_Setting
共 8 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SelfScaledIPM.ShortStep.hess`　第 0 层，5 篇，全局榜 第 65，另有 4 个文件里有副本（`hess`、`hessian`）

```lean
import Mathlib
import Definitions.Def_dualCone
import Definitions.Def_ConvexOptimization_selfConcordance

open scoped InnerProductSpace
open Filter Topology

namespace SelfScaledIPM.ShortStep

/-- **Proper cone** (Nesterov–Todd 1998, §2, p. 3): `K` is a closed convex cone in
`E = ℝⁿ` with nonempty interior that is *pointed* in the paper's sense, i.e. contains no
straight line (`x ∈ K` and `-x ∈ K` force `x = 0`; Mathlib calls this *salient*). -/
def IsProperCone {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  IsClosed K ∧ Convex ℝ K ∧ (∀ x ∈ K, ∀ t : ℝ, 0 ≤ t → t • x ∈ K) ∧
    (∀ x ∈ K, -x ∈ K → x = 0) ∧ (interior K).Nonempty

/-- Hessian `F''(x)` of `F : ℝⁿ → ℝ`, as the derivative of the gradient: a linear map
`E → E` (the dual space `E*` is identified with `E` through the Euclidean inner product). -/
noncomputable def hess {n : ℕ} (F : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n) :=
  fderiv ℝ (gradient F) x

/-- **ν-self-concordant logarithmically homogeneous barrier** for the cone `K`
(p. 4, recalling D*2.3.1–D*2.3.2 of Nesterov–Nemirovskii 1994):
1. `F` is self-concordant on `int K` (convex, `C³`, `|F'''| ≤ 2 (F'')^{3/2}` along lines);
2. barrier: `F(x) → +∞` as `x → ∂K` from inside;
3. parameter `ν`: `(F'(x)[h])² ≤ ν ⟨F''(x)h, h⟩`;
4. logarithmic homogeneity (2.6): `F(τx) = F(x) − ν ln τ` for `τ > 0`;
5. nondegeneracy: `F''(x)` is positive definite on `int K` (implied by 1–4 for a pointed
   cone; stated so that `[F''(x)]⁻¹` is the genuine inverse). -/
def IsLogHomBarrier {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (F : EuclideanSpace ℝ (Fin n) → ℝ) (ν : ℝ) : Prop :=
  ConvexOptimization.IsSelfConcordantOn (interior K) F ∧
    (∀ x₀ ∈ frontier K, Tendsto F (𝓝[interior K] x₀) atTop) ∧
    (∀ x ∈ interior K, ∀ h : EuclideanSpace ℝ (Fin n),
      (fderiv ℝ F x h) ^ 2 ≤ ν * ⟪hess F x h, h⟫_ℝ) ∧
    (∀ x ∈ interior K, ∀ τ : ℝ, 0 < τ → F (τ • x) = F x - ν * Real.log τ) ∧
    (∀ x ∈ interior K, ∀ h : EuclideanSpace ℝ (Fin n), h ≠ 0 → 0 < ⟪hess F x h, h⟫_ℝ)

/-- **Conjugate barrier** (2.11): `F*(s) = sup {−⟨s, x⟩ − F(x) : x ∈ int K}`.
Only meaningful for `s ∈ int K*`, where the supremum is finite and attained; every statement
of this development evaluates `conj K F` (and its derivatives) only at such points. -/
noncomputable def conj {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (F : EuclideanSpace ℝ (Fin n) → ℝ) (s : EuclideanSpace ℝ (Fin n)) : ℝ :=
  sSup ((fun x => -⟪s, x⟫_ℝ - F x) '' interior K)

/-- **ν-self-scaled barrier** (Definition 2.1, p. 5): a ν-self-concordant logarithmically
homogeneous barrier such that for all `w, x ∈ int K`,
(2.18) `F''(w)x ∈ int K*` and (2.19) `F*(F''(w)x) = F(x) − 2F(w) − ν`. -/
def IsSelfScaledBarrier {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (F : EuclideanSpace ℝ (Fin n) → ℝ) (ν : ℝ) : Prop :=
  IsLogHomBarrier K F ν ∧
    ∀ w ∈ interior K, ∀ x ∈ interior K,
      hess F w x ∈ interior (ConvexOptimization.dualCone K) ∧
        conj K F (hess F w x) = F x - 2 * F w - ν

/-- **Scaling point** (p. 5): `w ∈ int K` with `F''(w)x = s`. -/
def IsScalingPoint {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (F : EuclideanSpace ℝ (Fin n) → ℝ) (x s w : EuclideanSpace ℝ (Fin n)) : Prop :=
  w ∈ interior K ∧ hess F w x = s

/-- **Strictly feasible primal point** (2.4): `x ∈ S⁰(P)`, i.e. `x ∈ int K` and `Ax = b`. -/
def IsPrimalStrict {n m : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (A : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin m))
    (b : EuclideanSpace ℝ (Fin m)) (x : EuclideanSpace ℝ (Fin n)) : Prop :=
  x ∈ interior K ∧ A x = b

/-- **Strictly feasible dual point** (2.5): `(y, s) ∈ S⁰(D)`, i.e. `s ∈ int K*` and
`A* y + s = c`, with `A*` the adjoint of `A`. -/
def IsDualStrict {n m : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (A : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin m))
    (c : EuclideanSpace ℝ (Fin n)) (y : EuclideanSpace ℝ (Fin m))
    (s : EuclideanSpace ℝ (Fin n)) : Prop :=
  s ∈ interior (ConvexOptimization.dualCone K) ∧ ContinuousLinearMap.adjoint A y + s = c

end SelfScaledIPM.ShortStep
```

### 87. BertsekasSSPModel
共 10 个声明，5 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BertsekasSSPModel`　第 0 层，4 篇，全局榜 第 66

```lean
import Mathlib

/-- The finite-state stochastic shortest path model of Bertsekas, "Dynamic
Programming and Optimal Control", Vol. I, 3rd ed., Section 7.2: states
`1, …, n` (here `Fin n`) plus an implicit cost-free absorbing termination
state `t`.  Applying control `u ∈ U i` at state `i` incurs cost `g i u`,
moves to state `j` with probability `p i u j`, and moves to the termination
state with the remaining probability `1 - ∑ⱼ p i u j`. -/
structure BertsekasSSPModel (n : ℕ) (C : Type) [Fintype C] where
  U : Fin n → Finset C
  hU : ∀ i, (U i).Nonempty
  p : Fin n → C → Fin n → ℝ
  g : Fin n → C → ℝ
  hp_nonneg : ∀ i u j, 0 ≤ p i u j
  hp_sum : ∀ i, ∀ u ∈ U i, ∑ j, p i u j ≤ 1

/-- An admissible (nonstationary, state-feedback) policy for the stochastic
shortest path model: a sequence of stage policies, each respecting the control
constraint sets. -/
def BertsekasSSPAdmissible {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (π : ℕ → Fin n → C) : Prop :=
  ∀ k i, π k i ∈ M.U i

/-- The DP operator `T_μ` associated with a stationary policy `μ` for the
stochastic shortest path model:
`(T_μ J)(i) = g(i, μ(i)) + ∑ⱼ p_{ij}(μ(i)) J(j)`. -/
def BertsekasSSPPolicyOp {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (μ : Fin n → C) (J : Fin n → ℝ) :
    Fin n → ℝ :=
  fun i => M.g i (μ i) + ∑ j, M.p i (μ i) j * J j

/-- The Bellman (value iteration) operator `T` of the stochastic shortest path
model: `(T J)(i) = min_{u ∈ U(i)} [g(i, u) + ∑ⱼ p_{ij}(u) J(j)]`
(Eq. (7.6)/(7.7)). -/
noncomputable def BertsekasSSPBellmanOp {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (J : Fin n → ℝ) : Fin n → ℝ :=
  fun i => (M.U i).inf' (M.hU i) fun u => M.g i u + ∑ j, M.p i u j * J j

/-- The `N`-stage expected cost of a (possibly nonstationary) policy `π` for
the stochastic shortest path model, with zero terminal cost:
`BertsekasSSPNCost M π N i = E[∑_{k<N} g(x_k, μ_k(x_k)) | x₀ = i]`.
The infinite-horizon cost of `π` is the limit as `N → ∞`. -/
def BertsekasSSPNCost {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) : (ℕ → Fin n → C) → ℕ → Fin n → ℝ
  | _, 0 => 0
  | π, N + 1 =>
      BertsekasSSPPolicyOp M (π 0)
        (BertsekasSSPNCost M (fun k => π (k + 1)) N)

/-- `BertsekasSSPSurvival M π m i` is the probability that the termination
state has not been reached after `m` stages, starting from state `i` and using
policy `π` — the quantity `P{x_m ≠ t | x₀ = i, π}` of Assumption 7.2.1. -/
def BertsekasSSPSurvival {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) : (ℕ → Fin n → C) → ℕ → Fin n → ℝ
  | _, 0 => fun _ => 1
  | π, m + 1 => fun i =>
      ∑ j, M.p i (π 0 i) j *
        BertsekasSSPSurvival M (fun k => π (k + 1)) m j

open Classical in
/-- `BertsekasSSPAvoidProb M s π m i` is the probability that the designated
state `s` is not visited during the first `m` stages (i.e. by any of
`x₁, …, x_m`), starting from `x₀ = i` under policy `π`.  Assumption 7.4.1 of
Section 7.4 requires this to be `< 1` for some `m`, uniformly over policies
and initial states. -/
noncomputable def BertsekasSSPAvoidProb {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (s : Fin n) :
    (ℕ → Fin n → C) → ℕ → Fin n → ℝ
  | _, 0 => fun _ => 1
  | π, m + 1 => fun i =>
      ∑ j, if j = s then 0 else
        M.p i (π 0 i) j *
          BertsekasSSPAvoidProb M s (fun k => π (k + 1)) m j

/-- The DP operator `T_μ` of the α-discounted finite-state problem of
Section 7.3: `(T_μ J)(i) = g(i, μ(i)) + α ∑ⱼ p_{ij}(μ(i)) J(j)`. -/
def BertsekasDiscountedPolicyOp {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (α : ℝ) (μ : Fin n → C) (J : Fin n → ℝ) :
    Fin n → ℝ :=
  fun i => M.g i (μ i) + α * ∑ j, M.p i (μ i) j * J j
```
（后面还有 18 行没有显示）

### 88. OutlierAssort_ActiveElim_Model
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OutlierAssort.ActiveElim.rev`　第 1 层，5 篇，领域 multinomial-logit 第 3，另有 5 个文件里有副本（`revenue`、`rev`、`single`）

```lean
import Mathlib
import Definitions.Def_ChoiceCDLP_MNL_mnlObjective

namespace OutlierAssort.ActiveElim

open ChoiceCDLP.MNL

/-- The expected revenue `R(S; w) = (∑_{i ∈ S} r_i w_i) / (1 + ∑_{i ∈ S} w_i)` of the assortment `S`
under the MNL weights `w` (Chen–Krishnamurthy–Wang, arXiv:1910.04183v2, p. 7, and Algorithm 1, line 18,
p. 10), with the no-purchase weight `v₀ = 1`. It is the published `mnlObjective w r 1 S`. Used both for
the true utilities `v` and for the estimates `v̂`. -/
noncomputable def rev {N : ℕ} (r w : Fin N → ℝ) (S : Finset (Fin N)) : ℝ :=
  mnlObjective w r 1 S

/-- The MNL choice model (1), p. 6, with `v₀ = 1`, as a probability mass function on the outcomes
`Option (Fin N)`: `none` is the no-purchase outcome `i_t = 0`, `some i` the purchase of item `i`.
When `S` is offered, `none` has mass `1 / (1 + ∑_{j ∈ S} v_j)`, an item `i ∈ S` has mass
`v_i / (1 + ∑_{j ∈ S} v_j)`, and an item outside `S` has mass `0`. -/
noncomputable def mnlLaw {N : ℕ} (v : Fin N → ℝ) (S : Finset (Fin N)) : Option (Fin N) → ℝ
  | none => 1 / (1 + ∑ j ∈ S, v j)
  | some i => if i ∈ S then v i / (1 + ∑ j ∈ S, v j) else 0

/-- An outlier choice model (p. 6): for every offered assortment `S`, `Q S` is a probability mass
function on `Option (Fin N)` supported on `S ∪ {no purchase}` ("an arbitrary unknown distribution
`Q_t` (marginalized on `S_t ∪ {0}`)"). -/
def IsChoiceModel {N : ℕ} (Q : Finset (Fin N) → Option (Fin N) → ℝ) : Prop :=
  ∀ S : Finset (Fin N), (∀ o, 0 ≤ Q S o) ∧ (∑ o, Q S o) = 1 ∧ ∀ i, i ∉ S → Q S (some i) = 0

/-- One period of the public record of Definition 1 (p. 7): the customer type `φ_t`
(`true` = outlier, `false` = typical), the offered assortment `S_t` and the purchase `i_t`. -/
abbrev PubRec (N : ℕ) := Bool × Finset (Fin N) × Option (Fin N)

/-- An adaptive adversary (Definition 1, item 1, and (A2), p. 7). At period `t` (0-based) it sees the
whole public past `F_{t-1}` (the types, the offered assortments and the purchases of periods
`s < t`) and returns the type `φ_t` of the incoming customer and the outlier choice model
`Q_t`. The adversary is deterministic, as in Definition 1; its past outlier models are functions of
the same past, so they need not be recorded. -/
structure Adversary (N : ℕ) where
  /-- `φ_t`: whether the customer of period `t` is an outlier. -/
  outlier : (t : ℕ) → (Fin t → PubRec N) → Bool
  /-- `Q_t`: the outlier's choice model, given the assortment offered at period `t`. -/
  model : (t : ℕ) → (Fin t → PubRec N) → Finset (Fin N) → Option (Fin N) → ℝ
  /-- Every `Q_t` is a choice model supported on the offered set and the no-purchase option. -/
  model_isChoice : ∀ t p, IsChoiceModel (model t p)

/-- The restriction of a sequence on `Fin t` to its first `s` entries (`s ≤ t`). -/
def restrict {α : Type*} {t : ℕ} (p : Fin t → α) (s : ℕ) (hs : s ≤ t) : Fin s → α :=
  fun u => p (Fin.castLE hs u)

open scoped Classical in
/-- Assumption (A1), p. 7 (bounded adversaries): on every public record of the `T` periods, the
number of periods at which the adversary sends an outlier customer is at most `ε T`. -/
def OutlierBudget {N : ℕ} (adv : Adversary N) (T : ℕ) (eps : ℝ) : Prop :=
  ∀ p : Fin T → PubRec N,
    ((Finset.univ.filter (fun t : Fin T => adv.outlier t.val (restrict p t.val t.isLt.le) = true)).card
      : ℝ) ≤ eps * T

/-- The feasible assortments `{S ⊆ [N] : |S| ≤ K}` (p. 6). It contains `∅`. -/
noncomputable def feasible (N K : ℕ) : Finset (Finset (Fin N)) :=
  (Finset.univ : Finset (Finset (Fin N))).filter (fun S => S.card ≤ K)

theorem feasible_nonempty (N K : ℕ) : (feasible N K).Nonempty :=
  ⟨∅, by simp [feasible]⟩

/-- The optimal typical revenue `R(S*; v) = max_{S ⊆ [N], |S| ≤ K} R(S; v)` (p. 8). -/
noncomputable def optRev {N : ℕ} (r v : Fin N → ℝ) (K : ℕ) : ℝ :=
  (feasible N K).sup' (feasible_nonempty N K) (fun S => rev r v S)

/-- `S` is an optimal assortment for typical customers (p. 8): `|S| ≤ K` and `R(S; v) = R(S*; v)`. -/
def IsOptimal {N : ℕ} (r v : Fin N → ℝ) (K : ℕ) (S : Finset (Fin N)) : Prop :=
  S.card ≤ K ∧ rev r v S = optRev r v K

end OutlierAssort.ActiveElim
```

### 89. MultistageStochastic_RiskFunctional
共 8 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MultistageStochastic.valueAtRisk`　第 0 层，5 篇，全局榜 第 67

```lean
import Mathlib

open MeasureTheory
open scoped ENNReal

namespace MultistageStochastic

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The random variables the risk functionals of Chapter 3 act on: `L^∞`, the measurable and
essentially bounded functions.  Pflug and Pichler, *Multistage Stochastic Optimization*, §3.1,
p. 96. -/
def MemLinfty (P : Measure Ω) (Y : Ω → ℝ) : Prop :=
  Measurable Y ∧ ∃ C : ℝ, ∀ᵐ ω ∂P, |Y ω| ≤ C

/-- Definition 3.2, the axioms for a **positively homogeneous risk functional** — what the book
calls a risk functional unless it says otherwise, and what is elsewhere called a coherent risk
measure: monotonicity (M), convexity (C), translation equivariance (T) and positive homogeneity
(H).  Pflug and Pichler, §3.1, p. 96. -/
structure IsRiskFunctional (P : Measure Ω) (R : (Ω → ℝ) → ℝ) : Prop where
  /-- (M) `R Y₁ ≤ R Y₂` whenever `Y₁ ≤ Y₂` almost surely. -/
  mono : ∀ Y₁ Y₂, MemLinfty P Y₁ → MemLinfty P Y₂ → (∀ᵐ ω ∂P, Y₁ ω ≤ Y₂ ω) → R Y₁ ≤ R Y₂
  /-- (C) `R` is convex along linear interpolation. -/
  convex : ∀ Y₀ Y₁ (t : ℝ), MemLinfty P Y₀ → MemLinfty P Y₁ → 0 ≤ t → t ≤ 1 →
    R (fun ω => (1 - t) * Y₀ ω + t * Y₁ ω) ≤ (1 - t) * R Y₀ + t * R Y₁
  /-- (T) adding a constant to the loss adds it to the risk. -/
  translation : ∀ Y (c : ℝ), MemLinfty P Y → R (fun ω => Y ω + c) = R Y + c
  /-- (H) `R` is positively homogeneous. -/
  homogeneous : ∀ Y (t : ℝ), MemLinfty P Y → 0 < t → R (fun ω => t * Y ω) = t * R Y

/-- Definition 3.12: a functional is **version independent** (law invariant) when its value
depends on the distribution of its argument only.  Pflug and Pichler, §3.3, p. 103. -/
def VersionIndependent (P : Measure Ω) (R : (Ω → ℝ) → ℝ) : Prop :=
  ∀ Y Y', MemLinfty P Y → MemLinfty P Y' →
    (∀ y : ℝ, P {ω | Y ω ≤ y} = P {ω | Y' ω ≤ y}) → R Y = R Y'

/-- The **Value-at-Risk** at level `α`, formula (3.2): `inf {y : P(Y ≤ y) ≥ α}`, the lower
inverse of the distribution function.  Pflug and Pichler, §3.2, p. 97. -/
noncomputable def valueAtRisk (P : Measure Ω) (Y : Ω → ℝ) (α : ℝ) : ℝ :=
  sInf {y : ℝ | ENNReal.ofReal α ≤ P {ω | Y ω ≤ y}}

/-- The essential supremum in the form the source uses, `ess sup Y = sup {y : G_Y(y) < 1}`.
Pflug and Pichler, §3.2, p. 97. -/
noncomputable def essSupBook (P : Measure Ω) (Y : Ω → ℝ) : ℝ :=
  sSup {y : ℝ | P {ω | Y ω ≤ y} < 1}

/-- The (upper) **Average Value-at-Risk** at level `α`, Definition 3.3 (3.1):
`AV@R_α(Y) = (1-α)⁻¹ ∫_α^1 V@R_p(Y) dp` for `α ∈ [0,1)`, extended to `α = 1` by the limit, which
the source identifies with the essential supremum.  Pflug and Pichler, §3.2, p. 97. -/
noncomputable def averageValueAtRisk (P : Measure Ω) (Y : Ω → ℝ) (α : ℝ) : ℝ :=
  if α = 1 then essSupBook P Y
  else (1 - α)⁻¹ * ∫ p in Set.Ioo α 1, valueAtRisk P Y p

/-- A probability space is **without atoms** when every set of positive measure splits into two
sets of smaller, positive measure.  The hypothesis of Kusuoka's theorem, Pflug and Pichler,
§3.3.1, p. 103. -/
def Atomless (P : Measure Ω) : Prop :=
  ∀ s : Set Ω, MeasurableSet s → 0 < P s →
    ∃ t : Set Ω, t ⊆ s ∧ MeasurableSet t ∧ 0 < P t ∧ P t < P s

/-- The measures appearing in a Kusuoka representation: probability measures carried by the unit
interval.  Pflug and Pichler, §3.3.1, p. 103. -/
def IsKusuokaMeasure (μ : Measure ℝ) : Prop :=
  IsProbabilityMeasure μ ∧ μ (Set.Icc (0 : ℝ) 1)ᶜ = 0

end MultistageStochastic
```

### 90. auto_GRU_M05_PRESCRIBED_IsDPolytope
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Grunbaum2003.auto_GRU_M05_PRESCRIBED_IsDPolytope`　第 0 层，3 篇，全局榜 第 68，另有 4 个文件里有副本（`IsDPolytope`、`auto_GRU_M05_PRESCRIBED_IsDPolytope`）

```lean
import Mathlib.Analysis.Convex.Exposed
import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Data.Set.Card

set_option autoImplicit false
open scoped BigOperators

namespace Grunbaum2003

def auto_GRU_M05_PRESCRIBED_IsDPolytope {d : ℕ} (P : Set (Fin d → ℝ)) : Prop :=
  (∃ V : Set (Fin d → ℝ), V.Finite ∧ V.Nonempty ∧ P = convexHull ℝ V) ∧
    affineSpan ℝ P = ⊤

end Grunbaum2003
```

### 91. SpectralSparsify_Sampling_Sample
共 6 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SpectralSparsify.Sampling.inducedEdges`　第 0 层，3 篇，领域 graph-theory 第 2，另有 2 个文件里有副本（`edgesWithin`、`inducedEdges`）

```lean
import Mathlib
import Definitions.Def_SpectralSparsify_Sampling_EdgeSampling

namespace SpectralSparsify.Sampling

/-- `F`, the edges of the induced subgraph `G(S)` (Spielman–Teng, arXiv:0808.4134v3, §4, p. 4 and
Theorem 6.1, p. 8): the edges of `G` with both endpoints in `S` (`S.sym2` is the set of unordered
pairs with both entries in `S`). -/
def inducedEdges {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (S : Finset V) : Finset (Sym2 V) :=
  G.edgeFinset ∩ S.sym2

/-- `H = E - F`, the edges of `G` not in `G(S)` (Theorem 6.1, p. 8). -/
noncomputable def restEdges {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (S : Finset V) : Finset (Sym2 V) :=
  G.edgeFinset \ inducedEdges G S

/-- The degree of `i` in the induced subgraph `G(S)`, the number of neighbours of `i` lying in `S`
(meaningful for `i ∈ S`). -/
def inducedDegree {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (S : Finset V) (i : V) : ℕ :=
  (G.neighborFinset i ∩ S).card

/-- Step 2 of `Sample` (p. 8): `Υ = (12k / (ελ))²` (`lam` is the paper's `λ`). -/
noncomputable def sampleUpsilon (k : ℕ) (ε lam : ℝ) : ℝ :=
  (12 * k / (ε * lam)) ^ 2

/-- Step 3 of `Sample((S, F), ε, p, λ)` (p. 8): the probability (4) of keeping the edge `{i, j}` of
`F`, computed with the degrees `d_i` of the input graph `G(S)` and `Υ = sampleUpsilon k ε λ`. -/
noncomputable def sampleSubgraphProb {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (S : Finset V) (k : ℕ) (ε lam : ℝ) : Sym2 V → ℝ :=
  sampleProb (fun v => (inducedDegree G S v : ℝ)) (sampleUpsilon k ε lam)

/-- The weight function of `G̃ = (V, F̃ ∪ H)` in Theorem 6.1 (p. 8) for the outcome `T ⊆ F` (the
edges kept by `Sample`): weight `1/p_{i,j}` on a kept edge of `F`, weight `1` on each edge of `H`,
and `0` elsewhere. -/
noncomputable def sparsifierWeight {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (S : Finset V) (p : Sym2 V → ℝ) (T : Finset (Sym2 V)) (u v : V) : ℝ :=
  if s(u, v) ∈ T then 1 / p s(u, v) else if s(u, v) ∈ restEdges G S then 1 else 0

end SpectralSparsify.Sampling
```

### 92. Polyhedron
共 5 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LinearOptimization.polyhedron`　第 0 层，20 篇，全局榜 第 73，另有 12 个文件里有副本（`Poly`、`polyhedron`）

```lean
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.EReal.Basic
import Mathlib.Order.ConditionallyCompleteLattice.Indexed

/-!
Core polyhedron / linear-program definitions.

Source: Bertsimas & Tsitsiklis, *Introduction to Linear Optimization*,
Athena Scientific 1997 — Definition 2.1 (polyhedron, p. 42), §1.1/§2.1
(standard-form polyhedron), Definition 2.2 (bounded, p. 43), and the
infeasible / finite / unbounded optimal-cost trichotomy (p. 67, Table 4.2).

Design (see CLAUDE.md): vectors are `Fin n → ℝ`, constraints via
`Matrix.mulVec`; the optimal cost lives in `EReal` so that `⊤` = infeasible
and `⊥` = unbounded — never an ℝ-valued `sInf` (whose `sInf ∅ = 0` junk
falsifies the book's statements).
-/

open Matrix

namespace LinearOptimization

/-- **B&T Definition 2.1 (p. 42).** The polyhedron in general form determined by a
constraint matrix `A` and right-hand side `b`: the set `{x | Ax ≥ b}`. -/
def polyhedron {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    Set (Fin n → ℝ) :=
  {x | b ≤ A.mulVec x}

/-- **B&T §2.1 (p. 42).** The polyhedron in standard form: `{x | Ax = b, x ≥ 0}`. -/
def stdPolyhedron {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    Set (Fin n → ℝ) :=
  {x | A.mulVec x = b ∧ 0 ≤ x}

/-- **B&T Definition 2.2 (p. 43).** A set is bounded if it is contained in a
box `[-K, K]^n` for some `K`. (Equivalent to Mathlib's `Bornology.IsBounded`;
stated in the book's elementary form.) -/
def IsBoundedSet {n : ℕ} (S : Set (Fin n → ℝ)) : Prop :=
  ∃ K : ℝ, ∀ x ∈ S, ∀ i, |x i| ≤ K

/-- The optimal cost of the linear program `minimize c'x subject to x ∈ S`,
valued in `EReal`: `⊤` iff `S = ∅` (infeasible), `⊥` iff the cost is
unbounded below. This total function encodes the book's trichotomy
(B&T p. 67 and Table 4.2, p. 151). -/
noncomputable def lpValue {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) : EReal :=
  ⨅ x ∈ S, ((c ⬝ᵥ x : ℝ) : EReal)

/-- `x` is an optimal solution of `minimize c'x over S`. -/
def IsLpOptimal {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) (x : Fin n → ℝ) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, c ⬝ᵥ x ≤ c ⬝ᵥ y

end LinearOptimization
```

### 93. SatiaLave_MaxMin_Model
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SatiaLave.MaxMin.Policy`　第 0 层，4 篇，全局榜 第 74，另有 3 个文件里有副本（`Policy`、`Blocks`、`Selector`）

```lean
import Mathlib

namespace SatiaLave.MaxMin

open Finset

/-- A finite-state, discrete-time, discounted Markovian decision process whose transition
probabilities are uncertain (Satia–Lave 1973, pp. 728–729). States are the elements of the
finite type `S` (the paper's `1, …, N`); in state `i` the decisions are the elements of the
finite type `D i` (the paper's `1, …, K_i`). `r i k j` is the reward `r^k_ij` of a transition
`i → j` under decision `k`, `β` the discount factor, and `U i k` the set `S_i^k` of admissible
probability rows `p_i^k`. -/
structure UncertainMDP (S : Type*) [Fintype S] (D : S → Type*) where
  /-- the reward `r^k_ij` -/
  r : (i : S) → D i → S → ℝ
  /-- the discount factor `β` -/
  β : ℝ
  β_nonneg : 0 ≤ β
  β_lt_one : β < 1
  /-- the uncertainty set `S_i^k` of probability rows -/
  U : (i : S) → D i → Set (S → ℝ)
  /-- every admissible row is a probability row -/
  U_subset : ∀ i k, U i k ⊆ stdSimplex ℝ S
  /-- "`S_i^k` is a closed convex set for all `i` and all `k`" -/
  U_closed : ∀ i k, IsClosed (U i k)
  U_convex : ∀ i k, Convex ℝ (U i k)
  /-- (added) every uncertainty set contains a feasible row -/
  U_nonempty : ∀ i k, (U i k).Nonempty

variable {S : Type*} [Fintype S] [DecidableEq S] {D : S → Type*}

/-- A pure stationary policy `A = (A_1, …, A_N)`: one decision in each state. -/
abbrev Policy (S : Type*) (D : S → Type*) := (i : S) → D i

/-- Nature's choice `P ∈ S`: one admissible probability row `P i k ∈ S_i^k` for every state
`i` and every decision `k`. -/
def Sel (M : UncertainMDP S D) : Type _ :=
  {P : (i : S) → D i → S → ℝ // ∀ i k, P i k ∈ M.U i k}

/-- The transition matrix `P^A = (p^A_ij)` of policy `A` under nature's choice `P`. -/
def transMat (M : UncertainMDP S D) (A : Policy S D) (P : Sel M) : Matrix S S ℝ :=
  Matrix.of fun i j => P.1 i (A i) j

/-- The one-step expected reward `Σ_j p^A_ij r^A_ij` of policy `A` under `P`. -/
def rewardVec (M : UncertainMDP S D) (A : Policy S D) (P : Sel M) : S → ℝ :=
  fun i => ∑ j, P.1 i (A i) j * M.r i (A i) j

/-- `v` solves the present-value equations (5) for policy `A` under `P`:
`v_i = Σ_j p^A_ij (r^A_ij + β v_j)` for every state `i`. -/
def SolvesEq5 (M : UncertainMDP S D) (A : Policy S D) (P : Sel M) (v : S → ℝ) : Prop :=
  ∀ i, v i = ∑ j, P.1 i (A i) j * (M.r i (A i) j + M.β * v j)

/-- The present-value vector `v^A = [I − βP^A]⁻¹ (Σ_j p^A_ij r^A_ij)_i` of policy `A` under
nature's choice `P`. -/
noncomputable def presentValue (M : UncertainMDP S D) (A : Policy S D) (P : Sel M) : S → ℝ :=
  Matrix.mulVec (1 - M.β • transMat M A P)⁻¹ (rewardVec M A P)

/-- Nature's minimum for policy `A` in state `i`: the infimum, over all admissible choices
`P ∈ S`, of the present value of `A` in state `i`. -/
noncomputable def robustValue (M : UncertainMDP S D) (A : Policy S D) (i : S) : ℝ :=
  ⨅ P : Sel M, presentValue M A P i

variable [∀ i, Fintype (D i)] [∀ i, Nonempty (D i)]

/-- The max-min return of criterion (2) in state `i`: the maximum over all pure stationary
policies of nature's minimum. -/
noncomputable def maxMinValue (M : UncertainMDP S D) (i : S) : ℝ :=
  (Finset.univ : Finset (Policy S D)).sup' Finset.univ_nonempty (fun A => robustValue M A i)

/-- `A` is max-min optimal: its max-min return equals the optimal max-min return in every
state. -/
def IsMaxMinOptimal (M : UncertainMDP S D) (A : Policy S D) : Prop :=
  ∀ i, robustValue M A i = maxMinValue M i

/-- `A` is `ε`-optimal (p. 731): its returns are within `±ε` of the optimal returns. -/
def IsEpsMaxMinOptimal (M : UncertainMDP S D) (ε : ℝ) (A : Policy S D) : Prop :=
  ∀ i, |robustValue M A i - maxMinValue M i| ≤ ε

end SatiaLave.MaxMin
```

### 94. SAGA_Convex_finiteSum
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SAGA.Convex.fAvg`　第 0 层，6 篇，全局榜 第 75，另有 3 个文件里有副本（`objective`、`fbar`、`fAvg`）

```lean
import Mathlib

namespace SAGA.Convex

/-- The finite-sum objective `f(x) = (1/n) ∑ᵢ fᵢ(x)` (Defazio–Bach–Lacoste-Julien, p. 1),
with the components indexed by `Fin n`. -/
noncomputable def fAvg {d n : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin d) → ℝ)
    (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, f i x

/-- The average `f′(x) = (1/n) ∑ᵢ f′ᵢ(x)` of the given component gradients `f′ᵢ`. -/
noncomputable def gradAvg {d n : ℕ}
    (f' : Fin n → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (x : EuclideanSpace ℝ (Fin d)) : EuclideanSpace ℝ (Fin d) :=
  (1 / (n : ℝ)) • ∑ i, f' i x

end SAGA.Convex
```

### 95. ValueTrial_Asymptotic_Model
共 15 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ValueTrial.Asymptotic.Params.Standing`　第 0 层，6 篇，全局榜 第 76，另有 5 个文件里有副本（`Standing`）

```lean
import Mathlib
import Definitions.Def_InventoryControl_newsboy

namespace ValueTrial.Asymptotic

open MeasureTheory ProbabilityTheory Filter

/-- The scalar parameters of the value-based two-armed trial of Alban, Chick & Forster (§2):
`pN` the fraction of patients on the new technology before the trial, `mu0` the prior mean of
the incremental net monetary benefit `W`, `sigX` the sampling standard deviation of one pair's
observation, `n0` the prior's effective sample size, `c` the variable cost per patient,
`don` the online-learning indicator `δon`, `IN`, `IS` the fixed switching costs, `zeta` the
incidence rate, `Del` the observation delay `∆`, `rho` the discount rate. -/
structure Params where
  pN : ℝ
  mu0 : ℝ
  sigX : ℝ
  n0 : ℝ
  c : ℝ
  don : ℝ
  IN : ℝ
  IS : ℝ
  zeta : ℝ
  Del : ℝ
  rho : ℝ

/-- The standing assumptions of §2 (pp. 6–10) and Table EC.1, including `0 ≤ ρ < 1`. -/
def Params.Standing (θ : Params) : Prop :=
  0 ≤ θ.pN ∧ θ.pN ≤ 1 / 2 ∧ 0 < θ.sigX ∧ 0 < θ.n0 ∧ 0 ≤ θ.c ∧ (θ.don = 0 ∨ θ.don = 1) ∧
    0 ≤ θ.IN ∧ 0 ≤ θ.IS ∧ 0 < θ.zeta ∧ 0 ≤ θ.Del ∧ 0 ≤ θ.rho ∧ θ.rho < 1

/-- Prior standard deviation `σ0 = σX / √n0` (from `n0 = σX² / σ0²`, p. 11). -/
noncomputable def sig0 (θ : Params) : ℝ := θ.sigX / Real.sqrt θ.n0

/-- Standard deviation `σZ` of the preposterior mean after `Q = Tr/2` pairs (p. 11):
`σZ² = σX² Q / (n0 (n0 + Q))`. -/
noncomputable def sigZ (θ : Params) (Q : ℝ) : ℝ :=
  Real.sqrt (θ.sigX ^ 2 * Q / (θ.n0 * (θ.n0 + Q)))

/-- Discounted recruitment duration `T̃ρ(T) = (1 - e^{-ρT})/ρ`, and `T` when `ρ = 0` (p. 10). -/
noncomputable def Ttil (θ : Params) (T : ℝ) : ℝ :=
  if θ.rho = 0 then T else (1 - Real.exp (-θ.rho * T)) / θ.rho

/-- Discounted post-adoption population `Pρ = (ζ/ρ)(1 - e^{-ρ P/ζ})`, and `P` when `ρ = 0`
(p. 10), as a function of the undiscounted population `P = P(T)`. -/
noncomputable def Prho (θ : Params) (P : ℝ) : ℝ :=
  if θ.rho = 0 then P else θ.zeta / θ.rho * (1 - Real.exp (-θ.rho * P / θ.zeta))

/-- The post-adoption expected reward of (7): `E[(Pr(1-pN)Z - IN)^+ + (-Pr pN Z - IS)^+]` with
`Z ~ N(µ0, σZ(Q)²)`, the preposterior mean after `Q` pairs. -/
noncomputable def postGain (θ : Params) (Pr Q : ℝ) : ℝ :=
  ∫ z, (max (Pr * (1 - θ.pN) * z - θ.IN) 0 + max (-(Pr * θ.pN * z) - θ.IS) 0)
    ∂(gaussianReal θ.mu0 ((sigZ θ Q) ^ 2).toNNReal)

/-- The expected net gain `V(T, r)` of a design `x = (T, r)`: equation (9) when `Tr = 0` and
equation (7) (the expectation form of (4b)) when `Tr ≠ 0`. `ccap` is the setup cost as a
function of the recruitment rate and `Ppop` the post-adoption population `P(T)`. -/
noncomputable def V (θ : Params) (ccap Ppop : ℝ → ℝ) (x : ℝ × ℝ) : ℝ :=
  if x.1 * x.2 = 0 then
    max 0 (max ((1 - θ.pN) * Prho θ (Ppop 0) * θ.mu0 - θ.IN)
      (-(θ.pN * Prho θ (Ppop 0) * θ.mu0) - θ.IS))
  else
    -(ccap x.2 + θ.c * Ttil θ x.1 * x.2) + θ.don * (Ttil θ x.1 * x.2 / 2) * (1 - 2 * θ.pN) * θ.mu0
      + Real.exp (-θ.rho * (x.1 + θ.Del)) * postGain θ (Prho θ (Ppop x.1)) (x.1 * x.2 / 2)

/-- Fixed patient pool: `P(T) = P` (§2.4.1, item 2). -/
def fixedPool (P : ℝ) : ℝ → ℝ := fun _ => P

/-- Fixed horizon: `P(T) = ζ (H - T - 1_{T>0} ∆)` (§2.4.1, item 1). -/
noncomputable def fixedHorizon (θ : Params) (H : ℝ) : ℝ → ℝ :=
  fun T => θ.zeta * (H - T - (if 0 < T then θ.Del else 0))

/-- `x` maximizes `f` over `S`. -/
def IsOptOn (f : ℝ × ℝ → ℝ) (S : Set (ℝ × ℝ)) (x : ℝ × ℝ) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, f y ≤ f x

/-- The feasible set `[0, Tmax] × [0, rmax]` of problem (5). -/
def box (Tmax rmax : ℝ) : Set (ℝ × ℝ) := Set.Icc 0 Tmax ×ˢ Set.Icc 0 rmax

/-- Per-patient sampling cost net of online rewards, `c - δon (1 - 2pN) µ0 / 2`. -/
```
（后面还有 11 行没有显示）

### 96. MarkovDecisionProcesses_AverageReward
共 16 个声明，9 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MarkovDecisionProcesses.StationaryMDP`　第 0 层，3 篇，全局榜 第 77

```lean
import Mathlib

namespace MarkovDecisionProcesses

/-- A **stationary** infinite-horizon Markov decision process on finite state and action spaces:
rewards `r(s, a)` and transition probabilities `p(j | s, a)` that do not depend on the decision
epoch (Assumption 8.0.1), with finitely many states (Assumption 8.0.3) and finitely many
admissible actions in each state.  Rewards are then automatically bounded (Assumption 8.0.2).
Puterman, *Markov Decision Processes*, §2.1, pp. 17-20, and §8.0, p. 331. -/
structure StationaryMDP (S A : Type*) [Fintype S] [Fintype A] where
  /-- `A_s`, the admissible actions in state `s`. -/
  admissible : S → Finset A
  admissible_nonempty : ∀ s, (admissible s).Nonempty
  /-- `r(s, a)`, the stationary reward. -/
  reward : S → A → ℝ
  /-- `p(j | s, a)`, the stationary transition probability. -/
  trans : S → A → S → ℝ
  trans_nonneg : ∀ s a j, 0 ≤ trans s a j
  trans_sum : ∀ s a, ∑ j, trans s a j = 1

variable {S A : Type*} [Fintype S] [Fintype A]

/-- A **history-dependent randomized policy** `π ∈ Π^HR`: at decision epoch `t`, after the
history `h` of past state-action pairs, in state `s`, it chooses action `a` with probability
`q t h s a`, supported on the admissible actions.  Puterman §2.1, pp. 21-22. -/
structure AvgHRPolicy (M : StationaryMDP S A) where
  q : ℕ → List (S × A) → S → A → ℝ
  nonneg : ∀ t h s a, 0 ≤ q t h s a
  sum_one : ∀ t h s, ∑ a ∈ M.admissible s, q t h s a = 1

/-- The **deterministic stationary policy** `d^∞` that uses the decision rule `d : S → A` at
every epoch, whatever the history.  Puterman §2.1, p. 22, and §8.0. -/
noncomputable def stationaryPolicy (M : StationaryMDP S A) [DecidableEq A] (d : S → A)
    (hd : ∀ s, d s ∈ M.admissible s) : AvgHRPolicy M where
  q := fun _ _ s a => if a = d s then 1 else 0
  nonneg := by intro t h s a; by_cases hA : a = d s <;> simp [hA]
  sum_one := by
    intro t h s
    rw [Finset.sum_ite_eq' (M.admissible s) (d s) (fun _ => (1 : ℝ))]
    simp [hd s]

/-- The expected **total reward over `N` decision epochs**, `v^π_{N+1}(s) = E^π_s[∑_{t=1}^N r(X_t, Y_t)]`
of (8.1.2), for the policy `π` started at epoch `t` after history `h` in state `s`, computed by
the policy-evaluation recursion (Theorem 4.2.1 with zero terminal reward).  The first argument
is the number of decision epochs `N`.  Puterman §8.1.1, p. 332. -/
noncomputable def totalReward {M : StationaryMDP S A} (π : AvgHRPolicy M) :
    ℕ → ℕ → List (S × A) → S → ℝ
  | 0, _, _, _ => 0
  | (k + 1), t, h, s =>
      ∑ a ∈ M.admissible s, π.q t h s a *
        (M.reward s a + ∑ j, M.trans s a j * totalReward π k (t + 1) (h ++ [(s, a)]) j)

/-- The **lim sup average reward** `g^π_+(s) = lim sup_{N→∞} N⁻¹ v^π_{N+1}(s)` of (8.1.5).
Puterman §8.1.1, p. 334. -/
noncomputable def gainSup {M : StationaryMDP S A} (π : AvgHRPolicy M) (s : S) : ℝ :=
  Filter.limsup (fun N : ℕ => totalReward π N 0 [] s / N) Filter.atTop

/-- The **lim inf average reward** `g^π_-(s) = lim inf_{N→∞} N⁻¹ v^π_{N+1}(s)` of (8.1.6).
Puterman §8.1.1, p. 334. -/
noncomputable def gainInf {M : StationaryMDP S A} (π : AvgHRPolicy M) (s : S) : ℝ :=
  Filter.liminf (fun N : ℕ => totalReward π N 0 [] s / N) Filter.atTop

/-- `g^*_+(s) = sup_{π ∈ Π^HR} g^π_+(s)`, (8.1.10).  Puterman §8.1.2, p. 334. -/
noncomputable def optGainSup (M : StationaryMDP S A) (s : S) : ℝ :=
  ⨆ π : AvgHRPolicy M, gainSup π s

/-- `g^*_-(s) = sup_{π ∈ Π^HR} g^π_-(s)`, (8.1.11).  Puterman §8.1.2, p. 334. -/
noncomputable def optGainInf (M : StationaryMDP S A) (s : S) : ℝ :=
  ⨆ π : AvgHRPolicy M, gainInf π s

/-- A policy `π*` is **average optimal**, (8.1.7): `g^{π*}_-(s) ≥ g^π_+(s)` for all states `s` and
all `π ∈ Π^HR`, the strongest of the three criteria of §8.1.2.  Puterman p. 334. -/
def IsAverageOptimal {M : StationaryMDP S A} (πstar : AvgHRPolicy M) : Prop :=
  ∀ (π : AvgHRPolicy M) (s : S), gainSup π s ≤ gainInf πstar s

/-- The **unichain optimality residual** `B(g, h)(s) = max_{a ∈ A_s} { r(s,a) − g + ∑_j p(j|s,a) h(j) − h(s) }`
of (8.4.2)-(8.4.3); the average reward optimality equation is `B(g, h) = 0`.  Puterman §8.4.1,
p. 354. -/
noncomputable def optimalityResidual (M : StationaryMDP S A) (g : ℝ) (h : S → ℝ) (s : S) : ℝ :=
  (M.admissible s).sup' (M.admissible_nonempty s)
```
（后面还有 35 行没有显示）

### 97. WassersteinDRO_Duality_wassersteinDistance
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Duality.wassersteinDistance`　第 0 层，15 篇，领域 optimal-transport 第 3，另有 1 个文件里有副本（`wassersteinDistance`）

```lean
import Mathlib

open MeasureTheory

namespace WassersteinDRO.Duality

/-- The type-`p` Wasserstein distance between two Borel probability measures `Q`, `Q'` on `E`
(representing `ℝ^m` with an arbitrary fixed norm), Kuhn–Mohajerin Esfahani–Nguyen–
Shafieezadeh-Abadeh, *Wasserstein Distributionally Robust Optimization*, INFORMS TutORials
2019, Definition 1, p. 3, eq. (5):

`Wp(Q,Q') = (inf_{π ∈ Π(Q,Q')} ∫ ‖ξ-ξ'‖^p π(dξ,dξ'))^{1/p}`,

where `Π(Q,Q')` is the set of couplings of `Q` and `Q'`: joint measures on `E × E` whose two
marginals (pushforwards under the coordinate projections) are `Q` and `Q'`. The infimum over
the constrained set of couplings is encoded as an infimum guarded by the coupling condition,
which defaults to `⊤` outside the feasible set — the standard Mathlib idiom for a constrained
extremum, not a junk value, since it correctly represents "no such π" as "no finite cost". -/
noncomputable def wassersteinDistance {E : Type*} [MeasurableSpace E] [NormedAddCommGroup E]
    (p : ℝ) (Q Q' : Measure E) : ENNReal :=
  (⨅ (π : Measure (E × E)) (_ : π.map Prod.fst = Q ∧ π.map Prod.snd = Q'),
      ∫⁻ x : E × E, ENNReal.ofReal (‖x.1 - x.2‖ ^ p) ∂π) ^ (1 / p)

end WassersteinDRO.Duality
```

### 98. FoundationsML_ReinforcementLearning_PolicyValue
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.PolicyValue`　第 2 层，10 篇，全局榜 第 78

```lean
import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_OccupationDist
import Definitions.Def_FoundationsML_ReinforcementLearning_InducedReward

namespace FoundationsML.ReinforcementLearning

/-- Definition 17.3 (Policy value, infinite discounted horizon; Mohri, Rostamizadeh &
Talwalkar, *Foundations of Machine Learning*, 2nd ed., MIT Press 2018, p. 381, PDF p. 398):
`V_π(s) = E_{a_t∼π(s_t)}[∑_{t=0}^{+∞} γ^t r(s_t,a_t) | s_0 = s]`.

**Formalization Note.** `∑' t, γ^t * (∑_{s'} OccupationDist π P s t s' * InducedReward π Er
s')` computes exactly this expectation: `∑_{s'} OccupationDist π P s t s' * InducedReward π Er
s'` is `E[r(s_t,a_t) | s_0=s]` (average expected reward over the time-`t` state-occupation
distribution), and `∑'` (infinite sum, `tsum`) over `t` with the discount `γ^t` matches the
book's own infinite series. -/
noncomputable def PolicyValue {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (Er : S → A → ℝ) (γ : ℝ) (s : S) : ℝ :=
  ∑' t : ℕ, γ ^ t * ∑ s' : S, OccupationDist π P s t s' * InducedReward π Er s'

end FoundationsML.ReinforcementLearning
```

### 99. TalagrandConc_SKModel_Basic
共 8 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TalagrandConc.SKModel.Interaction`　第 0 层，8 篇，全局榜 第 79，另有 9 个文件里有副本（`Edge`、`Pair`、`Pairs`、`Interaction`）

```lean
import Mathlib

namespace TalagrandConc.SKModel

/-- The unordered interaction edges, represented by pairs with the smaller index first. -/
abbrev Interaction (N : ℕ) := {p : Fin N × Fin N // p.1 < p.2}

/-- A spin takes the values `-1` and `1`; `Bool.true` denotes `1`. -/
def spin {N : ℕ} (ε : Fin N → Bool) (i : Fin N) : ℝ :=
  if ε i then 1 else -1

/-- The Gibbs partition function of (12.1), normalized by the number of spin configurations. -/
noncomputable def partitionFunction (N : ℕ) (β : ℝ) (h : Interaction N → ℝ) : ℝ :=
  ((2 : ℝ) ^ N)⁻¹ *
    ∑ ε : Fin N → Bool,
      Real.exp ((β / Real.sqrt N) *
        ∑ p : Interaction N, h p * spin ε p.1.1 * spin ε p.1.2)

/-- The log partition function. -/
noncomputable def freeEnergy (N : ℕ) (β : ℝ) (h : Interaction N → ℝ) : ℝ :=
  Real.log (partitionFunction N β h)

/-- The common product law of the independent interactions. -/
noncomputable def couplingLaw (N : ℕ) (ν : MeasureTheory.Measure ℝ) :
    MeasureTheory.Measure (Interaction N → ℝ) :=
  MeasureTheory.Measure.pi (fun _ : Interaction N => ν)

/-- The standing centered, normalized, zero-third-moment, locally exponential-integrable law. -/
def AdmissibleLaw (ν : MeasureTheory.Measure ℝ) : Prop :=
  MeasureTheory.Integrable (fun x : ℝ => x) ν ∧
  MeasureTheory.Integrable (fun x : ℝ => x ^ 2) ν ∧
  MeasureTheory.Integrable (fun x : ℝ => x ^ 3) ν ∧
  (∫ x : ℝ, x ∂ν) = 0 ∧
  (∫ x : ℝ, x ^ 2 ∂ν) = 1 ∧
  (∫ x : ℝ, x ^ 3 ∂ν) = 0 ∧
  ∃ α : ℝ, 0 < α ∧ MeasureTheory.Integrable (fun x : ℝ => Real.exp (α * |x|)) ν

/-- The extra two-sided exponential moment condition of Theorem 12.1. -/
def LightTails (ν : MeasureTheory.Measure ℝ) : Prop :=
  MeasureTheory.Integrable (fun x : ℝ => Real.exp x) ν ∧
  MeasureTheory.Integrable (fun x : ℝ => Real.exp (-x)) ν ∧
  (∫ x : ℝ, Real.exp x ∂ν) < 2 ∧
  (∫ x : ℝ, Real.exp (-x) ∂ν) < 2

/-- A median, in the paper's two-sided probability sense. -/
def IsMedian (N : ℕ) (ν : MeasureTheory.Measure ℝ) (β M : ℝ) : Prop :=
  (couplingLaw N ν {h | freeEnergy N β h ≤ M}).toReal ≥ 1 / 2 ∧
  (couplingLaw N ν {h | M ≤ freeEnergy N β h}).toReal ≥ 1 / 2

end TalagrandConc.SKModel
```

### 100. RobustMNL_SizeCon_Model
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RobustMNL.SizeCon.sizeFeasible`　第 0 层，5 篇，领域 assortment-optimization 第 3，另有 4 个文件里有副本（`feasible`、`cardFamily`、`sizeFeasible`、`assortments`）

```lean
import Mathlib
import Definitions.Def_ChoiceCDLP_MNL_mnlObjective
import Definitions.Def_RobustMNL_Static_Model

namespace RobustMNL.SizeCon

/-- The assortments of size at most `K`, `{S ⊆ 𝒜 : |S| ≤ K}` (Sec. 3.2, p. 11). -/
def sizeFeasible (n K : ℕ) : Finset (Finset (Fin n)) :=
  Finset.univ.filter (fun S => S.card ≤ K)

/-- The empty assortment has size `0 ≤ K`, so `sizeFeasible n K` is nonempty for every `K`. -/
theorem sizeFeasible_nonempty (n K : ℕ) : (sizeFeasible n K).Nonempty :=
  ⟨∅, by simp [sizeFeasible]⟩

/-- The optimal value of the (Size-Constrained Robust) problem,
`Y*(V) = max_{S ⊆ 𝒜 : |S| ≤ K} min_{v ∈ V} f(S, v)` (Sec. 3.2, p. 11): the maximum over **all**
assortments of size at most `K` of the RobustMNL.Static.worst-case revenue over the whole set `V`. -/
noncomputable def Ystar {n : ℕ} (V : Set (ℝ × (Fin n → ℝ))) (r : Fin n → ℝ) (K : ℕ) : ℝ :=
  (sizeFeasible n K).sup' (sizeFeasible_nonempty n K) (RobustMNL.Static.worst V r)

/-- The parametric value
`max_{S : |S| ≤ K} min_{v ∈ V} (1/v₀) ∑_{i ∈ S} v_i (r_i − λ)` of the proof of Theorem 3.8
(p. 12), as a function of the real parameter `λ` (named `lam` in Lean). The inner minimum is a
real infimum over the whole set `V`, attained when `V` is compact, nonempty and positive. -/
noncomputable def paramValue {n : ℕ} (V : Set (ℝ × (Fin n → ℝ))) (r : Fin n → ℝ) (K : ℕ)
    (lam : ℝ) : ℝ :=
  (sizeFeasible n K).sup' (sizeFeasible_nonempty n K)
    (fun S => sInf ((fun p : ℝ × (Fin n → ℝ) => (1 / p.1) * ∑ i ∈ S, p.2 i * (r i - lam)) '' V))

/-- The rectangular uncertainty set `∏_{i=0}^n [l_i, u_i]` of Example 3.4 (p. 8): the
no-purchase weight `v₀` ranges over `[l₀, u₀]` and the weight of each product `i` over
`[l i, u i]` (componentwise interval `Set.Icc l u` in `Fin n → ℝ`). -/
def box {n : ℕ} (l₀ u₀ : ℝ) (l u : Fin n → ℝ) : Set (ℝ × (Fin n → ℝ)) :=
  Set.Icc l₀ u₀ ×ˢ Set.Icc l u

/-- The size-constrained optimal revenue under a **known** parameter vector `q`,
`max_{S ⊆ 𝒜 : |S| ≤ K} f(S, q)` (Theorem 3.8, p. 11, right-hand side with
`q = (u₀, l₁, …, lₙ)`). -/
noncomputable def knownMax {n : ℕ} (r : Fin n → ℝ) (K : ℕ) (q : ℝ × (Fin n → ℝ)) : ℝ :=
  (sizeFeasible n K).sup' (sizeFeasible_nonempty n K) (fun S => RobustMNL.Static.rev r S q)

end RobustMNL.SizeCon
```

### 101. LogSobolevMC_LowerBound_Setting
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LogSobolevMC.LowerBound.piMin`　第 0 层，15 篇，全局榜 第 80，另有 18 个文件里有副本（`piMin`、`vmin`、`ymin`、`projectLevel`）

```lean
import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_mm_lower
import Definitions.Def_mm_spectral
import Definitions.Def_mm_continuous
import Definitions.Def_LogSobolevMC_ChiSquare_Setting

namespace LogSobolevMC.LowerBound

noncomputable section

open scoped BigOperators

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The ℓ∞ norm of §2.1. -/
def supNorm (f : V → ℝ) : ℝ :=
  ⨆ x, |f x|

/-- The least stationary mass π_* on a finite state space. -/
def piMin (π : V → ℝ) : ℝ :=
  ⨅ x, π x

/-- The entropy-scale mixing time τ of Corollary 3.11. -/
def tau (K : Matrix V V ℝ) (π : V → ℝ) : ℝ :=
  sInf {t : ℝ | 0 < t ∧ ∀ x : V,
    LogSobolevMC.ChiSquare.lpNorm π 2 (fun y => MarkovMixing.heatKernel K t x y / π y - 1) ≤ Real.exp (-1)}

end

end LogSobolevMC.LowerBound
```

### 102. OAIQ087A004
共 288 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OAI.MaxCutGames.Foundations.PCP.CloudRounding.colorSet`　第 0 层，7 篇，全局榜 第 81，另有 13 个文件里有副本（`bundle`、`nbhd`、`taskSet`、`colorSet`）

```lean
import Mathlib

section
-- module Solutions.OAIQ087_MC.MaxCut_PCP_FieldArray
set_option linter.all false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace OAI

namespace MaxCutGames.Foundations.Hastad.SourceClauseLookup

open Turing

inductive Label
  | copyOut | copyBack | headerFirst | headerSecond | guard
  | skip (slot : Fin 6)
  | read (slot : Fin 7 × Bool)
  deriving DecidableEq, Fintype

def skipLabel (r : Nat) : Label := if h : r < 6 then .skip ⟨r, h⟩ else .guard
def headerLabel (r : Nat) : Label :=
  if r = 0 then .headerFirst else if r = 1 then .headerSecond else .guard

noncomputable def timePolynomial : Polynomial Nat := Polynomial.C 4 * Polynomial.X + Polynomial.C 10

theorem timePolynomial_eval (L : Nat) : timePolynomial.eval L = 4 * L + 10 := by
  simp [timePolynomial]

end MaxCutGames.Foundations.Hastad.SourceClauseLookup

end OAI
end

section
-- module Solutions.OAIQ087_MC.MaxCut_PCP_ContextLoad
set_option linter.all false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace OAI

/-! A shared-arena context loader. Its finite program copies each selected
clause index, executes the checked lookup, and clears consumed scratch tapes.
Tuple digits and arbitrary extra tapes are protected throughout. -/

namespace MaxCutGames.Foundations.Hastad.SourceContextLoad

open Turing

inductive Label (u : Nat)
  | copyOut (coordinate : Fin u) | copyBack (coordinate : Fin u)
  | lookup (coordinate : Fin u) (localLabel : SourceClauseLookup.Label)
  | clearWork (coordinate : Fin u) | clearIndex (coordinate : Fin u)
  | done
  deriving DecidableEq, Fintype

variable {u : Nat} {Extra : Type}

variable [DecidableEq Extra]

def placedLabel (j : Fin u) : Option SourceClauseLookup.Label → Option (Label u)
  | none => some (.clearWork j)
  | some l => some (.lookup j l)

def nextLabel (j : Fin u) : Label u :=
  if h : j.val + 1 < u then .copyOut ⟨j.val + 1, h⟩ else .done

def labelAt (r : Nat) : Label u :=
  if h : r < u then .copyOut ⟨r, h⟩ else .done

theorem nextLabel_eq (j : Fin u) : nextLabel j = labelAt (j.val + 1) := rfl

def polaritySlot (s : Fin 3) : Fin 6 := ⟨2 * s.val + 1, by omega⟩

end MaxCutGames.Foundations.Hastad.SourceContextLoad

/-! Real Walsh analysis on finite Boolean cubes. The basis and inversion
```
（后面还有 7142 行没有显示）

### 103. FoundationsML_ReinforcementLearning_OccupationDist
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.OccupationDist`　第 1 层，10 篇，领域 reinforcement-learning 第 5

```lean
import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_InducedTransition

namespace FoundationsML.ReinforcementLearning

/-- The state-occupation distribution at time `t` of the Markov chain induced by policy `π`
starting at `s0`, i.e. the distribution of `s_t` given `s_0 = s0` (Mohri, Rostamizadeh &
Talwalkar, *Foundations of Machine Learning*, 2nd ed., MIT Press 2018, §17.3.2, p. 381-382,
PDF p. 398-399, the process underlying the expectation in Definition 17.3's `V_π(s) =
E_{a_t∼π(s_t)}[∑_t γ^t r(s_t,a_t) | s_0=s]`). Not itself a book-numbered definition; the
scaffolding needed to state `PolicyValue` as a genuine infinite-horizon expectation rather than
assuming the Bellman fixed-point equation as its definition.

**Formalization Note.** `OccupationDist π P s0 0` is the point mass at `s0`; `OccupationDist π P
s0 (t+1)` propagates one step via `InducedTransition`, matching the Markov chain's own one-step
update under the mixed action distribution `π(s)` at every visited state `s`. -/
noncomputable def OccupationDist {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (s0 : S) : ℕ → S → ℝ
  | 0 => fun s => if s = s0 then 1 else 0
  | (t + 1) => fun s' => ∑ s : S, OccupationDist π P s0 t s * InducedTransition π P s s'

end FoundationsML.ReinforcementLearning
```

### 104. WangKangXue_SpectralTuran_specRad
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WangKangXue.SpectralTuran.specRad`　第 0 层，3 篇，全局榜 第 85，另有 1 个文件里有副本（`specRad`）

```lean
import Mathlib

namespace WangKangXue.SpectralTuran

/-- `λ(G)`: the spectral radius of a finite simple graph `G` in the sense of Wang–Kang–Xue
(arXiv:2203.10831v1, p. 2), i.e. the **largest eigenvalue** of the real adjacency matrix
`A(G)` (`G.adjMatrix ℝ`, entry `1` on edges and `0` elsewhere).
Mathlib's `Matrix.IsHermitian.eigenvalues₀` lists the eigenvalues (with multiplicity) in
decreasing order (`eigenvalues₀_antitone`), so index `0` is the largest one.
Decidability of adjacency is taken classically, so the value does not depend on an instance.
On the empty vertex type there is no eigenvalue and the value is `0` by convention. -/
noncomputable def specRad {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) : ℝ := by
  classical
  exact
    if h : 0 < Fintype.card V then
      (G.isHermitian_adjMatrix ℝ).eigenvalues₀ ⟨0, h⟩
    else 0

end WangKangXue.SpectralTuran
```

### 105. SparseApprox_Greedy_Basic
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SparseApprox.Greedy.opNorm2`　第 0 层，18 篇，全局榜 第 86，另有 19 个文件里有副本（`specNorm`、`opNorm`、`sigmaMax`、`matNorm`）

```lean
import Mathlib

open scoped InnerProductSpace

namespace SparseApprox.Greedy

/-- Column `j` of a real `m × n` matrix, as a vector of Euclidean space `ℝ^m` (so that `‖·‖` is
the ℓ2 norm and `⟪·,·⟫_ℝ` the dot product). -/
def colE {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (j : Fin n) : EuclideanSpace ℝ (Fin m) :=
  WithLp.toLp 2 (fun i => A i j)

/-- The matrix whose `j`-th column is the vector `cols j`. -/
def colsMatrix {m : ℕ} {ι : Type*} (cols : ι → EuclideanSpace ℝ (Fin m)) : Matrix (Fin m) ι ℝ :=
  Matrix.of fun i j => cols j i

/-- Normalization of a vector with respect to the ℓ2 norm, `v / ‖v‖₂`.
Lean's convention `0⁻¹ = 0` sends the zero vector to itself. -/
noncomputable def normalizeVec {m : ℕ} (v : EuclideanSpace ℝ (Fin m)) :
    EuclideanSpace ℝ (Fin m) :=
  ‖v‖⁻¹ • v

/-- The set of indices of the nonzero entries of `x`. -/
noncomputable def nzSet {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) : Finset (Fin n) :=
  Finset.univ.filter (fun i => x i ≠ 0)

/-- The number of nonzero entries of `x`. -/
noncomputable def nnz {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) : ℕ :=
  (nzSet x).card

/-- `Opt(δ)`: the fewest number of nonzero entries over all `x` with `‖Ax − b‖₂ ≤ δ`.
(Lean's `sInf ∅ = 0`: the value is meaningful only when such an `x` exists.) -/
noncomputable def optSparsity {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : EuclideanSpace ℝ (Fin m)) (δ : ℝ) : ℕ :=
  sInf {N : ℕ | ∃ x : EuclideanSpace ℝ (Fin n),
    nnz x = N ∧ ‖Matrix.toEuclideanLin A x - b‖ ≤ δ}

/-- The bold `A` of the paper: `A` with each column normalized with respect to the ℓ2 norm
(a zero column stays zero). -/
noncomputable def Abar {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : Matrix (Fin m) (Fin n) ℝ :=
  colsMatrix (fun j => normalizeVec (colE A j))

/-- `P` is the Moore–Penrose pseudo-inverse of `M`: the four Penrose equations. -/
def IsMoorePenrose {ι κ : Type*} [Fintype ι] [Fintype κ]
    (M : Matrix ι κ ℝ) (P : Matrix κ ι ℝ) : Prop :=
  M * P * M = M ∧ P * M * P = P ∧ (M * P).transpose = M * P ∧ (P * M).transpose = P * M

/-- The spectral norm `‖P‖₂`: the operator norm of `P` from `ℓ2` to `ℓ2`. -/
noncomputable def opNorm2 {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (P : Matrix ι κ ℝ) : ℝ :=
  ‖LinearMap.toContinuousLinearMap (Matrix.toEuclideanLin P)‖

/-- `u` is a vector with the minimum number of nonzero entries among all `v` with
`‖∑ᵢ vᵢ cᵢ − c‖₂ ≤ δ`, where `cᵢ = cols i` (the paper's `u⁽ʳ⁾` for `cols = A⁽ʳ⁾`,
`c = b⁽ʳ⁾`, `δ = ε/2`). -/
def IsMinSparseSol {m n : ℕ} (cols : Fin n → EuclideanSpace ℝ (Fin m))
    (c : EuclideanSpace ℝ (Fin m)) (δ : ℝ) (u : EuclideanSpace ℝ (Fin n)) : Prop :=
  ‖(∑ i, u i • cols i) - c‖ ≤ δ ∧
    ∀ v : EuclideanSpace ℝ (Fin n), ‖(∑ i, v i • cols i) - c‖ ≤ δ → nnz u ≤ nnz v

end SparseApprox.Greedy
```

### 106. BanditPolicy
共 7 个声明，6 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BanditAlgorithm.BanditPolicy`　第 0 层，8 篇，全局榜 第 87

```lean
import Mathlib.Probability.Kernel.Basic
import Mathlib.Probability.Kernel.Composition.CompProd
import Mathlib.Probability.Kernel.Composition.MeasureCompProd
import Definitions.Def_StochasticBandit

/-!
Lattimore & Szepesvári, *Bandit Algorithms* (CUP 2020), §4.6:
the canonical bandit model.

A history of `n` completed rounds is a finite sequence of (arm, reward) pairs.
A policy is a family of Markov kernels, one per round, mapping the observed
history to a distribution over the next arm. The interconnection of a policy
`π` with an environment `ν` induces the canonical probability measure
`banditMeasure ν π n` on histories of length `n`:
round `t` samples `A_t ~ π(· | history)` then `X_t ~ P_{A_t}`, and appends
`(A_t, X_t)` to the history.

Also defines the arm pull counts `T_i` and per-arm empirical means `μ̂_i`
(L&S §4.5 / Ch 6-7), which are functions of the history.
-/

open MeasureTheory ProbabilityTheory

namespace BanditAlgorithm

/-- A history of `n` completed bandit rounds: the sequence
`(A_1, X_1), …, (A_n, X_n)` of (arm, reward) pairs (L&S §4.6). -/
abbrev BanditHistory (k n : ℕ) := Fin n → Fin k × ℝ

/-- A bandit policy (L&S §4.6): for each round, a Markov kernel from the
observed history to a distribution over the arm played next. -/
structure BanditPolicy (k : ℕ) where
  /-- The conditional distribution of the arm played in round `n + 1`
  given the history of the first `n` rounds. -/
  select : (n : ℕ) → Kernel (BanditHistory k n) (Fin k)
  /-- Each round's selection kernel is a Markov kernel. -/
  markov : ∀ n, IsMarkovKernel (select n)

attribute [instance] BanditPolicy.markov

/-- The reward kernel of an environment: arm `i` yields a reward drawn
from `ν.P i`. -/
noncomputable def banditRewardKernel {k : ℕ} (ν : StochasticBandit k) :
    Kernel (Fin k) ℝ :=
  Kernel.ofFunOfCountable ν.P

instance {k : ℕ} (ν : StochasticBandit k) : IsMarkovKernel (banditRewardKernel ν) :=
  ⟨fun i ↦ ν.prob i⟩

/-- One round of the canonical bandit model: given the history, sample the
arm `A ~ π.select n` and the reward `X ~ P_A`, returning the pair `(A, X)`. -/
noncomputable def banditStepKernel {k : ℕ} (ν : StochasticBandit k)
    (π : BanditPolicy k) (n : ℕ) :
    Kernel (BanditHistory k n) (Fin k × ℝ) :=
  (π.select n).compProd
    ((banditRewardKernel ν).comap Prod.snd measurable_snd)

instance banditStepKernel.instIsMarkovKernel {k : ℕ} (ν : StochasticBandit k)
    (π : BanditPolicy k) (n : ℕ) : IsMarkovKernel (banditStepKernel ν π n) := by
  rw [banditStepKernel]
  infer_instance

/-- Appending one round to a history is measurable. -/
lemma measurable_banditHistorySnoc {k n : ℕ} :
    Measurable (fun p : BanditHistory k n × (Fin k × ℝ) ↦ Fin.snoc (α := fun _ ↦ Fin k × ℝ) p.1 p.2) := by
  rw [measurable_pi_iff]
  intro t
  by_cases ht : (t : ℕ) < n
  · have : (fun p : BanditHistory k n × (Fin k × ℝ) ↦ Fin.snoc (α := fun _ ↦ Fin k × ℝ) p.1 p.2 t) =
        fun p ↦ p.1 (Fin.castLT t ht) := by
      funext p
      simp [Fin.snoc, ht]
    rw [this]
    exact (measurable_pi_apply _).comp measurable_fst
  · have : (fun p : BanditHistory k n × (Fin k × ℝ) ↦ Fin.snoc (α := fun _ ↦ Fin k × ℝ) p.1 p.2 t) =
        fun p ↦ p.2 := by
      funext p
      simp [Fin.snoc, ht]
    rw [this]
    exact measurable_snd
```
（后面还有 33 行没有显示）

### 107. TsengBCD_Stationary_Setting
共 16 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TsengBCD.Stationary.dom`　第 0 层，7 篇，领域 convergence 第 1，另有 6 个文件里有副本（`dom`、`effDom`、`edom`）

```lean
import Mathlib

namespace TsengBCD.Stationary

open Filter Topology

/-- The space `ℜ^{n₁+⋯+n_N}` of block vectors `x = (x₁, …, x_N)`, `x_k ∈ ℜ^{n_k}`.
Paper block `k ∈ {1, …, N}` is the Lean index `k - 1 : Fin N`. -/
abbrev X {N : ℕ} (n : Fin N → ℕ) := (k : Fin N) → EuclideanSpace ℝ (Fin (n k))

/-- Form (1): `f(x) = f₀(x) + ∑_{k=1}^N f_k(x_k)`. -/
noncomputable def fSum {N : ℕ} {n : Fin N → ℕ} (f0 : X n → EReal)
    (fk : (k : Fin N) → EuclideanSpace ℝ (Fin (n k)) → EReal) : X n → EReal :=
  fun x => f0 x + ∑ k, fk k (x k)

/-- Effective domain `dom h = {x | h(x) < ∞}` (p. 477). -/
def dom {V : Type*} (h : V → EReal) : Set V := {x | h x ≠ ⊤}

/-- The level set `X⁰ = {x | f(x) ≤ f(x⁰)}` (p. 478). -/
def levelSet {V : Type*} (f : V → EReal) (x0 : V) : Set V := {x | f x ≤ f x0}

/-- The lower directional derivative (p. 477):
`h′(x; d) = liminf_{λ ↓ 0} [h(x + λd) − h(x)]/λ`, an extended real number.
It is only used at points `x ∈ dom h`. -/
noncomputable def dirDeriv {V : Type*} [AddCommGroup V] [Module ℝ V] (h : V → EReal)
    (x d : V) : EReal :=
  Filter.liminf (fun t : ℝ => (h (x + t • d) - h x) * ((t⁻¹ : ℝ) : EReal)) (𝓝[>] 0)

/-- Stationary point (p. 479): `z ∈ dom f` and `f′(z; d) ≥ 0` for all `d`. -/
def IsStationary {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (z : X n) : Prop :=
  f z ≠ ⊤ ∧ ∀ d : X n, 0 ≤ dirDeriv f z d

/-- Coordinatewise minimum point (4), p. 479: `z ∈ dom f` and
`f(z + (0, …, d_k, …, 0)) ≥ f(z)` for all `d_k` and all blocks `k`. -/
def IsCoordMin {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (z : X n) : Prop :=
  f z ≠ ⊤ ∧ ∀ (k : Fin N) (dk : EuclideanSpace ℝ (Fin (n k))), f z ≤ f (z + Pi.single k dk)

/-- Regularity (5), p. 479: `z ∈ dom f` and `f′(z; d) ≥ 0` for every `d = (d₁, …, d_N)` such that
`f′(z; (0, …, d_k, …, 0)) ≥ 0` for `k = 1, …, N`. -/
def IsRegularAt {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (z : X n) : Prop :=
  f z ≠ ⊤ ∧ ∀ d : X n, (∀ k, 0 ≤ dirDeriv f z (Pi.single k (d k))) → 0 ≤ dirDeriv f z d

/-- "`f(x₁, …, x_N)` is pseudoconvex in `(x_i)_{i ∈ I}`" (pp. 477–478): for every value of the
blocks outside `I`, the function of the blocks in `I` is pseudoconvex, i.e.
`f(x + d) ≥ f(x)` whenever `x ∈ dom f`, `d` vanishes off the blocks in `I`, and `f′(x; d) ≥ 0`. -/
def PseudoconvexIn {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (I : Set (Fin N)) : Prop :=
  ∀ x d : X n, (∀ j, j ∉ I → d j = 0) → f x ≠ ⊤ → 0 ≤ dirDeriv f x d → f x ≤ f (x + d)

/-- "`f(x₁, …, x_N)` has at most one minimum (point) in `x_k`" (pp. 477–478): for every value of
the other blocks, the function `x_k ↦ f(x₁, …, x_N)` has at most one minimum point, a minimum point
being a point of its effective domain at which it attains its infimum. -/
def AtMostOneMinIn {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (k : Fin N) : Prop :=
  ∀ (x : X n) (a b : EuclideanSpace ℝ (Fin (n k))),
    f (Function.update x k a) ≠ ⊤ →
    (∀ c, f (Function.update x k a) ≤ f (Function.update x k c)) →
    (∀ c, f (Function.update x k b) ≤ f (Function.update x k c)) → a = b

/-- A run of the BCD method (2)–(3), §2, p. 478. `s r` is the block chosen at iteration `r + 1`
(the step from `x^r` to `x^{r+1}`); `x 0 ∈ dom f`; `x^{r+1}` agrees with `x^r` off block `s r`
and minimizes `f` over that block with the other blocks fixed. -/
def IsBCDRun {N : ℕ} {n : Fin N → ℕ} (f : X n → EReal) (s : ℕ → Fin N) (x : ℕ → X n) : Prop :=
  f (x 0) ≠ ⊤ ∧ ∀ r, (∀ j, j ≠ s r → x (r + 1) j = x r j) ∧
    ∀ y, f (x (r + 1)) ≤ f (Function.update (x r) (s r) y)

/-- Essentially cyclic rule (p. 478): there is `T ≥ N` such that every block is chosen at least once
in any `T` consecutive iterations. -/
def IsEssCyclic {N : ℕ} (s : ℕ → Fin N) : Prop :=
  ∃ T : ℕ, N ≤ T ∧ ∀ (r : ℕ) (k : Fin N), ∃ j < T, s (r + j) = k

/-- Cyclic rule (p. 478): block `k` is chosen at iterations `k, k + N, k + 2N, …`. -/
def IsCyclic {N : ℕ} (s : ℕ → Fin N) : Prop :=
  ∀ r, (s r : ℕ) = r % N

/-- `g` is Gâteaux-differentiable at `z`: there is a linear functional `L` (the map
`d ↦ ⟨∇g(z), d⟩`) with `[g(z + λd) − g(z)]/λ → L(d)` as `λ → 0`, `λ ≠ 0`, for every `d`. -/
def GateauxAt {N : ℕ} {n : Fin N → ℕ} (g : X n → EReal) (z : X n) : Prop :=
  ∃ L : X n →L[ℝ] ℝ, ∀ d : X n,
    Tendsto (fun t : ℝ => (g (z + t • d) - g z) * ((t⁻¹ : ℝ) : EReal)) (𝓝[≠] 0) (𝓝 (L d : EReal))

/-- Assumption A1 (p. 479): `dom f₀` is open and `f₀` is Gâteaux-differentiable on `dom f₀`. -/
```
（后面还有 13 行没有显示）

### 108. XuMannorRobust_WeakRobust_Setup
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `XuMannorRobust.WeakRobust.expectedLoss`　第 0 层，10 篇，领域 learning-theory 第 2，另有 11 个文件里有副本（`risk`、`expectedLoss`、`objective`、`expectedCost`）

```lean
import Mathlib

open MeasureTheory

namespace XuMannorRobust.WeakRobust

/-- **Expected loss** (Xu & Mannor 2012, p. 409, Sect. 8): `𝓛(h) = E_{z∼μ} l(h, z)`, the Bochner
integral of the loss of the hypothesis `h` against the sample distribution `μ`. -/
noncomputable def expectedLoss {Z H : Type*} [MeasurableSpace Z] (μ : Measure Z)
    (l : H → Z → ℝ) (h : H) : ℝ :=
  ∫ z, l h z ∂μ

/-- **Average loss on a sample set** (Xu & Mannor 2012, p. 409, Sect. 8):
`L(h, t(n)) = (1/n) ∑_{i=1}^n l(h, t_i)` for an `n`-sample set `t(n) = (t_1, …, t_n)`. -/
noncomputable def avgLoss {Z H : Type*} {n : ℕ} (l : H → Z → ℝ) (h : H) (t : Fin n → Z) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, l h (t i)

/-- **First `n` elements of a sample sequence** (Xu & Mannor 2012, p. 408, Sect. 8): for a sequence
`s = (s_1, s_2, …)`, `s(n) = (s_1, …, s_n)`. Lean indices start at `0`. -/
def firstN {Z : Type*} (s : ℕ → Z) (n : ℕ) : Fin n → Z :=
  fun i => s i

end XuMannorRobust.WeakRobust
```

### 109. SAGA_Convex_sagaRun
共 4 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SAGA.Convex.expectIdx`　第 0 层，5 篇，领域 stochastic-optimization 第 1

```lean
import Mathlib
import Definitions.Def_SAGA_Convex_sagaStep

namespace SAGA.Convex

/-- The SAGA state after applying the steps with the indices of the list `l`, in order, from the
initial state `(x^0, φ^0)` with `φᵢ^0 = x^0` for every `i` (p. 2). -/
noncomputable def sagaRun {d n : ℕ}
    (f' : Fin n → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (P : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (γ : ℝ)
    (x0 : EuclideanSpace ℝ (Fin d)) (l : List (Fin n)) :
    EuclideanSpace ℝ (Fin d) × (Fin n → EuclideanSpace ℝ (Fin d)) :=
  l.foldl (sagaStep f' P γ) (x0, fun _ => x0)

/-- The iterate `x^t` for the index sequence `js = (j^1, …, j^k)`: the iterate after the first
`t` steps (for `t ≤ k`; it uses only the first `t` indices). -/
noncomputable def sagaIterate {d n k : ℕ}
    (f' : Fin n → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (P : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (γ : ℝ)
    (x0 : EuclideanSpace ℝ (Fin d)) (js : Fin k → Fin n) (t : ℕ) : EuclideanSpace ℝ (Fin d) :=
  (sagaRun f' P γ x0 ((List.ofFn js).take t)).1

/-- The averaged iterate `x̄^k = (1/k) ∑_{t=1}^k x^t` (Theorem 2, p. 11), which excludes `x^0`. -/
noncomputable def avgIterate {d n k : ℕ}
    (f' : Fin n → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (P : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (γ : ℝ)
    (x0 : EuclideanSpace ℝ (Fin d)) (js : Fin k → Fin n) : EuclideanSpace ℝ (Fin d) :=
  (1 / (k : ℝ)) • ∑ t ∈ Finset.range k, sagaIterate f' P γ x0 js (t + 1)

/-- The expectation over `k` independent indices, each uniform on `Fin n`: the uniform average
`(1/n^k) ∑_{js : Fin k → Fin n} g(js)`. -/
noncomputable def expectIdx (n k : ℕ) (g : (Fin k → Fin n) → ℝ) : ℝ :=
  (1 / (n : ℝ) ^ k) * ∑ js, g js

end SAGA.Convex
```

### 110. WassersteinDRO_Duality_empiricalDistribution
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Duality.empiricalDistribution`　第 0 层，16 篇，领域 wasserstein 第 1，另有 9 个文件里有副本（`empiricalMeasure`、`empirical`、`empMeasure`、`empiricalDistribution`）

```lean
import Mathlib

open MeasureTheory

namespace WassersteinDRO.Duality

/-- The empirical distribution of `N` training samples `ξ̂ : Fin N → E`, Kuhn et al. 2019,
Example 1(1), p. 2: `PN = (1/N) Σ_{i=1}^N δ_{ξ̂ i}`, the uniform mixture of Dirac masses at
the samples. -/
noncomputable def empiricalDistribution {E : Type*} [MeasurableSpace E] {N : ℕ}
    (ξhat : Fin N → E) : Measure E :=
  (N : ENNReal)⁻¹ • ∑ i, Measure.dirac (ξhat i)

end WassersteinDRO.Duality
```

### 111. EndoCredit_Baseline_Model
共 30 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EndoCredit.Baseline.Params.Standing`　第 0 层，6 篇，全局榜 第 88，另有 5 个文件里有副本（`Standing`）

```lean
import Mathlib
import Definitions.Def_EthierKurtz_IsStandardBrownian

open MeasureTheory ProbabilityTheory
open scoped NNReal

namespace EndoCredit.Baseline

/-- The mortality-adjusted parameters of the baseline household model. -/
structure Params where
  gam : ℝ
  bet : ℝ
  r : ℝ
  mu : ℝ
  sig : ℝ
  muI : ℝ
  sigI : ℝ
  rhoI : ℝ
  delta : ℝ
  Ibar : ℝ

noncomputable def theta (p : Params) : ℝ := (p.mu - p.r) / p.sig
noncomputable def rI (p : Params) : ℝ := p.r - p.muI + theta p * p.sigI * p.rhoI
noncomputable def K (p : Params) : ℝ :=
  p.r + (p.bet - p.r) / p.gam + (p.gam - 1) / (2 * p.gam ^ 2) * theta p ^ 2
noncomputable def betaHat (p : Params) : ℝ :=
  p.bet - (1 - p.gam) * p.muI + (1 / 2 : ℝ) * p.gam * (1 - p.gam) * p.sigI ^ 2
noncomputable def quadA (p : Params) : ℝ :=
  (1 / 2 : ℝ) * ((p.gam * p.sigI * p.rhoI - theta p) ^ 2 +
    p.gam ^ 2 * p.sigI ^ 2 * (1 - p.rhoI ^ 2))

/-- The positive root of the quadratic on p. 7, expressed by the quadratic formula. -/
noncomputable def alphaPlus (p : Params) : ℝ :=
  let a := quadA p
  let b := betaHat p - rI p - a
  (-b + Real.sqrt (b ^ 2 + 4 * a * betaHat p)) / (2 * a)

noncomputable def Cq (p : Params) : ℝ :=
  K p * alphaPlus p * p.gam / ((1 - p.gam + alphaPlus p * p.gam) * betaHat p)
noncomputable def deltaBar (p : Params) : ℝ :=
  (1 / rI p) * (p.gam * K p * (alphaPlus p - 1) /
    (1 - p.gam + alphaPlus p * p.gam)) * Cq p ^ (-(1 / (1 - p.gam)))
noncomputable def Q (p : Params) : ℝ :=
  p.delta * Cq p ^ (1 / (1 - p.gam))
noncomputable def mStar (p : Params) : ℝ :=
  1 / rI p - (1 - p.gam + alphaPlus p * p.gam) /
    (p.gam * K p * (alphaPlus p - 1)) * Q p
noncomputable def ybar (p : Params) : ℝ := Q p ^ (-p.gam)
noncomputable def coefA (p : Params) : ℝ :=
  p.delta ^ (1 - p.gam) * alphaPlus p * Q p ^ (p.gam * alphaPlus p) /
    (betaHat p * (alphaPlus p - 1) * (1 - p.gam + alphaPlus p * p.gam))
noncomputable def phi (p : Params) (w : ℝ) : ℝ :=
  w ^ (-(1 / p.gam)) / K p - 1 / rI p + coefA p * w ^ (alphaPlus p - 1)

/-- Conditions independent of the reservation-utility fraction `delta`. -/
def Params.Core (p : Params) : Prop :=
  0 < p.sig ∧ 0 < p.muI ∧ 0 < p.sigI ∧ -1 ≤ p.rhoI ∧ p.rhoI ≤ 1 ∧
  0 < p.gam ∧ p.gam ≠ 1 ∧ 0 < rI p ∧ 0 < K p ∧ 0 < betaHat p ∧
  0 < quadA p ∧ 0 < p.Ibar

/-- Standing conditions of §§2–3, with the two necessary nondegeneracy additions. -/
def Params.Standing (p : Params) : Prop :=
  p.Core ∧ 0 < p.delta ∧ p.delta ≤ deltaBar p

noncomputable def u (gam c : ℝ) : ℝ := c ^ (1 - gam) / (1 - gam)

variable {Ω : Type*} [mΩ : MeasurableSpace Ω]

abbrev BrownianPath (Ω : Type*) := ℝ≥0 → Ω → EthierKurtz.SDEState 2
abbrev Consumption (Ω : Type*) := ℝ≥0 → Ω → ℝ

/-- The natural, uncompleted filtration of the pair of Brownian motions. -/
noncomputable def filtration (P : Measure Ω) (W : BrownianPath Ω)
    (hW : EthierKurtz.IsStandardBrownian P W) : Filtration ℝ≥0 mΩ :=
  Filtration.natural W (fun t => (hW.1 t).stronglyMeasurable)

noncomputable def B1 (W : BrownianPath Ω) (t : ℝ≥0) (ω : Ω) : ℝ := W t ω 0
noncomputable def B2 (W : BrownianPath Ω) (t : ℝ≥0) (ω : Ω) : ℝ := W t ω 1

/-- The state-price density of p. 5. -/
```
（后面还有 49 行没有显示）

### 112. WolffPASTA_Main_Setting
共 17 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WolffPASTA.Main.Lambda`　第 0 层，5 篇，全局榜 第 89，另有 5 个文件里有副本（`cdf`、`Wbar`、`cumRate`、`edgeCost`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology

namespace WolffPASTA.Main

/-- A Poisson counting process `A` with intensity function `rate` on `(Ω, ℱ, P)`
(Wolff 1982, §1 p. 224 for constant rate; §3 p. 228 for a time-varying rate `λ(t)`).

* `A 0 = 0`; every path `t ↦ A t ω` is non-decreasing and right-continuous;
* each `A t` is measurable;
* `rate` is integrable on every interval `[0, t]`, and its integral `Λ` over `[s, t] ⊆ [0, ∞)` is
  nonnegative;
* for `0 ≤ s ≤ t` the increment `A t - A s` is Poisson with mean `∫ₛᵗ rate`;
* for every finite strictly increasing sequence of times `0 ≤ t₀ < t₁ < … < t_k` the increments
  `A t_{i+1} - A t_i` are mutually independent.

`A t ω` is the number of arrivals in `(0, t]`. -/
structure IsPoissonProcessWithIntensity {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (A : ℝ → Ω → ℕ) (rate : ℝ → ℝ) : Prop where
  zero : ∀ ω, A 0 ω = 0
  mono : ∀ ω, Monotone (fun t => A t ω)
  rightCont : ∀ ω t, ContinuousWithinAt (fun s => (A s ω : ℝ)) (Set.Ici t) t
  meas : ∀ t, Measurable (A t)
  rate_intervalIntegrable : ∀ t, 0 ≤ t → IntervalIntegrable rate volume 0 t
  mean_nonneg : ∀ s t, 0 ≤ s → s ≤ t → 0 ≤ ∫ u in s..t, rate u
  law : ∀ s t, 0 ≤ s → s ≤ t →
    P.map (fun ω => A t ω - A s ω) = poissonMeasure (Real.toNNReal (∫ u in s..t, rate u))
  indep : ∀ (k : ℕ) (t : Fin (k + 1) → ℝ), 0 ≤ t 0 → StrictMono t →
    iIndepFun (fun (i : Fin k) (ω : Ω) => A (t i.succ) ω - A (t i.castSucc) ω) P

/-- A Poisson process at constant rate `lam` (Wolff 1982, §1, p. 224). -/
def IsPoissonProcess {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A : ℝ → Ω → ℕ)
    (lam : ℝ) : Prop :=
  IsPoissonProcessWithIntensity P A (fun _ => lam)

variable {Ω : Type*} {S : Type*}

/-- `U(t) = 1` if `N(t) ∈ B`, `= 0` otherwise (p. 225). -/
noncomputable def U (N : ℝ → Ω → S) (B : Set S) : ℝ → Ω → ℝ :=
  fun t ω => B.indicator (fun _ => (1 : ℝ)) (N t ω)

/-- `V(t) = t⁻¹ ∫₀ᵗ U(s) ds`, the fraction of time in `[0, t]` spent in `B` (p. 225).
Stated for an arbitrary real process `U`. -/
noncomputable def V (U : ℝ → Ω → ℝ) (t : ℝ) (ω : Ω) : ℝ :=
  t⁻¹ * ∫ s in (0 : ℝ)..t, U s ω

/-- The `k`-th arrival epoch of the counting process `A`: `inf {s ≥ 0 : A(s) ≥ k}`. -/
noncomputable def T (A : ℝ → Ω → ℕ) (k : ℕ) (ω : Ω) : ℝ :=
  sInf {s : ℝ | 0 ≤ s ∧ k ≤ A s ω}

/-- `Y(t) = ∫₀ᵗ U(s) dA(s)` (p. 225): the sum of `U` over the arrival epochs in `(0, t]`,
counted with multiplicity, i.e. `∑_{k = 1}^{A(t)} U(T_k)`. -/
noncomputable def Y (U : ℝ → Ω → ℝ) (A : ℝ → Ω → ℕ) (t : ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.Icc 1 (A t ω), U (T A k ω) ω

/-- `Z(t) = Y(t) / A(t)` (p. 225); equal to `0` when `A(t) = 0`. -/
noncomputable def Z (U : ℝ → Ω → ℝ) (A : ℝ → Ω → ℕ) (t : ℝ) (ω : Ω) : ℝ :=
  Y U A t ω / (A t ω : ℝ)

/-- `R(t) = Y(t) - λ t V(t)`, display (4), p. 226. -/
noncomputable def R (U : ℝ → Ω → ℝ) (A : ℝ → Ω → ℕ) (lam : ℝ) (t : ℝ) (ω : Ω) : ℝ :=
  Y U A t ω - lam * t * V U t ω

/-- The grid approximation (1), p. 225:
`Yₙ(t) = ∑_{k=0}^{n-1} U(kt/n) [A((k+1)t/n) - A(kt/n)]`. -/
noncomputable def Yn (U : ℝ → Ω → ℝ) (A : ℝ → Ω → ℕ) (n : ℕ) (t : ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range n,
    U (k * t / n) ω * ((A ((k + 1) * t / n) ω : ℝ) - (A (k * t / n) ω : ℝ))

/-- The sample paths of `U` are left continuous and have right-hand limits, w.p. 1 (p. 225). -/
def PathRegular [MeasurableSpace Ω] (P : Measure Ω) (U : ℝ → Ω → ℝ) : Prop :=
  ∀ᵐ ω ∂P, (∀ t, 0 < t → ContinuousWithinAt (fun s => U s ω) (Set.Iio t) t) ∧
    (∀ t, 0 ≤ t → ∃ c, Tendsto (fun s => U s ω) (𝓝[>] t) (𝓝 c))

/-- `U` is a jointly measurable function of `(ω, t) ∈ Ω × [0, ∞)` (p. 225). -/
def JointlyMeasurable [MeasurableSpace Ω] (U : ℝ → Ω → ℝ) : Prop :=
  Measurable (fun p : Ω × Set.Ici (0 : ℝ) => U p.2 p.1)

/-- Lack of Anticipation Assumption (p. 225): for each `t ≥ 0`, the future increments
```
（后面还有 36 行没有显示）

### 113. RegMCBSDE_Simulation_Setting
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RegMCBSDE.Simulation.sqn`　第 0 层，16 篇，全局榜 第 90，另有 15 个文件里有副本（`sqNorm`、`euclideanNormSq`、`SqNorm`、`lyapunovL`）

```lean
import Mathlib

namespace RegMCBSDE.Simulation

open MeasureTheory ProbabilityTheory

/-- `E d` is the Euclidean space `ℝ^d` (Euclidean norm). -/
abbrev E (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Squared Euclidean norm `|x|² = ∑ᵢ xᵢ²` of a vector `x : ι → ℝ` (written out, because the
default norm on a function type is the sup norm). -/
def sqn {ι : Type*} [Fintype ι] (x : ι → ℝ) : ℝ := ∑ i, x i ^ 2

/-- Squared Frobenius norm `‖A‖_F² = ∑_{i,j} a_{ij}²` of a real matrix. -/
def frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) : ℝ := ∑ i, ∑ j, A i j ^ 2

/-- The deterministic data of the forward–backward model (§2.1, p. 4): the horizon `T`, the drift
`b : [0,T] × ℝ^d → ℝ^d`, the diffusion `σ : [0,T] × ℝ^d → ℝ^{d×q}`, the driver
`f : [0,T] × ℝ^d × ℝ × ℝ^q → ℝ`, its Lipschitz constant `Cf` of (H2), and a Lipschitz constant
`L` for (H1). -/
structure Model (d q : ℕ) where
  T : ℝ
  b : ℝ → E d → E d
  σ : ℝ → E d → Matrix (Fin d) (Fin q) ℝ
  f : ℝ → E d → ℝ → E q → ℝ
  Cf : ℝ
  L : ℝ

namespace Model

variable {d q : ℕ} (m : Model d q)

/-- (H1): `b` and `σ` are uniformly Lipschitz in `(t, x) ∈ [0,T] × ℝ^d`, with constant `L`
(Frobenius norm on matrices). -/
def H1 : Prop :=
  ∀ t ∈ Set.Icc (0 : ℝ) m.T, ∀ t' ∈ Set.Icc (0 : ℝ) m.T, ∀ x x' : E d,
    ‖m.b t x - m.b t' x'‖ + Real.sqrt (frobSq (m.σ t x - m.σ t' x')) ≤ m.L * (|t - t'| + ‖x - x'‖)

/-- (H2): `|f(t₂,x₂,y₂,z₂) - f(t₁,x₁,y₁,z₁)| ≤ C_f (|t₂-t₁|^{1/2} + |x₂-x₁| + |y₂-y₁| + |z₂-z₁|)`
for `t₁, t₂ ∈ [0,T]`. -/
def H2 : Prop :=
  ∀ t₁ ∈ Set.Icc (0 : ℝ) m.T, ∀ t₂ ∈ Set.Icc (0 : ℝ) m.T, ∀ (x₁ x₂ : E d) (y₁ y₂ : ℝ) (z₁ z₂ : E q),
    |m.f t₂ x₂ y₂ z₂ - m.f t₁ x₁ y₁ z₁| ≤
      m.Cf * (Real.sqrt |t₂ - t₁| + ‖x₂ - x₁‖ + |y₂ - y₁| + ‖z₂ - z₁‖)

/-- The standing assumptions used in this mission: `T > 0`, (H1) and (H2). -/
def Standing : Prop := 0 < m.T ∧ m.H1 ∧ m.H2

/-- The time step `h = T / N`. -/
noncomputable def h (N : ℕ) : ℝ := m.T / N

/-- The grid time `t_k = k h`. -/
noncomputable def t (N k : ℕ) : ℝ := k * m.h N

/-- The Euler scheme (3), driven pathwise by increments `ΔW`:
`S_{t_0} = S₀`, `S_{t_{k+1}} = S_{t_k} + b(t_k, S_{t_k}) h + σ(t_k, S_{t_k}) ΔW_k`. -/
noncomputable def euler {Ω : Type*} (N : ℕ) (S0 : E d) (ΔW : ℕ → Ω → E q) : ℕ → Ω → E d
  | 0 => fun _ => S0
  | k + 1 => fun ω =>
      euler N S0 ΔW k ω + m.h N • m.b (m.t N k) (euler N S0 ΔW k ω) +
        WithLp.toLp 2 (Matrix.mulVec (m.σ (m.t N k) (euler N S0 ΔW k ω)) (WithLp.ofLp (ΔW k ω)))

end Model

/-- The truncation profile `ξ` of p. 7: a `C²_b` function `ℝ → ℝ` with `ξ(x) = x` for
`|x| ≤ 3/2`, `|ξ|_∞ ≤ 2` and `|ξ'|_∞ ≤ 1`. -/
def IsTruncationFn (ξ : ℝ → ℝ) : Prop :=
  ContDiff ℝ 2 ξ ∧ (∀ x, |x| ≤ 3 / 2 → ξ x = x) ∧ (∀ x, |ξ x| ≤ 2) ∧ (∀ x, |deriv ξ x| ≤ 1) ∧
    ∃ B : ℝ, ∀ x, |iteratedDeriv 2 ξ x| ≤ B

end RegMCBSDE.Simulation
```

### 114. StrategicRFx_Benefit_Setting
共 17 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StrategicRFx.Benefit.nashProduct`　第 0 层，5 篇，领域 nash-bargaining 第 1，另有 4 个文件里有副本（`nashProd`、`nashProduct`）

```lean
import Mathlib

namespace StrategicRFx.Benefit

/-! Chu, Rong & Zheng, *The Strategic Benefit of Request for Proposal/Quotation* (SSRN 3200030),
§2.1–§3.2, pp. 7–18: the reduced dual-sourcing bargaining model.

Suppliers are `Fin 2`: the paper's supplier 1 is `0`, supplier 2 is `1`. All quantities are the
paper's derived scalars (Theorems 2–3 reduce the contract model to profit profiles, p. 11). -/

/-- The scalar data of the reduced model (§2.1, pp. 7–8).
* `θ i` — the bargaining power `θ_i` of supplier `i` when the buyer bargains with him;
* `Pi` — `Π = max_{q_1,q_2 ≥ 0} Π(q_1, q_2)`, the maximum supply chain profit;
* `PiEx i` — `Π^{-i} = max_{q_j} Π^{-i}(q_j)`, the maximum chain profit when supplier `i`
  does not participate;
* `PiExAt i` — `Π^{-i}(q_j^o)`, the chain profit when supplier `i` does not participate and
  the other supplier `j` supplies his first-best quantity `q_j^o`. So `Π^{-j}(q_i^o)` is
  `PiExAt j`. -/
structure Params where
  θ : Fin 2 → ℝ
  Pi : ℝ
  PiEx : Fin 2 → ℝ
  PiExAt : Fin 2 → ℝ

/-- The other supplier: `other 0 = 1`, `other 1 = 0` (`{i, j} = {1, 2}`). -/
def other (i : Fin 2) : Fin 2 := if i = 0 then 1 else 0

/-- Standing hypotheses (pp. 8, 10): `θ_i ∈ (0,1)`, and the consequences of Assumptions 1–2
printed on p. 10: `Π > Π^{-i}`, `Π^{-i} > Π^{-i}(q_j^o) > 0`, and
`Π < Π^{-2}(q_1^o) + Π^{-1}(q_2^o)`. Assumption 3 enters through constraint (10) and the
nonnegativity of exclusive-supplier profits in `IsSimuEquilibrium`. -/
structure Standing (P : Params) : Prop where
  θ_pos : ∀ i, 0 < P.θ i
  θ_lt_one : ∀ i, P.θ i < 1
  PiEx_lt : ∀ i, P.PiEx i < P.Pi
  PiExAt_pos : ∀ i, 0 < P.PiExAt i
  PiExAt_lt : ∀ i, P.PiExAt i < P.PiEx i
  submod : P.Pi < P.PiExAt 0 + P.PiExAt 1

/-- The asymmetric Nash product `a^θ b^(1-θ)` (real powers; feasible sets keep `a, b ≥ 0`). -/
noncomputable def nashProduct (θ a b : ℝ) : ℝ := a ^ θ * b ^ (1 - θ)

/-- Feasible set of the follower's program (Lemma 1's program, p. 17: [RFx-j] after the buyer
rejects `j`'s offer, `D_j = 0`, `D_0 = π_0^{-j}`; equally [Simu-j], p. 12): given supplier `i`'s
profit `πi` and the buyer's single-sourcing profit `π' = π_0^{-j}`, supplier `j`'s profit `x`
satisfies `x ≥ 0` and `π_0 = Π - πi - x ≥ π'`. -/
def followerFeasible (P : Params) (_j : Fin 2) (πi π' x : ℝ) : Prop :=
  0 ≤ x ∧ π' ≤ P.Pi - πi - x

/-- `x` maximizes the follower's Nash product `(x - 0)^{θ_j} (Π - πi - x - π')^{1-θ_j}` over the
feasible set (every maximizer, not a chosen one). The free variable `π_j^{-i}` is omitted. -/
def IsFollowerSolution (P : Params) (j : Fin 2) (πi π' x : ℝ) : Prop :=
  followerFeasible P j πi π' x ∧
    ∀ y, followerFeasible P j πi π' y →
      nashProduct (P.θ j) y (P.Pi - πi - y - π') ≤ nashProduct (P.θ j) x (P.Pi - πi - x - π')

/-- Lemma 1's closed form `π_j(π, π') = θ_j (Π - π - π')` (p. 17), used inside (8) and (12). -/
def followerSplit (P : Params) (j : Fin 2) (π π' : ℝ) : ℝ := P.θ j * (P.Pi - π - π')

/-- Supplier `i`'s reservation utility in [RFx-i] (p. 18): `D_i = π̃_i` if the buyer accepts
supplier `i`'s offer (`acc = true`), `D_i = 0` if she rejects it. Offers are `t : Fin 2 → ℝ`. -/
def resSupplier (_P : Params) (i : Fin 2) (acc : Bool) (t : Fin 2 → ℝ) : ℝ :=
  if acc then t i else 0

/-- The buyer's reservation utility in [RFx-i] (p. 18), with `j = other i`:
`D_0 = max{Π - π̃_i - π̃_j, Π - π̃_i - π_j(π̃_i, Π^{-j}(q_i^o) - π̃_i)}` if she accepts `i`'s
offer, and `D_0 = max{(1-θ_j)Π^{-i}, (1-θ_j)Π^{-i} + θ_j Π^{-i}(q_j^o) - π̃_j}` if she rejects it. -/
def resBuyer (P : Params) (i : Fin 2) (acc : Bool) (t : Fin 2 → ℝ) : ℝ :=
  if acc then
    max (P.Pi - t i - t (other i))
      (P.Pi - t i - followerSplit P (other i) (t i) (P.PiExAt (other i) - t i))
  else
    max ((1 - P.θ (other i)) * P.PiEx i)
      ((1 - P.θ (other i)) * P.PiEx i + P.θ (other i) * P.PiExAt i - t (other i))

/-- The buyer's profit in [RFx-i] (8), (12): `Π - π - min{π̃_j, π_j(π, π')}`; the `min` is her
accept/reject choice of `j`'s offer at the follower stage. -/
def leaderBuyer (P : Params) (i : Fin 2) (t : Fin 2 → ℝ) (π π' : ℝ) : ℝ :=
  P.Pi - π - min (t (other i)) (followerSplit P (other i) π π')

```
（后面还有 46 行没有显示）

### 115. CalamaiMore_QP_proj
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CalamaiMore.QP.proj`　第 0 层，3 篇，全局榜 第 91，另有 3 个文件里有副本（`proj`）

```lean
import Mathlib

namespace CalamaiMore.QP

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

open Classical in
/-- A nearest point of `S` to `x`: an element `z ∈ S` with `‖z - x‖ ≤ ‖w - x‖` for every
`w ∈ S`, chosen when one exists; the junk value `0` otherwise. For a nonempty closed convex
subset of a finite-dimensional real inner product space the nearest point exists and is unique,
so this is `argmin {‖z - x‖ : z ∈ S}`. -/
noncomputable def nearestPoint (S : Set E) (x : E) : E :=
  if h : ∃ z ∈ S, ∀ w ∈ S, ‖z - x‖ ≤ ‖w - x‖ then Classical.choose h else 0

/-- The projection into `Ω`, Calamai–Moré Eq. (1.3): `P(x) = argmin {‖z - x‖ : z ∈ Ω}`. -/
noncomputable def proj (Ω : Set E) (x : E) : E :=
  nearestPoint Ω x

/-- The projected-gradient path `x(α) = P(x - α ∇f(x))` of Calamai–Moré, p. 97. -/
noncomputable def projPath (f : E → ℝ) (Ω : Set E) (x : E) (α : ℝ) : E :=
  proj Ω (x - α • gradient f x)

end CalamaiMore.QP
```

### 116. Supermodularity_Monotonicity_SupermodularOn
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Supermodularity.Monotonicity.SupermodularOn`　第 0 层，11 篇，全局榜 第 96

```lean
import Mathlib

namespace Supermodularity.Monotonicity

/-- `SupermodularOn f S` says the real-valued function `f` on a lattice `X` is
supermodular on `S ⊆ X`: `f x + f y ≤ f (x ⊔ y) + f (x ⊓ y)` for all `x y ∈ S`. Taking
`S = Set.univ` recovers Topkis's plain "`f` is supermodular on `X`". -/
def SupermodularOn {X : Type*} [Lattice X] (f : X → ℝ) (S : Set X) : Prop :=
  ∀ ⦃x : X⦄, x ∈ S → ∀ ⦃y : X⦄, y ∈ S → f x + f y ≤ f (x ⊔ y) + f (x ⊓ y)

end Supermodularity.Monotonicity
```

### 117. LawlerPrec_MinMax_IsFeasible
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LawlerPrec.MinMax.IsFeasible`　第 1 层，4 篇，领域 scheduling 第 4

```lean
import Mathlib
import Definitions.Def_MooreLateJobs_Shared_completionTime

namespace LawlerPrec.MinMax

/-- A sequence of the job set `J` that observes the precedence constraints `prec`
(Lawler 1973, §1, p. 544): `prec i j` means that job `i` is required to precede job `j`.
The list `l` lists every job of `J` exactly once (`MooreLateJobs.Shared.IsSchedule`), and no job
appears before a job it is required to follow: whenever `x` comes before `y` in `l`,
`prec y x` fails. The relation `prec` is arbitrary (not assumed transitive, irreflexive or
acyclic); a cycle among distinct jobs of `J` leaves no feasible sequence. -/
def IsFeasible {ι : Type*} (prec : ι → ι → Prop) (J : Finset ι) (l : List ι) : Prop :=
  MooreLateJobs.Shared.IsSchedule J l ∧ l.Pairwise (fun x y => ¬ prec y x)

end LawlerPrec.MinMax
```

### 118. RoundRobinEq_SubmodularEF1_Setting
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RoundRobinEq.SubmodularEF1.IsRanking`　第 0 层，5 篇，全局榜 第 99，另有 5 个文件里有副本（`IsRanking`、`IsOrder`、`IsTour`）

```lean
import Mathlib
import Definitions.Def_RoundRobinEq_CancelableBluff_Setting

namespace RoundRobinEq.SubmodularEF1

variable {M : Type} [Fintype M] [DecidableEq M]

/-- Marginal value (p. 5): `v(T | S) = v(T ∪ S) − v(S)`; `v(g | S)` is `marginal v {g} S`. -/
def marginal (v : Finset M → ℝ) (T S : Finset M) : ℝ :=
  v (T ∪ S) - v S

/-- Non-decreasing (monotone), p. 5: `v(S) ≤ v(T)` for any `S ⊆ T ⊆ M`. -/
def IsNonDecreasing (v : Finset M → ℝ) : Prop :=
  ∀ S T : Finset M, S ⊆ T → v S ≤ v T

/-- A valuation function (p. 4–5): normalized (`v(∅) = 0`) and non-decreasing. -/
def IsValuation (v : Finset M → ℝ) : Prop :=
  v ∅ = 0 ∧ IsNonDecreasing v

/-- Submodular, p. 5: `v(g | S) ≥ v(g | T)` for any `S ⊆ T ⊆ M` and `g ∉ T`. -/
def IsSubmodular (v : Finset M → ℝ) : Prop :=
  ∀ (S T : Finset M) (g : M), S ⊆ T → g ∉ T → marginal v {g} T ≤ marginal v {g} S

/-- A preference ranking (a total order on `M`, p. 5), written as the list of all goods,
most preferred first, each good exactly once. -/
def IsRanking (l : List M) : Prop :=
  l.Nodup ∧ ∀ g : M, g ∈ l

/-- `top(≻, T)` (p. 5): the first good of the ranking `l` that lies in `T` (`none` if there is none). -/
def top (l : List M) (T : Finset M) : Option M :=
  l.find? (fun g => decide (g ∈ T))

/-- Mechanism 1 (Round-Robin, p. 7) on the reported profile `σ`: the set of goods allocated in
the (0-based) steps `0, …, t − 1`. At step `t` the agent `RoundRobinEq.CancelableBluff.agentAt n t` receives
`top(σ (RoundRobinEq.CancelableBluff.agentAt n t), M \ allocBefore σ t)`. -/
def allocBefore {n : ℕ} [NeZero n] (σ : Fin n → List M) : ℕ → Finset M
  | 0 => ∅
  | t + 1 =>
    match top (σ (RoundRobinEq.CancelableBluff.agentAt n t)) (Finset.univ \ allocBefore σ t) with
    | some g => insert g (allocBefore σ t)
    | none => allocBefore σ t

/-- The good allocated at (0-based) step `t` of Round-Robin(σ). -/
def pick {n : ℕ} [NeZero n] (σ : Fin n → List M) (t : ℕ) : Option M :=
  top (σ (RoundRobinEq.CancelableBluff.agentAt n t)) (Finset.univ \ allocBefore σ t)

/-- The bundle `A_i` returned by Round-Robin(σ) (Mechanism 1, p. 7): the goods picked at agent
`i`'s steps among the first `m = |M|` steps. -/
def roundRobin {n : ℕ} [NeZero n] (σ : Fin n → List M) (i : Fin n) : Finset M :=
  ((Finset.range (Fintype.card M)).filter (fun t => RoundRobinEq.CancelableBluff.agentAt n t = i)).biUnion
    (fun t => (pick σ t).toFinset)

/-- The goods agent `i` has received in the (0-based) steps `0, …, t − 1` of Round-Robin(σ). -/
def bundleBefore {n : ℕ} [NeZero n] (σ : Fin n → List M) (i : Fin n) (t : ℕ) : Finset M :=
  ((Finset.range t).filter (fun s => RoundRobinEq.CancelableBluff.agentAt n s = i)).biUnion (fun s => (pick σ s).toFinset)

/-- Definition 2.3 (p. 6): the allocation `A` is `α`-EF1 if for all agents `i, j` with
`A_j ≠ ∅` there is `g ∈ A_j` with `v_i(A_i) ≥ α · v_i(A_j \ {g})`. -/
def IsApproxEF1 {n : ℕ} (α : ℝ) (v : Fin n → Finset M → ℝ) (A : Fin n → Finset M) : Prop :=
  ∀ i j : Fin n, (A j).Nonempty → ∃ g ∈ A j, α * v i ((A j).erase g) ≤ v i (A i)

/-- `α`-EF1 from agent `i`'s perspective (p. 6), for agent `i`'s valuation `vi`: for every agent
`j` with `A_j ≠ ∅` there is `g ∈ A_j` with `v_i(A_i) ≥ α · v_i(A_j \ {g})`. -/
def IsApproxEF1From {n : ℕ} (α : ℝ) (vi : Finset M → ℝ) (A : Fin n → Finset M) (i : Fin n) :
    Prop :=
  ∀ j : Fin n, (A j).Nonempty → ∃ g ∈ A j, α * vi ((A j).erase g) ≤ vi (A i)

/-- Definition 2.4 (p. 6): `σ` is an `α`-approximate pure Nash equilibrium of Round-Robin: every
report is a ranking, and for every agent `i` and every ranking `τ`,
`α · v_i(RR(τ, σ_{−i})_i) ≤ v_i(RR(σ)_i)`. -/
def IsApproxPNE {n : ℕ} [NeZero n] (α : ℝ) (v : Fin n → Finset M → ℝ) (σ : Fin n → List M) :
    Prop :=
  (∀ i, IsRanking (σ i)) ∧
    ∀ (i : Fin n) (τ : List M), IsRanking τ →
      α * v i (roundRobin (Function.update σ i τ) i) ≤ v i (roundRobin σ i)

/-- Algorithm 4 (p. 15), relationally: `τ` is a greedy response of agent `i` (with valuation
`vi`) to `σ_{−i}` when `τ` is a ranking and, in Round-Robin(τ, σ_{−i}), at each of agent `i`'s
steps `t < m` the good picked has maximum marginal value, with respect to the goods `i` received
before step `t`, among all goods still unallocated at step `t`. Every output of Algorithm 4
```
（后面还有 38 行没有显示）

### 119. CandesTao_Decoding_RestrictedIsometry
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CandesTao.Decoding.column`　第 0 层，5 篇，全局榜 第 100，另有 3 个文件里有副本（`column`、`direction`、`normal`、`col`）

```lean
import Mathlib.LinearAlgebra.Span.Defs
import Definitions.Def_CandesTao_Decoding_Norms

namespace CandesTao.Decoding

/-- The `j`-th column `v_j ∈ ℝ^p` of the `p × m` matrix `F`. -/
def column {p m : ℕ} (F : Matrix (Fin p) (Fin m) ℝ) (j : Fin m) : Fin p → ℝ :=
  fun i => F i j

/-- The Hilbert space `H` spanned by the columns `v_j` of `F`. -/
def columnSpan {p m : ℕ} (F : Matrix (Fin p) (Fin m) ℝ) : Submodule ℝ (Fin p → ℝ) :=
  Submodule.span ℝ (Set.range (column F))

/-- The `S`-restricted isometry constant `δ_S` of `F` (Definition 1.1, (1.7)): the least
`δ ≥ 0` such that `(1 - δ) ‖c‖² ≤ ‖F c‖² ≤ (1 + δ) ‖c‖²` for every real vector `c`
supported on a set of at most `S` columns. -/
noncomputable def restrictedIsometryConst {p m : ℕ} (F : Matrix (Fin p) (Fin m) ℝ) (S : ℕ) :
    ℝ :=
  sInf {δ : ℝ | 0 ≤ δ ∧ ∀ T : Finset (Fin m), T.card ≤ S → ∀ c : Fin m → ℝ, SupportedOn c T →
    (1 - δ) * l2Norm c ^ 2 ≤ l2Norm (F.mulVec c) ^ 2 ∧
    l2Norm (F.mulVec c) ^ 2 ≤ (1 + δ) * l2Norm c ^ 2}

/-- The `S, S'`-restricted orthogonality constant `θ_{S,S'}` of `F` (Definition 1.1, (1.8)):
the least `θ ≥ 0` such that `|⟨F c, F c'⟩| ≤ θ ‖c‖ ‖c'‖` for all real vectors `c`, `c'`
supported on disjoint sets of at most `S` and at most `S'` columns respectively. -/
noncomputable def restrictedOrthogonalityConst {p m : ℕ} (F : Matrix (Fin p) (Fin m) ℝ)
    (S S' : ℕ) : ℝ :=
  sInf {θ : ℝ | 0 ≤ θ ∧ ∀ T T' : Finset (Fin m), Disjoint T T' → T.card ≤ S → T'.card ≤ S' →
    ∀ c c' : Fin m → ℝ, SupportedOn c T → SupportedOn c' T' →
    |dotProduct (F.mulVec c) (F.mulVec c')| ≤ θ * l2Norm c * l2Norm c'}

end CandesTao.Decoding
```

### 120. ShortestConnection_Principles_SpanningSubtree
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ShortestConnection.Principles.length`　第 0 层，4 篇，全局榜 第 101，另有 3 个文件里有副本（`weight`、`cost`、`edgeSum`、`arcLength`）

```lean
import Mathlib

namespace ShortestConnection.Principles

/-- The graph on all of `V` formed by a set `F` of links: two terminals are adjacent exactly when
the link joining them belongs to `F` (Prim 1957, §II: the links made so far; §IV: a spanning
subgraph of the labelled graph). -/
def linkGraph {V : Type*} (F : Finset (Sym2 V)) : SimpleGraph V :=
  SimpleGraph.fromEdgeSet (F : Set (Sym2 V))

/-- `F` is a spanning subtree of the labelled graph `G` (Prim 1957, pp. 1395–1396: "connection
network ↔ spanning subgraph (without closed loops) ↔ (spanning subtree)"): every link of `F` is an
edge of `G`, and the links of `F` form a tree on the whole vertex set `V`. -/
def IsSpanningSubtree {V : Type*} (G : SimpleGraph V) (F : Finset (Sym2 V)) : Prop :=
  (F : Set (Sym2 V)) ⊆ G.edgeSet ∧ (linkGraph F).IsTree

/-- The length of a set of links: the sum of the edge "lengths" `w e` over its links
(Prim 1957, p. 1389: "total length (sum of the link lengths)"). Lengths are arbitrary reals. -/
def length {V : Type*} (w : Sym2 V → ℝ) (F : Finset (Sym2 V)) : ℝ :=
  ∑ e ∈ F, w e

/-- `F` is a shortest spanning subtree (SSS) of `G` for the edge lengths `w`
(Prim 1957, p. 1396, "shortest connection network ↔ shortest spanning subtree, SCN ↔ SSS"):
`F` is a spanning subtree of `G` whose length is at most that of every spanning subtree of `G`.
The minimum is over spanning subtrees only, never over connected spanning subgraphs. -/
def IsSSS {V : Type*} (G : SimpleGraph V) (w : Sym2 V → ℝ) (F : Finset (Sym2 V)) : Prop :=
  IsSpanningSubtree G F ∧ ∀ F' : Finset (Sym2 V), IsSpanningSubtree G F' → length w F ≤ length w F'

/-- The length `L` of a shortest spanning subtree of `G` (Prim 1957, p. 1394: "the length, L, of a
shortest connection network is simply the smallest length in this finite set of connection
network lengths"): the infimum of the lengths of all spanning subtrees of `G`. For a connected
finite `G` this set is finite and nonempty, so the infimum is attained; for a disconnected `G` the
set is empty and the value is the junk value `0`. -/
noncomputable def minLength {V : Type*} (G : SimpleGraph V) (w : Sym2 V → ℝ) : ℝ :=
  sInf (length w '' {F : Finset (Sym2 V) | IsSpanningSubtree G F})

end ShortestConnection.Principles
```

### 121. ExploreFirst_FundIneq_Setting
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ExploreFirst.FundIneq.bernoulliLaw`　第 0 层，11 篇，全局榜 第 103，另有 9 个文件里有副本（`bernoulliReal`、`bernoulliMeasure`、`bern`、`bernoulliLaw`）

```lean
import Mathlib
import Definitions.Def_BanditPolicy

open MeasureTheory ProbabilityTheory InformationTheory
open scoped ENNReal

namespace ExploreFirst.FundIneq

/-- The Bernoulli law of parameter `p` as a measure on `ℝ`: mass `p` at `1` and mass `1 - p` at `0`
(Garivier, Ménard, Stoltz, arXiv:1602.07182v3, §2, p. 6, the distributions underlying (5)).
It is a probability measure for `p ∈ [0, 1]`; every use below has `p ∈ [0, 1]`. -/
noncomputable def bernoulliLaw (p : ℝ) : Measure ℝ :=
  ENNReal.ofReal p • Measure.dirac 1 + ENNReal.ofReal (1 - p) • Measure.dirac 0

/-- The Bernoulli Kullback–Leibler divergence `kl(p, q)` of (5), p. 6, valued in `[0, ∞]`:
the Kullback–Leibler divergence between the Bernoulli laws of parameters `p` and `q`.
For `p ∈ [0, 1]`, `q ∈ (0, 1)` it equals `p ln(p/q) + (1 - p) ln((1 - p)/(1 - q))` with `0 ln 0 = 0`;
for `q ∈ {0, 1}` and `p ≠ q` it is `+∞`, the limit value of (5). -/
noncomputable def klBer (p q : ℝ) : ℝ≥0∞ :=
  klDiv (bernoulliLaw p) (bernoulliLaw q)

/-- The expected number of pulls `𝔼_ν[N_{ψ,a}(T)]` of arm `a` up to round `T` (§1.1, p. 3), when the
strategy `π` interacts with the bandit problem `ν`, under the canonical bandit measure on histories of
length `T`. The integrand is bounded by `T`, hence integrable. -/
noncomputable def expPulls {K : ℕ} (ν : BanditAlgorithm.StochasticBandit K)
    (π : BanditAlgorithm.BanditPolicy K) (T : ℕ) (a : Fin K) : ℝ :=
  ∫ h, (BanditAlgorithm.armPullCount a h : ℝ) ∂(BanditAlgorithm.banditMeasure ν π T)

end ExploreFirst.FundIneq
```

### 122. SqrtAgreement_SRA_Model
共 31 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SqrtAgreement.SRA.Profile`　第 0 层，5 篇，全局榜 第 104，另有 4 个文件里有副本（`Profile`）

```lean
import Mathlib

namespace SqrtAgreement.SRA

open Finset

/-- Generating model `(P_X, p)` on types `Fin m` and answers `Fin k` (§3, p. 15).
`PX x` is the prior probability of type `x`; `p x y` is `p_y(x)`, the probability of
observing `y` on a task whose entity has type `x`. -/
structure GenModel (m k : ℕ) where
  PX : Fin m → ℝ
  p : Fin m → Fin k → ℝ

/-- `P_X` and every `p(x)` are probability vectors. -/
def GenModel.Valid {m k : ℕ} (G : GenModel m k) : Prop :=
  (∀ x, 0 ≤ G.PX x) ∧ (∑ x, G.PX x = 1) ∧ (∀ x y, 0 ≤ G.p x y) ∧ (∀ x, ∑ y, G.p x y = 1)

/-- `g(y) = Σ_x P_X(x) p_y(x)²`, the probability that two agents on the same task both
observe `y` (proof of Theorem 1, p. 48). -/
def GenModel.agree {m k : ℕ} (G : GenModel m k) (y : Fin k) : ℝ :=
  ∑ x, G.PX x * G.p x y ^ 2

/-- The Cauchy–Schwarz gap of the pair `(y, y')`, the expression minimized in Definition 4. -/
noncomputable def GenModel.csGap {m k : ℕ} (G : GenModel m k) (y y' : Fin k) : ℝ :=
  Real.sqrt (G.agree y * G.agree y') - ∑ x, G.PX x * G.p x y * G.p x y'

/-- Definition 4: `δ(P_X, p)`, the minimum of the Cauchy–Schwarz gap over pairs `y ≠ y'`.
Junk value `0` when there is no such pair (`k < 2`). -/
noncomputable def GenModel.delta {m k : ℕ} (G : GenModel m k) : ℝ :=
  if h : ((Finset.univ : Finset (Fin k)).offDiag).Nonempty then
    ((Finset.univ : Finset (Fin k)).offDiag).inf' h (fun yy => G.csGap yy.1 yy.2)
  else 0

/-- Definition 5: the model is `α`-separated when `δ(P_X, p) ≥ α`. -/
def GenModel.AlphaSeparated {m k : ℕ} (α : ℝ) (G : GenModel m k) : Prop :=
  α ≤ G.delta

/-- A reporting strategy on one task: `q obs ans` is the probability `q_{ans}(obs)` of
reporting `ans` after observing `obs` (§3, p. 16). -/
abbrev Strat (k : ℕ) := Fin k → Fin k → ℝ

/-- Each row `q(obs)` is a probability vector. -/
def Stoch {k : ℕ} (q : Strat k) : Prop :=
  (∀ a b, 0 ≤ q a b) ∧ ∀ a, ∑ b, q a b = 1

/-- The truthful strategy `t_{y'}(y) = 1{y' = y}` (Definition 3). -/
def truthful (k : ℕ) : Strat k := fun a b => if b = a then 1 else 0

/-- The fully informative strategy that relabels every observation `a` as `σ a`. -/
def permStrat {k : ℕ} (σ : Equiv.Perm (Fin k)) : Strat k :=
  fun a b => if b = σ a then 1 else 0

/-- The reported response is independent of the true response (Theorem 1). -/
def ObsIndependent {k : ℕ} (q : Strat k) : Prop :=
  ∀ a a' b, q a b = q a' b

/-- The population, the allocation of tasks, and the free choices of Mechanism 1, for `N`
tasks and `M` agents. `alloc i` is `M_i`; `peer j i` is `j`'s peer on a task `i ∈ N_j`;
`j1 j i`, `j2 j i` are the two agents whose reports on a task `i ∉ N_j` enter `f̄_j`. -/
structure Setting (N M : ℕ) where
  alloc : Fin N → Finset (Fin M)
  peer : Fin M → Fin N → Fin M
  j1 : Fin M → Fin N → Fin M
  j2 : Fin M → Fin N → Fin M

/-- `N_j`, the set of tasks agent `j` performs. -/
def Setting.tasks {N M : ℕ} (S : Setting N M) (j : Fin M) : Finset (Fin N) :=
  Finset.univ.filter (fun i => j ∈ S.alloc i)

/-- `|M_i| ≥ 2` for every task, and the choices of Mechanism 1 are legal: the peer is
another agent performing the task, and `j1(i) ≠ j2(i)` both perform task `i`. -/
def Setting.Legal {N M : ℕ} (S : Setting N M) : Prop :=
  (∀ i, 2 ≤ (S.alloc i).card) ∧
  (∀ j i, i ∈ S.tasks j → S.peer j i ∈ S.alloc i ∧ S.peer j i ≠ j) ∧
  (∀ j i, i ∉ S.tasks j → S.j1 j i ∈ S.alloc i ∧ S.j2 j i ∈ S.alloc i ∧ S.j1 j i ≠ S.j2 j i)

/-- A legal setting in which every agent performs at most `n` tasks (`|N_j| ≤ n`). -/
def Setting.Valid {N M : ℕ} (S : Setting N M) (n : ℕ) : Prop :=
  S.Legal ∧ ∀ j, (S.tasks j).card ≤ n

```
（后面还有 84 行没有显示）

### 123. RandomGradFree_Nonsmooth_IsMetricProjection
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RandomGradFree.Nonsmooth.IsMetricProjection`　第 0 层，10 篇，全局榜 第 105，另有 4 个文件里有副本（`IsMetricProjection`、`IsProj`）

```lean
import Mathlib

namespace RandomGradFree.Nonsmooth

/-- `z` is a Euclidean projection of `y` onto `Q`: `z ∈ Q` and `z` is a nearest point of `Q`
to `y`. For a nonempty closed convex `Q` in a finite-dimensional inner product space such a
`z` exists and is unique; it is the paper's `π_Q(y)` (p. 541). -/
def IsMetricProjection {E : Type*} [NormedAddCommGroup E] (Q : Set E) (y z : E) : Prop :=
  z ∈ Q ∧ ∀ w ∈ Q, ‖y - z‖ ≤ ‖y - w‖

end RandomGradFree.Nonsmooth
```

### 124. QuadMatIneq_Stabilization_QMI
共 8 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `QuadMatIneq.Stabilization.IsMoorePenrose`　第 0 层，4 篇，全局榜 第 106，另有 6 个文件里有副本（`IsMoorePenrose`、`IsMoorePenroseInverse`）

```lean
import Mathlib

namespace QuadMatIneq.Stabilization

open Matrix

/-! §1.1 (p. 3) and §3 (pp. 5–6) of van Waarde–Camlibel–Eising–Trentelman, arXiv:2203.12959v3:
the Moore–Penrose pseudo-inverse, the solution sets of a quadratic matrix inequality,
the generalized Schur complement and the class `𝚷_{q,r}`. -/

section PseudoInverse

variable {a b : Type*} [Fintype a] [Fintype b]

/-- `X` satisfies the four Penrose conditions for `A`: `AXA = A`, `XAX = X`, `(AX)ᵀ = AX`,
`(XA)ᵀ = XA`. These determine `X` uniquely, and such an `X` always exists. -/
def IsMoorePenrose (A : Matrix a b ℝ) (X : Matrix b a ℝ) : Prop :=
  A * X * A = A ∧ X * A * X = X ∧ (A * X)ᵀ = A * X ∧ (X * A)ᵀ = X * A

/-- The Moore–Penrose pseudo-inverse `A†` (§1.1, p. 3), chosen by `Classical.epsilon` among the
matrices satisfying the four Penrose conditions (exactly one does). -/
noncomputable def pinv (A : Matrix a b ℝ) : Matrix b a ℝ :=
  Classical.epsilon (IsMoorePenrose A)

end PseudoInverse

section QMI

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- The quadratic form `[I_q; Z]ᵀ Π [I_q; Z]` of a QMI, for `Π ∈ 𝕊^{q+r}` partitioned with
`Π₁₁` of size `q × q` (index `ι`) and `Π₂₂` of size `r × r` (index `κ`), and `Z ∈ ℝ^{r×q}`. -/
def qmiForm (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) (Z : Matrix κ ι ℝ) : Matrix ι ι ℝ :=
  (Matrix.fromRows (1 : Matrix ι ι ℝ) Z)ᵀ * P * Matrix.fromRows (1 : Matrix ι ι ℝ) Z

/-- `𝒵_r(Π) = {Z ∈ ℝ^{r×q} : [I; Z]ᵀ Π [I; Z] ⩾ 0}` (p. 5). -/
def ZSet (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) : Set (Matrix κ ι ℝ) :=
  {Z | (qmiForm P Z).PosSemidef}

/-- `𝒵_r^+(Π) = {Z ∈ ℝ^{r×q} : [I; Z]ᵀ Π [I; Z] > 0}` (p. 6). -/
def ZPlus (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) : Set (Matrix κ ι ℝ) :=
  {Z | (qmiForm P Z).PosDef}

/-- `𝒵_r^0(Π) = {Z ∈ ℝ^{r×q} : [I; Z]ᵀ Π [I; Z] = 0}` (p. 6). -/
def ZZero (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) : Set (Matrix κ ι ℝ) :=
  {Z | qmiForm P Z = 0}

/-- The generalized Schur complement `Π | Π₂₂ = Π₁₁ − Π₁₂ Π₂₂† Π₂₁` (p. 6, after (3.2)). -/
noncomputable def schur (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) : Matrix ι ι ℝ :=
  P.toBlocks₁₁ - P.toBlocks₁₂ * pinv P.toBlocks₂₂ * P.toBlocks₂₁

/-- `Π ∈ 𝚷_{q,r}` ((3.5), p. 6): `Π ∈ 𝕊^{q+r}`, `Π₂₂ ⩽ 0`, `Π | Π₂₂ ⩾ 0` and
`ker Π₂₂ ⊆ ker Π₁₂`. -/
def InPi (P : Matrix (ι ⊕ κ) (ι ⊕ κ) ℝ) : Prop :=
  P.IsHermitian ∧ (-P.toBlocks₂₂).PosSemidef ∧ (schur P).PosSemidef ∧
    ∀ v : κ → ℝ, P.toBlocks₂₂ *ᵥ v = 0 → P.toBlocks₁₂ *ᵥ v = 0

end QMI

end QuadMatIneq.Stabilization
```

### 125. Supermodularity_Cooperative_ShapleyValue
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Supermodularity.Cooperative.ShapleyValue`　第 0 层，9 篇，领域 cooperative-games 第 1

```lean
import Mathlib

namespace Supermodularity.Cooperative

/-- `ShapleyValue f i` is the Shapley value's payoff to player `i` (Topkis p. 210):
the average, over all coalitions `S ⊆ Fin n \ {i}`, of the marginal value
`f (insert i S) - f S` of adding `i` to `S`, weighted by
`|S|! (n - |S| - 1)! / n!`. -/
noncomputable def ShapleyValue {n : ℕ} (f : Finset (Fin n) → ℝ) : Fin n → ℝ :=
  fun i => ∑ S ∈ (Finset.univ.erase i).powerset,
    (S.card.factorial * (n - S.card - 1).factorial : ℝ) / n.factorial *
      (f (insert i S) - f S)

end Supermodularity.Cooperative
```

### 126. WorstCaseEq_Identical_Model
共 13 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WorstCaseEq.Identical.makespan`　第 1 层，3 篇，领域 load-balancing 第 2，另有 1 个文件里有副本（`makespan`）

```lean
import Mathlib
import Definitions.Def_agt_games

namespace WorstCaseEq.Identical

/-!
The load-balancing game of Koutsoupias & Papadimitriou, *Worst-case equilibria* (journal version, 2009),
*The model* (PDF p. 2), §2 (PDF pp. 3–4) and the proof of Theorem 3 (PDF p. 5): `n` agents with traffic
`w i` each choose one of `m` identical parallel links. Agents are `Fin n`, links are `Fin m` (the paper's
agents and links are numbered from 1, here from 0). A mixed profile is `p : Fin n → Fin m → ℝ`, with
`p i j` the probability `p_i^j` that agent `i` picks link `j`. The game is encoded on top of the published
`agt_games` vocabulary, which maximizes payoffs, so the payoff of an agent is minus its cost.
-/

noncomputable section

variable {n m : ℕ}

/-- The traffic on link `j` under the pure profile `s` (agent `k` on link `s k`):
`∑_{k : j_k = j} w_k`. -/
def load (w : Fin n → ℝ) (s : Fin n → Fin m) (j : Fin m) : ℝ :=
  ∑ k ∈ Finset.univ.filter (fun k => s k = j), w k

/-- The payoff of agent `i` in the pure profile `s`: minus its cost `c_i = ∑_{k : j_k = j_i} w_k`,
the traffic on the link agent `i` chose (PDF p. 2). -/
def payoff (w : Fin n → ℝ) : Fin n → (Fin n → Fin m) → ℝ :=
  fun i s => -load w s (s i)

/-- A (mixed) Nash equilibrium of the game: `p` is a profile of lotteries over the links from which no
agent can lower its expected cost by switching unilaterally to any other lottery (PDF pp. 2–3). -/
def IsNash (w : Fin n → ℝ) (p : Fin n → Fin m → ℝ) : Prop :=
  AGT.IsMixedNash (S := fun _ : Fin n => Fin m) (payoff w) p

/-- The expected cost `c_i` of agent `i` under the mixed profile `p`: the expected traffic on the link
agent `i` chooses, links being chosen independently with the probabilities `p` (PDF p. 2). -/
def expCost (w : Fin n → ℝ) (p : Fin n → Fin m → ℝ) (i : Fin n) : ℝ :=
  -AGT.expectedPayoff (S := fun _ : Fin n => Fin m) (payoff w) p i

/-- The expected traffic `M^j = ∑_i p_i^j w_i` on link `j`, (1) (PDF p. 3). -/
def expTraffic (w : Fin n → ℝ) (p : Fin n → Fin m → ℝ) (j : Fin m) : ℝ :=
  ∑ i, p i j * w i

/-- The cost `c_i^j = w_i + ∑_{k ≠ i} p_k^j w_k` of agent `i` when its own traffic is assigned to link
`j`, first form of (2) (PDF p. 3). -/
def linkCost (w : Fin n → ℝ) (p : Fin n → Fin m → ℝ) (i : Fin n) (j : Fin m) : ℝ :=
  w i + ∑ k ∈ Finset.univ.erase i, p k j * w k

/-- The pure strategy "link `j`" as a lottery: probability `1` on `j`, `0` elsewhere. -/
def pureLottery (j : Fin m) : Fin m → ℝ :=
  fun j' => if j' = j then 1 else 0

/-- The collision probability `t_ik = ∑_j p_i^j p_k^j` of agents `i` and `k` (proof of Theorem 3,
PDF p. 5). -/
def collisionProb (p : Fin n → Fin m → ℝ) (i k : Fin n) : ℝ :=
  ∑ j, p i j * p k j

section Links

variable [NeZero m]

/-- The maximum traffic `max_{j} ∑_{k : j_k = j} w_k` over all links under the pure profile `s`
(the makespan of the assignment `s`). -/
def makespan (w : Fin n → ℝ) (s : Fin n → Fin m) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (load w s)

/-- The social cost (4) (PDF p. 4): the expected maximum traffic over all links,
`∑_{j_1} ⋯ ∑_{j_n} ∏_i p_i^{j_i} · max_j ∑_{k : j_k = j} w_k`. -/
def socialCost (w : Fin n → ℝ) (p : Fin n → Fin m → ℝ) : ℝ :=
  ∑ s : Fin n → Fin m, AGT.profileProb (S := fun _ : Fin n => Fin m) p s * makespan w s

/-- The social optimum `opt`: the optimum of the `m`-way load balancing problem, i.e. the least makespan
over all pure assignments of the `n` agents to the `m` links (PDF p. 2). The number of links `m` is an
explicit argument, since `w` does not determine it. -/
def opt (m : ℕ) [NeZero m] (w : Fin n → ℝ) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty (makespan (m := m) w)

/-- Link `j` is the lexicographically first link of maximum load under the pure profile `s`
(proof of Theorem 3, PDF p. 5). -/
def IsFirstMaxLink (w : Fin n → ℝ) (s : Fin n → Fin m) (j : Fin m) : Prop :=
  load w s j = makespan w s ∧ ∀ j', j' < j → load w s j' < makespan w s
```
（后面还有 13 行没有显示）

### 127. OAIQ087A003
共 343 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OAI.MaxCutGames.Repetition.rowMass`　第 0 层，7 篇，全局榜 第 107，另有 7 个文件里有副本（`rowSum`、`fhat`、`qTotFirm`、`totalLoad`）

```lean
import Mathlib

section
-- module Solutions.OAIQ087_MC.Compat
namespace OAI

/-! Compatibility with the newer Lean core OpenAI's code was written against: lemmas it uses by
names this environment (Lean 4.33.1, Mathlib 0df444a) does not have yet. Each is the
corresponding `if_pos` / `if_neg` / `dif_pos` / `dif_neg`. The `dite` forms are stated as
`dite p a b`, not with the `if hp : p then …` notation: its eta-expanded lambdas form is a higher-order pattern
that `rw` cannot find (DepthThree, PeriodicTiling 2026-10-25). -/
section OAICompat434
theorem dite_eq_right {α : Sort _} {c : Prop} {_ : Decidable c} {a : c → α} {b : ¬c → α} (h : ¬c) :
    dite c a b = b h := dif_neg h
end OAICompat434

end OAI
end

section
-- module Solutions.OAIQ087_MC.MaxCut_Machines_MachineSequential
set_option linter.all false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace OAI

/-!
A concrete sequential composition of two finite TM2 programs. The first output
is transferred to a temporary stack and then to the second input. Both loops
execute actual transitions and reset their shared register on exit. Static
renaming changes neither a stack word nor the number of executed transitions.
-/

namespace MaxCutGames.Reduction.MachineTransducer

open Turing

def tapeStacks (input output : List Bool) : Bool → List Bool :=
  fun side => if side then output else input

theorem update_input_inline_MachineTransducer (input output replacement : List Bool) :
    Function.update (tapeStacks input output) false replacement = tapeStacks replacement output := by
  funext side
  cases side <;> simp [tapeStacks]

theorem update_output_inline_MachineTransducer (input output replacement : List Bool) :
    Function.update (tapeStacks input output) true replacement = tapeStacks input replacement := by
  funext side
  cases side <;> simp [tapeStacks]

variable {Q : Type} [Fintype Q]

/-- The semantic output, with the control state updated after each input bit. -/
def output (transition : Q → Bool → Q) (emit : Q → Bool → List Bool) :
    Q → List Bool → List Bool
  | _, [] => []
  | state, symbol :: input =>
      emit state symbol ++ output transition emit (transition state symbol) input

def loop (initial : Q) :
    TM2.Stmt (fun _ : Bool => Bool) (Option (Q × Bool)) (Q × Option Bool) :=
  .pop false (fun state head => (state.1, head))
    (.branch (fun state => state.2.isSome)
      (.goto fun state => some (state.1, state.2.getD false))
      (.load (fun _ => (initial, none)) .halt))

end MaxCutGames.Reduction.MachineTransducer

end OAI
end

section
-- module Solutions.OAIQ087_MC.MaxCut_Machines_Machine
set_option linter.all false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

```
（后面还有 7578 行没有显示）

### 128. MurtyKabadi_Reduction_QuadraticProblems
共 9 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MurtyKabadi.Reduction.Q`　第 0 层，7 篇，全局榜 第 108，另有 4 个文件里有副本（`quadForm`、`qf`、`Q`）

```lean
import Mathlib

namespace MurtyKabadi.Reduction

open Matrix

/-- The quadratic form `Q(x) = xᵀDx` of a square real matrix `D`
(Murty–Kabadi 1987, p. 121, QP (7)). -/
def Q {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ :=
  x ⬝ᵥ (D *ᵥ x)

/-- `D` is copositive: `xᵀDx ≥ 0` for all `x ≥ 0` (p. 121). -/
def Copositive {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ∀ x : ι → ℝ, 0 ≤ x → 0 ≤ Q D x

/-- Problem 1 (p. 122): is `x = 0` not a local minimum of `Q` on `{x ≥ 0}` (QP (7))? -/
def Problem1 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ¬ IsLocalMinOn (Q D) {x : ι → ℝ | 0 ≤ x} 0

/-- Problem 2 (p. 122): is `Q` not bounded below on the feasible set `{x ≥ 0}` of (7)? -/
def Problem2 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ¬ BddBelow (Q D '' {x : ι → ℝ | 0 ≤ x})

/-- Problem 3 (p. 123): is there an `x ≥ 0` with `Q(x) < 0`? -/
def Problem3 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ∃ x : ι → ℝ, 0 ≤ x ∧ Q D x < 0

/-- Problem 4 (p. 123): given `a₀`, is there an `x` with `eᵀx = a₀`, `x ≥ 0` and `Q(x) < 0`? -/
def Problem4 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) (a0 : ℝ) : Prop :=
  ∃ x : ι → ℝ, ∑ i, x i = a0 ∧ 0 ≤ x ∧ Q D x < 0

/-- The objective of the unconstrained QP (15) (p. 126):
`h(u) = (u₁², …, u_n²) D (u₁², …, u_n²)ᵀ`. -/
def h {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) (u : ι → ℝ) : ℝ :=
  Q D (fun i => u i ^ 2)

/-- Problem 11 (p. 126): is `u = 0` not a local minimum of (15)? -/
def Problem11 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ¬ IsLocalMin (h D) 0

/-- Problem 12 (p. 126): is `h` not bounded below? -/
def Problem12 {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) : Prop :=
  ¬ BddBelow (Set.range (h D))

end MurtyKabadi.Reduction
```

### 129. MillerTuckerZemlin_Formulation_Model
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MillerTuckerZemlin.Formulation.Itinerary`　第 0 层，5 篇，全局榜 第 111，另有 4 个文件里有副本（`State`、`Itinerary`）

```lean
import Mathlib

namespace MillerTuckerZemlin.Formulation

/-- An itinerary for problem (1) of Miller, Tucker, Zemlin, *Integer Programming Formulation of
Traveling Salesman Problems*, J. ACM 7(4) (1960), p. 326: the list of tours in the order they are
travelled, each tour being the list of cities visited between two stops at the base city `0`.
Cities are `Fin (n + 1)`: `0` is the base city and `1, …, n` are the paper's cities. -/
abbrev Itinerary (n : ℕ) := List (List (Fin (n + 1)))

/-- A legitimate itinerary of problem (1) (p. 326) with at most `p` cities per tour: every tour is
nonempty, avoids the base city `0` and visits at most `p` cities; no city is visited twice; and every
city `c ≠ 0` is visited. The number of returns to `0` is `I.length`. -/
def IsItinerary (n p : ℕ) (I : Itinerary n) : Prop :=
  (∀ T ∈ I, T ≠ [] ∧ (0 : Fin (n + 1)) ∉ T ∧ T.length ≤ p) ∧
  I.flatten.Nodup ∧
  ∀ c : Fin (n + 1), c ≠ 0 → c ∈ I.flatten

/-- The arcs travelled on one tour `T = [c₁, …, c_k]`: the consecutive pairs of the closed walk
`0, c₁, …, c_k, 0`. -/
def tourArcs {n : ℕ} (T : List (Fin (n + 1))) : List (Fin (n + 1) × Fin (n + 1)) :=
  (0 :: T).zip (T ++ [0])

/-- All arcs travelled along an itinerary, with multiplicity. -/
def arcs {n : ℕ} (I : Itinerary n) : List (Fin (n + 1) × Fin (n + 1)) :=
  I.flatMap tourArcs

/-- The number of times the itinerary travels directly from city `i` to city `j`
(the paper's correspondence: "the salesman proceeds from city i to city j if and only if
x_ij = 1", p. 327). -/
def arcCount {n : ℕ} (I : Itinerary n) (i j : Fin (n + 1)) : ℕ :=
  (arcs I).count (i, j)

/-- The total distance travelled along an itinerary, for the distances `d i j` of p. 326. -/
def itineraryLength {n : ℕ} (d : Fin (n + 1) → Fin (n + 1) → ℝ) (I : Itinerary n) : ℝ :=
  ((arcs I).map (fun a => d a.1 a.2)).sum

/-- The feasible set of problem (2) (p. 327): `x i j` (non-negative integers) and `u i` (arbitrary
reals) with
* `∑_{i = 0, i ≠ j}^n x_ij = 1` for `j = 1, …, n`,
* `∑_{j = 0, j ≠ i}^n x_ij = 1` for `i = 1, …, n`,
* `u_i − u_j + p x_ij ≤ p − 1` for `1 ≤ i ≠ j ≤ n`.
Problem (2) has no variables `x_ii`; the clause `x i i = 0` encodes their absence. `u 0` is not a
variable of (2) and is unconstrained. -/
def Feasible (n p : ℕ) (x : Fin (n + 1) → Fin (n + 1) → ℕ) (u : Fin (n + 1) → ℝ) : Prop :=
  (∀ i, x i i = 0) ∧
  (∀ j : Fin (n + 1), j ≠ 0 → ∑ i ∈ Finset.univ.filter (· ≠ j), x i j = 1) ∧
  (∀ i : Fin (n + 1), i ≠ 0 → ∑ j ∈ Finset.univ.filter (· ≠ i), x i j = 1) ∧
  (∀ i j : Fin (n + 1), i ≠ 0 → j ≠ 0 → i ≠ j →
    u i - u j + (p : ℝ) * (x i j : ℝ) ≤ (p : ℝ) - 1)

/-- The objective of problem (2) (p. 327): `∑∑_{0 ≤ i ≠ j ≤ n} d_ij x_ij`. -/
def objective {n : ℕ} (d : Fin (n + 1) → Fin (n + 1) → ℝ) (x : Fin (n + 1) → Fin (n + 1) → ℕ) : ℝ :=
  ∑ i, ∑ j ∈ Finset.univ.filter (· ≠ i), d i j * (x i j : ℝ)

/-- The labelling of the converse (p. 328): `u_i = j` if city `i` is the `j`-th city visited in the
tour which includes city `i` (1-based); `0` for the base city and for a city on no tour. -/
def tourPosition {n : ℕ} (I : Itinerary n) (i : Fin (n + 1)) : ℕ :=
  if i = 0 then 0 else
    match I.find? (fun T => decide (i ∈ T)) with
    | some T => T.idxOf i + 1
    | none => 0

end MillerTuckerZemlin.Formulation
```

### 130. SuttonBartoRL_BatchTD_Episodes
共 8 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SuttonBartoRL.BatchTD.Episode`　第 0 层，9 篇，全局榜 第 114，另有 8 个文件里有副本（`History`、`Episode`）

```lean
import Mathlib

namespace SuttonBartoRL.BatchTD

/-- An observed episode `S_0, R_1, S_1, R_2, …, S_{T-1}, R_T, S_T` of a Markov reward process
(Sutton & Barto, §6.1, pp. 119–121), stored as the list of its `T` transitions
`[(S_0, R_1), (S_1, R_2), …, (S_{T-1}, R_T)]`. Every listed state is nonterminal; the state `S_T`
after the last transition is the terminal state, which is not stored. The length of the list is
the episode length `T`. The state type `X` is the set `S` of nonterminal states (or, for action
values, the set of state–action pairs). -/
abbrev Episode (X : Type) := List (X × ℝ)

variable {X : Type}

/-- The state `S_t` at time `t` of an episode, as an element of `S⁺ = Option X`: `some (S_t)` for
`t < T`, and `none` (the terminal state) for `t ≥ T`. In particular `S_T` is terminal. -/
def stateAt (e : Episode X) (t : ℕ) : Option X :=
  (e[t]?).map Prod.fst

/-- The reward `R_{t+1}` received on the transition from `S_t` (for `t < T`); `0` for `t ≥ T`,
where no transition takes place (the value is never used there). -/
def nextReward (e : Episode X) (t : ℕ) : ℝ :=
  match e[t]? with
  | some p => p.2
  | none => 0

/-- A value array on nonterminal states, extended to `S⁺ = Option X` by the convention
`V(terminal) = 0` of the tabular TD(0) box (p. 120). -/
def extV (V : X → ℝ) : Option X → ℝ
  | some x => V x
  | none => 0

/-- The return `G_t = Σ_{k=t+1}^{T} γ^{k-t-1} R_k` (Eq. (3.11)), written with `k` shifted by one:
`G_t = Σ_{k=t}^{T-1} γ^{k-t} R_{k+1}`. In particular `G_T = 0`. -/
noncomputable def ret (γ : ℝ) (e : Episode X) (t : ℕ) : ℝ :=
  ∑ k ∈ Finset.Ico t e.length, γ ^ (k - t) * nextReward e k

/-- The TD error (6.5) `δ_t = R_{t+1} + γ V(S_{t+1}) − V(S_t)` of a fixed array `V`, with
`V(terminal) = 0`. -/
noncomputable def tdError (γ : ℝ) (V : X → ℝ) (e : Episode X) (t : ℕ) : ℝ :=
  nextReward e t + γ * extV V (stateAt e (t + 1)) - extV V (stateAt e t)

/-- An action-value array `Q(s, a)` on nonterminal states, extended to the terminal state by
`Q(terminal, ·) = 0` (p. 129: "If `S_{t+1}` is terminal, then `Q(S_{t+1}, A_{t+1})` is defined as
zero"). An episode of state–action pairs is an `Episode (S × A)`: the list
`[((S_0, A_0), R_1), …, ((S_{T-1}, A_{T-1}), R_T)]`. -/
def extQ {S A : Type} (Q : S → A → ℝ) : Option (S × A) → ℝ
  | some p => Q p.1 p.2
  | none => 0

/-- The action-value TD error `δ_t = R_{t+1} + γ Q(S_{t+1}, A_{t+1}) − Q(S_t, A_t)` of a fixed
array `Q` (Exercise 6.8, p. 129; the Sarsa error of (6.7)), with `Q(terminal, ·) = 0`. -/
noncomputable def qTdError {S A : Type} (γ : ℝ) (Q : S → A → ℝ) (e : Episode (S × A)) (t : ℕ) :
    ℝ :=
  nextReward e t + γ * extQ Q (stateAt e (t + 1)) - extQ Q (stateAt e t)

end SuttonBartoRL.BatchTD
```

### 131. EntropicBarrier_Universal_EntropicBarrier
共 3 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EntropicBarrier.Universal.IsConvexBody`　第 0 层，5 篇，全局榜 第 115，另有 3 个文件里有副本（`IsConvexBody`）

```lean
import Mathlib

open scoped RealInnerProductSpace

namespace EntropicBarrier.Universal

/-- A **convex body** in `ℝⁿ` (p. 1): a compact convex set with non-empty interior. -/
def IsConvexBody {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

/-- The **log-Laplace transform** of the uniform (Lebesgue) measure on `K`, eq. (1):
`f(θ) = log ∫_{x ∈ K} exp ⟪θ, x⟫ dx`. -/
noncomputable def logPartition {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (θ : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.log (∫ x in K, Real.exp ⟪θ, x⟫)

/-- The **entropic barrier** (Theorem 1): the Fenchel dual
`f*(x) = sup_{θ ∈ ℝⁿ} ⟪θ, x⟫ - f(θ)` of the log-Laplace transform, as a real supremum.
Only its values on `interior K` are meaningful (there the family is bounded above). -/
noncomputable def entropicBarrier {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ⨆ θ : EuclideanSpace ℝ (Fin n), (⟪θ, x⟫ - logPartition K θ)

end EntropicBarrier.Universal
```

### 132. WassersteinLinOpt_Ball_wassersteinDist
共 2 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinLinOpt.Ball.couplings`　第 0 层，8 篇，全局榜 第 116，另有 4 个文件里有副本（`couplings`）

```lean
import Mathlib

open MeasureTheory
open scoped ENNReal NNReal

namespace WassersteinLinOpt.Ball

/-- Couplings `Π(μ₁, μ₂)` (Yue–Kuhn–Wiesemann, p. 1108, below Eq. (1)): the measures `γ` on
`X × X` whose first marginal is `μ₁` and whose second marginal is `μ₂`. Both projections are
measurable, so `Measure.map` is never the junk zero measure here; a measure with probability
marginals is automatically a probability measure. -/
def couplings {X : Type*} [MeasurableSpace X] (μ₁ μ₂ : Measure X) : Set (Measure (X × X)) :=
  {γ | γ.map Prod.fst = μ₁ ∧ γ.map Prod.snd = μ₂}

/-- The `p`-th Wasserstein distance, Eq. (1), p. 1108:
`W_p(μ₁, μ₂) = (inf_{γ ∈ Π(μ₁, μ₂)} ∫_{X×X} d^p(x₁, x₂) dγ(x₁, x₂))^{1/p}`.
It is valued in `ℝ≥0∞`, so it is `⊤` (not a junk real) for measures without a finite `p`-th
moment, which the paper explicitly allows (p. 1109). -/
noncomputable def wassersteinDist {X : Type*} [MetricSpace X] [MeasurableSpace X] (p : ℝ)
    (μ₁ μ₂ : ProbabilityMeasure X) : ℝ≥0∞ :=
  (⨅ γ ∈ couplings (μ₁ : Measure X) (μ₂ : Measure X),
      ∫⁻ z, ENNReal.ofReal (dist z.1 z.2 ^ p) ∂γ) ^ (1 / p)

end WassersteinLinOpt.Ball
```

### 133. RestrictedAssignment_Svensson_configLP
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RestrictedAssignment.Svensson.schedLoad`　第 0 层，5 篇，全局榜 第 117，另有 4 个文件里有副本（`groupAggregate`、`binLoad`、`schedLoad`、`load`）

```lean
import Mathlib

namespace RestrictedAssignment.Svensson

open Finset

variable {J M : Type} [Fintype J] [Fintype M] [DecidableEq J] [DecidableEq M]

/-- Svensson, arXiv:1011.1168v2, p. 3, Sect. 2: `C(i, T)`, the configurations for machine `i`
with respect to the target makespan `T`: the sets of jobs `C ⊆ J` with `C ⊆ {j : i ∈ Γ(j)}` and
`p(C) = ∑_{j ∈ C} p_j ≤ T`. -/
noncomputable def configs (Γ : J → Finset M) (p : J → ℝ) (T : ℝ) (i : M) : Finset (Finset J) :=
  (Finset.univ : Finset (Finset J)).filter (fun C => (∀ j ∈ C, i ∈ Γ j) ∧ ∑ j ∈ C, p j ≤ T)

/-- Svensson, arXiv:1011.1168v2, p. 3, [C-LP]: the configuration LP for target makespan `T` is
feasible, i.e. there are `x_{i,C} ≥ 0` with `∑_{C ∈ C(i,T)} x_{i,C} ≤ 1` for every machine `i`
and `∑_i ∑_{C ∈ C(i,T), C ∋ j} x_{i,C} ≥ 1` for every job `j`. (Values of `x` at sets that are
not configurations of `i` occur in no constraint.) -/
def CLPFeasible (Γ : J → Finset M) (p : J → ℝ) (T : ℝ) : Prop :=
  ∃ x : M → Finset J → ℝ,
    (∀ i C, 0 ≤ x i C) ∧
    (∀ i, ∑ C ∈ configs Γ p T i, x i C ≤ 1) ∧
    (∀ j, 1 ≤ ∑ i, ∑ C ∈ (configs Γ p T i).filter (fun C => j ∈ C), x i C)

/-- Svensson, arXiv:1011.1168v2, p. 4, Dual of [C-LP]: `(y, z)` is a feasible solution of the
dual, i.e. `y, z ≥ 0` and `y_i ≥ ∑_{j ∈ C} z_j` for every machine `i` and every `C ∈ C(i, T)`. -/
def CLPDualFeasible (Γ : J → Finset M) (p : J → ℝ) (T : ℝ) (y : M → ℝ) (z : J → ℝ) : Prop :=
  (∀ i, 0 ≤ y i) ∧ (∀ j, 0 ≤ z j) ∧ ∀ i, ∀ C ∈ configs Γ p T i, ∑ j ∈ C, z j ≤ y i

/-- Svensson, arXiv:1011.1168v2, p. 1: the load `∑_{j ∈ σ⁻¹(i)} p_j` of machine `i` under a
schedule `σ : J → M`; the makespan of `σ` is the maximum load. -/
def schedLoad (p : J → ℝ) (σ : J → M) (i : M) : ℝ :=
  ∑ j ∈ Finset.univ.filter (fun j => σ j = i), p j

end RestrictedAssignment.Svensson
```

### 134. matrix_completion_svd
共 6 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MatrixCompletion.SVD`　第 0 层，6 篇，全局榜 第 118

```lean
import Definitions.Def_matrix_completion_basic

/-!
SVD data and coherence assumptions from Candes-Recht Theorem 1.3.
-/

namespace MatrixCompletion

open scoped Classical BigOperators

/-- Explicit rank-`r` SVD data for a matrix.  We carry the singular vectors as
plain coordinate functions so the theorem statement does not depend on extracting
an SVD from Mathlib. -/
structure SVD {n1 n2 : Nat} (M : RealMatrix n1 n2) (r : Nat) where
  sigma : Fin r → Real
  u : Fin r → (Fin n1 → Real)
  v : Fin r → (Fin n2 → Real)
  sigma_pos : ∀ k, 0 < sigma k
  u_orthonormal : ∀ k l, ∑ i, u k i * u l i = if k = l then 1 else 0
  v_orthonormal : ∀ k l, ∑ j, v k j * v l j = if k = l then 1 else 0
  decomp : M = ∑ k, sigma k • Matrix.vecMulVec (u k) (v k)

/-- Sign matrix `E = sum_k u_k v_k^T` associated to an SVD. -/
noncomputable def signMatrix {n1 n2 r : Nat} {M : RealMatrix n1 n2}
    (S : SVD M r) : RealMatrix n1 n2 :=
  ∑ k, Matrix.vecMulVec (S.u k) (S.v k)

/-- Coherence of the span of an orthonormal family, in the coordinate form used
by Definition 1.2. -/
noncomputable def coherence (N r : Nat) (u : Fin r → (Fin N → Real)) : Real :=
  (N : Real) / r * ⨆ i : Fin N, ∑ k, (u k i) ^ 2

/-- Assumption A0: both column and row spaces have coherence at most `mu0`. -/
def A0 {n1 n2 r : Nat} {M : RealMatrix n1 n2} (S : SVD M r)
    (mu0 : Real) : Prop :=
  coherence n1 r S.u ≤ mu0 ∧ coherence n2 r S.v ≤ mu0

/-- Assumption A1: the sign matrix has uniformly bounded entries. -/
def A1 {n1 n2 r : Nat} {M : RealMatrix n1 n2} (S : SVD M r)
    (mu1 : Real) : Prop :=
  ∀ i j,
    |signMatrix S i j| ≤
      mu1 * Real.sqrt ((r : Real) / ((n1 : Real) * (n2 : Real)))

/-- The crude A1 parameter forced by A0 via Cauchy-Schwarz in the paper. -/
noncomputable def defaultA1Parameter (mu0 : Real) (r : Nat) : Real :=
  mu0 * Real.sqrt (r : Real)

end MatrixCompletion
```

### 135. EthierKurtz_IsStandardBrownian
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EthierKurtz.IsStandardBrownian`　第 0 层，24 篇，全局榜 第 119

```lean
import Definitions.Def_EthierKurtz_SDEState

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators

namespace EthierKurtz

variable {Ω : Type*} [MeasurableSpace Ω] {d : ℕ}

/-- Independent scalar Brownian coordinate processes give standard d-dimensional
Brownian motion. Source paths are continuous and time evaluations measurable. -/
def IsStandardBrownian (P : Measure Ω) (W : ℝ≥0 → Ω → SDEState d) : Prop :=
  (∀ t, Measurable (W t)) ∧
  (∀ ω, Continuous (fun t => W t ω)) ∧
  (∀ i, IsBrownianReal (fun t ω => W t ω i) P) ∧
  iIndepFun (fun i ω t => W t ω i) P

end EthierKurtz
```

### 136. MongeKantorovichYao_Defs
共 8 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MongeKantorovichYao.transferencePlans`　第 0 层，4 篇，全局榜 第 120，另有 1 个文件里有副本（`marginalSet`、`transferencePlans`）

```lean
import Mathlib

open MeasureTheory

namespace MongeKantorovichYao

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- Section 2.2: the set `Π(μ, ν)` of transference plans (couplings) between `μ` and `ν`:
probability measures `π` on `X × Y` with `π(S × Y) = μ(S)` and `π(X × T) = ν(T)`, i.e. whose
marginals (Definition 4.13, pushforwards along the projections) are `μ` and `ν`. -/
def transferencePlans (μ : Measure X) (ν : Measure Y) : Set (Measure (X × Y)) :=
  {π | IsProbabilityMeasure π ∧ π.map Prod.fst = μ ∧ π.map Prod.snd = ν}

/-- Lemma 4.16: `Π(M, N)`, the transference plans whose marginals lie in `M` and `N`. -/
def transferencePlansOf (M : Set (Measure X)) (N : Set (Measure Y)) : Set (Measure (X × Y)) :=
  {π | IsProbabilityMeasure π ∧ π.map Prod.fst ∈ M ∧ π.map Prod.snd ∈ N}

/-- Definition 4.2 (sets): `Γ ⊆ X × Y` is `c`-cyclically monotone if for every `N ≥ 1` and all
`(x₁, y₁), …, (x_N, y_N) ∈ Γ`, `∑ c(xᵢ, yᵢ) ≤ ∑ c(xᵢ, yᵢ₊₁)` with `y_{N+1} = y₁`.
The points are indexed by `Fin (N + 1)`, whose addition wraps around, so `i + 1` is the cyclic
successor. -/
def IsCCyclicallyMonotone (c : X × Y → ℝ) (Γ : Set (X × Y)) : Prop :=
  ∀ (N : ℕ) (p : Fin (N + 1) → X × Y), (∀ i, p i ∈ Γ) →
    ∑ i, c (p i) ≤ ∑ i, c ((p i).1, (p (i + 1)).2)

/-- Definition 4.2 (plans), with Definition 4.15: a transference plan is `c`-cyclically
monotone if it is concentrated on (gives zero mass to the complement of) a `c`-cyclically
monotone set. -/
def IsCCyclicallyMonotonePlan (c : X × Y → ℝ) (π : Measure (X × Y)) : Prop :=
  ∃ Γ : Set (X × Y), IsCCyclicallyMonotone c Γ ∧ π Γᶜ = 0

/-- Definition 4.19: the `c`-conjugate `ψᶜ(y) = inf_{x ∈ X} (c(x, y) - ψ(x))`, taken in the
extended reals so that the infimum always exists. -/
noncomputable def cConjugate (c : X × Y → ℝ) (ψ : X → EReal) (y : Y) : EReal :=
  ⨅ x, (c (x, y) : EReal) - ψ x

/-- The mirror-image transform of a function on `Y`:
`φᶜ(x) = inf_{y ∈ Y} (c(x, y) - φ(y))` (used to state `(ψᶜ)ᶜ = ψ`, Theorem 4.25). -/
noncomputable def cConjugate' (c : X × Y → ℝ) (φ : Y → EReal) (x : X) : EReal :=
  ⨅ y, (c (x, y) : EReal) - φ y

/-- Definition 4.18: `ψ : X → ℝ` is `c`-concave if `ψ(x) = inf_{y ∈ Y} (c(x, y) - φ(y))` for all
`x`, for some `φ : Y → ℝ` (infimum taken in the extended reals). -/
def IsCConcave (c : X × Y → ℝ) (ψ : X → ℝ) : Prop :=
  ∃ φ : Y → ℝ, ∀ x, (ψ x : EReal) = cConjugate' c (fun y => (φ y : EReal)) x

/-- Definition 4.20: the `c`-subdifferential `∂_c ψ = {(x, y) | ψᶜ(y) + ψ(x) = c(x, y)}`. -/
def cSubdifferential (c : X × Y → ℝ) (ψ : X → ℝ) : Set (X × Y) :=
  {p | cConjugate c (fun x => (ψ x : EReal)) p.2 + (ψ p.1 : EReal) = (c p : EReal)}

end MongeKantorovichYao
```

### 137. FoundationsML_ReinforcementLearning_InducedReward
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.ReinforcementLearning.InducedReward`　第 0 层，12 篇，领域 markov-decision-process 第 4

```lean
import Mathlib

namespace FoundationsML.ReinforcementLearning

/-- The expected reward vector induced by a (possibly stochastic) policy `π` (Mohri,
Rostamizadeh & Talwalkar, *Foundations of Machine Learning*, 2nd ed., MIT Press 2018, p. 386,
PDF p. 403, notation `R_s = E[r(s,π(s))]` used in Proposition 17.9 and Theorem 17.10):
`R_s = ∑_a π(s)(a) E[r(s,a)]`, the expected reward marginalized over the mixed action
distribution `π(s)`. -/
noncomputable def InducedReward {S A : Type*} [Fintype A]
    (π : S → A → ℝ) (Er : S → A → ℝ) (s : S) : ℝ :=
  ∑ a : A, π s a * Er s a

end FoundationsML.ReinforcementLearning
```

### 138. JobShopLTAS_Core_Instance
共 11 个声明，6 个被 3 篇以上 work 用到。因为这些定义被选中：

* `JobShopLTAS.Core.Instance.Op`　第 0 层，3 篇，全局榜 第 121

```lean
import Mathlib

namespace JobShopLTAS.Core

/-- A job shop instance (Jansen–Solis-Oba–Sviridenko 2003, §1, p. 288): `m` machines
`M_1, …, M_m` (indexed by `Fin m`) and `n` jobs `J_1, …, J_n` (indexed by `Fin n`). Job `j`
is a sequence of `μ j` operations `O_{1j}, …, O_{μ_j j}` (indexed by `Fin (μ j)`, 0-based),
processed in this order; operation `i` of job `j` runs without interruption on machine
`π j i` for `p j i ≥ 0` time units. Consecutive operations may use the same machine. -/
structure Instance (m n : ℕ) where
  /-- number of operations `μ_j` of job `j` -/
  μ : Fin n → ℕ
  /-- machine `π_{ij}` of operation `i` of job `j` -/
  π : (j : Fin n) → Fin (μ j) → Fin m
  /-- processing time `p_{ij}` of operation `i` of job `j` -/
  p : (j : Fin n) → Fin (μ j) → ℝ
  p_nonneg : ∀ j i, 0 ≤ p j i

namespace Instance

variable {m n : ℕ} (inst : Instance m n)

/-- The operations of the instance: pairs `⟨j, i⟩` with `i : Fin (μ j)`. -/
abbrev Op := Σ j : Fin n, Fin (inst.μ j)

/-- Processing time of an operation. -/
def proc (o : inst.Op) : ℝ := inst.p o.1 o.2

/-- Machine of an operation. -/
def mach (o : inst.Op) : Fin m := inst.π o.1 o.2

/-- `µ = max_j µ_j`, the maximum number of operations of a job (§1, p. 288). -/
def maxOps : ℕ := Finset.univ.sup inst.μ

/-- The load `P_t = ∑_{π_{ij} = t} p_{ij}` of machine `t` (§2, p. 290). -/
def load (t : Fin m) : ℝ :=
  ∑ o ∈ Finset.univ.filter (fun o : inst.Op => inst.mach o = t), inst.proc o

/-- `P_max = max_t P_t`, the maximum machine load (§2, p. 290). `Fin m` is finite, so this
supremum is a maximum whenever `m ≥ 1`. -/
noncomputable def Pmax : ℝ := ⨆ t : Fin m, inst.load t

/-- The length `l_j = ∑_{i=1}^{µ_j} p_{ij}` of job `j` (§2, p. 290). -/
def jobLength (j : Fin n) : ℝ := ∑ i, inst.p j i

/-- `s` (start times `S_{ij}` of the operations) is a feasible nonpreemptive schedule of the
jobs in `J`: starts are nonnegative, every operation of a job starts after the previous
operation of that job completes (`C_{ij} = S_{ij} + p_{ij} ≤ S_{i+1,j}`), and two distinct
operations on the same machine do not overlap. Values of `s` on operations of jobs outside
`J` are irrelevant. -/
structure IsFeasibleSchedule (J : Finset (Fin n)) (s : inst.Op → ℝ) : Prop where
  start_nonneg : ∀ o : inst.Op, o.1 ∈ J → 0 ≤ s o
  precedence : ∀ j ∈ J, ∀ i i' : Fin (inst.μ j), i.val + 1 = i'.val →
    s ⟨j, i⟩ + inst.p j i ≤ s ⟨j, i'⟩
  machine_disjoint : ∀ o o' : inst.Op, o.1 ∈ J → o'.1 ∈ J → o ≠ o' →
    inst.mach o = inst.mach o' → s o + inst.proc o ≤ s o' ∨ s o' + inst.proc o' ≤ s o

/-- The makespan `C_max = max C_{ij}` of `s` restricted to the operations of jobs in `J`
(a maximum over a finite set; `0` if that set is empty). -/
noncomputable def makespan (J : Finset (Fin n)) (s : inst.Op → ℝ) : ℝ :=
  ⨆ o : {o : inst.Op // o.1 ∈ J}, s o.1 + inst.proc o.1

/-- The optimum makespan of the jobs in `J`: the infimum of the makespans of all feasible
schedules of `J`. `C*_max` of the paper is `inst.optMakespan Finset.univ`. -/
noncomputable def optMakespan (J : Finset (Fin n)) : ℝ :=
  sInf (inst.makespan J '' {s | inst.IsFeasibleSchedule J s})

end Instance

end JobShopLTAS.Core
```

### 139. SubsampleSubmod_SampleGreedy_Model
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SubsampleSubmod.SampleGreedy.marg`　第 0 层，3 篇，全局榜 第 122，另有 3 个文件里有副本（`marg`）

```lean
import Mathlib
import Definitions.Def_NonmonotoneSubmod_Shared_Submodular

namespace SubsampleSubmod.SampleGreedy

open Finset

/-- Marginal gain `f(u | S) = f(S ∪ {u}) − f(S)` (Harshaw et al., arXiv:2104.02772v1, p. 5, §3). -/
def marg {α : Type} [DecidableEq α] (f : Finset α → ℝ) (u : α) (S : Finset α) : ℝ :=
  f (insert u S) - f S

/-- A set function is *linear* if the diminishing-returns inequality (1) holds with equality:
`f(A ∪ {e}) − f(A) = f(B ∪ {e}) − f(B)` for all `A ⊆ B` and `e ∉ B` (p. 5, §3).
No condition on `f(∅)` is imposed. -/
def IsLinear {α : Type} [DecidableEq α] (f : Finset α → ℝ) : Prop :=
  ∀ A B : Finset α, ∀ e : α, A ⊆ B → e ∉ B → f (insert e A) - f A = f (insert e B) - f B

/-- `(𝒩, ℐ)` is an independence system: `∅ ∈ ℐ`, and `ℐ` is closed under subsets (p. 5, §3). -/
def IsIndepSystem {α : Type} (I : Finset α → Prop) : Prop :=
  I ∅ ∧ ∀ A B : Finset α, A ⊆ B → I B → I A

/-- `p`-extendibility (p. 5, §3): for all `A ∈ ℐ`, every extension `B ∈ ℐ` of `A` (`A ⊆ B`) and every
`e ∉ A` with `A ∪ {e} ∈ ℐ`, there is `Y ⊆ B \ A` with `|Y| ≤ p` and `(B \ Y) ∪ {e} ∈ ℐ`. -/
def IsPExtendible {α : Type} [DecidableEq α] (p : ℕ) (I : Finset α → Prop) : Prop :=
  ∀ A B : Finset α, ∀ e : α, I A → I B → A ⊆ B → e ∉ A → I (insert e A) →
    ∃ Y : Finset α, Y ⊆ B \ A ∧ Y.card ≤ p ∧ I (insert e (B \ Y))

open Classical in
/-- The candidates of the greedy loop (Algorithm 1, line 6; Algorithm 2, line 2): the elements `u` of
the pool with `u ∉ S`, `S + u ∈ ℐ` and `f(u | S) > 0`. -/
noncomputable def cands {α : Type} [DecidableEq α] (f : Finset α → ℝ) (I : Finset α → Prop)
    (pool S : Finset α) : Finset α :=
  pool.filter (fun u => u ∉ S ∧ I (insert u S) ∧ 0 < marg f u S)

open Classical in
/-- The element chosen by the greedy loop (Algorithm 1, line 7; Algorithm 2, line 3): among the
candidates, those maximizing `f(u | S)`, and among those the least one in the fixed linear order of
the ground set (the tie-breaking rule of p. 10). `none` when there is no candidate. -/
noncomputable def pick {α : Type} [LinearOrder α] (f : Finset α → ℝ) (I : Finset α → Prop)
    (pool S : Finset α) : Option α :=
  let C := cands f I pool S
  let M := C.filter (fun u => ∀ v ∈ C, marg f v S ≤ marg f u S)
  if h : M.Nonempty then some (M.min' h) else none

/-- One iteration of the while loop of Algorithm 1 (lines 6–8) with sampled pool `𝒩′`: add the
chosen element to `S`; if there is no candidate, `S` is returned unchanged. -/
noncomputable def greedyStep {α : Type} [LinearOrder α] (f : Finset α → ℝ) (I : Finset α → Prop)
    (pool : Finset α) (S : Finset α) : Finset α :=
  match pick f I pool S with
  | some u => insert u S
  | none => S

/-- The output of SampleGreedy (Algorithm 1, p. 9) on the sample `𝒩′`: the greedy loop started from
`S = ∅`, run for `n = |𝒩|` iterations (every effective iteration adds a new element, and an iteration
without candidate leaves `S` unchanged, so the loop has terminated after `n` iterations). -/
noncomputable def sampleGreedy {α : Type} [Fintype α] [LinearOrder α] (f : Finset α → ℝ)
    (I : Finset α → Prop) (N' : Finset α) : Finset α :=
  (greedyStep f I N')^[Fintype.card α] ∅

/-- Probability `q^{|𝒩′|} (1 − q)^{n − |𝒩′|}` that the independent sampling of Algorithm 1
(lines 2–5) produces exactly `𝒩′` (`ℕ` subtraction is exact since `|𝒩′| ≤ n`). -/
noncomputable def sampleWeight {α : Type} [Fintype α] (q : ℝ) (N' : Finset α) : ℝ :=
  q ^ N'.card * (1 - q) ^ (Fintype.card α - N'.card)

/-- Expected value `E[f(S)]` of the output `S` of SampleGreedy with sampling probability `q`, as an
exact sum over the `2^n` possible samples. -/
noncomputable def expectedValue {α : Type} [Fintype α] [LinearOrder α] (q : ℝ)
    (f : Finset α → ℝ) (I : Finset α → Prop) : ℝ :=
  ∑ N' : Finset α, sampleWeight q N' * f (sampleGreedy f I N')

end SubsampleSubmod.SampleGreedy
```

### 140. OnlinePrimalDual_OnlineSetCover_coveredBy
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OnlinePrimalDual.OnlineSetCover.coveredBy`　第 1 层，3 篇，领域 online-algorithms 第 2

```lean
import Mathlib
import Definitions.Def_OnlinePrimalDual_OnlineSetCover_SetCoverInstance

namespace OnlinePrimalDual.OnlineSetCover

/-- Element `e` is covered by the current cover `C`, i.e. `e ∈ C̄` in the book's notation
(p. 136, PDF p. 47: "Define `C̄` to be the union of all the elements covered by members of
`C`"): some chosen set `t ∈ C` contains `e`. -/
def coveredBy {E T : Type*} [Fintype E] [Fintype T] [DecidableEq T]
    (inst : SetCoverInstance E T) (C : Finset T) (e : E) : Prop :=
  ∃ t ∈ inst.elemSets e, t ∈ C

end OnlinePrimalDual.OnlineSetCover
```

### 141. EthierKurtz_itoStepValue
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `EthierKurtz.itoStepValue`　第 0 层，33 篇，领域 optimal-stopping 第 2

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators

namespace EthierKurtz

variable {Ω : Type*} [MeasurableSpace Ω] {d : ℕ}

/-- An elementary predictable integrand on the uniform partition of [0,t].
Its coefficient a k is measurable at the LEFT endpoint k*t/2^n. -/
noncomputable def itoStepValue (t : ℝ≥0) (n : ℕ) (a : ℕ → Ω → ℝ)
    (u : ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range (2 ^ n),
    if (k : ℝ) * t.val / (2 : ℝ) ^ n < u ∧
        u ≤ ((k : ℝ) + 1) * t.val / (2 : ℝ) ^ n then a k ω else 0

end EthierKurtz
```

### 142. CustomReturns_WinWin_Model
共 41 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CustomReturns.WinWin.Params.Standing`　第 0 层，5 篇，全局榜 第 123，另有 6 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace CustomReturns.WinWin

/-- Parameters of the two-product consumer and firm model, Table 1. -/
structure Params where
  αc : ℝ
  βc : ℝ
  θ : ℝ
  mc : ℝ
  ms : ℝ
  kc : ℝ
  ks : ℝ
  rc : ℝ
  rs : ℝ

def Params.μc (P : Params) : ℝ := P.mc + (1 - P.mc) * P.θ
def Params.μs (P : Params) : ℝ := P.ms + (1 - P.ms) * P.θ

/-- Table 1, ordering 17, and the two assumptions in Appendix A.2.
The lower bounds on `ms` and `ks` make explicit the paper's probability and cost ranges. -/
def Params.Standing (P : Params) : Prop :=
  0 < P.βc ∧ P.βc ≤ 1 ∧ 0 ≤ P.θ ∧ P.θ < 1 ∧
  0 ≤ P.ms ∧ P.ms < P.mc ∧ P.mc < 1 ∧
  0 ≤ P.ks ∧ P.ks ≤ P.kc ∧ P.kc < 1 ∧
  0 ≤ P.rc ∧ P.rc < 1 ∧ P.rc ≤ P.rs ∧
  P.μc * (1 - P.βc) < P.ms ∧
  P.kc < P.μc ∧ P.ks < P.μs ∧
  P.kc < P.mc + P.rc * (1 - P.mc) ∧
  P.ks < P.ms + P.rs * (1 - P.ms)

/-- Prices and return fees, problem (3). -/
structure Policy where
  pc : ℝ
  ps : ℝ
  fc : ℝ
  fs : ℝ

def Policy.Feasible (x : Policy) : Prop :=
  0 ≤ x.pc ∧ 0 ≤ x.ps ∧ 0 ≤ x.fc ∧ 0 ≤ x.fs

def wtpC (P : Params) (t : ℝ) : ℝ :=
  1 + P.αc - (1 - P.βc) * (1 - t)
def wtpS (t : ℝ) : ℝ := t

/-- Expected consumer utility with the return decision taken after match is learned. -/
def euC (P : Params) (x : Policy) (t : ℝ) : ℝ :=
  P.mc * max (wtpC P t - x.pc) (-x.fc) +
    (1 - P.mc) * max (P.θ * wtpC P t - x.pc) (-x.fc)
def euS (P : Params) (x : Policy) (t : ℝ) : ℝ :=
  P.ms * max (wtpS t - x.ps) (-x.fs) +
    (1 - P.ms) * max (P.θ * wtpS t - x.ps) (-x.fs)

/-- A consumer buys only with strictly positive expected utility; product ties go to `s`. -/
def buysC (P : Params) (x : Policy) (t : ℝ) : Prop :=
  0 < euC P x t ∧ euS P x t < euC P x t
def buysS (P : Params) (x : Policy) (t : ℝ) : Prop :=
  0 < euS P x t ∧ euC P x t ≤ euS P x t

/-- A mismatch is returned exactly when keeping yields less than the negative fee. -/
def returnsC (P : Params) (x : Policy) (t : ℝ) : Prop :=
  P.θ * wtpC P t - x.pc < -x.fc
def returnsS (P : Params) (x : Policy) (t : ℝ) : Prop :=
  P.θ * wtpS t - x.ps < -x.fs

noncomputable def QC (P : Params) (x : Policy) : ℝ :=
  (MeasureTheory.volume {t : ℝ | t ∈ Set.Icc 0 1 ∧ buysC P x t}).toReal
noncomputable def QRC (P : Params) (x : Policy) : ℝ :=
  (MeasureTheory.volume {t : ℝ | t ∈ Set.Icc 0 1 ∧ buysC P x t ∧ returnsC P x t}).toReal
noncomputable def QKC (P : Params) (x : Policy) : ℝ := QC P x - QRC P x
noncomputable def QS (P : Params) (x : Policy) : ℝ :=
  (MeasureTheory.volume {t : ℝ | t ∈ Set.Icc 0 1 ∧ buysS P x t}).toReal
noncomputable def QRS (P : Params) (x : Policy) : ℝ :=
  (MeasureTheory.volume {t : ℝ | t ∈ Set.Icc 0 1 ∧ buysS P x t ∧ returnsS P x t}).toReal
noncomputable def QKS (P : Params) (x : Policy) : ℝ := QS P x - QRS P x

noncomputable def RC (P : Params) (x : Policy) : ℝ := (1 - P.mc) * QRC P x
noncomputable def RS (P : Params) (x : Policy) : ℝ := (1 - P.ms) * QRS P x

/-- Expected profit in problem (3). -/
```
（后面还有 64 行没有显示）

### 143. StochSchedPrec_InForest_Model
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StochSchedPrec.InForest.IsNonneg`　第 0 层，8 篇，全局榜 第 124，另有 7 个文件里有副本（`IsNonneg`、`IsNonnegativeProfile`、`Feasible`、`IsSignal`）

```lean
import Mathlib

namespace StochSchedPrec.InForest

open MeasureTheory ProbabilityTheory

variable {V : Type*}

/-- The precedence digraph `A` (arcs `A i j`, "`i` must complete before `j` starts") is acyclic:
no job is its own (path) predecessor. -/
def IsAcyclic (A : V → V → Prop) : Prop :=
  ∀ j, ¬ Relation.TransGen A j j

/-- In-forest precedence constraints (§4, p. 799): each job has at most one successor, i.e.
at most one outgoing arc of `A`. -/
def IsInForest (A : V → V → Prop) : Prop :=
  ∀ i j k, A i j → A i k → j = k

/-- A realization of the processing times: every coordinate is nonnegative. -/
def IsNonneg (p : V → ℝ) : Prop :=
  ∀ j, 0 ≤ p j

/-- `S` (start times) is a feasible nonpreemptive schedule on `m` identical parallel machines
for the realization `p`, without release dates (§1, pp. 788–789, and §4, p. 799):
1. no job starts before time `0`;
2. for every arc `(i, j)`, job `j` starts no earlier than the completion time `S i + p i`;
3. at every time `t` at most `m` jobs are in process, a job `k` being in process at `t` when
   `S k ≤ t < S k + p k` (half-open intervals). -/
def IsFeasibleSchedule [Fintype V] (A : V → V → Prop) (m : ℕ) (p S : V → ℝ) : Prop :=
  (∀ j, 0 ≤ S j) ∧
  (∀ i j, A i j → S i + p i ≤ S j) ∧
  (∀ t : ℝ, (Finset.univ.filter fun j => S j ≤ t ∧ t < S j + p j).card ≤ m)

/-- A policy `pol` (the paper's `Π`), viewed as the map from realizations to start-time vectors, is
nonanticipatory: if two nonnegative realizations `p, p'` agree on everything observed by
time `t` under `pol p` (the processing time of every job completed by `t`, and the fact that
every job in process at `t` is still in process), then `pol p'` has started exactly the same
jobs at the same times by `t`. -/
def IsNonanticipatory (pol : (V → ℝ) → (V → ℝ)) : Prop :=
  ∀ (t : ℝ) (p p' : V → ℝ), IsNonneg p → IsNonneg p' →
    (∀ i, pol p i ≤ t →
      (pol p i + p i ≤ t → p' i = p i) ∧ (t < pol p i + p i → t < pol p i + p' i)) →
    ∀ i, (pol p i ≤ t ↔ pol p' i ≤ t) ∧ (pol p i ≤ t → pol p' i = pol p i)

/-- A (feasible, nonanticipatory) scheduling policy on `m` machines for the precedence
constraints `A` and no release dates: it yields a feasible schedule for every nonnegative
realization, and it is nonanticipatory. -/
def IsPolicy [Fintype V] (A : V → V → Prop) (m : ℕ) (pol : (V → ℝ) → (V → ℝ)) : Prop :=
  (∀ p, IsNonneg p → IsFeasibleSchedule A m p (pol p)) ∧ IsNonanticipatory pol

/-- The standing stochastic model (§1, p. 789): the processing times `P j` are measurable,
nonnegative random variables on the probability space `(Ω, Pr)`, and they are stochastically
independent. -/
def IsStochProcTimes {Ω : Type*} [MeasurableSpace Ω] (P : V → Ω → ℝ) (Pr : Measure Ω) : Prop :=
  (∀ j, Measurable (P j)) ∧ (∀ j ω, 0 ≤ P j ω) ∧ iIndepFun P Pr

/-- The coefficient-of-variation bound `CV[P_j] ≤ √Δ` for all jobs (§3, p. 796): `Δ ≥ 0`,
every `P j` has a finite second moment and a positive mean, and
`Var[P_j] ≤ Δ · E[P_j]^2`. -/
def CVBound {Ω : Type*} [MeasurableSpace Ω] (P : V → Ω → ℝ) (Pr : Measure Ω) (Δ : ℝ) : Prop :=
  0 ≤ Δ ∧ (∀ j, MemLp (P j) 2 Pr) ∧ (∀ j, 0 < ∫ ω, P j ω ∂Pr) ∧
    (∀ j, variance (P j) Pr ≤ Δ * (∫ ω, P j ω ∂Pr) ^ 2)

/-- A comparator policy: a feasible nonanticipatory policy whose completion times
`C^Π_j(P) = S^Π_j(P) + P_j` (with `Π = pol`) are integrable random variables. -/
def IsComparator [Fintype V] {Ω : Type*} [MeasurableSpace Ω] (A : V → V → Prop) (m : ℕ)
    (P : V → Ω → ℝ) (Pr : Measure Ω) (pol : (V → ℝ) → (V → ℝ)) : Prop :=
  IsPolicy A m pol ∧ ∀ j, Integrable (fun ω => pol (fun k => P k ω) j + P j ω) Pr

end StochSchedPrec.InForest
```

### 144. InventoryControl_newsboy
共 5 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `InventoryControl.newsboyLoss`　第 0 层，5 篇，领域 newsvendor 第 3，另有 1 个文件里有副本（`stageCost`、`newsboyLoss`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace InventoryControl

/-- The realized cost of the newsboy model: having ordered `S` and seen period demand `x`, the
cost is `co` per unit left unsold and `cu` per unit of demand that could not be met.
Axsäter, *Inventory Control*, Eq. (5.87)-(5.88). -/
noncomputable def newsboyLoss (co cu S x : ℝ) : ℝ := co * max (S - x) 0 + cu * max (x - S) 0

/-- The period demand: normally distributed with mean `m` and standard deviation `s`.
Axsäter, *Inventory Control*, Sect. 5.13. -/
noncomputable def newsboyDemand (m s : ℝ) : Measure ℝ := gaussianReal m (Real.toNNReal (s ^ 2))

@[simp] lemma newsboyDemand_eq (m s : ℝ) :
    newsboyDemand m s = gaussianReal m (Real.toNNReal (s ^ 2)) := rfl

instance instIsProbabilityMeasureNewsboyDemand (m s : ℝ) :
    IsProbabilityMeasure (newsboyDemand m s) := by
  rw [newsboyDemand_eq]; infer_instance

/-- The expected cost of ordering `S`. Axsäter, *Inventory Control*, Eq. (5.89). -/
noncomputable def newsboyCost (co cu m s S : ℝ) : ℝ :=
  ∫ x, newsboyLoss co cu S x ∂(newsboyDemand m s)

/-- The demand distribution function, i.e. `Φ((S - m)/s)`, the left-hand side of Eq. (5.91). -/
noncomputable def newsboyCDF (m s S : ℝ) : ℝ := cdf (newsboyDemand m s) S

/-- The standard normal loss function `G(x) = ∫_x^∞ (v - x) φ(v) dv`.
Axsäter, *Inventory Control*, Eq. (5.40) and Appendix 2. -/
noncomputable def normalLoss (x : ℝ) : ℝ :=
  ∫ v in Set.Ioi x, (v - x) * gaussianPDFReal 0 1 v

end InventoryControl
```

### 145. WassersteinDRO_Duality_nominalRisk
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Duality.nominalRisk`　第 0 层，6 篇，全局榜 第 126，另有 4 个文件里有副本（`mean`、`nominalRisk`、`abar`、`kbar`）

```lean
import Mathlib

open MeasureTheory

namespace WassersteinDRO.Duality

/-- The nominal risk of a loss function `ℓ` under a distribution `Q`, Kuhn et al. 2019,
implicit throughout Section 1 (e.g. Example 2, p. 3): `R(Q,ℓ) = E_Q[ℓ(ξ)]`, the Bochner
expectation of `ℓ` under `Q`. Every theorem that uses this definition also carries an
`Integrable` hypothesis on `ℓ`, so Mathlib's junk value `0` for a non-integrable integrand
never enters a faithfulness-relevant equation or bound. -/
noncomputable def nominalRisk {E : Type*} [MeasurableSpace E] (Q : Measure E) (ℓ : E → ℝ) : ℝ :=
  ∫ x, ℓ x ∂Q

end WassersteinDRO.Duality
```

### 146. VBSDP_Duality_IsPrimalFeasible
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VBSDP.Duality.IsPrimalFeasible`　第 1 层，5 篇，领域 semidefinite-programming 第 5，另有 1 个文件里有副本（`IsPrimalFeasible`）

```lean
import Mathlib
import Definitions.Def_VBSDP_Duality_lmi

namespace VBSDP.Duality

def IsPrimalFeasible {m n : ℕ} (F₀ : Matrix (Fin n) (Fin n) ℝ)
    (F : Fin m → Matrix (Fin n) (Fin n) ℝ) (x : Fin m → ℝ) : Prop :=
  (lmi F₀ F x).PosSemidef

end VBSDP.Duality
```

### 147. VarianceRegularization_Expansion_empMean
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VarianceRegularization.Expansion.empMean`　第 0 层，4 篇，全局榜 第 130，另有 1 个文件里有副本（`avg`、`empMean`）

```lean
import Mathlib

namespace VarianceRegularization.Expansion

/-- The sample mean `z̄` on p. 6. The theorems that use it assume `0 < n`. -/
noncomputable def empMean {n : ℕ} (z : Fin n → ℝ) : ℝ :=
  (n : ℝ)⁻¹ * ∑ i, z i

end VarianceRegularization.Expansion
```

### 148. auto_GRU_M05_GALE_EQ_PolytopeFace
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Grunbaum2003.PolytopeFace`　第 0 层，3 篇，全局榜 第 131，另有 2 个文件里有副本（`PolytopeFace`）

```lean
import Mathlib.Analysis.Convex.Exposed
import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Data.Set.Card
import Mathlib.Order.Hom.Basic
import Mathlib.Analysis.Convex.Intrinsic
set_option autoImplicit false
open scoped BigOperators

namespace Grunbaum2003

abbrev PolytopeFace {d : ℕ} (P : Set (Fin d → ℝ)) :=
  {F : Set (Fin d → ℝ) // IsExposed ℝ P F}

end Grunbaum2003
```

### 149. InvestCommonGood_MixedTSSPE_Game
共 22 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `InvestCommonGood.MixedTSSPE.other`　第 0 层，11 篇，全局榜 第 132，另有 10 个文件里有副本（`other`、`rival`、`otherCoin`）

```lean
import Mathlib
import Definitions.Def_InvestCommonGood_MixedTSSPE_Model

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace InvestCommonGood.MixedTSSPE

open VarContrib.RegularMPE

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The opponent `j ≠ i` of player `i` (`0` is player 1, `1` is player 2). -/
def other (i : Fin 2) : Fin 2 := 1 - i

/-- The randomization devices of §4.1 (p. 18): the randomizer `l̂^{(i)}_m ∈ [0, 1]` of player
`i` in period `m`, and the tie coin of period `m` (the player whose investment goes through
when both attempt at the same time). -/
structure Rand (Ω : Type*) where
  /-- `L i m` is player `i`'s period-`m` randomizer `l̂^{(i)}_m` -/
  L : Fin 2 → ℕ → Ω → ℝ
  /-- `coin m` is the player who invests when both attempt at the same time in period `m` -/
  coin : ℕ → Ω → Fin 2

/-- The σ-algebras of the independent sources: the Brownian path, each randomizer, each coin. -/
def srcSigma (S : Setting Ω) (Rd : Rand Ω) : Option ((Fin 2 × ℕ) ⊕ ℕ) → MeasurableSpace Ω
  | none => MeasurableSpace.comap (fun ω (t : ℝ≥0) => S.W t ω) inferInstance
  | some (Sum.inl p) => MeasurableSpace.comap (Rd.L p.1 p.2) inferInstance
  | some (Sum.inr n) => MeasurableSpace.comap (Rd.coin n) inferInstance

/-- The augmented probability space `Ŝ` of §4.1 (p. 18): every randomizer is uniform on
`[0, 1]` (Lebesgue measure), every tie coin is fair (the 50% rule), the Brownian motion, the
randomizers and the coins are mutually independent, and the randomizers and coins are
`ℱ₀`-measurable (so `(ℱ_t)` plays the role of `(F̂_t)`). -/
structure RandStanding (S : Setting Ω) (Rd : Rand Ω) : Prop where
  L_meas : ∀ i n, Measurable (Rd.L i n)
  L_unif : ∀ i n, Measure.map (Rd.L i n) S.P = volume.restrict (Icc (0 : ℝ) 1)
  coin_meas : ∀ n, Measurable (Rd.coin n)
  coin_fair : ∀ n (i : Fin 2), S.P {ω | Rd.coin n ω = i} = 1 / 2
  indep : iIndep (srcSigma S Rd) S.P
  L_F0 : ∀ i n, Measurable[S.ℱ 0] (Rd.L i n)
  coin_F0 : ∀ n, Measurable[S.ℱ 0] (Rd.coin n)

/-- A play of the impulse game (§4.1, pp. 17–18), described by its outcome:
* `X` the controlled state `X^ν` (right-continuous, post-jump value at investment times);
* `T m` the time `T_m` of the `m`-th investment (`T 0 = 0`; `⊤` if it never happens), so that
  period `m` is `[T m, T (m+1))`;
* `att i m` player `i`'s attempted investment time in period `m` (`⊤` = never);
* `boost i m` the boost player `i` executes if its period-`m` attempt goes through;
* `mover m` the player whose investment ends period `m`. -/
structure Play (Ω : Type*) where
  X : ℝ≥0 → Ω → ℝ
  T : ℕ → Ω → WithTop ℝ≥0
  att : Fin 2 → ℕ → Ω → WithTop ℝ≥0
  boost : Fin 2 → ℕ → Ω → ℝ
  mover : ℕ → Ω → Fin 2

/-- The boost `ξ^ν_{m+1}` of the `(m+1)`-th investment (the one ending period `m`). -/
noncomputable def jump (O : Play Ω) (n : ℕ) (ω : Ω) : ℝ := O.boost (O.mover n ω) n ω

open Classical in
/-- The cumulative control `Σ_{m ≥ 1} ξ^ν_m 1{T_m ≤ t}` of the state equation (p. 18). -/
noncomputable def ctrl (O : Play Ω) (t : ℝ≥0) (ω : Ω) : ℝ :=
  ∑' n, if O.T (n + 1) ω ≤ (t : WithTop ℝ≥0) then jump O n ω else 0

open Classical in
/-- The state just before the investment ending period `n`: `X` at `T (n+1)` minus the boosts of
that investment and of every later investment made at the same instant (`0` if `T (n+1) = ⊤`). -/
noncomputable def preState (O : Play Ω) (n : ℕ) (ω : Ω) : ℝ :=
  match O.T (n + 1) ω with
  | ⊤ => 0
  | (s : ℝ≥0) => O.X s ω -
      ∑' k, if n ≤ k ∧ O.T (k + 1) ω = (s : WithTop ℝ≥0) then jump O k ω else 0

open Classical in
/-- The state path of period `n`: `X_t` for `t < T (n+1)`, frozen at the pre-investment state
from `T (n+1)` on. -/
noncomputable def perPath (O : Play Ω) (n : ℕ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  if (t : WithTop ℝ≥0) < O.T (n + 1) ω then O.X t ω else preState O n ω

```
（后面还有 106 行没有显示）

### 150. Supermodularity_Cooperative_Core
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Supermodularity.Cooperative.Core`　第 0 层，7 篇，全局榜 第 135

```lean
import Mathlib

namespace Supermodularity.Cooperative

/-- `Core U f` is the core of the cooperative game with characteristic function `f`
restricted to the coalition `U ⊆ Fin n` (Topkis p. 209): the payoff vectors `y` that
are feasible on `U` (`∑_{i∈U} y i = f U`) and acceptable on `U`
(`f S ≤ ∑_{i∈S} y i` for every `S ⊆ U`). `Core Finset.univ f` is the core of the
whole game; `Core U f` for `U ⊊ Finset.univ` is the core of the subgame `(U, f)`. -/
def Core {n : ℕ} (U : Finset (Fin n)) (f : Finset (Fin n) → ℝ) : Set (Fin n → ℝ) :=
  {y : Fin n → ℝ | (∑ i ∈ U, y i) = f U ∧ ∀ S ⊆ U, f S ≤ ∑ i ∈ S, y i}

end Supermodularity.Cooperative
```

### 151. MasterVisc_Comparison_Setting
共 25 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MasterVisc.Comparison.Path`　第 0 层，3 篇，全局榜 第 137，另有 4 个文件里有副本（`Path`、`Cpath`、`CPath`）

```lean
import Mathlib
import Definitions.Def_EthierKurtz_SDEState
import Definitions.Def_EthierKurtz_IsStandardBrownian
import Definitions.Def_EthierKurtz_HasBrownianItoIntegral
import Definitions.Def_WassersteinDRO_Duality_wassersteinDistance

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators Matrix

namespace MasterVisc.Comparison

open EthierKurtz

/-- The canonical space `Ω = C([0,T], ℝ^d)` with the uniform norm (Wu–Zhang §2.2, p. 940). -/
abbrev Path (d : ℕ) (T : ℝ≥0) := C(Set.Icc (0 : ℝ≥0) T, SDEState d)

/-- `Ω` carries its Borel σ-algebra. -/
noncomputable instance instMeasurableSpacePath (d : ℕ) (T : ℝ≥0) : MeasurableSpace (Path d T) :=
  borel _

instance instBorelSpacePath (d : ℕ) (T : ℝ≥0) : BorelSpace (Path d T) := ⟨rfl⟩

variable {d : ℕ} {T : ℝ≥0}

/-- The canonical process: `X_s(ω) = ω(s ∧ T)`. -/
def evalAt (s : ℝ≥0) (ω : Path d T) : SDEState d :=
  ω ⟨min s T, ⟨zero_le, min_le_right _ _⟩⟩

/-- The time change `r ↦ r ∧ t` of `[0,T]`. -/
def stopTime (T t : ℝ≥0) : C(Set.Icc (0 : ℝ≥0) T, Set.Icc (0 : ℝ≥0) T) where
  toFun r := ⟨min r.1 t, ⟨zero_le, le_trans (min_le_left _ _) r.2.2⟩⟩
  continuous_toFun := by fun_prop

/-- The stopped path `ω_{t ∧ ·}`. -/
def stopAt (t : ℝ≥0) (ω : Path d T) : Path d T := ω.comp (stopTime T t)

/-- The natural filtration `F_t = σ(X_s : s ≤ t)` of the canonical process. -/
@[instance_reducible]
def filt (t : ℝ≥0) : MeasurableSpace (Path d T) :=
  ⨆ (s : ℝ≥0) (_ : s ≤ t), MeasurableSpace.comap (evalAt s) inferInstance

/-- `𝒫₂`: probability measures on `Ω` with `E^μ[‖X‖²] < ∞`. -/
def IsP2 (μ : Measure (Path d T)) : Prop :=
  IsProbabilityMeasure μ ∧ ∫⁻ ω, ‖ω‖ₑ ^ 2 ∂μ < ⊤

/-- `μ_{[0,t]}`: the law of the stopped process `X_{t∧·}` under `μ`. -/
noncomputable def restr (t : ℝ≥0) (μ : Measure (Path d T)) : Measure (Path d T) :=
  μ.map (stopAt t)

/-- The 2-Wasserstein distance on laws of continuous paths (uniform norm). -/
noncomputable def W2 (μ ν : Measure (Path d T)) : ℝ≥0∞ :=
  WassersteinDRO.Duality.wassersteinDistance 2 μ ν

/-- The 2-Wasserstein pseudometric (2.5) on `Θ = [0,T] × 𝒫₂`. -/
noncomputable def W2Θ (t : ℝ≥0) (μ : Measure (Path d T)) (t' : ℝ≥0)
    (μ' : Measure (Path d T)) : ℝ :=
  Real.sqrt (|(t : ℝ) - (t' : ℝ)| + ((W2 (restr t μ) (restr t' μ')).toReal) ^ 2)

/-- `|σ|²`, the squared Frobenius norm of a `d × d` matrix. -/
def frob2 (σ : Matrix (Fin d) (Fin d) ℝ) : ℝ := ∑ i, ∑ j, σ i j ^ 2

/-- The trace product `A : B = ∑ᵢⱼ Aᵢⱼ Bᵢⱼ`. -/
def fdot (A B : Matrix (Fin d) (Fin d) ℝ) : ℝ := ∑ i, ∑ j, A i j * B i j

/-- Continuity of `f` at every point of a subset `S ⊆ Θ`, relative to `S`, for the pseudometric `𝒲₂`. -/
def IsC0On (S : ℝ≥0 → Measure (Path d T) → Prop) (f : ℝ≥0 → Measure (Path d T) → ℝ) : Prop :=
  ∀ t μ, S t μ → ∀ ε > 0, ∃ δ > 0, ∀ t' μ', S t' μ' → W2Θ t μ t' μ' < δ →
    |f t' μ' - f t μ| < ε

/-- Joint continuity of a pair `(Z, Γ)` of functions on `S × Ω`, relative to `S × Ω`,
for `𝒲₂` plus the uniform distance on paths. -/
def IsC0OnΩ (S : ℝ≥0 → Measure (Path d T) → Prop)
    (Z : ℝ≥0 → Measure (Path d T) → Path d T → SDEState d)
    (Γ : ℝ≥0 → Measure (Path d T) → Path d T → Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∀ t μ ω, S t μ → ∀ ε > 0, ∃ δ > 0, ∀ t' μ' ω', S t' μ' →
    W2Θ t μ t' μ' + ‖ω' - ω‖ < δ →
      ‖Z t' μ' ω' - Z t μ ω‖ < ε ∧ Real.sqrt (frob2 (Γ t' μ' ω' - Γ t μ ω)) < ε

/-- `Θ = [0,T] × 𝒫₂` as a predicate. -/
def InΘ (t : ℝ≥0) (μ : Measure (Path d T)) : Prop := t ≤ T ∧ IsP2 μ
```
（后面还有 102 行没有显示）

### 152. RiskPersuasion_Binary_Model
共 12 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RiskPersuasion.Binary.e`　第 0 层，9 篇，全局榜 第 140，另有 9 个文件里有副本（`e`、`unitVec`、`vertex`、`chi`）

```lean
import Mathlib

namespace RiskPersuasion.Binary

variable {Ω : Type} [Fintype Ω] [DecidableEq Ω]

/-- The point-mass belief `e_ω` (p. 22): the vector of `ℝ^Ω` with a `1` at `ω` and `0` elsewhere.
The paper identifies the state `ω` with `e_ω`. -/
def e (ω : Ω) : Ω → ℝ := Pi.single ω 1

/-- Eq. (1), p. 12, for the binary action set `A = {0, 1}` (`Fin 2`): `P a` is the set of beliefs
`μ ∈ Δ(Ω)` at which `a` maximizes the receiver's utility `ρ(μ, ·)` over both actions.
Beliefs are vectors of `ℝ^Ω`; the values of `ρ` off the simplex play no role. -/
def P (ρ : (Ω → ℝ) → Fin 2 → ℝ) (a : Fin 2) : Set (Ω → ℝ) :=
  {μ | μ ∈ stdSimplex ℝ Ω ∧ ∀ a' : Fin 2, ρ μ a' ≤ ρ μ a}

/-- The receiver's differential utility `ρ̂(μ) = ρ(μ, 1) − ρ(μ, 0)` (p. 22). -/
def ρhat (ρ : (Ω → ℝ) → Fin 2 → ℝ) (μ : Ω → ℝ) : ℝ := ρ μ 1 - ρ μ 0

/-- Assumption 1 (p. 13, standing throughout the paper): for each action `a`, `P a` is closed
(in the Euclidean topology of `ℝ^Ω`). -/
def Assumption1 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Prop := ∀ a : Fin 2, IsClosed (P ρ a)

/-- Assumption 2 (p. 22): the set `P₁ᶜ = {μ ∈ Δ(Ω) : ρ̂(μ) < 0}` is convex. -/
def Assumption2 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Prop :=
  Convex ℝ {μ : Ω → ℝ | μ ∈ stdSimplex ℝ Ω ∧ ρhat ρ μ < 0}

/-- `K₁ = P₁ ∩ Ω` (p. 22): the states `ω` whose point mass `e_ω` lies in `P 1`. -/
def K1 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Set Ω := {ω | e ω ∈ P ρ 1}

/-- `K₀ = P₀ ∩ Ω` (p. 22): the states `ω` whose point mass `e_ω` lies in `P 0`. -/
def K0 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Set Ω := {ω | e ω ∈ P ρ 0}

/-- `L₀ = K₀ ∩ K₁ᶜ` (p. 23): the states at which action `0` is uniquely optimal under full
information. -/
def L0 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Set Ω := K0 ρ \ K1 ρ

/-- `γ(ω₀, ω₁) = sup {g ∈ [0, 1] : g e_{ω₀} + (1 − g) e_{ω₁} ∈ P₁}` (p. 23). The paper uses it only
for `ω₀ ∈ L₀`, `ω₁ ∈ K₁`; then the set contains `0` and is bounded by `1`, so the real `sSup` is
the paper's supremum. -/
noncomputable def γ (ρ : (Ω → ℝ) → Fin 2 → ℝ) (ω₀ ω₁ : Ω) : ℝ :=
  sSup {g : ℝ | g ∈ Set.Icc (0 : ℝ) 1 ∧ g • e ω₀ + (1 - g) • e ω₁ ∈ P ρ 1}

/-- `χ(ω₀, ω₁) = γ(ω₀, ω₁) e_{ω₀} + (1 − γ(ω₀, ω₁)) e_{ω₁}` (p. 23). -/
noncomputable def χ (ρ : (Ω → ℝ) → Fin 2 → ℝ) (ω₀ ω₁ : Ω) : Ω → ℝ :=
  γ ρ ω₀ ω₁ • e ω₀ + (1 - γ ρ ω₀ ω₁) • e ω₁

/-- Eq. (9), p. 23: `K₀₁ = {χ(ω₀, ω₁) : ω₀ ∈ L₀, ω₁ ∈ K₁}`. -/
def K01 (ρ : (Ω → ℝ) → Fin 2 → ℝ) : Set (Ω → ℝ) :=
  {x | ∃ ω₀ ∈ L0 ρ, ∃ ω₁ ∈ K1 ρ, x = χ ρ ω₀ ω₁}

/-- Assumption 3 (Monotonicity), p. 25, for a given relation `prec` (the paper's `≺`): `prec` is a
strict total order on `Ω`, and whenever `ω ≺ ω'`, either (1) `ω ∈ K₁`, or (2) `ω, ω' ∈ L₀` and
`γ(ω, ω̂) > γ(ω', ω̂)` for all `ω̂ ∈ K₁` (written `ωh`). -/
def Assumption3 (ρ : (Ω → ℝ) → Fin 2 → ℝ) (prec : Ω → Ω → Prop) : Prop :=
  IsStrictTotalOrder Ω prec ∧
    ∀ ω ω' : Ω, prec ω ω' →
      ω ∈ K1 ρ ∨ (ω ∈ L0 ρ ∧ ω' ∈ L0 ρ ∧ ∀ ωh ∈ K1 ρ, γ ρ ω' ωh < γ ρ ω ωh)

end RiskPersuasion.Binary
```

### 153. DiscountedDP_Stationary_Operators
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DiscountedDP.Stationary.supNorm`　第 0 层，15 篇，全局榜 第 141，另有 18 个文件里有副本（`supNorm`、`normInf`、`lInf`、`linfNorm`）

```lean
import Mathlib
import Definitions.Def_DiscountedDP_Stationary_Return

namespace DiscountedDP.Stationary

open MeasureTheory ProbabilityTheory

variable {S A : Type*} [MeasurableSpace S] [StandardBorelSpace S] [Nonempty S]
    [MeasurableSpace A] [StandardBorelSpace A] [Nonempty A]

/-- The sup norm on a bounded function, written as a real supremum. -/
noncomputable def supNorm (u : S → ℝ) : ℝ := ⨆ s : S, |u s|

/-- The one-step operator of a measurable decision rule, p. 230. -/
noncomputable def T (P : Problem S A) (f : {g : S → A // Measurable g})
    (u : S → ℝ) (s : S) : ℝ :=
  ∫ s', P.r (s, f.1 s, s') + P.β * u s' ∂P.q (s, f.1 s)

/-- The one-step operator for a constant action. -/
noncomputable def Ta (P : Problem S A) (a : A) (u : S → ℝ) (s : S) : ℝ :=
  ∫ s', P.r (s, a, s') + P.β * u s' ∂P.q (s, a)

/-- A rule assembled from a Markov plan's rules on a countable Borel partition. -/
def IsGenerated (π : MarkovPlan S A) (f : {g : S → A // Measurable g}) : Prop :=
  ∃ pieces : ℕ → Set S,
    (∀ n, MeasurableSet (pieces n)) ∧
    (∀ i j, i ≠ j → Disjoint (pieces i) (pieces j)) ∧
    (⋃ n, pieces n) = Set.univ ∧
    ∀ n s, s ∈ pieces n → f.1 s = (π n).1 s

/-- A Markov plan whose every decision rule is generated by `π`. -/
def IsGeneratedPlan (π π' : MarkovPlan S A) : Prop :=
  ∀ n, IsGenerated π (π' n)

/-- The operator associated with a Markov plan: pointwise supremum of its rule operators. -/
noncomputable def U (P : Problem S A) (π : MarkovPlan S A)
    (u : S → ℝ) (s : S) : ℝ :=
  ⨆ n : ℕ, T P (π n) u s

/-- Primary definition of equivalence of acts at a state, pp. 233–234. -/
def ActEquiv (P : Problem S A) (s : S) (a b : A) : Prop :=
  (∀ s', P.r (s, a, s') = P.r (s, b, s')) ∧ P.q (s, a) = P.q (s, b)

/-- Every action is represented at each state by a rule of `π`. -/
def EssCountable (P : Problem S A) (π : MarkovPlan S A) : Prop :=
  ∀ s a, ∃ n, ActEquiv P s ((π n).1 s) a

/-- On piece `n` of a countable Borel partition, the first `n+1` rules
represent every action, using Lean's zero-based stage indices. -/
def EssFinite (P : Problem S A) (π : MarkovPlan S A) : Prop :=
  ∃ pieces : ℕ → Set S,
    (∀ n, MeasurableSet (pieces n)) ∧
    (∀ i j, i ≠ j → Disjoint (pieces i) (pieces j)) ∧
    (⋃ n, pieces n) = Set.univ ∧
    ∀ n s, s ∈ pieces n → ∀ a, ∃ i ≤ n, ActEquiv P s ((π i).1 s) a

end DiscountedDP.Stationary
```

### 154. RiskFunctionals_AVaR_QuantileFunction
共 2 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RiskFunctionals.AVaR.distributionFunction`　第 0 层，10 篇，全局榜 第 142，另有 13 个文件里有副本（`cdfOf`、`distributionFunction`、`claimCDF`、`cdf`）

```lean
import Mathlib

namespace RiskFunctionals.AVaR

open MeasureTheory

/-- The distribution function `G(u) = ℙ{Y ≤ u}` (Pflug & Römisch, *Modeling, Measuring and
Managing Risk*, World Scientific 2007, p. 6, §1.2.1), written for the law `μ` of `Y`, a
measure on `ℝ` (a probability measure in every theorem that uses it). -/
noncomputable def distributionFunction (μ : Measure ℝ) (u : ℝ) : ℝ :=
  μ.real (Set.Iic u)

/-- The quantile function (1.3), `G⁻¹(p) = inf {u : G(u) ≥ p}` for `0 < p ≤ 1` (p. 6): the
left-continuous inverse of the distribution function. The book's domain `0 < p ≤ 1` is not
built in. For a probability law and `0 < p < 1` the set is nonempty and bounded below; at
`p = 1` it is empty exactly when `G < 1` everywhere (the book's `G⁻¹(1) = +∞`), and then `sInf`
returns the junk value `0`. Every theorem that evaluates it at a single point assumes that the
set is nonempty; inside an integral over `(0, α]` the point `p = 1` is a null set. -/
noncomputable def quantileFunction (μ : Measure ℝ) (p : ℝ) : ℝ :=
  sInf {u : ℝ | p ≤ distributionFunction μ u}

end RiskFunctionals.AVaR
```

### 155. KellyStochasticNetworks_Erlang
共 2 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `KellyStochasticNetworks.erlang`　第 0 层，4 篇，全局榜 第 144

```lean
import Mathlib

namespace KellyStochasticNetworks

/-- **Erlang's formula.** For a traffic intensity `ν` and `C` circuits,
`E(ν, C) = (ν ^ C / C !) / ∑ j ≤ C, ν ^ j / j !`.
This is equation (1.5) of Kelly–Yudovina, *Stochastic Networks*. -/
noncomputable def erlang (ν : ℝ) (C : ℕ) : ℝ :=
  (ν ^ C / (Nat.factorial C : ℝ)) /
    ∑ j ∈ Finset.range (C + 1), ν ^ j / (Nat.factorial j : ℝ)

/-- **The transition rates of the Erlang loss link** with `C` parallel circuits, calls arriving
as a Poisson process of rate `lam` and call holding times exponential of parameter `mu`.
The state is the number of busy circuits, so `q j (j+1) = lam` for `j < C`,
`q j (j-1) = j * mu` for `j ≥ 1`, and every other rate — including `q j j` — is zero.
These are the rates displayed on p. 18 of Kelly–Yudovina, *Stochastic Networks*. -/
noncomputable def erlangRates (lam mu : ℝ) (C : ℕ) : Fin (C + 1) → Fin (C + 1) → ℝ :=
  fun j k =>
    if (k : ℕ) = (j : ℕ) + 1 then lam
    else if (j : ℕ) = (k : ℕ) + 1 then ((j : ℕ) : ℝ) * mu
    else 0

end KellyStochasticNetworks
```

### 156. RandomGradFree_Shared_smoothing
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RandomGradFree.Shared.smoothing`　第 0 层，4 篇，全局榜 第 145

```lean
import Mathlib

namespace RandomGradFree.Shared

open MeasureTheory ProbabilityTheory

/-- Gaussian approximation (Nesterov–Spokoiny, Eq. (9)):
`f_μ(x) = E_u f(x + μ u)` with `u` a standard Gaussian vector of `E`. -/
noncomputable def smoothing {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (f : E → ℝ) (μ : ℝ) (x : E) : ℝ :=
  ∫ u, f (x + μ • u) ∂(stdGaussian E)

end RandomGradFree.Shared
```

### 157. StrategicAlloc_RRFair_Setting
共 19 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StrategicAlloc.RRFair.val`　第 0 层，3 篇，全局榜 第 148，另有 3 个文件里有副本（`val`、`setUtility`、`bval`）

```lean
import Mathlib

namespace StrategicAlloc.RRFair

variable {n m : ℕ}

/-- Additive valuation (p. 4): the value of agent `i` for a bundle `S` is the sum of her values
for the goods of `S`, `v_i(S) = ∑_{g ∈ S} v_i(g)`. -/
def val (v : Fin n → Fin m → ℝ) (i : Fin n) (S : Finset (Fin m)) : ℝ := ∑ g ∈ S, v i g

/-- A bid profile (p. 5): every agent bids a non-negative value `b_{ij} ≥ 0` for every good. -/
def IsBidProfile (b : Fin n → Fin m → ℝ) : Prop := ∀ i g, 0 ≤ b i g

/-- An allocation (p. 4): pairwise disjoint bundles covering all goods (no free disposal). -/
def IsAllocation (A : Fin n → Finset (Fin m)) : Prop :=
  Pairwise (fun i j => Disjoint (A i) (A j)) ∧ Finset.univ.biUnion A = Finset.univ

/-- Definition 2.1: `A` is envy-free (EF). -/
def IsEF (v : Fin n → Fin m → ℝ) (A : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j, val v i (A j) ≤ val v i (A i)

/-- Definition 2.1: `A` is envy-free up to one good (EF1). -/
def IsEF1 (v : Fin n → Fin m → ℝ) (A : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j, (A j).Nonempty → ∃ g ∈ A j, val v i ((A j).erase g) ≤ val v i (A i)

/-- `A` is EF from agent `i`'s perspective (Lemma 3.1, p. 7). -/
def IsEFFor (v : Fin n → Fin m → ℝ) (A : Fin n → Finset (Fin m)) (i : Fin n) : Prop :=
  ∀ j, val v i (A j) ≤ val v i (A i)

/-- `A` is EF1 from agent `i`'s perspective (Lemma 3.1, p. 7). -/
def IsEF1For (v : Fin n → Fin m → ℝ) (A : Fin n → Finset (Fin m)) (i : Fin n) : Prop :=
  ∀ j, (A j).Nonempty → ∃ g ∈ A j, val v i ((A j).erase g) ≤ val v i (A i)

/-- Definition 2.7: `b_i` is a best response to `b_{-i}` in the mechanism `mech`: no non-negative
bid vector `b'` gives agent `i` a bundle of larger true value `v_i`. -/
def IsBestResponse (mech : (Fin n → Fin m → ℝ) → (Fin n → Finset (Fin m)))
    (v : Fin n → Fin m → ℝ) (b : Fin n → Fin m → ℝ) (i : Fin n) : Prop :=
  ∀ b' : Fin m → ℝ, (∀ g, 0 ≤ b' g) →
    val v i (mech (Function.update b i b') i) ≤ val v i (mech b i)

/-- Definition 2.7: `b` is a pure Nash equilibrium (PNE) of `mech`. -/
def IsPNE (mech : (Fin n → Fin m → ℝ) → (Fin n → Finset (Fin m)))
    (v : Fin n → Fin m → ℝ) (b : Fin n → Fin m → ℝ) : Prop :=
  IsBidProfile b ∧ ∀ i, IsBestResponse mech v b i

/-- The strict ranking `≻` induced by the bid vector `c` (p. 7): goods by non-increasing bid,
equal bids in index order. `List.mergeSort` is stable and `List.finRange m` lists
`g_1, …, g_m` in index order, so ties are broken lexicographically (Mechanism 1, line 4). -/
noncomputable def rank (c : Fin m → ℝ) : List (Fin m) :=
  (List.finRange m).mergeSort (fun g h => decide (c h ≤ c g))

/-- `top l T`: the first good of the list `l` lying in `T`. -/
def top (l : List (Fin m)) (T : Finset (Fin m)) : Option (Fin m) := l.find? (· ∈ T)

/-- The agent moving at step `t` (0-based) when agent `s` moves first: `s, s+1, …, n−1, 0, 1, …`. -/
def agentAt [NeZero n] (s : Fin n) (t : ℕ) : Fin n :=
  ⟨(s.val + t) % n, Nat.mod_lt _ (NeZero.pos n)⟩

/-- The goods of `G` allocated in steps `0, …, t − 1` of Round-Robin started at agent `s`
on the goods `G`. -/
noncomputable def allocBefore [NeZero n] (s : Fin n) (G : Finset (Fin m))
    (b : Fin n → Fin m → ℝ) : ℕ → Finset (Fin m)
  | 0 => ∅
  | t + 1 => match top (rank (b (agentAt s t))) (G \ allocBefore s G b t) with
             | some g => insert g (allocBefore s G b t)
             | none => allocBefore s G b t

/-- The good allocated at step `t` (0-based). -/
noncomputable def pick [NeZero n] (s : Fin n) (G : Finset (Fin m)) (b : Fin n → Fin m → ℝ)
    (t : ℕ) : Option (Fin m) :=
  top (rank (b (agentAt s t))) (G \ allocBefore s G b t)

/-- Round-Robin started at agent `s` on the goods `G`: agent `i`'s bundle consists of the goods
picked at her steps among the first `|G|` steps. -/
noncomputable def rrFrom [NeZero n] (s : Fin n) (G : Finset (Fin m)) (b : Fin n → Fin m → ℝ) :
    Fin n → Finset (Fin m) := fun i =>
  ((Finset.range G.card).filter (fun t => agentAt s t = i)).biUnion
    (fun t => (pick s G b t).toFinset)

/-- Mechanism 1 (Round-Robin): agent 1 (= `0`) picks first, all goods are allocated. -/
```
（后面还有 23 行没有显示）

### 158. LookbackMOT_HL_Setting
共 22 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LookbackMOT.HL.callPrice`　第 0 层，3 篇，全局榜 第 149，另有 2 个文件里有副本（`Lfun`、`excessMean`、`callPrice`）

```lean
import Mathlib

namespace LookbackMOT.HL

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The Brownian setting of §2.1 (p. 4), on an arbitrary filtered probability space: `B` is a real
Brownian motion with everywhere-continuous paths, `B₀ = 0`, adapted to `ℱ`, and with increments
`B t - B s` (`s ≤ t`) independent of `ℱ s`. -/
structure IsFBrownian (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›)
    (B : ℝ≥0 → Ω → ℝ) : Prop where
  brownian : IsBrownianReal B P
  cont : ∀ ω, Continuous fun t => B t ω
  zero : ∀ ω, B 0 ω = 0
  adapted : Adapted ℱ B
  indep : ∀ s t : ℝ≥0, s ≤ t →
    Indep (ℱ s) (MeasurableSpace.comap (fun ω => B t ω - B s ω) inferInstance) P

/-- The process started at `x`: `X^x_t = x + B_t` (p. 10, (3.3)); `X = shift X₀ B` (p. 4). -/
def shift (x : ℝ) (B : ℝ≥0 → Ω → ℝ) : ℝ≥0 → Ω → ℝ := fun t ω => x + B t ω

/-- The running maximum `X*_τ = max_{t ≤ τ} X_t` (p. 10, (3.1)); with `τ ≡ t` it is `X*_t`. -/
noncomputable def runMaxUpTo (X : ℝ≥0 → Ω → ℝ) (τ : Ω → WithTop ℝ≥0) (ω : Ω) : ℝ :=
  ⨆ s : {s : ℝ≥0 // (s : WithTop ℝ≥0) ≤ τ ω}, X s ω

/-- `τ ∈ 𝒯_∞` (p. 10): `τ` is an `ℱ`-stopping time, a.s. finite, and the stopped process
`(X_{t∧τ})_{t ≥ 0}` is a uniformly integrable martingale. -/
def IsUIStop (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›)
    (X : ℝ≥0 → Ω → ℝ) (τ : Ω → WithTop ℝ≥0) : Prop :=
  IsStoppingTime ℱ τ ∧ (∀ᵐ ω ∂P, τ ω ≠ ⊤) ∧
    Martingale (stoppedProcess X τ) ℱ P ∧ UniformIntegrable (stoppedProcess X τ) 1 P

/-- The expectation of a payoff in `EReal`: `E[φ⁺] − E[φ⁻]`, which is `⊥` when both parts are
infinite (`⊤ − ⊤ = ⊥` in `EReal`). -/
noncomputable def expect (P : Measure Ω) (φ : Ω → ℝ) : EReal :=
  ((∫⁻ ω, ENNReal.ofReal (φ ω) ∂P : ℝ≥0∞) : EReal) -
    ((∫⁻ ω, ENNReal.ofReal (-φ ω) ∂P : ℝ≥0∞) : EReal)

/-- The value of the stopping problem started at `(x, m) ∈ Δ` (Proposition 3.1, p. 10):
`u^λ(x, m) = sup_{τ ∈ 𝒯_∞} E[g(M^{x,m}_τ) − λ(X^x_τ)]` with `M^{x,m}_τ = m ∨ max_{t ≤ τ} X^x_t`. -/
noncomputable def stopValue (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›)
    (B : ℝ≥0 → Ω → ℝ) (g lam : ℝ → ℝ) (x m : ℝ) : EReal :=
  ⨆ τ : Ω → WithTop ℝ≥0, ⨆ (_ : IsUIStop P ℱ (shift x B) τ),
    expect P (fun ω => g (max m (runMaxUpTo (shift x B) τ ω)) -
      lam (stoppedValue (shift x B) τ ω))

/-- `J(λ, τ) = E[g(X*_τ) − λ(X_τ)]` (p. 11), with `X = X₀ + B`. -/
noncomputable def J (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (X₀ : ℝ) (g lam : ℝ → ℝ)
    (τ : Ω → WithTop ℝ≥0) : EReal :=
  expect P (fun ω => g (runMaxUpTo (shift X₀ B) τ ω) - lam (stoppedValue (shift X₀ B) τ ω))

/-- `λ ∈ Λ^μ_0` (3.8): `λ` is measurable, `μ`-integrable, and
`sup_{τ ∈ 𝒯_∞} E[λ(X_τ)⁻] < ∞`. -/
def InLambda0 (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›) (B : ℝ≥0 → Ω → ℝ)
    (X₀ : ℝ) (μ : Measure ℝ) (lam : ℝ → ℝ) : Prop :=
  Measurable lam ∧ Integrable lam μ ∧
    (⨆ τ : Ω → WithTop ℝ≥0, ⨆ (_ : IsUIStop P ℱ (shift X₀ B) τ),
      ∫⁻ ω, ENNReal.ofReal (-(lam (stoppedValue (shift X₀ B) τ ω))) ∂P) < ⊤

/-- `λ ∈ Λ̂^μ_0` (3.16): `λ ∈ Λ^μ_0` and `λ` is convex. -/
def InLambda0Hat (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›) (B : ℝ≥0 → Ω → ℝ)
    (X₀ : ℝ) (μ : Measure ℝ) (lam : ℝ → ℝ) : Prop :=
  InLambda0 P ℱ B X₀ μ lam ∧ ConvexOn ℝ Set.univ lam

/-- The reduced problem (3.7): `U^μ(ξ) = inf_{λ ∈ Λ^μ_0} {μ(λ) + u^λ(X₀, X₀)}`. -/
noncomputable def U (P : Measure Ω) (ℱ : Filtration ℝ≥0 ‹MeasurableSpace Ω›) (B : ℝ≥0 → Ω → ℝ)
    (X₀ : ℝ) (μ : Measure ℝ) (g : ℝ → ℝ) : EReal :=
  ⨅ lam : ℝ → ℝ, ⨅ (_ : InLambda0 P ℱ B X₀ μ lam),
    ((∫ x, lam x ∂μ : ℝ) : EReal) + stopValue P ℱ B g lam X₀ X₀

/-- The call price `c(x) = ∫ (y − x)⁺ μ(dy)` (Remark 3.1, (3.25)). -/
noncomputable def callPrice (μ : Measure ℝ) (x : ℝ) : ℝ := ∫ y, max (y - x) 0 ∂μ

/-- `c₀(x) = (X₀ − x)⁺` (3.25). -/
noncomputable def c0 (X₀ x : ℝ) : ℝ := max (X₀ - x) 0

/-- `φ(x, m) = (c(x) − c₀(x) 1_{m < X₀}) / (m − x)` (3.25). -/
```
（后面还有 63 行没有显示）

### 159. CaiCandesShen_Convergence_Basic
共 7 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `CaiCandesShen.Convergence.nuclearNorm`　第 0 层，6 篇，全局榜 第 150，另有 3 个文件里有副本（`nuclearNorm`）

```lean
import Mathlib

namespace CaiCandesShen.Convergence

open Matrix

/-- Real `n₁ × n₂` matrices, the ambient space `ℝ^{n₁×n₂}` of the paper. -/
abbrev Mat (n₁ n₂ : ℕ) := Matrix (Fin n₁) (Fin n₂) ℝ

/-- The standard inner product `⟨X, Y⟩ = trace(X* Y) = ∑_{i,j} X_ij Y_ij` (§1.4, p. 1959). -/
def frobInner {n₁ n₂ : ℕ} (X Y : Mat n₁ n₂) : ℝ :=
  ∑ i, ∑ j, X i j * Y i j

/-- The Frobenius norm `‖X‖_F = √⟨X, X⟩` (§1.4, p. 1959). -/
noncomputable def frobNorm {n₁ n₂ : ℕ} (X : Mat n₁ n₂) : ℝ :=
  Real.sqrt (frobInner X X)

/-- The nuclear norm `‖X‖_*`: the sum of the singular values of `X`, where `X` is viewed as the
linear map `ℝ^{n₂} → ℝ^{n₁}` between Euclidean spaces (§1.4, p. 1959). -/
noncomputable def nuclearNorm {n₁ n₂ : ℕ} (X : Mat n₁ n₂) : ℝ :=
  (Matrix.toEuclideanLin X).singularValues.sum (fun _ s => s)

/-- The objective `f_τ(X) = τ ‖X‖_* + ½ ‖X‖_F²` (§2.4, p. 1963; §3.1, p. 1964). -/
noncomputable def fτ {n₁ n₂ : ℕ} (τ : ℝ) (X : Mat n₁ n₂) : ℝ :=
  τ * nuclearNorm X + 1 / 2 * frobNorm X ^ 2

/-- The sampling projector `P_Ω`: the `(i, j)` entry of `P_Ω(X)` is `X_ij` if `(i, j) ∈ Ω` and
zero otherwise (§1.2, p. 1958). -/
def projΩ {n₁ n₂ : ℕ} (Ω : Finset (Fin n₁ × Fin n₂)) (X : Mat n₁ n₂) : Mat n₁ n₂ :=
  fun i j => if (i, j) ∈ Ω then X i j else 0

/-- `Z` is a subgradient of `f` at `X₀`, `Z ∈ ∂f(X₀)`, if `f(X) ≥ f(X₀) + ⟨Z, X - X₀⟩` for all `X`
(eq. (2.4), p. 1960). -/
def IsSubgradient {n₁ n₂ : ℕ} (f : Mat n₁ n₂ → ℝ) (X₀ Z : Mat n₁ n₂) : Prop :=
  ∀ X, f X₀ + frobInner Z (X - X₀) ≤ f X

end CaiCandesShen.Convergence
```

### 160. TTSABilevel_SC_Setting
共 25 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TTSABilevel.SC.Lyconst`　第 0 层，15 篇，全局榜 第 151，另有 15 个文件里有副本（`kappa`、`kappa0`、`depositRate`、`xi`）

```lean
import Mathlib
import Definitions.Def_SpectralProjGrad_Shared_IsProjOnto

open MeasureTheory
open scoped BigOperators

namespace TTSABilevel.SC

noncomputable section

abbrev E1 (d : ℕ) := EuclideanSpace ℝ (Fin d)
abbrev E2 (d : ℕ) := EuclideanSpace ℝ (Fin d)

def gradX {d1 d2 : ℕ} (f : E1 d1 → E2 d2 → ℝ) (x : E1 d1) (y : E2 d2) : E1 d1 :=
  gradient (fun x' => f x' y) x

def gradY {d1 d2 : ℕ} (f : E1 d1 → E2 d2 → ℝ) (x : E1 d1) (y : E2 d2) : E2 d2 :=
  gradient (fun y' => f x y') y

def hessYY {d1 d2 : ℕ} (g : E1 d1 → E2 d2 → ℝ) (x : E1 d1) (y : E2 d2) :
    E2 d2 →L[ℝ] E2 d2 :=
  fderiv ℝ (fun y' => gradY g x y') y

def hessXY {d1 d2 : ℕ} (g : E1 d1 → E2 d2 → ℝ) (x : E1 d1) (y : E2 d2) :
    E2 d2 →L[ℝ] E1 d1 :=
  fderiv ℝ (fun y' => gradX g x y') y

def surr {d1 d2 : ℕ} (f g : E1 d1 → E2 d2 → ℝ) (x : E1 d1) (y : E2 d2) : E1 d1 :=
  gradX f x y - hessXY g x y (Ring.inverse (hessYY g x y) (gradY f x y))

def IsInnerSol {d1 d2 : ℕ} (g : E1 d1 → E2 d2 → ℝ) (X : Set (E1 d1))
    (ystar : E1 d1 → E2 d2) : Prop :=
  ∀ x ∈ X, ∀ y, g x (ystar x) ≤ g x y

def ell {d1 d2 : ℕ} (f : E1 d1 → E2 d2 → ℝ) (ystar : E1 d1 → E2 d2)
    (x : E1 d1) : ℝ := f x (ystar x)

def gradEll {d1 d2 : ℕ} (f g : E1 d1 → E2 d2 → ℝ) (ystar : E1 d1 → E2 d2)
    (x : E1 d1) : E1 d1 := surr f g x (ystar x)

structure Asm1 {d1 d2 : ℕ} (f : E1 d1 → E2 d2 → ℝ) (X : Set (E1 d1))
    (Lfx Lfy Lfybar Cfy : ℝ) : Prop where
  Lfx_nonneg : 0 ≤ Lfx
  Lfy_nonneg : 0 ≤ Lfy
  Lfybar_nonneg : 0 ≤ Lfybar
  Cfy_pos : 0 < Cfy
  gradX_lipschitz_y : ∀ x y y', ‖gradX f x y - gradX f x y'‖ ≤ Lfx * ‖y - y'‖
  gradY_lipschitz_y : ∀ x y y', ‖gradY f x y - gradY f x y'‖ ≤ Lfy * ‖y - y'‖
  gradY_lipschitz_x : ∀ y, ∀ x ∈ X, ∀ x' ∈ X,
    ‖gradY f x y - gradY f x' y‖ ≤ Lfybar * ‖x - x'‖
  gradY_bounded : ∀ x ∈ X, ∀ y, ‖gradY f x y‖ ≤ Cfy

structure Asm2 {d1 d2 : ℕ} (g : E1 d1 → E2 d2 → ℝ) (X : Set (E1 d1))
    (Lg μg Lgxy Lgyy Lgxybar Lgyybar Cgxy : ℝ) : Prop where
  smooth : ContDiff ℝ 2 (Function.uncurry g)
  Lg_nonneg : 0 ≤ Lg
  μg_pos : 0 < μg
  Lgxy_pos : 0 < Lgxy
  Lgyy_pos : 0 < Lgyy
  Lgxybar_pos : 0 < Lgxybar
  Lgyybar_pos : 0 < Lgyybar
  Cgxy_pos : 0 < Cgxy
  gradY_lipschitz_y : ∀ x ∈ X, ∀ y y', ‖gradY g x y - gradY g x y'‖ ≤ Lg * ‖y - y'‖
  strong_convex : ∀ x ∈ X, StrongConvexOn Set.univ μg (g x)
  hessXY_lipschitz_y : ∀ x ∈ X, ∀ y y', ‖hessXY g x y - hessXY g x y'‖ ≤ Lgxy * ‖y - y'‖
  hessYY_lipschitz_y : ∀ x ∈ X, ∀ y y', ‖hessYY g x y - hessYY g x y'‖ ≤ Lgyy * ‖y - y'‖
  hessXY_lipschitz_x : ∀ y, ∀ x ∈ X, ∀ x' ∈ X,
    ‖hessXY g x y - hessXY g x' y‖ ≤ Lgxybar * ‖x - x'‖
  hessYY_lipschitz_x : ∀ y, ∀ x ∈ X, ∀ x' ∈ X,
    ‖hessYY g x y - hessYY g x' y‖ ≤ Lgyybar * ‖x - x'‖
  hessXY_bounded : ∀ x ∈ X, ∀ y, ‖hessXY g x y‖ ≤ Cgxy

def WeaklyConvexWith {d1 : ℕ} (X : Set (E1 d1)) (v : E1 d1 → ℝ)
    (D : E1 d1 → E1 d1) (μ : ℝ) : Prop :=
  ∀ w ∈ X, ∀ z ∈ X, v z + inner ℝ (D z) (w - z) + μ * ‖w - z‖ ^ 2 ≤ v w

def Lconst (Lfx Lfy Cgxy μg Cfy Lgxy Lgyy : ℝ) : ℝ :=
  Lfx + Lfy * Cgxy / μg + Cfy * (Lgxy / μg + Lgyy * Cgxy / μg ^ 2)

def Lyconst (Cgxy μg : ℝ) : ℝ := Cgxy / μg
```
（后面还有 70 行没有显示）

### 161. FirstOrderOpt_ConvexTheory_normalCone
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FirstOrderOpt.ConvexTheory.normalCone`　第 0 层，11 篇，全局榜 第 152，另有 5 个文件里有副本（`normalCone`）

```lean
import Mathlib

namespace FirstOrderOpt.ConvexTheory

open scoped RealInnerProductSpace

/-- The normal cone of a set `X` at a point `x`: the vectors `w` with `⟪w, y - x⟫ ≤ 0`
for every `y ∈ X`. This is Lan's `N_X(x)`, defined via (2.2.14) as the subdifferential of the
indicator function of `X` at `x`. -/
def normalCone {n : ℕ} (X : Set (EuclideanSpace ℝ (Fin n))) (x : EuclideanSpace ℝ (Fin n)) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {w | ∀ y ∈ X, ⟪w, y - x⟫ ≤ 0}

end FirstOrderOpt.ConvexTheory
```

### 162. DigitalPrivacy_Strategy_Setting
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DigitalPrivacy.Strategy.Standing`　第 0 层，4 篇，全局榜 第 154，另有 3 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace DigitalPrivacy.Strategy

/-! Fainmesser, Galeotti, Momot, *Digital Privacy*, author manuscript (This Draft: April 2022;
SSRN 3459274), §2–§4 and App. A.1–A.2. Parameters: network effect `β`, users' benefit from stored
data `ρ`, unit cost of protection `ψ`, data-driven revenue share `P`. A data strategy is a pair
`(ξ, C)`: the fraction `ξ` of activity stored and the protection level `C`. -/

/-- Equilibrium average user activity `ā*(ξ, C)`, display (3), p. 10:
`ā*(ξ, C) = C(1 + ρξ) / (C(1 − β) + ξ²)`. At `ξ = 0` the value is `1/(1 − β)` for every `C`,
the users' best reply when nothing is stored (App. A.2–A.3: `π₀ = (1−P)/(1−β)`,
`ā_c = 1/(1−β)`); this agrees with (3) for every `C > 0` and fixes the `0/0` of (3) at `(0, 0)`. -/
noncomputable def abar (β ρ ξ C : ℝ) : ℝ :=
  if ξ = 0 then 1 / (1 - β) else C * (1 + ρ * ξ) / (C * (1 - β) + ξ ^ 2)

/-- Equilibrium mass of active adversaries `ω*(ξ, C) = ξ ā*(ξ, C) / C`, display (3), p. 10. -/
noncomputable def omegaStar (β ρ ξ C : ℝ) : ℝ :=
  ξ * abar β ρ ξ C / C

/-- Consumer surplus `CS(ξ, C) = ā*(ξ, C)² / 2`, display (4), p. 10. -/
noncomputable def CS (β ρ ξ C : ℝ) : ℝ :=
  abar β ρ ξ C ^ 2 / 2

/-- The business's profit `Π(ξ, C) = (1 − P) ā* + P ξ ā* − ψ C`, display (2), p. 8. -/
noncomputable def profit (β ρ ψ P ξ C : ℝ) : ℝ :=
  (1 - P) * abar β ρ ξ C + P * (ξ * abar β ρ ξ C) - ψ * C

/-- Feasible data strategies: `ξ ∈ [0, 1]` and `C ≥ 0` (§2.3, p. 8). -/
def Feasible (ξ C : ℝ) : Prop :=
  ξ ∈ Set.Icc (0 : ℝ) 1 ∧ 0 ≤ C

/-- `(ξ, C)` is a business optimum: a feasible strategy maximizing `Π` over all feasible
strategies. -/
def IsBusinessOpt (β ρ ψ P ξ C : ℝ) : Prop :=
  Feasible ξ C ∧ ∀ ξ' C' : ℝ, Feasible ξ' C' → profit β ρ ψ P ξ' C' ≤ profit β ρ ψ P ξ C

/-- User utility (1), p. 7, of a user choosing activity `a` when average activity is `ā`, the
mass of active adversaries is `ω` and the stored fraction is `ξ`:
`U(a, ā) = a − a²/2 + β a ā + (ρ − ω) a ξ`. -/
noncomputable def userUtil (β ρ ξ ω ā a : ℝ) : ℝ :=
  a - a ^ 2 / 2 + β * a * ā + (ρ - ω) * a * ξ

/-- Symmetric equilibrium `(ā, ω)` of the users–adversaries subgame for a fixed data strategy
`(ξ, C)` (§2.1–§2.2 and App. A.1): the common activity `ā ≥ 0` is a best reply over `a ≥ 0` of
every (homogeneous) user to average activity `ā` and adversary mass `ω`, and `ω = ξ ā / C` is the
mass of adversaries with `γ C ≤ ā ξ` (`γ` uniform on `[0, M]`, `M → ∞`). -/
def IsSubgameEq (β ρ ξ C ā ω : ℝ) : Prop :=
  0 ≤ ā ∧ (∀ a : ℝ, 0 ≤ a → userUtil β ρ ξ ω ā a ≤ userUtil β ρ ξ ω ā ā) ∧ ω = ξ * ā / C

/-- `C_h(ξ) = (1/(1−β)) (−ξ² + ξ √((1/ψ)(1 + ρξ)(1 − P + Pξ)))`, Lemma 1, p. 29. -/
noncomputable def Ch (β ρ ψ P ξ : ℝ) : ℝ :=
  (1 / (1 - β)) * (-ξ ^ 2 + ξ * √((1 / ψ) * (1 + ρ * ξ) * (1 - P + P * ξ)))

/-- `κ(C) = (1 − P − PρC(1−β)) / (P + (1−P)ρ)`, Lemma 2, p. 29. -/
noncomputable def kappa (β ρ P C : ℝ) : ℝ :=
  (1 - P - P * ρ * C * (1 - β)) / (P + (1 - P) * ρ)

/-- `C_l = (1/(1−β)) (2 + ρ − P(1+ρ)) / (P + ρ + Pρ)`, Lemma 2, p. 29. -/
noncomputable def Cl (β ρ P : ℝ) : ℝ :=
  (1 / (1 - β)) * (2 + ρ - P * (1 + ρ)) / (P + ρ + P * ρ)

/-- Lemma 2's interior data collection `−κ(C) + √(κ(C)² + C(1−β))`, p. 29. -/
noncomputable def xiBR (β ρ P C : ℝ) : ℝ :=
  -kappa β ρ P C + √(kappa β ρ P C ^ 2 + C * (1 - β))

/-- The threshold `ψ_L = (P + ρ + Pρ)² / (4(1+ρ))`, App. A.2, p. 30. (The other threshold
`ψ_H = (P + (1−P)ρ)² / (4(1−P))` is used only through the condition
`(P + (1−P)ρ)² ≤ 4(1−P)ψ`, i.e. `ψ ≥ ψ_H`, with `ψ_H = +∞` at `P = 1`.) -/
noncomputable def psiL (ρ P : ℝ) : ℝ :=
  (P + ρ + P * ρ) ^ 2 / (4 * (1 + ρ))

/-- The interior root `ξ_i = (1/(2Pρ)) (−(1−P)ρ − P + |P − (1−P)ρ| √(ψ/(ψ − Pρ)))`,
App. A.2, p. 30; meaningful for `ψ > Pρ`. -/
noncomputable def xiI (ρ ψ P : ℝ) : ℝ :=
  (1 / (2 * P * ρ)) * (-(1 - P) * ρ - P + |P - (1 - P) * ρ| * √(ψ / (ψ - P * ρ)))

/-- `ξ*` of display (5), p. 11. For `ψ ≤ Pρ` the printed root `√(ψ / max{0, ψ − Pρ})` is `+∞`,
which (App. A.2, p. 31) "guarantees that ξ* = 1 is chosen"; that branch is written out. Otherwise
`ξ* = max{0, min{1, ξ_i}}`. -/
```
（后面还有 18 行没有显示）

### 163. DiscreteConvex_NetworkFlowsC_SupportedOnR
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DiscreteConvex.NetworkFlowsC.SupportedOnR`　第 0 层，3 篇，全局榜 第 156，另有 2 个文件里有副本（`SupportedOn`、`SupportedOnR`、`HasSupport`）

```lean
import Mathlib

namespace DiscreteConvex.NetworkFlowsC

open Classical
open scoped Pointwise
variable {V A : Type*} [Fintype V] [Fintype A] [DecidableEq V] [DecidableEq A]
def SupportedOnR (S : Finset V) (x : V → ℝ) : Prop := ∀ v, v ∉ S → x v = 0

end DiscreteConvex.NetworkFlowsC
```

### 164. RobertsonSeymour1986_GM5_IsPlanar
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RobertsonSeymour1986.GM5.IsPlanar`　第 0 层，5 篇，全局榜 第 157，另有 2 个文件里有副本（`IsPlanar`）

```lean
import Mathlib
import Definitions.Def_RobertsonSeymour1986_GM5_PlaneDrawing

namespace RobertsonSeymour1986.GM5

/-- `H` is planar: it has a crossing-free drawing in the real plane by simple arcs.

Hypothesis of Robertson–Seymour, Graph Minors. V. Excluding a Planar Graph, J. Combin. Theory
Ser. B 41 (1986), (1.5) p. 93 (PDF p. 2), (2.1) p. 95 (PDF p. 4) and Sect. 2, p. 94 (PDF p. 3).

**Formalization Note** Mirrors the published `FourColor.IsPlanar := Nonempty (FourColor.PlaneDrawing G)`
(definition `FourColor_PlaneDrawing`, id `e7e035ad-264f-4baf-9cbf-7b80bd9c828c`), which lives in
another Mathlib environment and cannot be imported here. -/
def IsPlanar {V : Type} (G : SimpleGraph V) : Prop :=
  Nonempty (PlaneDrawing G)

end RobertsonSeymour1986.GM5
```

### 165. RobustDP_ChiSquare_RelEntropy
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RobustDP.ChiSquare.relEntropy`　第 0 层，10 篇，全局榜 第 159，另有 11 个文件里有副本（`relEntropy`、`kl`、`klObj`、`RelativeEntropy`）

```lean
import Mathlib

namespace RobustDP.ChiSquare

/-- The relative entropy (35) `D(p‖q) = ∑_{s ∈ S} p(s) log(p(s)/q(s))`, natural logarithm
(Iyengar, TR-2002-07, pp. 16 and 18). With Mathlib's `Real.log 0 = 0`, a coordinate with
`p(s) = 0` contributes `0`, the convention `0 log 0 = 0`. It is used only with `q(s) > 0`. -/
noncomputable def relEntropy {S : Type*} [Fintype S] (p q : S → ℝ) : ℝ :=
  ∑ s, p s * Real.log (p s / q s)

end RobustDP.ChiSquare
```

### 166. UnknownLoads_Coxian_Model
共 21 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `UnknownLoads.Coxian.total`　第 0 层，9 篇，全局榜 第 161，另有 10 个文件里有副本（`numHalfEdges`、`S`、`totalPop`、`effArms`）

```lean
import Mathlib

namespace UnknownLoads.Coxian

/-! Goldsztajn, Borst & van Leeuwaarden, *Learning and balancing unknown loads in large-scale
systems*, arXiv:2012.10142v3, §2.1 (p. 8), §2.2.1 (p. 10), §3 (pp. 12–14), §6 (pp. 37–42).
Standing data of the Coxian scenario: constant arrival rate `λ` per server pool, Coxian service
times with `r` phases, the integral parameter `Δ`, occupancy profiles and states, the masses (7)
and (22), the residual survival functions `G_m` and the fluid function (3).

Phases are indexed by `Fin r`: the paper's phase `m ∈ {1, …, r}` is index `m - 1`. -/

open MeasureTheory Filter Topology

/-- The standing data of §3 and §6 (constant arrival rate, Coxian service, basic learning).
* `r ≥ 1` phases; phase `m` lasts an exponential time of rate `μ m > 0`;
* after phase `m` a task moves to phase `m + 1` w.p. `p m`, leaves w.p. `1 - p m`; `p_r = 0` and
  `p m ∈ (0, 1)` for `m ≠ r` (p. 13);
* constant arrival rate `lam ≥ 0` per server pool (§4.2, "λ is constant over time");
* the integral parameter `Δ ≥ 1` of the dispatching rule (p. 8);
* a fixed enumeration `enum : ℕ ≃ ℕ^r` of the occupancy profiles, `ν_i = enum i` (p. 37). -/
structure Params where
  r : ℕ
  r_pos : 0 < r
  μ : Fin r → ℝ
  μ_pos : ∀ m, 0 < μ m
  p : Fin r → ℝ
  p_last : ∀ m : Fin r, m.val + 1 = r → p m = 0
  p_mem : ∀ m : Fin r, m.val + 1 ≠ r → 0 < p m ∧ p m < 1
  lam : ℝ
  lam_nonneg : 0 ≤ lam
  Δ : ℕ
  Δ_pos : 1 ≤ Δ
  enum : ℕ ≃ (Fin r → ℕ)

/-- An occupancy profile `ν ∈ ℕ^r`: `ν m` tasks in phase `m` (p. 37). -/
abbrev Profile (r : ℕ) := Fin r → ℕ

/-- `Σ ν = ν(1) + ⋯ + ν(r)`, the total number of tasks of a pool with profile `ν`. -/
def total {r : ℕ} (ν : Profile r) : ℕ := ∑ m, ν m

/-- The finite set of profiles with strictly fewer than `i` tasks in total. -/
def lowProfiles (r i : ℕ) : Finset (Profile r) :=
  (Fintype.piFinset fun _ : Fin r => Finset.range i).filter (fun ν => total ν < i)

/-- Membership in `S = {s ∈ [0,1]^{ℕ^r} : Σ_ν s(ν) = 1}` (p. 13). -/
def InS {r : ℕ} (s : Profile r → ℝ) : Prop :=
  (∀ ν, 0 ≤ s ν ∧ s ν ≤ 1) ∧ HasSum s 1

/-- `q(i) = Σ_{Σν ≥ i} s(ν)`, the fraction of pools with at least `i` tasks (eq. (1), p. 13),
written as `1 - Σ_{Σν < i} s(ν)` (a finite sum); the two agree on `S`. -/
def qOf {r : ℕ} (s : Profile r → ℝ) (i : ℕ) : ℝ :=
  1 - ∑ ν ∈ lowProfiles r i, s ν

/-- `⌊x⌋_Δ := max {kΔ : kΔ ≤ x, k ∈ ℤ}` (p. 10). -/
noncomputable def floorDelta (Δ : ℕ) (x : ℝ) : ℤ := (Δ : ℤ) * ⌊x / (Δ : ℝ)⌋

/-- The mean service time `1/μ = Σ_{i=1}^r (1 - p_i)(Π_{j<i} p_j) Σ_{k ≤ i} 1/μ_k` (p. 13). -/
noncomputable def meanService (P : Params) : ℝ :=
  ∑ i : Fin P.r, (1 - P.p i) * (∏ j ∈ Finset.univ.filter (fun j : Fin P.r => j < i), P.p j) *
    ∑ k ∈ Finset.univ.filter (fun k : Fin P.r => k ≤ i), 1 / P.μ k

/-- The offered load per server pool `ρ = λ/μ` (pp. 8, 13). -/
noncomputable def rho (P : Params) : ℝ := P.lam * meanService P

/-- `⌊ρ⌋_Δ` as a natural number (it is `≥ 0` because `ρ ≥ 0`). -/
noncomputable def ellStar (P : Params) : ℕ := (floorDelta P.Δ (rho P)).toNat

/-- `η := min {(1 - p_m) μ_m : 1 ≤ m ≤ r}` (p. 42). -/
noncomputable def eta (P : Params) : ℝ :=
  Finset.univ.inf' ⟨⟨0, P.r_pos⟩, Finset.mem_univ _⟩ (fun m : Fin P.r => (1 - P.p m) * P.μ m)

/-- The first phase (paper's phase 1). -/
def firstPhase (P : Params) : Fin P.r := ⟨0, P.r_pos⟩

/-- The sub-generator of the Coxian phase process: `Q m m = -μ_m`, `Q m (m+1) = p_m μ_m`. -/
noncomputable def subGenerator (P : Params) : Matrix (Fin P.r) (Fin P.r) ℝ :=
  fun m m' => if m' = m then -P.μ m else if m'.val = m.val + 1 then P.p m * P.μ m else 0

/-- `G_m(t)`, the complementary cumulative distribution function of the residual service time of
```
（后面还有 36 行没有显示）

### 167. VBSDP_Duality_lmi
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VBSDP.Duality.lmi`　第 0 层，5 篇，全局榜 第 164，另有 2 个文件里有副本（`Aff`、`kronAγ`、`lmi`）

```lean
import Mathlib

namespace VBSDP.Duality

def lmi {m n : ℕ} (F₀ : Matrix (Fin n) (Fin n) ℝ) (F : Fin m → Matrix (Fin n) (Fin n) ℝ)
    (x : Fin m → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  F₀ + ∑ i, x i • F i

end VBSDP.Duality
```

### 168. ActiveConstraints
共 6 个声明，4 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LinearOptimization.LinearConstraint`　第 0 层，9 篇，全局榜 第 165

```lean
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Real.Basic

/-!
Linear constraint systems and active constraints.

Source: Bertsimas & Tsitsiklis, *Introduction to Linear Optimization*,
Athena Scientific 1997, §2.2 pp. 47–48: a polyhedron `P ⊆ ℝⁿ` defined in
terms of linear equality and inequality constraints
`aᵢ'x ≥ bᵢ (i ∈ M₁)`, `aᵢ'x ≤ bᵢ (i ∈ M₂)`, `aᵢ'x = bᵢ (i ∈ M₃)`,
and **Definition 2.8 (p. 48)**: if a vector `x*` satisfies `aᵢ'x* = bᵢ` for
some `i` in `M₁`, `M₂`, or `M₃`, the corresponding constraint is *active*
(or *binding*) at `x*`.

Design (see CLAUDE.md): the mixed system is a finite family of tagged
constraints, indexed by an arbitrary `Fintype` so that general-form
(`Ax ≥ b`) and standard-form (`Ax = b, x ≥ 0`) systems are instances of the
same notion — the notions of basic solution (Definition 2.9) are
*representation-dependent*, as the book stresses after Definition 2.9, so
the constraint data (not just the solution set) must be part of the
encoding.
-/

open Matrix

namespace LinearOptimization

/-- The relation carried by one linear constraint: `≥`, `≤`, or `=`
(the book's index sets `M₁`, `M₂`, `M₃`, §2.2 p. 47). -/
inductive ConstraintRel : Type
  | ge : ConstraintRel
  | le : ConstraintRel
  | eq : ConstraintRel
deriving DecidableEq

/-- One linear constraint `a'x ⋈ b` on `ℝⁿ` (B&T §2.2 p. 47: each `aᵢ` is a
vector in `ℝⁿ` and each `bᵢ` is a scalar). -/
structure LinearConstraint (n : ℕ) : Type where
  a : Fin n → ℝ
  b : ℝ
  rel : ConstraintRel

/-- `x` satisfies the constraint `c`. -/
def LinearConstraint.IsSatisfiedAt {n : ℕ} (c : LinearConstraint n)
    (x : Fin n → ℝ) : Prop :=
  match c.rel with
  | .ge => c.b ≤ c.a ⬝ᵥ x
  | .le => c.a ⬝ᵥ x ≤ c.b
  | .eq => c.a ⬝ᵥ x = c.b

/-- **B&T Definition 2.8 (p. 48).** The constraint `c` is *active* (binding)
at `x*` if `a'x* = b` — regardless of whether `c` is an inequality or an
equality constraint. -/
def LinearConstraint.IsActiveAt {n : ℕ} (c : LinearConstraint n)
    (x : Fin n → ℝ) : Prop :=
  c.a ⬝ᵥ x = c.b

/-- The solution set of a finite family of linear constraints — a polyhedron
presented by the mixed system (B&T §2.2 p. 47). -/
def constraintSet {ι : Type} {n : ℕ} (C : ι → LinearConstraint n) :
    Set (Fin n → ℝ) :=
  {x | ∀ i, (C i).IsSatisfiedAt x}

/-- The general-form system `Ax ≥ b` (B&T Definition 2.1) as a constraint
family. -/
def generalFormSystem {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) : Fin m → LinearConstraint n :=
  fun i => ⟨A i, b i, .ge⟩

/-- The standard-form system `Ax = b, x ≥ 0` (B&T §2.1) as a constraint
family: `m` equality constraints followed by the `n` nonnegativity
constraints `xⱼ ≥ 0` (whose constraint vector is the coordinate vector
`eⱼ`). -/
def stdFormSystem {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) : (Fin m ⊕ Fin n) → LinearConstraint n :=
  fun i => match i with
  | .inl i => ⟨A i, b i, .eq⟩
  | .inr j => ⟨Pi.single j 1, 0, .ge⟩

end LinearOptimization
```

### 169. StructEstMDP_FiniteTime_Setting
共 26 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StructEstMDP.FiniteTime.entropy`　第 0 层，3 篇，全局榜 第 166，另有 2 个文件里有副本（`entropy`）

```lean
import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_IsTransitionKernel
import Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy
import Definitions.Def_FoundationsML_ReinforcementLearning_InducedTransition
import Definitions.Def_FoundationsML_ReinforcementLearning_OccupationDist
import Definitions.Def_FoundationsML_ReinforcementLearning_PolicyValue

namespace StructEstMDP.FiniteTime

open FoundationsML.ReinforcementLearning MeasureTheory

/-! # The entropy-regularized MDP, the surrogate likelihood and the ML-IRL run

Zeng, Hong and Garcia, *Structural Estimation of Markov Decision Processes in High-Dimensional
State Space with Finite-Time Guarantees*, arXiv:2210.01282v3, §2–§5 (pp. 3–12) and p. 23.

The MDP is finite: `S` and `A` are finite types, `P s a s'` is `P(s'|s,a)`, a policy is
`π : S → A → ℝ` with `π s a = π(a|s)`, and the reward parameter lives in
`ℝᵖ = EuclideanSpace ℝ (Fin p)`. -/

/-- A probability distribution on a finite type (the initial distribution `ρ`, p. 5). -/
def IsDist {X : Type*} [Fintype X] (μ : X → ℝ) : Prop :=
  (∀ x, 0 ≤ μ x) ∧ ∑ x, μ x = 1

/-- Shannon entropy `H(q) = −∑ₐ q(a) log q(a)` (p. 5), with `0 log 0 = 0`. -/
noncomputable def entropy {A : Type*} [Fintype A] (q : A → ℝ) : ℝ :=
  ∑ a, Real.negMulLog (q a)

/-- The entropy-regularized reward `r(s,a;θ) + H(π(·|s))` of (14a), p. 9. -/
noncomputable def softReward {S A : Type*} [Fintype A] {p : ℕ}
    (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ) (θ : EuclideanSpace ℝ (Fin p))
    (π : S → A → ℝ) : S → A → ℝ :=
  fun s a => r s a θ + entropy (π s)

/-- Soft value of the pair `(θ, π)`, (14a), p. 9:
`V(s) = E_{τ∼π}[∑_{t≥0} γᵗ (r(s_t,a_t;θ) + H(π(·|s_t))) | s₀ = s]`. -/
noncomputable def softV {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
    (θ : EuclideanSpace ℝ (Fin p)) (π : S → A → ℝ) (s : S) : ℝ :=
  PolicyValue π P (softReward r θ π) γ s

/-- Soft Q-function of the pair `(θ, π)`, (14b), p. 9:
`Q(s,a) = r(s,a;θ) + γ E_{s'∼P(·|s,a)}[V(s')]` (no entropy bonus at `t = 0`). -/
noncomputable def softQ {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
    (θ : EuclideanSpace ℝ (Fin p)) (π : S → A → ℝ) (s : S) (a : A) : ℝ :=
  r s a θ + γ * ∑ s', P s a s' * softV P γ r θ π s'

/-- `log ∑ₐ exp Q(s,a)`, (5b), p. 5. -/
noncomputable def logSumExp {S A : Type*} [Fintype A] (Q : S → A → ℝ) (s : S) : ℝ :=
  Real.log (∑ a, Real.exp (Q s a))

/-- The softmax policy `π(a|s) = exp Q(s,a) / ∑_b exp Q(s,b)`, (5c) and (15). -/
noncomputable def softmax {S A : Type*} [Fintype A] (Q : S → A → ℝ) : S → A → ℝ :=
  fun s a => Real.exp (Q s a) / ∑ b, Real.exp (Q s b)

/-- The soft-Bellman operator `Λ_θ` of (1), with the Gumbel expectation in the closed form
(5a)–(5b): `Λ_θ Q(s,a) = r(s,a;θ) + γ ∑_{s'} P(s'|s,a) log ∑_b exp Q(s',b)`. -/
noncomputable def softBellman {S A : Type*} [Fintype S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
    (θ : EuclideanSpace ℝ (Fin p)) (Q : S → A → ℝ) : S → A → ℝ :=
  fun s a => r s a θ + γ * ∑ s', P s a s' * logSumExp Q s'

/-- The soft-optimal Q-function `Q_θ`: the fixed point of `Λ_θ` (p. 4, (5a)). For a transition
kernel and `0 ≤ γ < 1`, `Λ_θ` is a `γ`-contraction in the sup norm, so the fixed point exists
and is unique, and `Classical.epsilon` selects it. -/
noncomputable def optQ {S A : Type*} [Fintype S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
    (θ : EuclideanSpace ℝ (Fin p)) : S → A → ℝ :=
  Classical.epsilon (fun Q : S → A → ℝ => softBellman P γ r θ Q = Q)

/-- The soft-optimal value `V_θ(s) = log ∑ₐ exp Q_θ(s,a)`, (5b), p. 5. -/
noncomputable def optV {S A : Type*} [Fintype S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
    (θ : EuclideanSpace ℝ (Fin p)) (s : S) : ℝ :=
  logSumExp (optQ P γ r θ) s

/-- The soft-optimal policy `π_θ = softmax(Q_θ)`, (5c), p. 5. -/
noncomputable def optPolicy {S A : Type*} [Fintype S] [Fintype A] {p : ℕ}
    (P : S → A → S → ℝ) (γ : ℝ) (r : S → A → EuclideanSpace ℝ (Fin p) → ℝ)
```
（后面还有 134 行没有显示）

### 170. BlackwellDiscreteDP_NearOne_Model
共 14 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BlackwellDiscreteDP.NearOne.Model`　第 0 层，3 篇，全局榜 第 169，另有 1 个文件里有副本（`Model`、`FiniteMDP`）

```lean
import Mathlib
open Filter Topology Matrix

namespace BlackwellDiscreteDP.NearOne

/-- Blackwell's finite decision model (§2): a finite set `St` of states, a finite set `Act` of
actions (every action available in every state), an immediate income `i(s, a)` of any sign, and
a law of motion `q(s' | s, a)` (here `q s a s'`), a probability vector over `s'` for every
`(s, a)`.

Blackwell, Discrete Dynamic Programming, Ann. Math. Statist. 33(2):719–726 (1962),
DOI 10.1214/aoms/1177704593, p. 719, §1–§2.

**Formalization Note.** Finiteness and nonemptiness of `St` and `Act` are typeclass hypotheses
of the theorems (`[Fintype St] [Nonempty St] [Fintype Act] [Nonempty Act]`). -/
structure Model (St Act : Type*) [Fintype St] where
  /-- immediate income `i(s, a)` -/
  i : St → Act → ℝ
  /-- law of motion: `q s a s'` is `q(s' | s, a)` -/
  q : St → Act → St → ℝ
  q_nonneg : ∀ s a s', 0 ≤ q s a s'
  q_sum_one : ∀ s a, ∑ s', q s a s' = 1

variable {St Act : Type*} [Fintype St] [DecidableEq St]

/-- A **policy** `π = {f_n, n = 1, 2, ⋯}`: a sequence of decision rules `f_n : St → Act`
(deterministic, Markov, possibly time-dependent).

Blackwell (1962), p. 719, §2.

**Formalization Note.** Indices start at `0`: `π 0` is the paper's `f₁`, `π n` is `f_{n+1}`. -/
abbrev Policy (St Act : Type*) := ℕ → St → Act

/-- The policy `(g, π)`: use `g` on the first day, then follow `π`. Blackwell (1962), p. 719. -/
def Policy.cons (g : St → Act) (π : Policy St Act) : Policy St Act
  | 0 => g
  | n + 1 => π n

/-- The stationary policy `f^(∞)`: use `f` every day. Blackwell (1962), p. 719. -/
def Policy.stationary (f : St → Act) : Policy St Act := fun _ => f

namespace Model

variable (M : Model St Act)

/-- `r(f)`: the column vector whose `s`th element is `i(s, f(s))`. Blackwell (1962), p. 719. -/
def r (f : St → Act) : St → ℝ := fun s => M.i s (f s)

/-- `Q(f)`: the `S × S` Markov matrix whose `(s, s')` element is `q(s' | s, f(s))`.
Blackwell (1962), p. 719. -/
def Q (f : St → Act) : Matrix St St ℝ := Matrix.of fun s s' => M.q s (f s) s'

/-- `Q_n(π) = Q(f₁)Q(f₂)⋯Q(f_n)` (ordered product), `Q_0(π) = I`. Blackwell (1962), pp. 719–720.

With the index shift `π 0 = f₁`: `Q_{n+1}(π) = Q_n(π) Q(π n)`. -/
def Qn (π : Policy St Act) : ℕ → Matrix St St ℝ
  | 0 => 1
  | n + 1 => Qn π n * M.Q (π n)

/-- The expected total discounted return `V_β(π) = ∑_{n=0}^∞ βⁿ Q_n(π) r(f_{n+1})`, a vector
indexed by the initial state. Blackwell (1962), p. 719, §2 (and §4, p. 721, for the notation
`V_β`).

**Formalization Note.** A real `tsum` in `St → ℝ`. For `0 ≤ β < 1` the series converges
absolutely (the entries of `Q_n(π)` lie in `[0, 1]` and `r` is bounded), so the value is the
paper's; outside that range it is not used by any statement except through limits `β → 1⁻`. -/
noncomputable def V (β : ℝ) (π : Policy St Act) : St → ℝ :=
  ∑' n : ℕ, β ^ n • (M.Qn π n *ᵥ M.r (π n))

/-- `π` is **β-optimal** (the §3 notion "optimal", β fixed): `V_β(π) ≧ V_β(π')`
coordinatewise for every policy `π'`. Blackwell (1962), p. 720, §2 and p. 721, §4. -/
def IsBetaOptimal (β : ℝ) (π : Policy St Act) : Prop :=
  ∀ π' : Policy St Act, M.V β π' ≤ M.V β π

/-- `π` is **optimal in the sense of §4** (today: Blackwell optimal): it is β-optimal for all β
sufficiently near 1, i.e. there is `β₀ < 1` such that `π` is β-optimal for every
`β ∈ (β₀, 1)`. Blackwell (1962), p. 721, §4.

**Formalization Note.** This is a different notion from the §3 "optimal" (`IsBetaOptimal`). -/
def IsOptimal (π : Policy St Act) : Prop :=
```
（后面还有 34 行没有显示）

### 171. ZhengQR_OrderQty_newsvendorCost
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ZhengQR.OrderQty.newsvendorCost`　第 0 层，3 篇，全局榜 第 171，另有 5 个文件里有副本（`newsvendorCost`、`nvCost`、`nvCostOf`）

```lean
import Mathlib

namespace ZhengQR.OrderQty

open MeasureTheory

/-- The standing assumptions of Zheng (1992), pp. 88 and 94, on the distribution `μ` of the
leadtime demand `D`: `μ` is a probability measure on `ℝ`, `D` is integrable, its mean is
`E(D) = λL`, and demand is nonnegative. -/
structure IsLeadtimeDemand (lam L : ℝ) (μ : Measure ℝ) : Prop where
  isProb : IsProbabilityMeasure μ
  integrable : Integrable (fun x : ℝ => x) μ
  mean_eq : ∫ x, x ∂μ = lam * L
  nonneg : ∀ᵐ x ∂μ, 0 ≤ x

/-- The expected inventory cost rate of the stochastic model (p. 88):
`G(y) = E[h (y - D)⁺ + p (D - y)⁺]`, where `D ∼ μ` is the leadtime demand, `h` the holding cost
rate and `p` the backorder penalty rate. -/
noncomputable def newsvendorCost (h p : ℝ) (μ : Measure ℝ) (y : ℝ) : ℝ :=
  ∫ x, (h * max (y - x) 0 + p * max (x - y) 0) ∂μ

/-- The inventory cost rate of the deterministic EOQ model (p. 94):
`G_d(y) = h (y - λL)⁺ + p (λL - y)⁺`, i.e. `G` for a leadtime demand equal to `λL`. -/
noncomputable def eoqCost (lam L h p : ℝ) (y : ℝ) : ℝ :=
  h * max (y - lam * L) 0 + p * max (lam * L - y) 0

/-- Eq. (20), p. 94: the EOQ order quantity with backorders, `Q*_d = √(2λK(h + p)/(hp))`. -/
noncomputable def eoqQty (lam K h p : ℝ) : ℝ :=
  Real.sqrt (2 * lam * K * (h + p) / (h * p))

end ZhengQR.OrderQty
```

### 172. YuanDGD_Linear_Setting
共 28 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `YuanDGD.Linear.Stack`　第 0 层，3 篇，全局榜 第 174，另有 3 个文件里有副本（`Param`、`Tuple`、`State`、`Stack`）

```lean
import Mathlib

open scoped InnerProductSpace

namespace YuanDGD.Linear

open Matrix

/-- The decision space `ℝᵖ` of problem (2). -/
abbrev E (p : ℕ) := EuclideanSpace ℝ (Fin p)

/-- Stacked vectors `[x₍ᵢ₎] = [x₍₁₎; … ; x₍ₙ₎] ∈ ℝⁿᵖ` (p. 5), with the Euclidean norm
`‖[x₍ᵢ₎]‖ = (∑ᵢ ‖x₍ᵢ₎‖²)^{1/2}` of `ℝⁿᵖ`. -/
abbrev Stack (n p : ℕ) := PiLp 2 (fun _ : Fin n => E p)

variable {n p : ℕ}

/-- The local averaging `(W ⊗ I)[x₍ᵢ₎]`: row `i` is `∑ⱼ wᵢⱼ x₍ⱼ₎` (iteration (4), p. 3; p. 8). -/
noncomputable def mix (W : Matrix (Fin n) (Fin n) ℝ) (x : Stack n p) : Stack n p :=
  WithLp.toLp 2 (fun i => ∑ j, W i j • x j)

/-- `λ₂(W)`: the second entry of the eigenvalues of the symmetric matrix `W` sorted in
nonincreasing order with multiplicity (p. 3). Junk value `0` when `W` is not symmetric or `n < 2`. -/
noncomputable def lam2 (W : Matrix (Fin n) (Fin n) ℝ) : ℝ := by
  classical
  exact if h : W.IsHermitian ∧ 2 ≤ n then
    h.1.eigenvalues₀ ⟨1, by have := h.2; rw [Fintype.card_fin]; omega⟩ else 0

/-- `λₙ(W)`: the smallest eigenvalue of the symmetric matrix `W` (the last entry of the
nonincreasingly sorted eigenvalues, p. 3). Junk value `0` when `W` is not symmetric or `n < 2`. -/
noncomputable def lamN (W : Matrix (Fin n) (Fin n) ℝ) : ℝ := by
  classical
  exact if h : W.IsHermitian ∧ 2 ≤ n then
    h.1.eigenvalues₀ ⟨Fintype.card (Fin n) - 1, by have := h.2; rw [Fintype.card_fin]; omega⟩
  else 0

/-- `β = max {|λ₂(W)|, |λₙ(W)|}`, the second largest magnitude of the eigenvalues of `W` (5). -/
noncomputable def beta (W : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  max |lam2 W| |lamN W|

/-- Assumption 1 (p. 4) on the network `G`, the mixing matrix `W`, the local objectives `fᵢ`
and their gradient Lipschitz constants `L_fᵢ`, together with `n ≥ 2` (needed for `λ₂(W)`). -/
structure Assumption1 (G : SimpleGraph (Fin n)) (W : Matrix (Fin n) (Fin n) ℝ)
    (f : Fin n → E p → ℝ) (Lf : Fin n → ℝ) : Prop where
  /-- There are at least two agents, so that `λ₂(W)` in (5) exists. -/
  two_le : 2 ≤ n
  /-- (a) each `fᵢ` is convex. -/
  convex : ∀ i, ConvexOn ℝ Set.univ (f i)
  /-- (a) each `fᵢ` is differentiable. -/
  differentiable : ∀ i, Differentiable ℝ (f i)
  /-- (a) each `fᵢ` is lower bounded. -/
  bddBelow : ∀ i, BddBelow (Set.range (f i))
  /-- (a) `L_fᵢ > 0`. -/
  Lf_pos : ∀ i, 0 < Lf i
  /-- (a) `∇fᵢ` is Lipschitz continuous with constant `L_fᵢ`. -/
  lipschitz : ∀ i a b, ‖gradient (f i) a - gradient (f i) b‖ ≤ Lf i * ‖a - b‖
  /-- (b) the network is connected. -/
  connected : G.Connected
  /-- `wᵢⱼ` is nonzero only if `i` and `j` are neighbors or `i = j` (pp. 1, 3). -/
  support : ∀ i j, W i j ≠ 0 → i = j ∨ G.Adj i j
  /-- (b) `W` is symmetric. -/
  symm : Wᵀ = W
  /-- (b) `W` is doubly stochastic (nonnegative entries, unit row and column sums). -/
  doublyStochastic : W ∈ doublyStochastic ℝ (Fin n)
  /-- (b) `β < 1`. -/
  beta_lt_one : beta W < 1

/-- `L_h = maxᵢ L_fᵢ` (p. 6). -/
noncomputable def Lh (Lf : Fin n → ℝ) : ℝ := ⨆ i, Lf i

/-- `L_f̄ = (1/n) ∑ᵢ L_fᵢ`, the gradient Lipschitz constant of `f̄` (p. 10). -/
noncomputable def Lbar (Lf : Fin n → ℝ) : ℝ := (1 / (n : ℝ)) * ∑ i, Lf i

/-- `fᵢᵒ = inf fᵢ`, the optimal value of agent `i`'s objective (p. 7). -/
noncomputable def fo (f : Fin n → E p → ℝ) (i : Fin n) : ℝ := ⨅ x, f i x

/-- `D = √(2 L_h ∑ᵢ (fᵢ(0) − fᵢᵒ))` (10). -/
noncomputable def D (f : Fin n → E p → ℝ) (Lf : Fin n → ℝ) : ℝ :=
  Real.sqrt (2 * Lh Lf * ∑ i, (f i 0 - fo f i))

```
（后面还有 70 行没有显示）

### 173. FZEchelon_Discounted_Model
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FZEchelon.Discounted.Model.State`　第 0 层，11 篇，全局榜 第 175，另有 16 个文件里有副本（`State`、`Z`、`Observation`）

```lean
import Mathlib
import Definitions.Def_FZEchelon_Discounted_ControlSystem

open MeasureTheory

namespace FZEchelon.Discounted

/-- The data of the two-echelon (depot → retail outlet) inventory model of Federgruen–Zipkin
(1984), §1, pp. 820–821: the cost data `K, c^d, c^r, h^d, h^r, p^r`, the discount factor `α`,
the shipment leadtime `l`, the order leadtime `L`, and the law `ν` of the one-period demand `u`
(a probability measure on `ℝ`). No sign conditions are built in; theorems state them. -/
structure Model where
  /-- fixed cost to place an order -/
  K : ℝ
  /-- cost rate for proportional order costs `c^d` -/
  cd : ℝ
  /-- cost rate for proportional shipment costs `c^r` -/
  cr : ℝ
  /-- holding cost rate for total system inventory `h^d` -/
  hd : ℝ
  /-- additional holding cost rate at the retail outlet `h^r` -/
  hr : ℝ
  /-- penalty cost rate for backorders at the retail outlet `p^r` -/
  pr : ℝ
  /-- the discount rate `α` -/
  α : ℝ
  /-- leadtime for shipments -/
  l : ℕ
  /-- leadtime for orders -/
  L : ℕ
  /-- the law of the one-period demand `u` -/
  ν : Measure ℝ
  isProb : IsProbabilityMeasure ν

attribute [instance] Model.isProb

namespace Model

variable (M : Model)

/-- The standing assumptions of §1 (p. 821): the six cost factors are positive, `0 ≤ α ≤ 1`, the
one-period demand is nonnegative, continuous (no atoms) and has a finite mean. -/
structure StandingAssumptions : Prop where
  K_pos : 0 < M.K
  cd_pos : 0 < M.cd
  cr_pos : 0 < M.cr
  hd_pos : 0 < M.hd
  hr_pos : 0 < M.hr
  pr_pos : 0 < M.pr
  α_nonneg : 0 ≤ M.α
  α_le_one : M.α ≤ 1
  demand_nonneg : M.ν (Set.Iio 0) = 0
  demand_noAtoms : ∀ x : ℝ, M.ν {x} = 0
  demand_integrable : Integrable (fun t : ℝ => t) M.ν

/-- The mean one-period demand `μ = E(u)`. -/
noncomputable def mu : ℝ := ∫ t, t ∂M.ν

/-- The law of the `i`-period demand `u^(i)`, the sum of `i` independent copies of `u`
(`u^(0) = 0`). -/
noncomputable def demandLaw (i : ℕ) : Measure ℝ :=
  (Measure.pi fun _ : Fin i => M.ν).map (fun t => ∑ j, t j)

/-- The depot holding cost `D(v) = h^d v` (p. 822). -/
def D (v : ℝ) : ℝ := M.hd * v

/-- The outlet cost (p. 822)
`R(x) = α^l {−h^d (x − μ^(l)) + p^r E[u^(l+1) − x]⁺ + (h^d + h^r) E[x − u^(l+1)]⁺}`,
with `μ^(l) = l μ`. -/
noncomputable def R (x : ℝ) : ℝ :=
  M.α ^ M.l * (-(M.hd * (x - (M.l : ℝ) * M.mu))
    + M.pr * ∫ t, max (t - x) 0 ∂(M.demandLaw (M.l + 1))
    + (M.hd + M.hr) * ∫ t, max (x - t) 0 ∂(M.demandLaw (M.l + 1)))

/-- The order cost function `c^d(y) = 0` if `y = 0`, `K + c^d y` if `y > 0` (p. 822). -/
noncomputable def orderCost (y : ℝ) : ℝ := if y = 0 then 0 else M.K + M.cd * y

/-- A depot state `(ŷ, v^d)`: `ŷ k` is the outstanding order placed `k + 1` periods ago
(the paper's `y^{k+1}`), and `v^d` is the depot's echelon inventory. -/
abbrev DepotState := (Fin M.L → ℝ) × ℝ
```
（后面还有 60 行没有显示）

### 174. FairRandomObject_Bads_Setting
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FairRandomObject.Bads.mean`　第 0 层，4 篇，全局榜 第 176，另有 3 个文件里有副本（`mean`、`zbar`、`avg`）

```lean
import Mathlib

namespace FairRandomObject.Bads

open MeasureTheory

/-! Bogomolnaia, Moulin, Sandomirskiy, On the Fair Division of a Random Object,
arXiv:1903.10361v4, pp. 8–10, Definitions 2–8: the model of a random bad divided among the
agents `N = {1, …, n}`.

**Formalization Note.** Agents are `Fin n` (0-based: the paper's agent `1` is `⟨0, _⟩`). A
profile of (normalized) disutilities is a vector `x : Fin n → ℝ`; the paper's positive orthant
`ℝ^N_+` is `{x | 0 ≤ x}` and includes profiles with zero coordinates. -/

/-- p. 10: the arithmetic mean `x̄ = x_N / n` of a profile, where `x_N = ∑_{i ∈ N} x_i`. -/
noncomputable def mean {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

/-- The vector `e^N = (1, …, 1)`. -/
def eN (n : ℕ) : Fin n → ℝ := fun _ => 1

/-- Definitions 2 and 7, pp. 8–9: the law `μ` of a **normalized** division problem. `μ` is a
probability measure on `ℝ^N` carried by the orthant `ℝ^N_+`, each coordinate `x_i` is
`μ`-integrable and has expectation `E_μ(X_i) = 1`. The random object `X` is the identity map;
the coordinates may be arbitrarily correlated. -/
def IsNormalized {n : ℕ} (μ : Measure (Fin n → ℝ)) : Prop :=
  IsProbabilityMeasure μ ∧ μ {x | ¬ 0 ≤ x} = 0 ∧
    ∀ i, Integrable (fun x => x i) μ ∧ ∫ x, x i ∂μ = 1

/-- Definitions 3–4, p. 8: an almost prior-independent (API) division rule is a single map
from profiles to share vectors (it does not depend on the prior `μ`). -/
abbrev Rule (n : ℕ) := (Fin n → ℝ) → (Fin n → ℝ)

/-- Definitions 3–4, p. 8: `ϕ` is an API division rule: it is measurable and maps every
profile `x ∈ ℝ^N_+` to a lottery `ϕ(x)` in the simplex `Δ(N)`.

**Formalization Note.** The paper's rules are measurable maps on `ℝ^N_+`; here they are
measurable on all of `ℝ^N` (any measurable rule on the orthant extends), and their values off
the orthant play no role anywhere. -/
def IsAPIRule {n : ℕ} (ϕ : Rule n) : Prop :=
  Measurable ϕ ∧ ∀ x : Fin n → ℝ, 0 ≤ x → ϕ x ∈ stdSimplex ℝ (Fin n)

/-- Definition 5, p. 8: `ϕ` is symmetric: for every permutation `π` of `N`, every profile
`x ∈ ℝ^N_+` and every agent `i`, `ϕ_i(x) = ϕ_{π(i)}(π(x))`, where `π(x)_{π(j)} = x_j`, i.e.
`π(x) = x ∘ π⁻¹`. -/
def IsSymmetric {n : ℕ} (ϕ : Rule n) : Prop :=
  ∀ (π : Equiv.Perm (Fin n)) (x : Fin n → ℝ), 0 ≤ x →
    ∀ i, ϕ (fun j => x (π.symm j)) (π i) = ϕ x i

/-- Definition 6, p. 9 (the case of a bad, inequality (1) reversed): `ϕ` guarantees Fair
Share: in every normalized problem `μ`, every agent's expected disutility from her share is
at most `1/n`, `E_μ(ϕ_i(X) · X_i) ≤ 1/n`.

**Formalization Note.** Fair Share is quantified over all normalized laws (Definition 7), not
over all problems; for an API rule the two are equivalent, since the rule only sees the
normalized profile `X*`. -/
def FairShareBad {n : ℕ} (ϕ : Rule n) : Prop :=
  ∀ μ : Measure (Fin n → ℝ), IsNormalized μ → ∀ i, ∫ x, ϕ x i * x i ∂μ ≤ 1 / n

/-- (2)–(3), p. 10: the ex post social cost `∑_{i ∈ N} ϕ_i(x) · x_i` of the rule `ϕ` at the
profile `x`. -/
def cost {n : ℕ} (ϕ : Rule n) (x : Fin n → ℝ) : ℝ := ∑ i, ϕ x i * x i

/-- Definition 8, p. 10, in the case of a bad (inequalities (3) reversed): `ϕ` dominates `ψ`
if its social cost is at most that of `ψ` at every profile `x ∈ ℝ^N_+`, and strictly lower at
some profile `x ∈ ℝ^N_+`. -/
def DominatesBad {n : ℕ} (ϕ ψ : Rule n) : Prop :=
  (∀ x : Fin n → ℝ, 0 ≤ x → cost ϕ x ≤ cost ψ x) ∧ ∃ x : Fin n → ℝ, 0 ≤ x ∧ cost ϕ x < cost ψ x

/-- p. 9: the Equal Split rule `ϕ^es(x) = e^N / n`. -/
noncomputable def equalSplit (n : ℕ) : Rule n := fun _ _ => 1 / n

end FairRandomObject.Bads
```

### 175. TailRiskSharing_VaRConv_Setting
共 13 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TailRiskSharing.VaRConv.IsAtomless`　第 0 层，7 篇，全局榜 第 177，另有 5 个文件里有副本（`IsAtomless`、`Atomless`）

```lean
import Mathlib

namespace TailRiskSharing.VaRConv

open MeasureTheory

variable {Ω : Type*} [MeasurableSpace Ω]

/-- §2.1 p. 5: atomless (classical sense; Mathlib's `NoAtoms` is only "singletons are null"). -/
def IsAtomless (P : Measure Ω) : Prop :=
  ∀ s : Set Ω, MeasurableSet s → 0 < P s → ∃ t ⊆ s, MeasurableSet t ∧ 0 < P t ∧ P t < P s

/-- §2.1 p. 5: distribution function `F_X(x) = P(X ≤ x)`. -/
noncomputable def distFn (P : Measure Ω) (X : Ω → ℝ) (x : ℝ) : ℝ := P.real {ω | X ω ≤ x}

/-- §2.2 p. 6: left VaR, `VaR^L_α(X) = inf {x | F_X(x) ≥ 1 - α}` (small-α convention). -/
noncomputable def VaRL (P : Measure Ω) (α : ℝ) (X : Ω → ℝ) : ℝ := sInf {x | 1 - α ≤ distFn P X x}

/-- §2.2 p. 6: right VaR, `VaR^R_α(X) = inf {x | F_X(x) > 1 - α}`. -/
noncomputable def VaRR (P : Measure Ω) (α : ℝ) (X : Ω → ℝ) : ℝ := sInf {x | 1 - α < distFn P X x}

/-- §2.1 p. 5: the domain `L⁰` of all (measurable) random variables. -/
def L0 : Set (Ω → ℝ) := {X | Measurable X}

/-- (4), p. 7: the allocations `A_n(X)` of `X` (pointwise sum). -/
def Allocations (dom : Set (Ω → ℝ)) (n : ℕ) (X : Ω → ℝ) : Set (Fin n → Ω → ℝ) :=
  {Xs | (∀ i, Xs i ∈ dom) ∧ ∀ ω, ∑ i, Xs i ω = X ω}

/-- (5), p. 7: the inf-convolution `□ᵢ ρᵢ (X)`, valued in `[-∞, ∞]`. -/
noncomputable def infConv (dom : Set (Ω → ℝ)) {n : ℕ} (ρ : Fin n → (Ω → ℝ) → ℝ) (X : Ω → ℝ) :
    EReal :=
  ⨅ Xs ∈ Allocations dom n X, ((∑ i, ρ i (Xs i) : ℝ) : EReal)

/-- p. 7: `Xs` is an optimal allocation of `X` for `(ρ₁, …, ρₙ)`. -/
def IsOptimalAllocation (dom : Set (Ω → ℝ)) {n : ℕ} (ρ : Fin n → (Ω → ℝ) → ℝ) (X : Ω → ℝ)
    (Xs : Fin n → Ω → ℝ) : Prop :=
  Xs ∈ Allocations dom n X ∧ ((∑ i, ρ i (Xs i) : ℝ) : EReal) = infConv dom ρ X

/-- (5), p. 7, for two agents of which the first may take the value `-∞` (footnote 2, p. 5):
`(F □ ρ)(X) = inf {F(Y) + ρ(Z) : Y, Z ∈ 𝒳, Y + Z = X}`. It is the iterated inf-convolution
`(ρ₁ □ ⋯ □ ρₙ₋₁) □ ρₙ` of the proof of Theorem 1(i), p. 10. Since `ρ` is real-valued, the sum
`F(Y) + ρ(Z)` never meets the undefined form `-∞ + ∞`. -/
noncomputable def infConv2E (dom : Set (Ω → ℝ)) (F : (Ω → ℝ) → EReal) (ρ : (Ω → ℝ) → ℝ)
    (X : Ω → ℝ) : EReal :=
  ⨅ YZ ∈ {YZ : (Ω → ℝ) × (Ω → ℝ) | YZ.1 ∈ dom ∧ YZ.2 ∈ dom ∧ ∀ ω, YZ.1 ω + YZ.2 ω = X ω},
    F YZ.1 + ((ρ YZ.2 : ℝ) : EReal)

/-- §3 p. 9: the two versions of VaR, `Λ ∈ {L, R}`. -/
inductive Side
  | L
  | R
  deriving DecidableEq

/-- §3 p. 9: `VaR^Λ_α` for `Λ ∈ {L, R}`. -/
noncomputable def VaRS (P : Measure Ω) : Side → ℝ → (Ω → ℝ) → ℝ
  | .L => VaRL P
  | .R => VaRR P

/-- Theorem 1(i), p. 9: `Λ = L` if `Λ₁ = ⋯ = Λₙ = L`, and `Λ = R` otherwise. -/
def aggSide {n : ℕ} (Λs : Fin n → Side) : Side :=
  if ∀ i, Λs i = Side.L then Side.L else Side.R

/-- Theorem 1(ii), p. 9: `(A₁, …, Aₙ)` is a (measurable) partition of `Ω`: measurable, pairwise
disjoint, with union `Ω`. Some `Aᵢ` may be empty. -/
def IsMeasPartition {n : ℕ} (A : Fin n → Set Ω) : Prop :=
  (∀ i, MeasurableSet (A i)) ∧ Pairwise (fun i j => Disjoint (A i) (A j)) ∧ (⋃ i, A i) = Set.univ

/-- (9), p. 9: the allocation `Xᵢ = (X - v) 1_{Aᵢ} + v / n`, `i = 1, …, n`, where `v` is meant to be
`VaR^Λ_α(X)`. -/
noncomputable def partitionAllocation {n : ℕ} (X : Ω → ℝ) (v : ℝ) (A : Fin n → Set Ω) :
    Fin n → Ω → ℝ :=
  fun i ω => (X ω - v) * (A i).indicator 1 ω + v / n

end TailRiskSharing.VaRConv
```

### 176. YeIPA_WorstCase_Termination
共 14 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `YeIPA.WorstCase.PrimalFeasible`　第 0 层，11 篇，全局榜 第 180，另有 16 个文件里有副本（`PrimalFeasible`、`Feasible`、`IsFeasible`、`IsPrimalFeasible`）

```lean
import Mathlib

open Matrix

namespace YeIPA.WorstCase

/-!
# Standard-form LP, the strict complementarity partition, the optimal faces and the condition
number `ξ(A, b, c)` of Chapter 5, §5.2

Ye, *Interior Point Algorithms: Theory and Analysis*, Wiley 1997: the standard-form pair
(LP) `min cᵀx s.t. Ax = b, x ≥ 0` and (LD) `max bᵀy s.t. Aᵀy + s = c, s ≥ 0` (pp. 18–19);
the strict complementarity partition `(P*, Z*)` (Theorem 1.14, p. 20); the optimal faces
`Ω_p`, `Ω_d` and the numbers `ξ_p`, `ξ_d`, `ξ` of (5.3) (p. 153); the support-type index set
`σᵏ = {j : x_jᵏ ≥ s_jᵏ}` (p. 154); property (5.7) (p. 154).

`A : Matrix (Fin m) (Fin n) ℝ`, `b : Fin m → ℝ`, `c : Fin n → ℝ`. The book's indices
`1, …, n` are `0, …, n-1` here. Vector inequalities are componentwise.
-/

variable {m n : ℕ}

/-- `x` is feasible for (LP): `Ax = b`, `x ≥ 0`. -/
def PrimalFeasible (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (x : Fin n → ℝ) : Prop :=
  A *ᵥ x = b ∧ ∀ j, 0 ≤ x j

/-- `(y, s)` is feasible for (LD): `Aᵀy + s = c`, `s ≥ 0`. -/
def DualFeasible (A : Matrix (Fin m) (Fin n) ℝ) (c : Fin n → ℝ) (y : Fin m → ℝ)
    (s : Fin n → ℝ) : Prop :=
  Aᵀ *ᵥ y + s = c ∧ ∀ j, 0 ≤ s j

/-- `(x, y, s)` is an interior (strictly feasible) primal-dual point:
`Ax = b`, `x > 0`, `Aᵀy + s = c`, `s > 0`. -/
def IsInterior (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (x : Fin n → ℝ) (y : Fin m → ℝ) (s : Fin n → ℝ) : Prop :=
  A *ᵥ x = b ∧ (∀ j, 0 < x j) ∧ Aᵀ *ᵥ y + s = c ∧ ∀ j, 0 < s j

/-- `x` is an optimal solution of (LP): feasible, and `cᵀx ≤ cᵀx'` for every feasible `x'`. -/
def PrimalOptimal (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (x : Fin n → ℝ) : Prop :=
  PrimalFeasible A b x ∧ ∀ x', PrimalFeasible A b x' → c ⬝ᵥ x ≤ c ⬝ᵥ x'

/-- `(y, s)` is an optimal solution of (LD): feasible, and `bᵀy' ≤ bᵀy` for every feasible
`(y', s')`. -/
def DualOptimal (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (y : Fin m → ℝ) (s : Fin n → ℝ) : Prop :=
  DualFeasible A c y s ∧ ∀ y' s', DualFeasible A c y' s' → b ⬝ᵥ y' ≤ b ⬝ᵥ y

/-- `P*`, the primal part of the strict complementarity partition (Theorem 1.14, p. 20): the
indices `j` with `x_j > 0` for some optimal solution `x` of (LP). -/
def Pstar (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ) : Set (Fin n) :=
  {j | ∃ x, PrimalOptimal A b c x ∧ 0 < x j}

/-- `Z*`, the dual part of the strict complementarity partition (Theorem 1.14, p. 20): the
indices `j` with `s_j > 0` for some optimal solution `(y, s)` of (LD). -/
def Zstar (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ) : Set (Fin n) :=
  {j | ∃ y s, DualOptimal A b c y s ∧ 0 < s j}

/-- The primal optimal face `Ω_p = {x : A_{P*} x_{P*} = b, x_{P*} ≥ 0, x_{Z*} = 0}` (p. 153),
written on the full vector `x ∈ ℝⁿ`. -/
def OmegaP (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ) :
    Set (Fin n → ℝ) :=
  {x | PrimalFeasible A b x ∧ ∀ j ∈ Zstar A b c, x j = 0}

/-- The dual optimal face
`Ω_d = {(y, s) : A_{P*}ᵀ y = c_{P*}, s_{Z*} = c_{Z*} − A_{Z*}ᵀ y ≥ 0}` (p. 153), written with
the full slack vector `s = c − Aᵀy` (so `s_{P*} = 0`). -/
def OmegaD (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ) :
    Set ((Fin m → ℝ) × (Fin n → ℝ)) :=
  {p | DualFeasible A c p.1 p.2 ∧ ∀ j ∈ Pstar A b c, p.2 j = 0}

/-- `max_{x ∈ Ω_p} x_j` (p. 153), as the supremum of the coordinate over `Ω_p`. -/
noncomputable def maxPrimalCoord (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (c : Fin n → ℝ) (j : Fin n) : ℝ :=
  sSup ((fun x : Fin n → ℝ => x j) '' OmegaP A b c)

/-- `max_{(y, s) ∈ Ω_d} s_j` (p. 153), as the supremum of the coordinate over `Ω_d`. -/
noncomputable def maxDualCoord (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (c : Fin n → ℝ) (j : Fin n) : ℝ :=
  sSup ((fun p : (Fin m → ℝ) × (Fin n → ℝ) => p.2 j) '' OmegaD A b c)
```
（后面还有 21 行没有显示）

### 177. NonmonotoneLS_RLinear_Regions
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonmonotoneLS.RLinear.levelSet`　第 0 层，3 篇，全局榜 第 181，另有 3 个文件里有副本（`levelSet`）

```lean
import Mathlib
import Definitions.Def_NonmonotoneLS_Shared_Params

open scoped ENNReal NNReal InnerProductSpace

namespace NonmonotoneLS.RLinear

variable {n : ℕ}

/-- The level set `𝓛 = {y : f(y) ≤ f(x₀)}` (p. 1050). -/
def levelSet (f : EuclideanSpace ℝ (Fin n) → ℝ) (x₀ : EuclideanSpace ℝ (Fin n)) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {y | f y ≤ f x₀}

/-- `d_max = sup_k ‖d_k‖`, taken in `[0, ∞]` (it is `∞` when the directions are unbounded). -/
noncomputable def dmax (d : ℕ → EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ⨆ k, (‖d k‖₊ : ℝ≥0∞)

/-- `𝓛̄`: the points whose distance to `𝓛 = {y : f(y) ≤ f(x₀)}` is at most `μ d_max`
(p. 1050), computed in `[0, ∞]`. -/
noncomputable def Lbar (p : Shared.Params) (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x d : ℕ → EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  {y | Metric.infEDist y (levelSet f (x 0)) ≤ ENNReal.ofReal p.μ * dmax d}

/-- Strong convexity in the form (3.1) (p. 1049), with the paper's constant `γ > 0`
(the modulus is `1/γ`): `f(x) ≥ f(y) + ∇f(y)(x - y) + (1/(2γ)) ‖x - y‖²` for all `x, y`. -/
def IsStronglyConvexWith (f : EuclideanSpace ℝ (Fin n) → ℝ) (γ : ℝ) : Prop :=
  0 < γ ∧ ∀ x y : EuclideanSpace ℝ (Fin n),
    f y + ⟪gradient f y, x - y⟫_ℝ + 1 / (2 * γ) * ‖x - y‖ ^ 2 ≤ f x

end NonmonotoneLS.RLinear
```

### 178. ApproxOptRL_Shared_Model
共 7 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ApproxOptRL.Shared.stateProb`　第 2 层，3 篇，领域 reinforcement-learning 第 8，另有 1 个文件里有副本（`stateProb`、`stateDist`）

```lean
import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_OccupationDist
import Definitions.Def_FoundationsML_ReinforcementLearning_PolicyValue

namespace ApproxOptRL.Shared

open FoundationsML.ReinforcementLearning

/-- A state distribution on the finite state space `S`: nonnegative weights summing to one
(the start distribution `D` and the restart distribution `μ` of Kakade–Langford, ICML 2002, §2,
p. 2 and §4, p. 4). -/
def IsStateDist {S : Type} [Fintype S] (μ : S → ℝ) : Prop :=
  (∀ s, 0 ≤ μ s) ∧ ∑ s, μ s = 1

/-- The normalized value function of Kakade–Langford (ICML 2002, §2, p. 2):
`V_π(s) = (1 - γ) E[∑_{t ≥ 0} γ^t R(s_t, a_t) | π, s]`.
`PolicyValue π P r γ s` is the unnormalized series `∑' t, γ^t E[R(s_t,a_t) | s_0 = s]`.
Here `P s a s'` is the paper's `P(s'; s, a)` and `π s a` is the paper's `π(a; s)`. -/
noncomputable def value {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (π : S → A → ℝ) (s : S) : ℝ :=
  (1 - γ) * PolicyValue π P r γ s

/-- The state-action value (ICML 2002, §2, p. 2):
`Q_π(s, a) = (1 - γ) R(s, a) + γ E_{s' ∼ P(s'; s, a)}[V_π(s')]`. -/
noncomputable def qValue {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (π : S → A → ℝ) (s : S) (a : A) : ℝ :=
  (1 - γ) * r s a + γ * ∑ s', P s a s' * value P r γ π s'

/-- The advantage (ICML 2002, §2, p. 2): `A_π(s, a) = Q_π(s, a) - V_π(s)`. -/
noncomputable def advantage {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (π : S → A → ℝ) (s : S) (a : A) : ℝ :=
  qValue P r γ π s a - value P r γ π s

/-- `Pr(s_t = s; π, μ)`: the probability of being in state `s` at time `t` when `s_0 ∼ μ` and
the policy `π` is followed (ICML 2002, §2, p. 2, inside (2.1)). -/
noncomputable def stateProb {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (π : S → A → ℝ) (μ : S → ℝ) (t : ℕ) (s : S) : ℝ :=
  ∑ s₀, μ s₀ * OccupationDist π P s₀ t s

/-- The `γ`-discounted future state distribution, eq. (2.1) (ICML 2002, p. 2):
`d_{π,μ}(s) = (1 - γ) ∑_{t ≥ 0} γ^t Pr(s_t = s; π, μ)`.
`d_{π,s}` is this at the point mass `fun s' => if s' = s then 1 else 0`. -/
noncomputable def futureStateDist {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (γ : ℝ) (π : S → A → ℝ) (μ : S → ℝ) (s : S) : ℝ :=
  (1 - γ) * ∑' t : ℕ, γ ^ t * stateProb P π μ t s

/-- The performance measure `η_μ(π) = E_{s ∼ μ}[V_π(s)]` (ICML 2002, §2, p. 2 for `η_D`;
§4, p. 4 for `η_μ`). -/
noncomputable def eta {S A : Type} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (π : S → A → ℝ) (μ : S → ℝ) : ℝ :=
  ∑ s, μ s * value P r γ π s

end ApproxOptRL.Shared
```

### 179. DGPNash_NashMap_nashMap
共 6 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DGPNash.NashMap.purePayoff`　第 2 层，3 篇，全局榜 第 185

```lean
import Definitions.Def_agt_games
import Mathlib

namespace DGPNash.NashMap

open Finset

/-- The payoff to player `p` when they play `j` and the other players use `x` (p. 205). -/
def purePayoff {ι : Type*} [Fintype ι] [DecidableEq ι]
    {S : ι → Type*} [∀ i, Fintype (S i)] [∀ i, DecidableEq (S i)]
    (u : ι → (∀ i, S i) → ℝ) (x : ∀ i, S i → ℝ) (p : ι) (j : S p) : ℝ :=
  AGT.expectedPayoff u (Function.update x p (fun k => if k = j then 1 else 0)) p

/-- The alternative approximate Nash condition of p. 199 and Eq. (27), p. 243. -/
def IsApproxNash {r n : ℕ} (u : Fin r → (Fin r → Fin n) → ℝ)
    (x : Fin r → Fin n → ℝ) (ε : ℝ) : Prop :=
  AGT.IsMixedProfile x ∧
    ∀ p (y : Fin n → ℝ), AGT.IsLottery y →
      AGT.expectedPayoff u (Function.update x p y) p ≤ AGT.expectedPayoff u x p + ε

/-- The largest entry of all payoff tables, `U_max` (p. 205). -/
noncomputable def maxPayoff {r n : ℕ} (u : Fin r → (Fin r → Fin n) → ℝ) : ℝ :=
  sSup (Set.range (fun ps : Fin r × (Fin r → Fin n) => u ps.1 ps.2))

/-- The largest payoff for player `p`'s pure strategy `j`, across opponents' profiles (Lemma 3.5). -/
noncomputable def maxPurePayoff {ι : Type*} [Fintype ι] [DecidableEq ι]
    {S : ι → Type*} [∀ i, Fintype (S i)] [∀ i, DecidableEq (S i)]
    (u : ι → (∀ i, S i) → ℝ) (p : ι) (j : S p) : ℝ :=
  sSup (Set.range (fun s : ∀ i, S i => u p (Function.update s p j)))

/-- The excess payoff `B⁽ᵖ⁾ⱼ(x)` of p. 205. -/
def gain {r n : ℕ} (u : Fin r → (Fin r → Fin n) → ℝ)
    (x : Fin r → Fin n → ℝ) (p : Fin r) (j : Fin n) : ℝ :=
  max 0 (purePayoff u x p j - AGT.expectedPayoff u x p)

/-- Nash's map `f` from p. 205, extended by the same formula to all real profiles. -/
noncomputable def nashMap {r n : ℕ} (u : Fin r → (Fin r → Fin n) → ℝ)
    (x : Fin r → Fin n → ℝ) (p : Fin r) (j : Fin n) : ℝ :=
  (x p j + gain u x p j) / (1 + ∑ k : Fin n, gain u x p k)

end DGPNash.NashMap
```

### 180. ClarkeGradients_Shared_genDirDeriv
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ClarkeGradients.Shared.genDirDeriv`　第 0 层，3 篇，全局榜 第 188

```lean
import Mathlib

open Filter Topology

namespace ClarkeGradients.Shared

/-- Clarke (1975), Definition (1.3): the *generalized directional derivative*
`f°(x; v) = limsup_{h → 0, δ ↓ 0} [f(x + h + δv) - f(x + h)] / δ`,
the `limsup` being taken along `h → 0` in `ℝⁿ` and `δ → 0⁺` jointly.
(As in the paper, this is meaningful for locally Lipschitz `f`, for which the quotient is
bounded near `(0, 0⁺)`.) -/
noncomputable def genDirDeriv {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x v : EuclideanSpace ℝ (Fin n)) : ℝ :=
  limsup (fun p : EuclideanSpace ℝ (Fin n) × ℝ => (f (x + p.1 + p.2 • v) - f (x + p.1)) / p.2)
    (𝓝 (0 : EuclideanSpace ℝ (Fin n)) ×ˢ 𝓝[>] (0 : ℝ))

end ClarkeGradients.Shared
```

### 181. DistFreePricing_Maximin_Setting
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DistFreePricing.Maximin.kStar`　第 0 层，3 篇，全局榜 第 189，另有 2 个文件里有副本（`kStar`、`kstar`）

```lean
import Mathlib

namespace DistFreePricing.Maximin

open MeasureTheory

/-- The class 𝓕 (Chen–Hu–Perakis, §3, p. 9): probability laws `F` of the valuation `V` on `ℝ`,
supported on `[0, ∞)` (`F (Iio 0) = 0`), with finite first and second moments (integrability of
`v` and `v²`), mean `μ` and second moment `μ² + σ²` (so standard deviation `σ`). -/
def valClass (μ σ : ℝ) : Set (Measure ℝ) :=
  {F | IsProbabilityMeasure F ∧ F (Set.Iio 0) = 0 ∧
    Integrable (fun v : ℝ => v) F ∧ Integrable (fun v : ℝ => v ^ 2) F ∧
    ∫ v, v ∂F = μ ∧ ∫ v, v ^ 2 ∂F = μ ^ 2 + σ ^ 2}

/-- The posted-price profit `π(p;F) = (p − c) P(V ≥ p)` (p. 8), with the closed ray `[p, ∞)`. -/
noncomputable def profit (c p : ℝ) (F : Measure ℝ) : ℝ :=
  (p - c) * (F (Set.Ici p)).toReal

/-- `τ = (μ − c)/σ` (p. 9). -/
noncomputable def tau (c μ σ : ℝ) : ℝ := (μ - c) / σ

/-- `γ = c/μ` (p. 9). -/
noncomputable def gam (c μ : ℝ) : ℝ := c / μ

/-- The safety factor `k* = ∛(t + √(t²+1)) + ∛(t − √(t²+1))` (Theorem 1(b), p. 10), written with
two positive bases: `t − √(t²+1) < 0`, `Real.rpow` of a negative base is not the real cube root,
and the real cube root is odd, so `∛(t − √(t²+1)) = −(√(t²+1) − t)^{1/3}`. -/
noncomputable def kStar (t : ℝ) : ℝ :=
  (Real.sqrt (t ^ 2 + 1) + t) ^ ((1 : ℝ) / 3) - (Real.sqrt (t ^ 2 + 1) - t) ^ ((1 : ℝ) / 3)

/-- The optimal robust price `p* = μ − k* σ` with `k* = k*(τ)` (Theorem 2, p. 11). -/
noncomputable def pStar (c μ σ : ℝ) : ℝ := μ - kStar (tau c μ σ) * σ

/-- The lower bound `L = (μ − c)(1 − 3k*/(2τ))` (Theorem 1(b), p. 10). -/
noncomputable def lowerL (c μ σ : ℝ) : ℝ :=
  (μ - c) * (1 - 3 / (2 * tau c μ σ) * kStar (tau c μ σ))

/-- The upper bound `U = μ − τ²/(1 + τ²) · c` (Theorem 1(a), p. 10). -/
noncomputable def upperU (c μ σ : ℝ) : ℝ :=
  μ - (tau c μ σ) ^ 2 / (1 + (tau c μ σ) ^ 2) * c

/-- The performance guarantee `ρ = (1 − 3k*/(2τ)) / (1 + γ/((1 − γ)(1 + τ²)))` (Theorem 2, p. 11). -/
noncomputable def rho (c μ σ : ℝ) : ℝ :=
  (1 - 3 / (2 * tau c μ σ) * kStar (tau c μ σ)) /
    (1 + gam c μ / ((1 - gam c μ) * (1 + (tau c μ σ) ^ 2)))

/-- `φ(k) = (1 − k/τ)(1 − 1/(1 + k²))` (proof of Theorem 1(b), OA p. 11), where the printed
`kσ/(μ − c)` is `k/τ`; the first argument is `τ`. -/
noncomputable def phi (t k : ℝ) : ℝ := (1 - k / t) * (1 - 1 / (1 + k ^ 2))

/-- The two-point law of Theorem 1(b) (p. 10): `μ − kσ` with probability `1/(1 + k²)` and
`μ + σ/k` with probability `1 − 1/(1 + k²)`. -/
noncomputable def twoPoint (μ σ k : ℝ) : Measure ℝ :=
  ENNReal.ofReal (1 / (1 + k ^ 2)) • Measure.dirac (μ - k * σ) +
    ENNReal.ofReal (1 - 1 / (1 + k ^ 2)) • Measure.dirac (μ + σ / k)

end DistFreePricing.Maximin
```

### 182. TradingPostNSW_Leontief_Setting
共 17 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TradingPostNSW.Leontief.bidPrice`　第 0 层，6 篇，全局榜 第 190，另有 5 个文件里有副本（`total`、`qSum`、`qTotRegion`、`S`）

```lean
import Mathlib

namespace TradingPostNSW.Leontief

/-- A Fisher-market instance with `n` agents and `m` divisible goods (one unit of each):
Leontief coefficients `v i j` and budgets `B i` (Brânzei–Gkatzelis–Mehta, §2, p. 6). -/
structure Instance (n m : ℕ) where
  v : Fin n → Fin m → ℝ
  B : Fin n → ℝ

variable {n m : ℕ}

/-- The demand set `D_i = {j | v_{i,j} > 0}` of agent `i` (proof of Theorem 4.7, p. 15). -/
noncomputable def D (I : Instance n m) (i : Fin n) : Finset (Fin m) :=
  Finset.univ.filter (fun j => 0 < I.v i j)

/-- Standing assumptions of §2, p. 6: at least one good, `v_i ∈ ℝ^m_+`, budgets `B_i ≥ 1`,
and every agent demands at least one good (needed for the Leontief minimum). -/
structure Standing (I : Instance n m) : Prop where
  pos_m : 0 < m
  v_nonneg : ∀ i j, 0 ≤ I.v i j
  one_le_B : ∀ i, 1 ≤ I.B i
  D_nonempty : ∀ i, (D I i).Nonempty

/-- Perfect competition (§4, p. 12): every good is demanded by two distinct agents. -/
def PerfectCompetition (I : Instance n m) : Prop :=
  ∀ j, ∃ i k, i ≠ k ∧ 0 < I.v i j ∧ 0 < I.v k j

/-- Leontief utility `u_i(y) = min_{j ∈ D_i} y_j / v_{i,j}` (p. 6). The `else` branch is
never reached under `Standing`. -/
noncomputable def u (I : Instance n m) (i : Fin n) (y : Fin m → ℝ) : ℝ :=
  if hD : (D I i).Nonempty then (D I i).inf' hD (fun j => y j / I.v i j) else 0

/-- Feasible allocations `F = {x | x_{i,j} ≥ 0, Σ_i x_{i,j} = 1}` (p. 6). -/
def Feasible (I : Instance n m) (x : Fin n → Fin m → ℝ) : Prop :=
  (∀ i j, 0 ≤ x i j) ∧ ∀ j, ∑ i, x i j = 1

/-- Total budget `B = Σ_i B_i` (p. 6). -/
def totalBudget (I : Instance n m) : ℝ := ∑ i, I.B i

/-- Nash social welfare `NSW(x) = (Π_i u_i(x_i)^{B_i})^{1/B}` (p. 6). -/
noncomputable def NSW (I : Instance n m) (x : Fin n → Fin m → ℝ) : ℝ :=
  (∏ i, (u I i (x i)) ^ (I.B i)) ^ (1 / totalBudget I)

/-- Trading Post strategy set `S_i = {b_i ∈ [0, B_i]^m | Σ_j b_{i,j} = B_i}` (p. 12). -/
def Strategy (I : Instance n m) (i : Fin n) (bi : Fin m → ℝ) : Prop :=
  (∀ j, 0 ≤ bi j ∧ bi j ≤ I.B i) ∧ ∑ j, bi j = I.B i

/-- Effective bid with entrance fee `Δ`: `b̄_{i,j} = b_{i,j}` if `b_{i,j} ≥ Δ`, else `0` (p. 14). -/
noncomputable def effBid (Δ : ℝ) (b : Fin n → Fin m → ℝ) (i : Fin n) (j : Fin m) : ℝ :=
  if Δ ≤ b i j then b i j else 0

/-- Allocation of `TP(Δ)`: `x_{i,j} = b̄_{i,j} / Σ_k b̄_{k,j}` if `b̄_{i,j} > 0`, else `0` (p. 14). -/
noncomputable def tpAlloc (Δ : ℝ) (b : Fin n → Fin m → ℝ) (i : Fin n) (j : Fin m) : ℝ :=
  if 0 < effBid Δ b i j then effBid Δ b i j / ∑ k, effBid Δ b k j else 0

/-- Pure Nash equilibrium of `TP(Δ)`: every agent plays a strategy in `S_i`, and no unilateral
deviation to another strategy in `S_i` raises its Leontief utility. -/
def IsPNE (I : Instance n m) (Δ : ℝ) (b : Fin n → Fin m → ℝ) : Prop :=
  (∀ i, Strategy I i (b i)) ∧
    ∀ i (b' : Fin m → ℝ), Strategy I i b' →
      u I i (tpAlloc Δ (Function.update b i b') i) ≤ u I i (tpAlloc Δ b i)

/-- Prices read off the bids, `p_j = Σ_i b_{i,j}` (proof of Theorem 4.7, p. 15). -/
def bidPrice (b : Fin n → Fin m → ℝ) (j : Fin m) : ℝ := ∑ i, b i j

/-- `φ_i(p) = Σ_j v_{i,j} p_j`, the money agent `i` needs for unit utility at prices `p` (p. 22). -/
def phi (I : Instance n m) (i : Fin n) (p : Fin m → ℝ) : ℝ := ∑ j, I.v i j * p j

/-- `ε`-market equilibrium (Definition 4.6, p. 15), with bundles `y ≥ 0` in clause (iii). -/
structure IsEpsME (I : Instance n m) (ε : ℝ) (p : Fin m → ℝ) (x : Fin n → Fin m → ℝ) : Prop where
  p_nonneg : ∀ j, 0 ≤ p j
  x_nonneg : ∀ i j, 0 ≤ x i j
  supply : ∀ j, ∑ i, x i j ≤ 1
  sold : ∀ j, 0 < p j → ∑ i, x i j = 1
  budget : ∀ i, ∑ j, x i j * p j = I.B i
  eps_opt : ∀ i (y : Fin m → ℝ), (∀ j, 0 ≤ y j) → ∑ j, p j * y j ≤ I.B i →
    u I i y ≤ u I i (x i) * (1 + ε)

/-- The fraction `φ_{i,j} = x_{i,j} / v_{i,j}` of good `j` that agent `i` receives, relative to
```
（后面还有 11 行没有显示）

### 183. FoundationsRL_GeneralDM_Divergences
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsRL.GeneralDM.totalVariationDiscrete`　第 0 层，11 篇，领域 markov-chain 第 7，另有 10 个文件里有副本（`tvDist`、`totalVariation`、`tv`、`totalVariationDiscrete`）

```lean
import Mathlib

namespace FoundationsRL.GeneralDM

/-- Squared Hellinger distance between two discrete probability distributions `P`, `Q` over a
finite outcome type `Y` (Foster & Rakhlin, *Foundations of Reinforcement Learning and Interactive
Decision Making*, arXiv:2312.16730v1, p. 96, Eq. (6.6) discussion, specializing the general
dominating-measure formula (6.5) to the counting measure on the finite type `Y`):

`D²_H(P, Q) := Σ_y (√(P y) − √(Q y))²`. -/
noncomputable def hellingerSq {Y : Type*} [Fintype Y] (P Q : Y → ℝ) : ℝ :=
  ∑ y, (Real.sqrt (P y) - Real.sqrt (Q y)) ^ 2

/-- Total variation distance between two discrete probability distributions `P`, `Q` over a
finite outcome type `Y` (Foster & Rakhlin, arXiv:2312.16730v1, p. 96, specializing (6.5) to the
counting measure): `D_TV(P, Q) := (1/2) · Σ_y |P y − Q y|`. -/
noncomputable def totalVariationDiscrete {Y : Type*} [Fintype Y] (P Q : Y → ℝ) : ℝ :=
  (1 / 2) * ∑ y, |P y - Q y|

/-- Kullback-Leibler divergence between two discrete probability distributions `P`, `Q` over a
finite outcome type `Y` (Foster & Rakhlin, arXiv:2312.16730v1, p. 96, specializing (6.5) to the
counting measure): `D_KL(P ∥ Q) := Σ_y P y · log(P y / Q y)` when `P` is absolutely continuous
with respect to `Q` (i.e. `Q y = 0 → P y = 0` for every `y`), and `+∞` (Lean's `⊤` in `ENNReal`)
otherwise, matching the book's own two-case definition of `D_KL` on p. 96. -/
noncomputable def klDivDiscrete {Y : Type*} [Fintype Y] (P Q : Y → ℝ) : ENNReal :=
  if ∀ y, Q y = 0 → P y = 0 then
    ENNReal.ofReal (∑ y, P y * Real.log (P y / Q y))
  else
    ⊤

end FoundationsRL.GeneralDM
```

### 184. WassersteinDRO_Duality_ambiguitySet
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Duality.ambiguitySet`　第 1 层，5 篇，领域 wasserstein 第 5，另有 1 个文件里有副本（`ambiguitySet`）

```lean
import Mathlib
import Definitions.Def_WassersteinDRO_Duality_wassersteinDistance

open MeasureTheory

namespace WassersteinDRO.Duality

/-- The Wasserstein ambiguity set, Kuhn et al. 2019, p. 6, displayed equation just before
eq. (6): `Bε,p(PN) = {Q ∈ P(Ξ) : Wp(Q,PN) ≤ ε}`, the ball of radius `ε ≥ 0` around the
nominal distribution `PN` in the type-`p` Wasserstein distance, restricted to probability
measures supported on the closed set `Ξ`. "Supported on `Ξ`" is encoded as `Q Ξᶜ = 0`
(the complement is `Q`-null), the standard measure-theoretic reading of `Q ∈ P(Ξ)`. -/
def ambiguitySet {E : Type*} [MeasurableSpace E] [NormedAddCommGroup E]
    (ε p : ℝ) (Ξ : Set E) (PN : Measure E) : Set (Measure E) :=
  {Q | Q Set.univ = 1 ∧ Q Ξᶜ = 0 ∧ wassersteinDistance p Q PN ≤ ENNReal.ofReal ε}

end WassersteinDRO.Duality
```

### 185. BlottoLP_Flow_ZeroSum
共 7 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BlottoLP.Flow.pureMixed`　第 0 层，16 篇，全局榜 第 192，另有 19 个文件里有副本（`CharVec`、`pureLottery`、`chi`、`pointMass`）

```lean
import Mathlib

namespace BlottoLP.Flow

open Finset

/-- A mixed strategy on a finite set of pure strategies `α`: a weight function that is
non-negative and sums to `1`. -/
def IsMixed {α : Type*} [Fintype α] (σ : α → ℝ) : Prop :=
  (∀ a, 0 ≤ σ a) ∧ ∑ a, σ a = 1

/-- The mixed strategy that plays the pure strategy `a` with probability `1`. -/
def pureMixed {α : Type*} [DecidableEq α] (a : α) : α → ℝ :=
  fun a' => if a' = a then 1 else 0

/-- Expected payoff of the row player in the finite two-player zero-sum game with payoff
`M a b` (row player's payoff when she plays `a` and the column player plays `b`; the column
player receives `- M a b`), when the players use the weight functions `σ` and `τ`. -/
def expPay {α β : Type*} [Fintype α] [Fintype β] (M : α → β → ℝ) (σ : α → ℝ) (τ : β → ℝ) : ℝ :=
  ∑ a, ∑ b, σ a * τ b * M a b

/-- `(σ, τ)` is a (mixed) Nash equilibrium of the zero-sum game `M`: both are mixed strategies,
the row player cannot raise her expected payoff by deviating, and the column player cannot raise
his (which is `- expPay M σ τ`) by deviating. -/
def IsNashEq {α β : Type*} [Fintype α] [Fintype β] (M : α → β → ℝ) (σ : α → ℝ) (τ : β → ℝ) :
    Prop :=
  IsMixed σ ∧ IsMixed τ ∧
    (∀ σ' : α → ℝ, IsMixed σ' → expPay M σ' τ ≤ expPay M σ τ) ∧
    (∀ τ' : β → ℝ, IsMixed τ' → expPay M σ τ ≤ expPay M σ τ')

/-- The row player's strategies that occur in some Nash equilibrium of `M`. -/
def nashRow {α β : Type*} [Fintype α] [Fintype β] (M : α → β → ℝ) : Set (α → ℝ) :=
  {σ | ∃ τ, IsNashEq M σ τ}

/-- `σ` is a maxmin strategy of the row player: for some level `v`, `σ` guarantees at least `v`
against every mixed strategy of the column player, and no mixed strategy `σ'` of the row player
guarantees more than `v` (against every `σ'` some mixed `τ` holds the row player to at most `v`). -/
def IsMaxmin {α β : Type*} [Fintype α] [Fintype β] (M : α → β → ℝ) (σ : α → ℝ) : Prop :=
  IsMixed σ ∧ ∃ v : ℝ,
    (∀ τ : β → ℝ, IsMixed τ → v ≤ expPay M σ τ) ∧
    (∀ σ' : α → ℝ, IsMixed σ' → ∃ τ : β → ℝ, IsMixed τ ∧ expPay M σ' τ ≤ v)

/-- `τ` is a minmax strategy of the column player: for some level `v`, `τ` holds the row player
to at most `v` against every mixed strategy of hers, and no mixed strategy `τ'` of the column
player holds her below `v`. -/
def IsMinmax {α β : Type*} [Fintype α] [Fintype β] (M : α → β → ℝ) (τ : β → ℝ) : Prop :=
  IsMixed τ ∧ ∃ v : ℝ,
    (∀ σ : α → ℝ, IsMixed σ → expPay M σ τ ≤ v) ∧
    (∀ τ' : β → ℝ, IsMixed τ' → ∃ σ : α → ℝ, IsMixed σ ∧ v ≤ expPay M σ τ')

end BlottoLP.Flow
```

### 186. AgrawalGoyalTS_TwoArmed_BetaBinomial
共 7 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `AgrawalGoyalTS.TwoArmed.binomPMF`　第 0 层，6 篇，全局榜 第 197，另有 5 个文件里有副本（`binomPMF`、`binomialProbabilityMass`、`binPmf`、`binomWeight`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace AgrawalGoyalTS.TwoArmed

/-- Binomial probability mass function `f^B_{n,p}(k) = C(n,k) p^k (1-p)^(n-k)`
(meaningful for `p ∈ [0,1]` and `k ≤ n`). -/
noncomputable def binomPMF (n : ℕ) (p : ℝ) (k : ℕ) : ℝ :=
  (n.choose k : ℝ) * p ^ k * (1 - p) ^ (n - k)

/-- Binomial cdf at a real point: `F^B_{n,p}(x) = Pr(Binomial(n,p) ≤ x)`. -/
noncomputable def binomCDF (n : ℕ) (p : ℝ) (x : ℝ) : ℝ :=
  ∑ k ∈ (Finset.range (n + 1)).filter (fun k : ℕ => (k : ℝ) ≤ x), binomPMF n p k

/-- Upper binomial tail at a real point: `Pr(Binomial(n,p) ≥ x)`. -/
noncomputable def binomUpper (n : ℕ) (p : ℝ) (x : ℝ) : ℝ :=
  ∑ k ∈ (Finset.range (n + 1)).filter (fun k : ℕ => x ≤ (k : ℝ)), binomPMF n p k

/-- An integer `m` is a median of `Binomial(n,p)` if `Pr(X ≤ m) ≥ 1/2` and `Pr(X ≥ m) ≥ 1/2`
(Agrawal–Goyal, App. B, p. 13). -/
def IsBinomialMedian (n : ℕ) (p : ℝ) (m : ℤ) : Prop :=
  1 / 2 ≤ binomCDF n p (m : ℝ) ∧ 1 / 2 ≤ binomUpper n p (m : ℝ)

/-- Beta cdf `F^beta_{α,β}(y) = Pr(Beta(α,β) ≤ y)` (Mathlib's `betaMeasure`). -/
noncomputable def betaCDF (α β y : ℝ) : ℝ :=
  (betaMeasure α β (Set.Iic y)).toReal

/-- `Beta(a+1, b+1)` is a probability measure for natural `a, b`. -/
instance instIsProbabilityMeasureBetaSucc (a b : ℕ) :
    IsProbabilityMeasure (betaMeasure ((a : ℝ) + 1) ((b : ℝ) + 1)) :=
  isProbabilityMeasureBeta (by positivity) (by positivity)

/-- The law of an infinite i.i.d. sequence `W_0, W_1, …` of `Beta(a+1, b+1)` random variables. -/
noncomputable def betaTrials (a b : ℕ) : Measure (ℕ → ℝ) :=
  Measure.infinitePi (fun _ : ℕ => betaMeasure ((a : ℝ) + 1) ((b : ℝ) + 1))

/-- The number of trials before the first success of the experiment "the trial value exceeds
`y`": the least `n` with `y < ω n`, and `⊤` if no trial ever succeeds. With
`ω ∼ betaTrials s (j - s)` this is the paper's `X(j, s, y)` (p. 6). -/
noncomputable def firstExceed (y : ℝ) (ω : ℕ → ℝ) : ℕ∞ :=
  ⨅ (n : ℕ) (_ : y < ω n), (n : ℕ∞)

end AgrawalGoyalTS.TwoArmed
```

### 187. NesterovFB_Rates_Algorithm
共 6 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NesterovFB.Rates.theta`　第 0 层，4 篇，全局榜 第 198，另有 1 个文件里有副本（`theta`）

```lean
import Mathlib
import Definitions.Def_ThreeOpSplitting_ConvexRates_Problem

namespace NesterovFB.Rates

/-- The objective Θ = Ψ + Φ of problem (1), valued in ℝ ∪ {±∞} (Ψ may take the value +∞). -/
noncomputable def theta {H : Type*} (Ψ : H → EReal) (Φ : H → ℝ) (x : H) : EReal :=
  Ψ x + (Φ x : EReal)

/-- The extrapolated point y_k = x_k + (k−1)/(k+α−1)·(x_k − x_{k−1}) of algorithm (2). -/
noncomputable def extrap {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (α : ℝ) (x : ℕ → H) (k : ℕ) : H :=
  x k + (((k : ℝ) - 1) / ((k : ℝ) + α - 1)) • (x k - x (k - 1))

/-- (x_k) is generated by algorithm (2) from k = 1 on, with `P` playing the role of prox_{sΨ}:
x_{k+1} = P(y_k − s∇Φ(y_k)) for every k ≥ 1. -/
def IsAccelFBRun {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (Φ : H → ℝ) (P : H → H) (α s : ℝ) (x : ℕ → H) : Prop :=
  ∀ k : ℕ, 1 ≤ k → x (k + 1) = P (extrap α x k - s • gradient Φ (extrap α x k))

/-- The operator G_s(y) = (1/s)(y − prox_{sΨ}(y − s∇Φ(y))), with `P` playing the role of
prox_{sΨ}. -/
noncomputable def gradMap {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] (Φ : H → ℝ) (P : H → H) (s : ℝ) (y : H) : H :=
  (1 / s) • (y - P (y - s • gradient Φ y))

/-- The auxiliary sequence z_k = x_k + (k−1)/(α−1)·(x_k − x_{k−1}) of (6). -/
noncomputable def zSeq {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (α : ℝ) (x : ℕ → H) (k : ℕ) : H :=
  x k + (((k : ℝ) - 1) / (α - 1)) • (x k - x (k - 1))

/-- The energy (5):
E(k) = 2s/(α−1)·(k+α−2)²·(Θ(x_k) − Θ(x*)) + (α−1)‖z_k − x*‖², valued in ℝ ∪ {±∞}. -/
noncomputable def energy {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (Ψ : H → EReal) (Φ : H → ℝ) (α s : ℝ) (x : ℕ → H) (xstar : H) (k : ℕ) : EReal :=
  ((2 * s / (α - 1) * ((k : ℝ) + α - 2) ^ 2 : ℝ) : EReal) * (theta Ψ Φ (x k) - theta Ψ Φ xstar)
    + (((α - 1) * ‖zSeq α x k - xstar‖ ^ 2 : ℝ) : EReal)

end NesterovFB.Rates
```

### 188. OnlinePrimalDual_OnlineSetCover_potential
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OnlinePrimalDual.OnlineSetCover.potential`　第 2 层，3 篇，领域 online-algorithms 第 3，另有 1 个文件里有副本（`potential1`、`potential`）

```lean
import Mathlib
import Definitions.Def_OnlinePrimalDual_OnlineSetCover_SetCoverInstance
import Definitions.Def_OnlinePrimalDual_OnlineSetCover_elementWeight
import Definitions.Def_OnlinePrimalDual_OnlineSetCover_coveredBy

namespace OnlinePrimalDual.OnlineSetCover

open Classical in
/-- The potential function driving the deterministic online algorithm (p. 136-137, PDF p. 47-48):
`Φ = ∑_{e∉C̄} n^{2we} + n·exp((1/2α)∑_s(cs·χC(s) − 3ws·cs·log n))`, where `n = |X|` is the (known
in advance, per `SetCoverInstance`'s docstring) number of elements, `χC` is `C`'s characteristic
function, and `α` is the current guess of `c(COPT)`. Both the sum over uncovered elements and the
inner sum over sets are literal transcriptions of the displayed formula; `n` is cast from
`Fintype.card E` rather than taken as a free parameter, matching the book's use of the same
symbol `n` for both "number of elements" and the potential's base/exponent. -/
noncomputable def potential {E T : Type*} [Fintype E] [Fintype T] [DecidableEq T]
    (inst : SetCoverInstance E T) (w : T → ℝ) (C : Finset T) (α : ℝ) : ℝ :=
  let n : ℝ := (Fintype.card E : ℝ)
  (∑ e ∈ Finset.univ.filter (fun e => ¬ coveredBy inst C e), n ^ (2 * elementWeight inst w e)) +
    n * Real.exp ((1 / (2 * α)) *
      ∑ t : T, (inst.c t * (if t ∈ C then (1 : ℝ) else 0) - 3 * w t * inst.c t * Real.log n))

end OnlinePrimalDual.OnlineSetCover
```

### 189. BertsekasKConvex
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `BertsekasKConvex`　第 0 层，3 篇，全局榜 第 199

```lean
import Mathlib

/-- Definition 4.2.1 of Bertsekas, "Dynamic Programming and Optimal Control",
Vol. I, 3rd ed.: a real-valued function `g` is `K`-convex (`K ≥ 0`) if
`K + g(z + y) ≥ g(y) + z * (g(y) - g(y - b)) / b` for all `z ≥ 0`, `b > 0`
and `y`.  This is the notion underlying the optimality of multiperiod `(s, S)`
inventory policies. -/
def BertsekasKConvex (K : ℝ) (g : ℝ → ℝ) : Prop :=
  ∀ z b y : ℝ, 0 ≤ z → 0 < b →
    g y + (z / b) * (g y - g (y - b)) ≤ K + g (z + y)
```

### 190. NSWApxHard_Reduction_Welfare
共 11 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NSWApxHard.Reduction.utility`　第 0 层，5 篇，全局榜 第 201，另有 10 个文件里有副本（`load`、`utility`）

```lean
import Mathlib

namespace NSWApxHard.Reduction

open Finset

section Generic

variable {A B : Type} [Fintype A] [Fintype B] [DecidableEq A]

/-- Additive utility of agent `a` under the allocation `x` (Lee, p. 1): `x` sends every item to
exactly one agent (the partition `{B_a}`), and `u_a(x) = ∑_{i ∈ B_a} u a i`. -/
def utility (u : A → B → ℝ) (x : B → A) (a : A) : ℝ :=
  ∑ i ∈ univ.filter (fun i => x i = a), u a i

/-- Nash social welfare of the allocation `x` (Lee, p. 1): the geometric mean
`(∏_a u_a(x))^{1/n}` of the agents' utilities, `n = |A|`. -/
noncomputable def nsw (u : A → B → ℝ) (x : B → A) : ℝ :=
  (∏ a, utility u x a) ^ ((1 : ℝ) / Fintype.card A)

/-- `x` maximizes the Nash social welfare over all allocations. -/
def IsOptimal (u : A → B → ℝ) (x : B → A) : Prop :=
  ∀ y : B → A, nsw u y ≤ nsw u x

end Generic

/-- Self-delimiting binary code of a natural number: each binary digit of `k` (least significant
first, as in `Nat.bits`) is preceded by `true`, and the code ends with `false`. Its length is
`2 ⌈log₂ (k + 1)⌉ + 1`. -/
def natBits (k : ℕ) : List Bool :=
  (Nat.bits k).flatMap (fun b => [true, b]) ++ [false]

/-- An input of the Nash-social-welfare decision problem: `n` agents, `m` items, natural-number
utilities `u a i`, and a natural-number threshold `T` for the product of the utilities. -/
structure NSWInput where
  n : ℕ
  m : ℕ
  u : Fin n → Fin m → ℕ
  T : ℕ

namespace NSWInput

/-- The binary encoding of an input: `n`, `m`, `T`, then the utilities `u a i` row by row (agent
`a = 0, …, n-1`, and within a row item `i = 0, …, m-1`), every number by `natBits`. -/
def enc (P : NSWInput) : List Bool :=
  natBits P.n ++ natBits P.m ++ natBits P.T ++
    (List.ofFn fun a : Fin P.n => (List.ofFn fun i : Fin P.m => natBits (P.u a i)).flatten).flatten

/-- Nash social welfare of the allocation `x` (item `i` goes to agent `x i`) in the input `P`. -/
noncomputable def nswOf (P : NSWInput) (x : Fin P.m → Fin P.n) : ℝ :=
  nsw (fun a i => (P.u a i : ℝ)) x

/-- The welfare threshold `τ = T^{1/n}` of the input: `nswOf x ≥ τ` iff the product of the
utilities is at least `T`. -/
noncomputable def tau (P : NSWInput) : ℝ :=
  (P.T : ℝ) ^ ((1 : ℝ) / P.n)

end NSWInput

/-- The encoding of NSW inputs used for the complexity statements. -/
def encNSW (P : NSWInput) : List Bool := P.enc

/-- Yes-instances of the gap problem: at least one agent, `n ≤ m` (Lee, p. 1), `T ≥ 1`, and some
allocation has Nash social welfare at least `τ`. -/
def nswYes (P : NSWInput) : Prop :=
  1 ≤ P.n ∧ P.n ≤ P.m ∧ 1 ≤ P.T ∧ ∃ x : Fin P.m → Fin P.n, P.tau ≤ P.nswOf x

/-- No-instances of the gap problem for the factor `μ`: at least one agent, `n ≤ m`, `T ≥ 1`, and
every allocation has Nash social welfare at most `τ / μ`. -/
def nswNo (μ : ℝ) (P : NSWInput) : Prop :=
  1 ≤ P.n ∧ P.n ≤ P.m ∧ 1 ≤ P.T ∧ ∀ x : Fin P.m → Fin P.n, P.nswOf x ≤ P.tau / μ

end NSWApxHard.Reduction
```

### 191. Supermodularity_Lattices_InducedSetOrder
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Supermodularity.Lattices.InducedSetOrder`　第 0 层，5 篇，全局榜 第 203

```lean
import Mathlib

namespace Supermodularity.Lattices

/-- The induced (Veinott/strong) set ordering `⊑` on subsets of a lattice `X`:
`InducedSetOrder A B` says `A ⊑ B`. -/
def InducedSetOrder {X : Type*} [Lattice X] (A B : Set X) : Prop :=
  ∀ ⦃a : X⦄, a ∈ A → ∀ ⦃b : X⦄, b ∈ B → a ⊓ b ∈ A ∧ a ⊔ b ∈ B

end Supermodularity.Lattices
```

### 192. SwitchOptStop_Boundary_Value
共 26 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SwitchOptStop.Boundary.pd`　第 0 层，9 篇，全局榜 第 206，另有 9 个文件里有副本（`partialDeriv`、`pd`、`partialJ`、`dFoot`）

```lean
import Mathlib
import Definitions.Def_SwitchOptStop_Boundary_Model

namespace SwitchOptStop.Boundary

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

variable {Ω : Type} [MeasurableSpace Ω]

/-- `P_{ι,·}`: the measure `P` conditioned on the initial regime `α₀ = ι`. Together with the flow
`X x` (resp. `Xt i z`) it is the law `P_{ι,x}` (resp. `P_{ι,z}`) of the paper. -/
noncomputable def Pι (S : Setting Ω) (ι : Fin 2) : Measure Ω :=
  ProbabilityTheory.cond S.P {ω | S.α 0 ω = ι}

/-- `Λ_t = ∫₀ᵗ λ(α_s) ds` (p. 8). -/
noncomputable def Λ (m : Model) (S : Setting Ω) (t : ℝ) (ω : Ω) : ℝ :=
  ∫ u in (0 : ℝ)..t, m.lam (S.α u.toNNReal ω)

/-- The discounted running cost `e^{−Λ_t} H(α_t, X_t)` of (2.1), for the process started at `x`. -/
noncomputable def costV (m : Model) (S : Setting Ω) (x : Pt) : ℝ → Ω → ℝ :=
  fun t ω => Real.exp (-Λ m S t ω) * m.H (S.α t.toNNReal ω) (S.X x t.toNNReal ω)

/-- The discounted truncated cost `e^{−Λ_t} H^N(α_t, X_t)` of (3.4). -/
noncomputable def costVN (m : Model) (S : Setting Ω) (N : ℝ) (x : Pt) : ℝ → Ω → ℝ :=
  fun t ω => Real.exp (-Λ m S t ω) * HN m N (S.α t.toNNReal ω) (S.X x t.toNNReal ω)

/-- The discounted cost `e^{−Λ_t} H^N(α_t, (X̃¹_t, 0))` of (2.7), for `X̃¹` started at `z`. -/
noncomputable def cost1N (m : Model) (S : Setting Ω) (N : ℝ) (z : ℝ) : ℝ → Ω → ℝ :=
  fun t ω => Real.exp (-Λ m S t ω) * HN m N (S.α t.toNNReal ω) ![S.Xt 0 z t.toNNReal ω, 0]

/-- The value `V(ι, x)` of (2.1), in `EReal`: the infimum over the stopping times of `(α, X)`. -/
noncomputable def valueE (m : Model) (S : Setting Ω) (ι : Fin 2) (x : Pt) : EReal :=
  stopValE (Pι S ι) (S.𝔾 x) (costV m S x)

/-- The value function `V(ι, x)` of (2.1), as a real number. -/
noncomputable def value (m : Model) (S : Setting Ω) (ι : Fin 2) (x : Pt) : ℝ :=
  (valueE m S ι x).toReal

/-- The value `V^N(ι, x)` of (3.4), in `EReal`. -/
noncomputable def valueNE (m : Model) (S : Setting Ω) (N : ℝ) (ι : Fin 2) (x : Pt) : EReal :=
  stopValE (Pι S ι) (S.𝔾 x) (costVN m S N x)

/-- The value function `V^N(ι, x)` of (3.4), as a real number. -/
noncomputable def valueN (m : Model) (S : Setting Ω) (N : ℝ) (ι : Fin 2) (x : Pt) : ℝ :=
  (valueNE m S N ι x).toReal

/-- The value `Ṽ^{1,N}(ι, z)` of (2.7), in `EReal`: the infimum over the stopping times of
`(α, X̃¹)`. -/
noncomputable def value1NE (m : Model) (S : Setting Ω) (N : ℝ) (ι : Fin 2) (z : ℝ) : EReal :=
  stopValE (Pι S ι) (S.𝔾₁ z) (cost1N m S N z)

/-- The value function `Ṽ^{1,N}(ι, z)` of (2.7), as a real number. -/
noncomputable def value1N (m : Model) (S : Setting Ω) (N : ℝ) (ι : Fin 2) (z : ℝ) : ℝ :=
  (value1NE m S N ι z).toReal

/-- The `ι`-th layer `C_ι = {x ∈ (0, ∞)² : V(ι, x) < 0}` of the continuation region (3.3). -/
def contSet (m : Model) (S : Setting Ω) (ι : Fin 2) : Set Pt :=
  {x | x ∈ openQuadrant ∧ value m S ι x < 0}

/-- The `ι`-th layer `D_ι = {x ∈ (0, ∞)² : V(ι, x) = 0}` of the stopping region (3.3). -/
def stopSet (m : Model) (S : Setting Ω) (ι : Fin 2) : Set Pt :=
  {x | x ∈ openQuadrant ∧ value m S ι x = 0}

/-- The `ι`-th layer of `D^N_ε = {V^N ≥ −ε}` (p. 8), inside `(0, ∞)²`; `ε = 0` gives `D^N`. -/
def stopSetN (m : Model) (S : Setting Ω) (N ε : ℝ) (ι : Fin 2) : Set Pt :=
  {x | x ∈ openQuadrant ∧ -ε ≤ valueN m S N ι x}

/-- The first entry time `τ_A = inf{t ≥ 0 : X_t ∈ A_{α_t}}` (2.6) of `(α, X x)` into the set
`A = ⋃_ι {ι} × A ι`, with `inf ∅ = ∞`. -/
noncomputable def entryTime (S : Setting Ω) (x : Pt) (A : Fin 2 → Set Pt) (ω : Ω) :
    WithTop ℝ≥0 :=
  ⨅ t ∈ {t : ℝ≥0 | S.X x t ω ∈ A (S.α t ω)}, (t : WithTop ℝ≥0)

/-- The first entry time of `(α, X̃¹)`, started at `z`, into `⋃_ι {ι} × A ι`, with `inf ∅ = ∞`. -/
noncomputable def entryTime1 (S : Setting Ω) (z : ℝ) (A : Fin 2 → Set ℝ) (ω : Ω) :
    WithTop ℝ≥0 :=
  ⨅ t ∈ {t : ℝ≥0 | S.Xt 0 z t ω ∈ A (S.α t ω)}, (t : WithTop ℝ≥0)

/-- The optimal stopping boundary `b_ι(x₁) = inf{x₂ > 0 : V(ι, x₁, x₂) = 0}` (p. 10). In Lean the
```
（后面还有 68 行没有显示）

### 193. SpectralSparsify_Sampling_BernoulliSubset
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SpectralSparsify.Sampling.outcomeProb`　第 0 层，3 篇，全局榜 第 208，另有 1 个文件里有副本（`pbWeight`、`outcomeProb`）

```lean
import Mathlib

namespace SpectralSparsify.Sampling

/-- Independent Bernoulli selection of the elements of a finite set `E`: each `e ∈ E` is kept
independently with probability `p e`. The outcome is the set `T ⊆ E` of kept elements, and its
probability is `Pr[T] = ∏_{e ∈ T} p e · ∏_{e ∈ E \ T} (1 - p e)`. -/
def outcomeProb {α : Type*} [DecidableEq α] (E : Finset α) (p : α → ℝ) (T : Finset α) : ℝ :=
  (∏ e ∈ T, p e) * ∏ e ∈ E \ T, (1 - p e)

open scoped Classical in
/-- The probability `Pr[P] = ∑_{T ⊆ E, P T} Pr[T]` of an event `P` (a property of the outcome `T`)
under independent Bernoulli selection from `E` with probabilities `p`. -/
noncomputable def prob {α : Type*} [DecidableEq α] (E : Finset α) (p : α → ℝ)
    (P : Finset α → Prop) : ℝ :=
  ∑ T ∈ E.powerset, if P T then outcomeProb E p T else 0

/-- The expectation `E[X] = ∑_{T ⊆ E} Pr[T] · X(T)` of a real random variable `X` (a function of
the outcome `T`) under independent Bernoulli selection from `E` with probabilities `p`. -/
noncomputable def expect {α : Type*} [DecidableEq α] (E : Finset α) (p : α → ℝ)
    (X : Finset α → ℝ) : ℝ :=
  ∑ T ∈ E.powerset, outcomeProb E p T * X T

end SpectralSparsify.Sampling
```

### 194. WassersteinDRO_Shrinkage_psdSqrt
共 1 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Shrinkage.psdSqrt`　第 0 层，4 篇，全局榜 第 209，另有 2 个文件里有副本（`psdSqrt`）

```lean
import Mathlib

open Classical

namespace WassersteinDRO.Shrinkage

/-- The positive-semidefinite square root of a matrix, `Σ^{1/2}`. Redefined locally in this
chapter's own namespace, matching `02-gelbrich`'s definition of the same name: `02-gelbrich`
is not yet a published mission, so a draft item cannot import another draft
(`CAPTAIN_ADDENDUM_WAVE2.md`, rule 5). -/
noncomputable def psdSqrt {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℝ) :
    Matrix n n ℝ :=
  if h : ∃ B : Matrix n n ℝ, B.PosSemidef ∧ B * B = A then h.choose else 0

end WassersteinDRO.Shrinkage
```

### 195. VanderbeiLP_SelfDual_HomogeneousSelfDual
共 12 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VanderbeiLP.SelfDual.rho`　第 0 层，3 篇，全局榜 第 210，另有 2 个文件里有副本（`grad`、`rho`）

```lean
import Mathlib

open Matrix

namespace VanderbeiLP.SelfDual

/-- `A` is skew symmetric: `A = -Aᵀ` (Vanderbei, p. 323). -/
def IsSkewSymmetric {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  Aᵀ = -A

/-- `(x, z)` is feasible for the homogeneous self-dual problem (22.4)
`maximize 0 subject to Ax + z = 0, x, z ≥ 0` (Vanderbei, p. 325). -/
def SelfDualFeasible {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x z : Fin n → ℝ) : Prop :=
  A *ᵥ x + z = 0 ∧ (∀ j, 0 ≤ x j) ∧ ∀ j, 0 ≤ z j

/-- `(x, z)` is optimal for (22.4): it is feasible and its objective value, the zero linear
functional `0ᵀx`, is at least the objective value of every feasible `(x', z')`. -/
def SelfDualOptimal {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x z : Fin n → ℝ) : Prop :=
  SelfDualFeasible A x z ∧
    ∀ x' z' : Fin n → ℝ, SelfDualFeasible A x' z' →
      (0 : Fin n → ℝ) ⬝ᵥ x' ≤ (0 : Fin n → ℝ) ⬝ᵥ x

/-- The infeasibility `ρ(x, z) = Ax + z` (Vanderbei, p. 325). -/
def rho {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x z : Fin n → ℝ) : Fin n → ℝ :=
  A *ᵥ x + z

/-- The noncomplementarity `μ(x, z) = (1/n) xᵀz` (Vanderbei, p. 325). -/
noncomputable def mu {n : ℕ} (x z : Fin n → ℝ) : ℝ :=
  (1 / (n : ℝ)) * (x ⬝ᵥ z)

/-- The Euclidean norm `‖v‖ = (∑ⱼ vⱼ²)^{1/2}` (the book's `‖·‖` without subscript). -/
noncomputable def euclidNorm {n : ℕ} (v : Fin n → ℝ) : ℝ :=
  Real.sqrt (∑ j, v j ^ 2)

/-- The centrality residual `XZe - μ(x, z)e`, i.e. the vector with components
`xⱼ zⱼ - μ(x, z)`. -/
noncomputable def centralityResidual {n : ℕ} (x z : Fin n → ℝ) : Fin n → ℝ :=
  fun j => x j * z j - mu x z

/-- The neighbourhood of the central ray (Vanderbei, p. 327)
`N(β) = {(x, z) > 0 : ‖XZe - μ(x, z)e‖ ≤ β μ(x, z)}`:
every component of `x` and of `z` is strictly positive and the Euclidean norm of the
centrality residual is at most `β μ(x, z)`. -/
def Nbhd {n : ℕ} (β : ℝ) : Set ((Fin n → ℝ) × (Fin n → ℝ)) :=
  {p | (∀ j, 0 < p.1 j) ∧ (∀ j, 0 < p.2 j) ∧
    euclidNorm (centralityResidual p.1 p.2) ≤ β * mu p.1 p.2}

/-- `(Δx, Δz)` solves the step equations (22.5)–(22.6) at `(x, z)` with centering
parameter `δ`:
`AΔx + Δz = -(1 - δ) ρ(x, z)` and `ZΔx + XΔz = δ μ(x, z) e - XZe`
(the second written componentwise: `zⱼ Δxⱼ + xⱼ Δzⱼ = δ μ(x, z) - xⱼ zⱼ`). -/
def IsStepDirection {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (δ : ℝ)
    (x z dx dz : Fin n → ℝ) : Prop :=
  A *ᵥ dx + dz = (-(1 - δ)) • rho A x z ∧
    ∀ j, z j * dx j + x j * dz j = δ * mu x z - x j * z j

/-- The predictor step length (22.10), `θ = max{t : (x + tΔx, z + tΔz) ∈ N(1/2)}`,
taken as the supremum of that set of step lengths (the maximum need not be attained). -/
noncomputable def predictorStepLength {n : ℕ} (x z dx dz : Fin n → ℝ) : ℝ :=
  sSup {t : ℝ | (x + t • dx, z + t • dz) ∈ Nbhd (1 / 2 : ℝ)}

/-- The scaled direction `p = X^{-1/2} Z^{1/2} Δx` of (22.11):
`pⱼ = √zⱼ / √xⱼ · Δxⱼ`. -/
noncomputable def scaledDx {n : ℕ} (x z dx : Fin n → ℝ) : Fin n → ℝ :=
  fun j => Real.sqrt (z j) / Real.sqrt (x j) * dx j

/-- The scaled direction `q = X^{1/2} Z^{-1/2} Δz` of (22.11):
`qⱼ = √xⱼ / √zⱼ · Δzⱼ`. -/
noncomputable def scaledDz {n : ℕ} (x z dz : Fin n → ℝ) : Fin n → ℝ :=
  fun j => Real.sqrt (x j) / Real.sqrt (z j) * dz j

end VanderbeiLP.SelfDual
```

### 196. ShorNonsmooth_AlmostDiff_IsSubgradient
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ShorNonsmooth.AlmostDiff.IsSubgradient`　第 0 层，4 篇，全局榜 第 211

```lean
import Mathlib

namespace ShorNonsmooth.AlmostDiff

/-- Shor (1985), p. 9, inequality (1.3) and the Definition following it, for a function whose
domain is the whole space `E_n`: a vector `g` is a **subgradient** of `f` at `x₀` if
`f x - f x₀ ≥ (g, x - x₀)` for every `x ∈ E_n`. -/
def IsSubgradient {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x₀ g : EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ x : EuclideanSpace ℝ (Fin n), f x - f x₀ ≥ inner ℝ g (x - x₀)

end ShorNonsmooth.AlmostDiff
```

### 197. SubsetShrink_DFO_Model
共 8 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SubsetShrink.DFO.l0`　第 0 层，3 篇，全局榜 第 212，另有 3 个文件里有副本（`l0`、`nnz`）

```lean
import Mathlib

namespace SubsetShrink.DFO

/-! The composite problem (7), the quadratic upper bound `Q_L` (9), the thresholding operator
(11) and the discrete first-order (DFO) update (14) of Mazumder, Radchenko & Dedieu,
*Subset Selection with Shrinkage*, arXiv:1708.03288v4, §2.1 (p. 5) and §2.3 (pp. 8–9).
Vectors live in `ℝᵖ = EuclideanSpace ℝ (Fin p)`; `‖·‖` is the Euclidean norm `‖·‖₂`, `inner ℝ`
the Euclidean inner product and `gradient f` Mathlib's gradient. Coordinates are 0-based:
`Fin p` index `i` is the paper's coordinate `i.val + 1`. -/

/-- `ℝᵖ` with its Euclidean structure. -/
abbrev E (p : ℕ) := EuclideanSpace ℝ (Fin p)

/-- `‖β‖₀`: the number of nonzero coordinates of `β`. -/
noncomputable def l0 {p : ℕ} (β : E p) : ℕ :=
  (Finset.univ.filter (fun i => β i ≠ 0)).card

/-- `‖β‖₁ = ∑ᵢ |βᵢ|`. -/
noncomputable def l1 {p : ℕ} (β : E p) : ℝ :=
  ∑ i, |β i|

/-- The penalty `‖β‖_q` for `q ∈ {1, 2}` (§2.1, p. 5, and footnote 2: the norm itself, not its
`q`-th power): `‖β‖₁` when `q = 1`, and the Euclidean norm `‖β‖₂` otherwise. Every statement
of the mission assumes `q = 1 ∨ q = 2`. -/
noncomputable def lq {p : ℕ} (q : ℕ) (β : E p) : ℝ :=
  if q = 1 then l1 β else ‖β‖

/-- The objective of (7), p. 8: `F(β) = f(β) + λ‖β‖_q`. The sparsity constraint `‖β‖₀ ≤ k`
of (7) is carried separately. -/
noncomputable def F {p : ℕ} (f : E p → ℝ) (lam : ℝ) (q : ℕ) (β : E p) : ℝ :=
  f β + lam * lq q β

/-- The quadratic upper bound of (9), p. 8:
`Q_L(β; α) = f(α) + ⟨∇f(α), β − α⟩ + (L/2)‖β − α‖₂²`. -/
noncomputable def QL {p : ℕ} (f : E p → ℝ) (L : ℝ) (β α : E p) : ℝ :=
  f α + inner ℝ (gradient f α) (β - α) + L / 2 * ‖β - α‖ ^ 2

/-- `b ∈ S(u; k; μℓ_q)` ((11), p. 9): `b` is *a* minimizer (the set may have several
elements) of `½‖b − u‖₂² + μ‖b‖_q` over `{b : ‖b‖₀ ≤ k}`. -/
def IsThresh {p : ℕ} (u : E p) (k : ℕ) (μ : ℝ) (q : ℕ) (b : E p) : Prop :=
  l0 b ≤ k ∧ ∀ c : E p, l0 c ≤ k →
    1 / 2 * ‖b - u‖ ^ 2 + μ * lq q b ≤ 1 / 2 * ‖c - u‖ ^ 2 + μ * lq q c

/-- A sequence generated by the DFO algorithm (Step 1, (14), p. 9), indexed from `1` as
printed: `β⁽¹⁾` is `k`-sparse and, for every `m ≥ 1`,
`β⁽ᵐ⁺¹⁾ ∈ S(β⁽ᵐ⁾ − (1/L)∇f(β⁽ᵐ⁾); k; (λ/L)ℓ_q)`. Any element of the (possibly set-valued)
operator may be chosen at each step. The value `β 0` is unused and carries no hypothesis.
The stopping rule and Step 2 are not part of the sequence. -/
def IsDFORun {p : ℕ} (f : E p → ℝ) (L lam : ℝ) (q k : ℕ) (β : ℕ → E p) : Prop :=
  l0 (β 1) ≤ k ∧ ∀ m : ℕ, 1 ≤ m →
    IsThresh (β m - (1 / L) • gradient f (β m)) k (lam / L) q (β (m + 1))

end SubsetShrink.DFO
```

### 198. FoundationsML_Stability_Loss
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FoundationsML.Stability.Loss`　第 0 层，3 篇，全局榜 第 214

```lean
import Mathlib

namespace FoundationsML.Stability

/-- The loss of a hypothesis `h` at a labeled point `z = (x, y)` (Mohri, Rostamizadeh &
Talwalkar, *Foundations of Machine Learning*, 2nd ed., MIT Press 2018, p. 333-334, PDF p.
350-351): for a loss function `L : Y' × Y → ℝ_+`, `L_z(h) = L(h(x), y)`. -/
noncomputable def Loss {X Y Y' : Type*} (L : Y' → Y → ℝ) (h : X → Y') (z : X × Y) : ℝ :=
  L (h z.1) z.2

end FoundationsML.Stability
```

### 199. PhiDivRobust_Counterpart_phiDiv
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `PhiDivRobust.Counterpart.phiDiv`　第 0 层，3 篇，全局榜 第 215

```lean
import Mathlib
open Matrix

namespace PhiDivRobust.Counterpart

/-- The φ-divergence `I_φ(p, q) = ∑ᵢ qᵢ φ(pᵢ / qᵢ)` (Ben-Tal et al. 2013, p. 343, Eq. (2)), valued in
`EReal`. It is used only with `q > 0`, so the paper's conventions for `qᵢ = 0` are not needed. -/
noncomputable def phiDiv {m : ℕ} (φ : ℝ → EReal) (p q : Fin m → ℝ) : EReal :=
  ∑ i, (q i : EReal) * φ (p i / q i)

end PhiDivRobust.Counterpart
```

### 200. StartupExit_ExitChoice_OrderStats
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StartupExit.ExitChoice.h`　第 0 层，4 篇，全局榜 第 216，另有 3 个文件里有副本（`phiInvZero`、`pis`、`tau2`、`h`）

```lean
import Mathlib

open MeasureTheory

namespace StartupExit.ExitChoice

/-- The uniform law on `[-1, 1]`: one half of Lebesgue measure restricted to `[-1, 1]`. -/
noncomputable def unifMeasure : Measure ℝ :=
  (2 : ENNReal)⁻¹ • volume.restrict (Set.Icc (-1 : ℝ) 1)

/-- The distribution function `H(x) = (x + 1) / 2` of the uniform law on `[-1, 1]`
(only evaluated on `[-1, 1]`). -/
noncomputable def H (x : ℝ) : ℝ := (x + 1) / 2

/-- The density `h = 1 / 2` of the uniform law on `[-1, 1]`. -/
noncomputable def h : ℝ := 1 / 2

/-- `F(x, z) = H(x)^z`, Lemma 1 (i): distribution function of the highest of `z` draws. -/
noncomputable def Fcdf (x : ℝ) (z : ℕ) : ℝ := H x ^ z

/-- `f(x, z) = z H(x)^(z-1) h(x)`, Lemma 1 (i): its density (used for `z ≥ 1`). -/
noncomputable def fdens (x : ℝ) (z : ℕ) : ℝ := (z : ℝ) * H x ^ (z - 1) * h

/-- `G(x, z) = z H(x)^(z-1) - (z-1) H(x)^z`, Lemma 1 (ii): distribution function of the
second highest of `z` draws (used for `z ≥ 2`). -/
noncomputable def Gcdf (x : ℝ) (z : ℕ) : ℝ :=
  (z : ℝ) * H x ^ (z - 1) - ((z : ℝ) - 1) * H x ^ z

/-- `g(x, z) = z (z-1) H(x)^(z-2) (1 - H(x)) h(x)`, Lemma 1 (ii): its density
(used for `z ≥ 2`). -/
noncomputable def gdens (x : ℝ) (z : ℕ) : ℝ :=
  (z : ℝ) * ((z : ℝ) - 1) * H x ^ (z - 2) * (1 - H x) * h

/-- `X(1, z)`: expected highest of `z` i.i.d. uniform draws on `[-1, 1]`,
`∫_{-1}^{1} x f(x, z) dx`. -/
noncomputable def X1 (z : ℕ) : ℝ := ∫ x in (-1 : ℝ)..1, x * fdens x z

/-- `X(2, z)`: expected second highest of `z` i.i.d. uniform draws on `[-1, 1]`,
`∫_{-1}^{1} x g(x, z) dx`. -/
noncomputable def X2 (z : ℕ) : ℝ := ∫ x in (-1 : ℝ)..1, x * gdens x z

end StartupExit.ExitChoice
```

### 201. ImperfectTargeting_CostlessAds_Setting
共 18 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ImperfectTargeting.CostlessAds.αhat1`　第 0 层，3 篇，全局榜 第 217，另有 2 个文件里有副本（`thetaB`、`p1`、`αhat1`、`αhat2`）

```lean
import Mathlib
import Definitions.Def_ImperfectTargeting_CostlessAds_PricingGame

open MeasureTheory

namespace ImperfectTargeting.CostlessAds

/-- The two consumer groups: `a` (low valuation `A`) and `b` (high valuation `1`). -/
inductive Group
  | a
  | b
  deriving DecidableEq

/-- Message scope: `expected` messages only the consumers whose signal says they are in the
targeted group; `all` messages every consumer. -/
inductive Scope
  | expected
  | all
  deriving DecidableEq

/-- A stage-1 action: the targeted group and the message scope. -/
abbrev Action := Group × Scope

/-- Valuation of a group: `A` for group `a`, `1` for group `b`. -/
def val (A : ℝ) : Group → ℝ
  | .a => A
  | .b => 1

/-- Mass of targeted-group consumers a firm's messages reach: `α` when it messages its expected
target group, `1` when it messages everyone. -/
def reach (α : ℝ) : Scope → ℝ
  | .expected => α
  | .all => 1

/-- Messaging cost at cost `c` per message: the expected target group has mass `1`, all consumers
have mass `2`. -/
def msgCost (c : ℝ) : Scope → ℝ
  | .expected => c
  | .all => 2 * c

/-- Mass of shoppers (consumers of the targeted group reached by both firms) of the stage-1 profile
`s = (firm 1's action, firm 2's action)`; signals are independent across firms. -/
def shoppers (α : ℝ) (s : Action × Action) : ℝ :=
  if s.1.1 = s.2.1 then reach α s.1.2 * reach α s.2.2 else 0

/-- Mass of firm 1's loyal consumers (targeted consumers reached by firm 1 only). -/
def loyal₁ (α : ℝ) (s : Action × Action) : ℝ := reach α s.1.2 - shoppers α s

/-- Mass of firm 2's loyal consumers (targeted consumers reached by firm 2 only). -/
def loyal₂ (α : ℝ) (s : Action × Action) : ℝ := reach α s.2.2 - shoppers α s

/-- Firm 1's expected stage-2 profit in subgame `s` when firm 1 prices by `μ`, firm 2 by `ν`. -/
noncomputable def U₁ (A α : ℝ) (s : Action × Action) (μ ν : Measure ℝ) : ℝ :=
  expProfit (val A s.1.1) (loyal₁ α s) (shoppers α s) μ ν

/-- Firm 2's expected stage-2 profit in subgame `s` when firm 1 prices by `μ`, firm 2 by `ν`. -/
noncomputable def U₂ (A α : ℝ) (s : Action × Action) (μ ν : Measure ℝ) : ℝ :=
  expProfit (val A s.2.1) (loyal₂ α s) (shoppers α s) ν μ

/-- `(μ, ν)` is a Nash equilibrium in mixed prices of the pricing subgame after stage-1 profile `s`. -/
def IsPricingNE (A α : ℝ) (s : Action × Action) (μ ν : Measure ℝ) : Prop :=
  IsClearinghouseNE (val A s.1.1) (loyal₁ α s) (val A s.2.1) (loyal₂ α s) (shoppers α s) μ ν

/-- Firm 1's stage-1 value of profile `s` under the continuation `cont`: its expected pricing profit
minus its messaging cost. -/
noncomputable def V₁ (A α c : ℝ) (cont : Action × Action → Measure ℝ × Measure ℝ)
    (s : Action × Action) : ℝ :=
  U₁ A α s (cont s).1 (cont s).2 - msgCost c s.1.2

/-- Firm 2's stage-1 value of profile `s` under the continuation `cont`. -/
noncomputable def V₂ (A α c : ℝ) (cont : Action × Action → Measure ℝ × Measure ℝ)
    (s : Action × Action) : ℝ :=
  U₂ A α s (cont s).1 (cont s).2 - msgCost c s.2.2

/-- Subgame perfect Nash equilibrium (pure targeting, mixed pricing): the continuation `cont` is a
pricing Nash equilibrium in every one of the stage-1 subgames, and no firm gains at stage 1 by
deviating from `play` to another action. -/
def IsSPNE (A α c : ℝ) (play : Action × Action)
    (cont : Action × Action → Measure ℝ × Measure ℝ) : Prop :=
  (∀ s : Action × Action, IsPricingNE A α s (cont s).1 (cont s).2) ∧
```
（后面还有 25 行没有显示）

### 202. RegretPricing_Structure_Model
共 16 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RegretPricing.Structure.WTP.Standing`　第 0 层，3 篇，全局榜 第 218，另有 2 个文件里有副本（`Standing`）

```lean
import Mathlib

namespace RegretPricing.Structure

open MeasureTheory

/-- The customer's willingness-to-pay law (§2, p. 4): support endpoints `a < b` and a
density `f` on `ℝ`. -/
structure WTP where
  a : ℝ
  b : ℝ
  f : ℝ → ℝ

/-- The cumulative distribution function `F(x) = ∫_{(-∞, x]} f`. -/
noncomputable def WTP.F (D : WTP) (x : ℝ) : ℝ := ∫ t in Set.Iic x, D.f t

/-- The survival function `F̄(x) = 1 - F(x)`. -/
noncomputable def WTP.Fbar (D : WTP) (x : ℝ) : ℝ := 1 - D.F x

/-- The failure rate `h(x) = f(x) / F̄(x)` (Lean's junk value `0` where `F̄(x) = 0`). -/
noncomputable def WTP.h (D : WTP) (x : ℝ) : ℝ := D.f x / D.Fbar x

/-- Standing assumptions of §2, p. 4: `0 ≤ a < b < ∞`, `f` a probability density vanishing
outside `[a, b]`, and (added) `f` continuous on `[a, b]`. -/
def WTP.Standing (D : WTP) : Prop :=
  0 ≤ D.a ∧ D.a < D.b ∧ (∀ x, 0 ≤ D.f x) ∧ (∀ x, x ∉ Set.Icc D.a D.b → D.f x = 0) ∧
    Integrable D.f ∧ ∫ x, D.f x = 1 ∧ ContinuousOn D.f (Set.Icc D.a D.b)

/-- Increasing failure rate (§2, p. 4), posed on `x < b`, where `F̄(x) > 0` can hold. -/
def WTP.IFR (D : WTP) : Prop := MonotoneOn D.h (Set.Iio D.b)

/-- The additional revenue beyond the salvage value, `π(p, z) = (p - z) F̄(p)`, (1). -/
noncomputable def revenue (D : WTP) (p z : ℝ) : ℝ := (p - z) * D.Fbar p

/-- The overpricing regret `r_o(p, z) = max_{y < p} [π(y, z) - (y - z) F̄(p)]` (Lemma 1, p. 5),
written as `sup_{y < p} (y - z) (F̄(y) - F̄(p))`. -/
noncomputable def ro (D : WTP) (p z : ℝ) : ℝ :=
  ⨆ y : {y : ℝ // y < p}, (y.1 - z) * (D.Fbar y.1 - D.Fbar p)

/-- The underpricing regret `r_u(p, z) = max_{y ≥ p} π(y, z) - π(p, z)` (Lemma 1, p. 5). -/
noncomputable def ru (D : WTP) (p z : ℝ) : ℝ :=
  (⨆ y : {y : ℝ // p ≤ y}, revenue D y.1 z) - revenue D p z

/-- The regretful seller's objective, second line of (4), p. 5:
`π̂(p, z) = π(p, z) - α r_o(p, z) - β r_u(p, z)`. -/
noncomputable def πhat (D : WTP) (α β p z : ℝ) : ℝ :=
  revenue D p z - α * ro D p z - β * ru D p z

/-- The unbiased optimal revenue `π*(z) = max_p (p - z) F̄(p)` (proof of Proposition 4, p. 20). -/
noncomputable def πstar (D : WTP) (z : ℝ) : ℝ := ⨆ p : ℝ, revenue D p z

/-- The regretful seller's optimal value `max_p π̂(p, z)`. -/
noncomputable def regretValue (D : WTP) (α β z : ℝ) : ℝ := ⨆ p : ℝ, πhat D α β p z

/-- `p` is an unbiased optimal price `p*` at salvage value `z`. -/
def IsUnbiasedPrice (D : WTP) (z p : ℝ) : Prop := ∀ p', revenue D p' z ≤ revenue D p z

/-- `p` is a regretful optimal price `p̂` at salvage value `z`, i.e. a maximizer of (4). -/
def IsRegretPrice (D : WTP) (α β z p : ℝ) : Prop := ∀ p', πhat D α β p' z ≤ πhat D α β p z

/-- The regretful seller's mental value-to-go `U_t(x)` of (10), p. 10, with time-to-go `t`
and remaining inventory `x`: `U_0(x) = 0`, `U_t(0) = 0`, and
`U_{t+1}(x) = U_t(x) + λ max_p π̂(p, U_t(x) - U_t(x - 1))` for `x ≥ 1`. -/
noncomputable def U (D : WTP) (α β lam : ℝ) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | t + 1, x + 1 =>
      U D α β lam t (x + 1) + lam * regretValue D α β (U D α β lam t (x + 1) - U D α β lam t x)

/-- The marginal value of inventory `ΔU_t(x) = U_t(x) - U_t(x - 1)`, used for `x ≥ 1`. -/
noncomputable def dU (D : WTP) (α β lam : ℝ) (t x : ℕ) : ℝ :=
  U D α β lam t x - U D α β lam t (x - 1)

end RegretPricing.Structure
```

### 203. MNLBandit_UCB_Setting
共 13 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MNLBandit.UCB.Policy`　第 0 层，10 篇，全局榜 第 219，另有 9 个文件里有副本（`Policy`）

```lean
import Mathlib
import Definitions.Def_ChoiceCDLP_MNL_mnlObjective

namespace MNLBandit.UCB

open ChoiceCDLP.MNL

/-- The MNL choice probabilities (2.1) of Agrawal–Avadhanula–Goyal–Zeevi (arXiv:1706.03880v2, p. 5)
with the normalization `v₀ = 1`. Products are `Fin N` (the paper's product `i` is index `i - 1`);
an outcome is `none` (the no-purchase alternative `0`) or `some i` (a purchase of `i`). When the
assortment `S` is offered, `none` has probability `1 / (1 + ∑_{j ∈ S} v_j)`, a product `i ∈ S` has
probability `v_i / (1 + ∑_{j ∈ S} v_j)`, and a product outside `S` has probability `0`. -/
noncomputable def choiceProb {N : ℕ} (v : Fin N → ℝ) (S : Finset (Fin N)) :
    Option (Fin N) → ℝ
  | none => 1 / (1 + ∑ j ∈ S, v j)
  | some i => if i ∈ S then v i / (1 + ∑ j ∈ S, v j) else 0

/-- The feasible family (2.3), p. 6: there are a totally unimodular integer matrix `A` (with `m`
rows) and an integer vector `b` such that `S ∈ 𝒮` iff the incidence vector `x(S)` satisfies
`A x(S) ≤ b`, i.e. `∑_{i ∈ S} A_{k i} ≤ b_k` for every row `k` (the bounds `0 ≤ x ≤ 1` hold for
every incidence vector). -/
def IsTU {N : ℕ} (𝒮 : Finset (Finset (Fin N))) : Prop :=
  ∃ (m : ℕ) (A : Matrix (Fin m) (Fin N) ℤ) (b : Fin m → ℤ), A.IsTotallyUnimodular ∧
    ∀ S : Finset (Fin N), S ∈ 𝒮 ↔ ∀ k : Fin m, ∑ i ∈ S, A k i ≤ b k

/-- Assumption 4.1.2, p. 11: `S ∈ 𝒮` and `Q ⊆ S` imply `Q ∈ 𝒮`. -/
def DownClosed {N : ℕ} (𝒮 : Finset (Finset (Fin N))) : Prop :=
  ∀ S ∈ 𝒮, ∀ Q ⊆ S, Q ∈ 𝒮

/-- The optimal expected revenue `R(S*, v) = max_{S ∈ 𝒮} R(S, v)` of (2.6), where
`R(S, v) = mnlObjective v r 1 S = ∑_{i ∈ S} r_i v_i / (1 + ∑_{j ∈ S} v_j)` is (2.2). The maximum is
over the nonempty finite family `𝒮`. -/
noncomputable def optRevenue {N : ℕ} (v r : Fin N → ℝ) (𝒮 : Finset (Finset (Fin N)))
    (h𝒮 : 𝒮.Nonempty) : ℝ :=
  𝒮.sup' h𝒮 (fun S => mnlObjective v r 1 S)

/-- A purchase history of horizon `T`: `h t` is the choice of customer `t` (0-based, the paper's
customer `t + 1`). -/
abbrev History (N T : ℕ) := Fin T → Option (Fin N)

/-- A deterministic nonanticipating assortment policy (2.4): the assortment offered to customer `t`
is a function of the choices of customers `0, …, t - 1` (the past assortments being themselves
functions of those choices). -/
abbrev Policy (N : ℕ) := (t : ℕ) → (Fin t → Option (Fin N)) → Finset (Fin N)

/-- The choices of the customers before `t` along the history `h`. -/
def histPrefix {N T : ℕ} (h : History N T) (t : Fin T) : Fin t.val → Option (Fin N) :=
  fun u => h (Fin.castLE t.isLt.le u)

/-- The assortment `S_t` offered to customer `t` along the history `h`. -/
def offered {N T : ℕ} (π : Policy N) (h : History N T) (t : Fin T) : Finset (Fin N) :=
  π t.val (histPrefix h t)

/-- The probability of the history `h` under the policy `π` and the MNL parameters `v`: given the
offered assortment, each customer chooses according to (2.1) independently of the past (p. 5), so
`ℙ_π(h) = ∏_t p_{h_t}(S_t)`. -/
noncomputable def histProb {N T : ℕ} (v : Fin N → ℝ) (π : Policy N) (h : History N T) : ℝ :=
  ∏ t : Fin T, choiceProb v (offered π h t) (h t)

open scoped Classical in
/-- The probability `ℙ_π(E)` of an event `E` on histories of horizon `T` (a finite sum). -/
noncomputable def probT {N : ℕ} (v : Fin N → ℝ) (π : Policy N) (T : ℕ)
    (E : History N T → Prop) : ℝ :=
  ∑ h : History N T, if E h then histProb v π h else 0

/-- The cumulative expected revenue (2.5), `𝔼_π ∑_{t=1}^T R(S_t, v)`. -/
noncomputable def expectedRevenue {N : ℕ} (v r : Fin N → ℝ) (π : Policy N) (T : ℕ) : ℝ :=
  ∑ h : History N T, histProb v π h * ∑ t : Fin T, mnlObjective v r 1 (offered π h t)

/-- The regret (2.6), p. 7: `Reg_π(T, v) = T · R(S*, v) − 𝔼_π ∑_{t=1}^T R(S_t, v)`. -/
noncomputable def regret {N : ℕ} (v r : Fin N → ℝ) (𝒮 : Finset (Finset (Fin N)))
    (h𝒮 : 𝒮.Nonempty) (π : Policy N) (T : ℕ) : ℝ :=
  (T : ℝ) * optRevenue v r 𝒮 h𝒮 - expectedRevenue v r π T

/-- `sel` is an argmax selector over `𝒮`: for every objective `f`, `sel f` is a member of `𝒮`
maximizing `f` over `𝒮`. It encodes an arbitrary tie-breaking rule for the argmax of (3.6). -/
def IsArgmaxSel {N : ℕ} (𝒮 : Finset (Finset (Fin N)))
    (sel : (Finset (Fin N) → ℝ) → Finset (Fin N)) : Prop :=
  ∀ f : Finset (Fin N) → ℝ, sel f ∈ 𝒮 ∧ ∀ S ∈ 𝒮, f S ≤ f (sel f)

```
（后面还有 1 行没有显示）

### 204. RevenueOrdered_UDPmin_Model
共 10 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RevenueOrdered.UDPmin.thresholdSet`　第 0 层，3 篇，全局榜 第 220，另有 2 个文件里有副本（`betterThan`、`levelSet`、`thresholdSet`）

```lean
import Mathlib
import Definitions.Def_RevenueOrdered_Ratio_Model
import Definitions.Def_RevenueOrdered_Tightness_ChoiceModel

namespace RevenueOrdered.UDPmin

variable {C : Type*} [Fintype C] [DecidableEq C]

/-- A **regular discrete choice model** on the finite product set `C` (Berbeglia–Joret,
arXiv:1606.01371v3, §2, p. 6, axioms (i)–(iv)). Axiom (i) for the no-purchase option is the
field `noPurchase_nonneg` (it also follows from (iii)); axiom (iv) is stated both for products
(`antitone`) and for the no-purchase option (`noPurchase_antitone`). -/
structure IsRegular (P : C → Finset C → ℝ) : Prop where
  /-- (i) for products: `𝒫(x, S) ≥ 0`. -/
  nonneg : ∀ (x : C) (S : Finset C), 0 ≤ P x S
  /-- (i) for the no-purchase option: `𝒫(0, S) ≥ 0`. -/
  noPurchase_nonneg : ∀ S : Finset C, 0 ≤ RevenueOrdered.Ratio.noPurchase P S
  /-- (ii) `𝒫(x, S) = 0` when `x ∉ S`. -/
  eq_zero_of_not_mem : ∀ (x : C) (S : Finset C), x ∉ S → P x S = 0
  /-- (iii) `∑_{x ∈ S} 𝒫(x, S) ≤ 1`. -/
  sum_le_one : ∀ S : Finset C, ∑ x ∈ S, P x S ≤ 1
  /-- (iv) for products: `𝒫(x, S) ≥ 𝒫(x, S')` for `S ⊆ S'` and `x ∈ S`. -/
  antitone : ∀ (S S' : Finset C) (x : C), S ⊆ S' → x ∈ S → P x S' ≤ P x S
  /-- (iv) for the no-purchase option: `𝒫(0, S) ≥ 𝒫(0, S')` for `S ⊆ S'`. -/
  noPurchase_antitone : ∀ S S' : Finset C, S ⊆ S' → RevenueOrdered.Ratio.noPurchase P S' ≤ RevenueOrdered.Ratio.noPurchase P S

/-- The set `{r_1, …, r_k}` of distinct values taken by the revenue function (§3, p. 7). -/
noncomputable def revValues (r : C → ℝ) : Finset ℝ :=
  Finset.univ.image r

/-- `k`, the number of distinct revenue values. -/
noncomputable def numRev (r : C → ℝ) : ℕ :=
  (revValues r).card

/-- The distinct revenue values in increasing order: `revAt r i` is the paper's `r_{i+1}`
(0-based index `i : Fin k`). -/
noncomputable def revAt (r : C → ℝ) : Fin (numRev r) ↪o ℝ :=
  (revValues r).orderEmbOfFin rfl

/-- The predecessor value: `prevRev r i` is the paper's `r_i` for the 0-based index `i`, that is
`r_0 := 0` at `i = 0` and `revAt r (i - 1)` otherwise. -/
noncomputable def prevRev (r : C → ℝ) (i : Fin (numRev r)) : ℝ :=
  if h : (i : ℕ) = 0 then 0 else revAt r ⟨(i : ℕ) - 1, by omega⟩

/-- The threshold set `{x ∈ C : r(x) ≥ t}`; for `t = r_i` this is the paper's `S_i` (p. 7). -/
noncomputable def thresholdSet (r : C → ℝ) (t : ℝ) : Finset C :=
  Finset.univ.filter (fun x => t ≤ r x)

/-- The revenue-ordered value `RO = max_{i ∈ [k]} RevenueOrdered.Tightness.rev(S_i)` (§3, p. 7): the maximum of the revenue
over the `k` threshold sets `S_i = {x : r(x) ≥ r_i}`, one per distinct revenue value. -/
noncomputable def ro [Nonempty C] (P : C → Finset C → ℝ) (r : C → ℝ) : ℝ :=
  (revValues r).sup' (Finset.univ_nonempty.image r) (fun t => RevenueOrdered.Tightness.rev P r (thresholdSet r t))

/-- The sum `∑_{i=1}^{k} (r_i − r_{i−1}) / r_i` of Theorem 3.2 (p. 8), with `r_0 := 0`. -/
noncomputable def ratioSum (r : C → ℝ) : ℝ :=
  ∑ i : Fin (numRev r), (revAt r i - prevRev r i) / revAt r i

/-- The largest revenue value `r_k`. -/
noncomputable def rMax [Nonempty C] (r : C → ℝ) : ℝ :=
  (revValues r).max' (Finset.univ_nonempty.image r)

/-- The smallest revenue value `r_1`. -/
noncomputable def rMin [Nonempty C] (r : C → ℝ) : ℝ :=
  (revValues r).min' (Finset.univ_nonempty.image r)

end RevenueOrdered.UDPmin
```

### 205. SysRiskPortfolio_CoER_GaussianRisk
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SysRiskPortfolio.CoER.phi`　第 0 层，8 篇，全局榜 第 221，另有 10 个文件里有副本（`stdNormalPDF`、`phi`、`φ`、`density`）

```lean
import Mathlib

namespace SysRiskPortfolio.CoER

open MeasureTheory ProbabilityTheory

/-- Standard normal cumulative distribution function. -/
noncomputable def Phi (x : ℝ) : ℝ := cdf (gaussianReal 0 1) x

/-- Standard normal density. -/
noncomputable def phi (x : ℝ) : ℝ := gaussianPDFReal 0 1 x

/-- Left quantile of the standard normal law. -/
noncomputable def PhiInv (q : ℝ) : ℝ := sInf {t : ℝ | q ≤ Phi t}

/-- Left quantile of a real-valued law, as in (2.1). -/
noncomputable def VaR (nu : Measure ℝ) (q : ℝ) : ℝ :=
  sInf {v : ℝ | ENNReal.ofReal q ≤ nu (Set.Iic v)}

/-- Lower-tail expected shortfall, as in (A.2). -/
noncomputable def ES (nu : Measure ℝ) (q : ℝ) : ℝ :=
  (1 / q) * ∫ x in Set.Iic (VaR nu q), x ∂nu

end SysRiskPortfolio.CoER
```

### 206. StochasticOrders_Usual_UsualOrder
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `StochasticOrders.Usual.UsualOrder`　第 0 层，4 篇，全局榜 第 222

```lean
import Mathlib

namespace StochasticOrders.Usual

open MeasureTheory

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']

/-- The usual stochastic order `X ≤st Y` (Shaked & Shanthikumar, *Stochastic Orders*, Springer
2007, p. 3, Eq. (1.A.1)): a random variable `X` on `(Ω, μ)` is smaller than a random variable `Y`
on a (possibly different) probability space `(Ω', ν)` in the usual stochastic order if
`P{X > x} ≤ P{Y > x}` for every real `x`. -/
def UsualOrder (μ : Measure Ω) (ν : Measure Ω') (X : Ω → ℝ) (Y : Ω' → ℝ) : Prop :=
  ∀ x : ℝ, μ {ω | x < X ω} ≤ ν {ω | x < Y ω}

end StochasticOrders.Usual
```

### 207. FracPSG_Enhanced_Basic
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `FracPSG.Enhanced.maxFn`　第 0 层，5 篇，全局榜 第 223，另有 3 个文件里有副本（`maxFn`、`maxX`）

```lean
import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_LimitingSubdiff
import Definitions.Def_FracPSG_Subseq_Basic

open Filter Topology
open scoped InnerProductSpace

namespace FracPSG.Enhanced

open NonconvexSplitting.Shared

open Classical in

/-- Weak convexity on a set (Boţ–Dao–Li, p. 5), for an extended-real-valued function
`h : X → (−∞, +∞]`: `h` is weakly convex on `S` with modulus `ρ` when `ρ ≥ 0` and
`h + ι_S + (ρ/2)‖·‖²` is a convex function, i.e. its epigraph
`{(x, t) : x ∈ S, h(x) + (ρ/2)‖x‖² ≤ t}` is a convex subset of `X × ℝ`. -/
def IsWeaklyConvexOnE {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (S : Set X) (h : X → EReal) (ρ : ℝ) : Prop :=
  0 ≤ ρ ∧ Convex ℝ {q : X × ℝ | q.1 ∈ S ∧ h q.1 + ((ρ / 2 * ‖q.1‖ ^ 2 : ℝ) : EReal) ≤ (q.2 : EReal)}

/-- The pointwise maximum `g(x) = max{gᵢ(x) : i ∈ ι}` of finitely many real functions
(Assumption 2′, p. 21), over a nonempty finite index type. -/
noncomputable def maxFn {ι X : Type*} [Fintype ι] [Nonempty ι] (gi : ι → X → ℝ) (x : X) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun i => gi i x)

/-- The `ε`-active set (p. 21) of `g = max{gᵢ}` at `x`:
`I_ε(x) = {i : gᵢ(x) ≥ g(x) − ε}`. For `ε = 0` it is the active set `I₀(x) = {i : gᵢ(x) = g(x)}`. -/
noncomputable def activeSet {ι X : Type*} [Fintype ι] [Nonempty ι] (ε : ℝ) (gi : ι → X → ℝ)
    (x : X) : Finset ι :=
  Finset.univ.filter (fun i => maxFn gi x - ε ≤ gi i x)

/-- Definition 3.1(iii) (Boţ–Dao–Li, p. 7): `xbar ∈ S` is a (limiting) strong lifted stationary
point of `min_{x ∈ S} f(x)/g(x)` when `f(xbar) ∂_L g(xbar) ⊆ g(xbar) ∂_L(f + ι_S)(xbar)`, written
out as: for every `v ∈ ∂_L g(xbar)` there is `u ∈ ∂_L(f + ι_S)(xbar)` with
`f(xbar) v = g(xbar) u`. Here `f(xbar)` enters as `(f xbar).toReal`; the notion is meant for
`f(xbar) < +∞`, which is stated separately wherever it is concluded. -/
def IsStrongLiftedStationary {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (g : X → ℝ) (S : Set X) (xbar : X) : Prop :=
  xbar ∈ S ∧ ∀ v ∈ LimitingSubdiff (fun y => (g y : EReal)) xbar,
    ∃ u ∈ LimitingSubdiff (FracPSG.Subseq.addInd f S) xbar, (f xbar).toReal • v = g xbar • u

end FracPSG.Enhanced
```

### 208. SubsetShrink_L2_Model
共 12 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SubsetShrink.L2.l0`　第 0 层，5 篇，全局榜 第 224，另有 5 个文件里有副本（`l0`、`cardinality`）

```lean
import Mathlib

namespace SubsetShrink.L2

/-! The deterministic model of §3.1 (15)–(16), pp. 12–13, of Mazumder, Radchenko & Dedieu,
arXiv:1708.03288v4: explicit Euclidean norm and support size on `Fin m → ℝ`, the sparse
class `B0 s`, the minimal sparse eigenvalue `γ_s`, the noise events `E_s`, `F`, `G_s` of
p. 13 (as printed), and the ℓ2-regularized best-subsets estimator (16) with `q = 2`. -/

/-- Euclidean norm `‖v‖ = √(∑ vᵢ²)`. (Mathlib's `‖·‖` on `Fin m → ℝ` is the sup norm.) -/
noncomputable def l2 {m : ℕ} (v : Fin m → ℝ) : ℝ :=
  Real.sqrt (∑ i, v i ^ 2)

/-- Number of nonzero coordinates `‖v‖₀`. -/
noncomputable def l0 {m : ℕ} (v : Fin m → ℝ) : ℕ :=
  (Finset.univ.filter (fun i => v i ≠ 0)).card

/-- Inner product `a⊤b`. -/
def dot {m : ℕ} (a b : Fin m → ℝ) : ℝ :=
  ∑ i, a i * b i

/-- `B0(s) = {u ∈ ℝᵖ : ‖u‖₀ ≤ s}`. -/
def B0 {p : ℕ} (s : ℕ) : Set (Fin p → ℝ) :=
  {u | l0 u ≤ s}

/-- The columns of `X` have unit Euclidean norm. -/
def UnitCols {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) : Prop :=
  ∀ j, ∑ i, X i j ^ 2 = 1

/-- The residual `f* − Xβ`. -/
def resid {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (fstar : Fin n → ℝ)
    (β : Fin p → ℝ) : Fin n → ℝ :=
  fun i => fstar i - X.mulVec β i

/-- `∑_{j=1}^p u♯_j √log(2p/j)`, encoded as the maximum over permutations `π` of
`∑_j |u_{π(j)}| √log(2p/j)`. The weights decrease in `j` and are `≥ 0` for `j ≤ p`, so by the
rearrangement inequality the maximum is attained at a permutation sorting `|u|`
non-increasingly. Indices are 0-based: `j.val + 1` is the paper's `j`. -/
noncomputable def sortedSum {p : ℕ} (u : Fin p → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty
    (fun π : Equiv.Perm (Fin p) =>
      ∑ j, |u (π j)| * Real.sqrt (Real.log (2 * (p : ℝ) / ((j.val : ℝ) + 1))))

/-- The minimal `s`-sparse eigenvalue `γ_s = min_{u ≠ 0, u ∈ B0(s)} ‖Xu‖/‖u‖`. The index set
is nonempty for `p ≥ 1`, `s ≥ 1`, and every ratio is `≥ 0`, so the real infimum is the
paper's minimum there. -/
noncomputable def gam {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (s : ℕ) : ℝ :=
  ⨅ u : {u : Fin p → ℝ // u ≠ 0 ∧ l0 u ≤ s}, l2 (X.mulVec u.val) / l2 u.val

/-- Event `E_s = {ε⊤Xu ≤ [4 + √2] σ √(s log(2ep/s)) ‖u‖, ∀ u ∈ B0(s)}` (p. 13). -/
def E {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (σ : ℝ) (s : ℕ) : Set (Fin n → ℝ) :=
  {ε | ∀ u : Fin p → ℝ, l0 u ≤ s →
    dot ε (X.mulVec u) ≤
      (4 + Real.sqrt 2) * σ *
        Real.sqrt ((s : ℝ) * Real.log (2 * Real.exp 1 * (p : ℝ) / (s : ℝ))) * l2 u}

/-- Event `F = {ε⊤Xu ≤ [4 + √2] σ max(∑_j u♯_j √log(2p/j), √log(1/δ0) ‖Xu‖), ∀ u ∈ ℝᵖ}`
(p. 13). -/
def F {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (σ δ0 : ℝ) : Set (Fin n → ℝ) :=
  {ε | ∀ u : Fin p → ℝ,
    dot ε (X.mulVec u) ≤
      (4 + Real.sqrt 2) * σ *
        max (sortedSum u) (Real.sqrt (Real.log (1 / δ0)) * l2 (X.mulVec u))}

/-- Event `G_s = {ε⊤Xu ≤ σ √(5s log(ep/s) + log(1/δ0)) ‖Xu‖, ∀ u ∈ B0(s)}`, exactly as printed
on p. 13. -/
def G {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (σ δ0 : ℝ) (s : ℕ) : Set (Fin n → ℝ) :=
  {ε | ∀ u : Fin p → ℝ, l0 u ≤ s →
    dot ε (X.mulVec u) ≤
      σ * Real.sqrt (5 * (s : ℝ) * Real.log (Real.exp 1 * (p : ℝ) / (s : ℝ)) +
        Real.log (1 / δ0)) * l2 (X.mulVec u)}

/-- `βhat` is an ℓ2-regularized best-subsets solution (16) with `q = 2`: it is feasible
(`‖βhat‖₀ ≤ k`) and minimizes `‖y − Xβ‖² + λ‖β‖` over `‖β‖₀ ≤ k`. No factor `1/2`; the
penalty is the Euclidean norm, not its square. -/
def IsL2BestSubset {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (y : Fin n → ℝ) (k : ℕ)
    (lam : ℝ) (βhat : Fin p → ℝ) : Prop :=
  l0 βhat ≤ k ∧
    ∀ β : Fin p → ℝ, l0 β ≤ k →
      l2 (fun i => y i - X.mulVec βhat i) ^ 2 + lam * l2 βhat ≤
```
（后面还有 3 行没有显示）

### 209. RevenueManagement_singleResource
共 26 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `RevenueManagement.IsPmf`　第 0 层，4 篇，全局榜 第 226，另有 3 个文件里有副本（`IsPmf`、`IsDistribution`、`InX`）

```lean
import Mathlib

namespace RevenueManagement

/-! ### Single-resource capacity control, Chapter 2 of Talluri and van Ryzin -/

/-! #### The static model, Sect. 2.2 -/

/-- A probability mass function on `ℕ`: nonnegative and summing to one. -/
def IsPmf (f : ℕ → ℝ) : Prop := (∀ d, 0 ≤ f d) ∧ HasSum f 1

/-- The value function `V_j(x)` of the static model, Eq. (2.3): `j` stages (classes) remain, `x`
units of capacity remain, class `j` with price `p j` and demand pmf `f j` arrives at stage `j`, and
`V_0 = 0`. The decision `u` is taken after the demand `d` is seen, `0 ≤ u ≤ min {d, x}`. -/
noncomputable def staticValue (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | j + 1, x => ∑' d, f (j + 1) d *
      (Finset.range (min d x + 1)).sup' ⟨0, Finset.mem_range.2 (Nat.succ_pos _)⟩
        (fun u => p (j + 1) * u + staticValue p f j (x - u))

/-- The expected marginal value of capacity `ΔV_j(x) = V_j(x) − V_j(x − 1)`, meaningful for `x ≥ 1`. -/
noncomputable def staticDelta (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (j x : ℕ) : ℝ :=
  staticValue p f j x - staticValue p f j (x - 1)

/-- `u` is an optimal quantity to accept at stage `j + 1` with `x` units remaining and demand `d`:
it is feasible and maximizes `p_{j+1} u + V_j(x − u)` over `0 ≤ u ≤ min {d, x}`, the inner
optimization of (2.3). -/
def IsStageOptimal (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (j x d u : ℕ) : Prop :=
  u ≤ min d x ∧ ∀ u' ≤ min d x,
    p (j + 1) * u' + staticValue p f j (x - u') ≤ p (j + 1) * u + staticValue p f j (x - u)

open Classical in
/-- The optimal protection level `y_j* = max {x : p_{j+1} < ΔV_j(x)}` of Eq. (2.4), the search over
`x = 1, …, C` and `0` when the set is empty. For `j = 0` it is `0`. -/
noncomputable def protLevel (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (C j : ℕ) : ℕ :=
  ((Finset.range (C + 1)).filter (fun x => 1 ≤ x ∧ p (j + 1) < staticDelta p f j x)).sup id

/-- The nested booking limit `b_j* = C − y_{j−1}*` of Eq. (2.6). -/
noncomputable def bookLimit (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (C j : ℕ) : ℕ :=
  C - protLevel p f C (j - 1)

/-- The stage-`j` bid price `π_j(x) = ΔV_{j−1}(x)` of Eq. (2.7). -/
noncomputable def bidPrice (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (j x : ℕ) : ℝ :=
  staticDelta p f (j - 1) x

open Classical in
/-- The bid-price control at stage `j + 1`: accept `z` units when `p_{j+1}` is at least the bid
price `π_{j+1}(x + 1 − z)` of the `z`-th unit allocated, i.e. the largest such `z ≤ min {d, x}`, and
`0` when `p_{j+1} < π_{j+1}(x)`. -/
noncomputable def bidControl (p : ℕ → ℝ) (f : ℕ → ℕ → ℝ) (j x d : ℕ) : ℕ :=
  ((Finset.range (min d x + 1)).filter
    (fun z => z = 0 ∨ bidPrice p f (j + 1) (x + 1 - z) ≤ p (j + 1))).sup id

/-! #### The dynamic model, Sect. 2.5 -/

/-- Arrival probabilities `λ_j(t)` of the dynamic model: at most one request per period, class `j`
with probability `λ_j(t)`, none with the remaining probability. -/
def IsArrivalModel (lam : ℕ → ℕ → ℝ) (n : ℕ) : Prop :=
  (∀ j t, 0 ≤ lam j t) ∧ ∀ t, ∑ j ∈ Finset.Icc 1 n, lam j t ≤ 1

/-- The dynamic value function with `k` periods to go (period `t = T + 1 − k`), Eq. (2.17):
`V(x) = V'(x) + E[max_{u ∈ {0,1}} (R(t) − ΔV'(x)) u]` where `V'` is the value with `k − 1` periods
to go and `R(t) = p_j` with probability `λ_j(t)`, `0` otherwise; `V(0) = 0` and `V = 0` with no
period to go. -/
noncomputable def dynValueGo (lam : ℕ → ℕ → ℝ) (p : ℕ → ℝ) (n T : ℕ) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | k + 1, x + 1 =>
      dynValueGo lam p n T k (x + 1) +
        ((∑ j ∈ Finset.Icc 1 n, lam j (T - k) *
            max (p j - (dynValueGo lam p n T k (x + 1) - dynValueGo lam p n T k x)) 0) +
          (1 - ∑ j ∈ Finset.Icc 1 n, lam j (T - k)) *
            max (0 - (dynValueGo lam p n T k (x + 1) - dynValueGo lam p n T k x)) 0)

/-- `V_t(x)` of the dynamic model, Eq. (2.17), for periods `t = 1, …, T + 1`: `V_{T+1} = 0`. -/
noncomputable def dynValue (lam : ℕ → ℕ → ℝ) (p : ℕ → ℝ) (n T t x : ℕ) : ℝ :=
  dynValueGo lam p n T (T + 1 - t) x

/-- `ΔV_t(x) = V_t(x) − V_t(x − 1)`. -/
noncomputable def dynDelta (lam : ℕ → ℕ → ℝ) (p : ℕ → ℝ) (n T t x : ℕ) : ℝ :=
```
（后面还有 87 行没有显示）

### 210. TailOptCaching_ETLRU_Model
共 21 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `TailOptCaching.ETLRU.Policy`　第 0 层，6 篇，全局榜 第 229，另有 5 个文件里有副本（`Policy`）

```lean
import Mathlib

namespace TailOptCaching.ETLRU

open MeasureTheory
open scoped ENNReal

/-- Standing parameters of the stochastic conversation model (Zhang–Li–Moallemi–Peng,
arXiv:2510.15152v1, §5, p. 8): cache capacity `C` (blocks), tail threshold `ξ ≥ 0`, birth rate
`lamConv > 0` of new conversations, return rates `lamBar i > 0` of active conversations, the known
law `Qlaw i` of the prompt length of conversation `i`, the (arbitrary) law `Alaw i` of its response
length, and the law `decayLaw r` of the decay factor `d = exp(−μτ)` over the next inter-arrival
time `τ` when the belief rate vector is `r` (any probability law on `(0, 1]`). -/
structure Params where
  C : ℕ
  ξ : ℝ
  ξ_nonneg : 0 ≤ ξ
  lamConv : ℝ
  lamConv_pos : 0 < lamConv
  lamBar : ℕ → ℝ
  lamBar_pos : ∀ i, 0 < lamBar i
  Qlaw : ℕ → PMF ℕ
  Alaw : ℕ → PMF ℕ
  decayLaw : (ℕ → ℝ) → Measure ℝ
  decayLaw_prob : ∀ r, IsProbabilityMeasure (decayLaw r)
  decayLaw_mem : ∀ r, decayLaw r (Set.Ioc (0 : ℝ) 1)ᶜ = 0

/-- Belief state `(λ, L, X)`: conversations `0, …, n − 1` have arrived; `lam i` is the belief
turn-arrival rate, `L i` the conversation length (blocks), `X i` the number of cached blocks. -/
structure State where
  n : ℕ
  lam : ℕ → ℝ
  L : ℕ → ℕ
  X : ℕ → ℕ

/-- Reachable-type states: `0 < λ_i ≤ λ̄_i` for arrived conversations, nothing beyond `n`,
`X_i ≤ L_i`, and the cache respects the capacity. -/
def WellFormed (P : Params) (s : State) : Prop :=
  (∀ i < s.n, 0 < s.lam i ∧ s.lam i ≤ P.lamBar i) ∧
  (∀ i, s.n ≤ i → s.lam i = 0 ∧ s.L i = 0 ∧ s.X i = 0) ∧
  (∀ i, s.X i ≤ s.L i) ∧
  ∑ i ∈ Finset.range s.n, s.X i ≤ P.C

/-- `Φ(λ, τ)`: every belief rate multiplied by the decay factor `d = exp(−μτ)`. -/
def decay (d : ℝ) (s : State) : State := { s with lam := fun i => d * s.lam i }

/-- Probability that the next arrival is conversation `θ` (from an already decayed state): an
existing `θ < n` with probability `λ_θ / (λ_conv + Σ_i λ_i)`, a new conversation `θ = n` with
probability `λ_conv / (λ_conv + Σ_i λ_i)`. -/
noncomputable def arrivalProb (P : Params) (s : State) (θ : ℕ) : ℝ≥0∞ :=
  ENNReal.ofReal ((if θ < s.n then s.lam θ else if θ = s.n then P.lamConv else 0) /
    (P.lamConv + ∑ i ∈ Finset.range s.n, s.lam i))

/-- Expectation over the next arrival `θ′`, its prompt length `Q′ ∼ Qlaw θ′` and its response
length `A′ ∼ Alaw θ′`. -/
noncomputable def arrivalExp (P : Params) (s : State) (F : ℕ → ℕ → ℕ → ℝ≥0∞) : ℝ≥0∞ :=
  ∑ θ ∈ Finset.range (s.n + 1), arrivalProb P s θ *
    ∑' q : ℕ, P.Qlaw θ q * ∑' a : ℕ, P.Alaw θ a * F θ q a

/-- Number of arrived conversations after conversation `θ` arrives (`dim(X, θ)`). -/
def nAfter (s : State) (θ : ℕ) : ℕ := max s.n (θ + 1)

/-- Post-decision state: `Γ` (`λ_θ ← λ̄_θ`), `Ψ` (`L_θ ← L_θ + Q + A`), cache vector `Y`. -/
def post (P : Params) (s : State) (θ q a : ℕ) (Y : ℕ → ℕ) : State :=
  { n := nAfter s θ
    lam := Function.update s.lam θ (P.lamBar θ)
    L := Function.update s.L θ (s.L θ + q + a)
    X := Y }

/-- Feasible caching decisions: (9) optional caching, (10) cannot conjure caches, and the
capacity constraint. -/
def Feasible (P : Params) (s : State) (θ q a : ℕ) (Y : ℕ → ℕ) : Prop :=
  Y θ ≤ s.L θ + q + a ∧ (∀ i, i ≠ θ → Y i ≤ s.X i) ∧
  ∑ i ∈ Finset.range (nAfter s θ), Y i ≤ P.C

/-- Tail Excess Latency of the arrival of `θ` with prompt `q`: `(L_θ + Q − X_θ − ξ)^+`. -/
noncomputable def stageCost (P : Params) (s : State) (θ q : ℕ) : ℝ≥0∞ :=
  ENNReal.ofReal ((s.L θ : ℝ) + q - s.X θ - P.ξ)

/-- Objective of (8) at a post-decision state `z`:
```
（后面还有 61 行没有显示）

### 211. OracleRO_ApproxFPL_FPL
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OracleRO.ApproxFPL.prefixSum`　第 0 层，3 篇，全局榜 第 231，另有 1 个文件里有副本（`betaSum`、`prefixSum`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory

namespace OracleRO.ApproxFPL

/-- The cumulative reward vector `f_{1:t} = ∑_{τ=1}^t f_τ` of §3.3 (arXiv:1402.6361v1, p. 11).
Rewards are indexed from `1`; `prefixSum f 0 = 0`. -/
def prefixSum {n : ℕ} (f : ℕ → Fin n → ℝ) (t : ℕ) : Fin n → ℝ :=
  ∑ τ ∈ Finset.Icc 1 t, f τ

/-- The law of the perturbation `p` of (13) (arXiv:1402.6361v1, p. 11): the uniform distribution
on the cube `[0, 1/η]ⁿ`, i.e. Lebesgue measure conditioned on the cube. For `η > 0` it is a
probability measure. -/
noncomputable def perturbLaw (n : ℕ) (η : ℝ) : Measure (Fin n → ℝ) :=
  volume[|Set.Icc (0 : Fin n → ℝ) (fun _ => η⁻¹)]

/-- The expected total reward `E[∑_{t=1}^T f_t · x_t]` of the Follow the Approximate Perturbed
Leader algorithm (13) (arXiv:1402.6361v1, p. 11) against a fixed (oblivious) reward sequence
`f_1, …, f_T`: at round `t` the decision is `x_t = M(f_{1:t-1} + p_t)` with `p_t` uniform on
`[0, 1/η]ⁿ`.

Formalization Note: by linearity of expectation `E[∑_t f_t · x_t] = ∑_t E[f_t · x_t]`, and each
`x_t` depends on its own perturbation `p_t` only, so the expected total reward is the sum over
`t` of a single integral against the uniform law. This is the same number whether the `p_t` are
independent or all equal (the paper notes this at the start of the proof of Theorem 6, p. 13).
The printed rule (13) reads `x_{t+1} = M_ε(∑_{τ=1}^t f_t + p_t)`; the summand is `f_τ`, and the
decision of round `t` uses `f_{1:t-1}`, as in the proof of Theorem 6. -/
noncomputable def fplExpectedReward {n : ℕ} (M : (Fin n → ℝ) → (Fin n → ℝ))
    (f : ℕ → Fin n → ℝ) (η : ℝ) (T : ℕ) : ℝ :=
  ∑ t ∈ Finset.Icc 1 T, ∫ p, f t ⬝ᵥ M (prefixSum f (t - 1) + p) ∂(perturbLaw n η)

end OracleRO.ApproxFPL
```

### 212. PuhaWardFluid_Limit_Paths
共 10 个声明，5 个被 3 篇以上 work 用到。因为这些定义被选中：

* `PuhaWardFluid.Limit.IsCadlag`　第 0 层，9 篇，全局榜 第 232，另有 3 个文件里有副本（`IsCadlag`、`Cadlag`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

namespace PuhaWardFluid.Limit

/-- An **rcll (càdlàg) path** `x : ℝ₊ → S` (Puha–Ward, §1.1.5, p. 4): right continuous at every
`t ≥ 0`, with a finite left limit at every `t > 0`. -/
def IsCadlag {S : Type*} [TopologicalSpace S] (x : ℝ≥0 → S) : Prop :=
  (∀ t : ℝ≥0, ContinuousWithinAt x (Set.Ici t) t) ∧
    ∀ t : ℝ≥0, 0 < t → ∃ a : S, Tendsto x (𝓝[<] t) (𝓝 a)

/-- A **time change**: a continuous, strictly increasing map of `ℝ₊` onto `ℝ₊`. -/
def IsTimeChange (l : ℝ≥0 → ℝ≥0) : Prop :=
  Continuous l ∧ StrictMono l ∧ Function.Surjective l

/-- `x_n → x` uniformly on `[0, T]` for every `T`, measured with the distance function `d`. -/
def UnifOnCompacts {S : Type*} (d : S → S → ℝ) (xs : ℕ → ℝ≥0 → S) (x : ℝ≥0 → S) : Prop :=
  ∀ T : ℝ≥0, ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ t : ℝ≥0, t ≤ T → d (xs n t) (x t) < ε

/-- **Skorokhod `J₁` convergence** in `D(S)` (§1.1.5, p. 4; Billingsley; Ethier–Kurtz Prop. 3.5.3):
the rcll paths `x_n` converge to the rcll path `x` if there are time changes `λ_n` with
`x_n(λ_n(t)) → x(t)` and `λ_n(t) → t`, both uniformly on bounded intervals. The distance `d`
metrizes the topology of `S`; for a product space there is one time change for all coordinates. -/
def J1Tendsto {S : Type*} [TopologicalSpace S] (d : S → S → ℝ) (xs : ℕ → ℝ≥0 → S)
    (x : ℝ≥0 → S) : Prop :=
  (∀ n, IsCadlag (xs n)) ∧ IsCadlag x ∧
    ∃ l : ℕ → ℝ≥0 → ℝ≥0, (∀ n, IsTimeChange (l n)) ∧
      UnifOnCompacts d (fun n => xs n ∘ l n) x ∧
      UnifOnCompacts (fun a b : ℝ≥0 => dist (a : ℝ) (b : ℝ)) l id

/-- `D↑(ℝ^k₊)` (§1.1.5, p. 4): rcll paths each of whose coordinates is nondecreasing with initial
value zero (hence nonnegative). -/
def IsDUp {J : ℕ} (x : ℝ≥0 → Fin J → ℝ) : Prop :=
  IsCadlag x ∧ (∀ j, Monotone fun t => x t j) ∧ x 0 = 0

/-- **Convergence in distribution** of random paths `Y n` on `(Ω, P)` to the random path `Y'` on
`(Ω', P')`, in coupling (Skorokhod representation) form: on some probability space there are
copies `W n` of `Y n` and `W'` of `Y'` (equal in law for the product σ-algebra on paths) with
`W n → W'` in `J₁`, almost surely. For a Polish `S` this is equivalent to weak convergence of the
laws on `D(S)`. -/
def ConvInDist {S : Type*} [TopologicalSpace S] [MeasurableSpace S] (d : S → S → ℝ)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Y : ℕ → Ω → ℝ≥0 → S)
    {Ω' : Type*} [MeasurableSpace Ω'] (P' : Measure Ω') (Y' : Ω' → ℝ≥0 → S) : Prop :=
  IsProbabilityMeasure P ∧ IsProbabilityMeasure P' ∧
    ∃ (Ω'' : Type) (_ : MeasurableSpace Ω'') (P'' : Measure Ω'') (W : ℕ → Ω'' → ℝ≥0 → S)
      (W' : Ω'' → ℝ≥0 → S),
      IsProbabilityMeasure P'' ∧ (∀ n, IdentDistrib (W n) (Y n) P'' P) ∧
      IdentDistrib W' Y' P'' P' ∧ ∀ᵐ ω ∂P'', J1Tendsto d (fun n => W n ω) (W' ω)

/-- `(Ω', P', Y')` is a **distributional limit point** of the sequence `Y`: some subsequence
converges to it in distribution. -/
def IsDistLimitPoint {S : Type*} [TopologicalSpace S] [MeasurableSpace S] (d : S → S → ℝ)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Y : ℕ → Ω → ℝ≥0 → S)
    {Ω' : Type*} [MeasurableSpace Ω'] (P' : Measure Ω') (Y' : Ω' → ℝ≥0 → S) : Prop :=
  ∃ φ : ℕ → ℕ, StrictMono φ ∧ ConvInDist d P (fun n => Y (φ n)) P' Y'

/-- **Relative compactness** of the laws of `Y` in `D(S)`: every subsequence has a further
subsequence converging in distribution. On a Polish `D(S)` this is tightness (Prohorov). -/
def RelCompactInDist {S : Type*} [TopologicalSpace S] [MeasurableSpace S] (d : S → S → ℝ)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Y : ℕ → Ω → ℝ≥0 → S) : Prop :=
  ∀ φ : ℕ → ℕ, StrictMono φ → ∃ ψ : ℕ → ℕ, StrictMono ψ ∧
    ∃ (Ω' : Type) (_ : MeasurableSpace Ω') (P' : Measure Ω') (Y' : Ω' → ℝ≥0 → S),
      ConvInDist d P (fun n => Y (φ (ψ n))) P' Y'

/-- **C-tightness**: every subsequence has a further subsequence converging in distribution to a
limit with almost surely continuous paths. Equivalently, the laws are relatively compact in
`D(S)` and every distributional limit point is supported on continuous paths. -/
def CTight {S : Type*} [TopologicalSpace S] [MeasurableSpace S] (d : S → S → ℝ)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Y : ℕ → Ω → ℝ≥0 → S) : Prop :=
  ∀ φ : ℕ → ℕ, StrictMono φ → ∃ ψ : ℕ → ℕ, StrictMono ψ ∧
    ∃ (Ω' : Type) (_ : MeasurableSpace Ω') (P' : Measure Ω') (Y' : Ω' → ℝ≥0 → S),
      ConvInDist d P (fun n => Y (φ (ψ n))) P' Y' ∧ ∀ᵐ ω ∂P', Continuous (Y' ω)

/-- Condition **(K.2) of Kurtz' criteria** (Appendix A.1.1, p. 34), exactly as printed, for real
processes `H n` on `(Ω, P)`: for all rational `t > 0` there is `q > 0` with
`lim_{ε → 0} sup_n E[|H^n(t + ε) − H^n(t)|^q] = 0` (the expectation in `[0, ∞]`). -/
def KurtzK2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (H : ℕ → Ω → ℝ≥0 → ℝ) : Prop :=
  ∀ t : ℚ, 0 < t → ∃ q : ℝ, 0 < q ∧
```
（后面还有 5 行没有显示）

### 213. ResidualsDRO_Wass_Setting
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ResidualsDRO.Wass.IsNearestPointProj`　第 0 层，3 篇，全局榜 第 233，另有 2 个文件里有副本（`IsProjection`、`IsProjOnto`、`IsNearestPointProj`）

```lean
import Mathlib
import Definitions.Def_WassersteinDRO_Duality_wassersteinDistance
import Definitions.Def_WassersteinDRO_Duality_ambiguitySet
import Definitions.Def_WassersteinDRO_Duality_nominalRisk
import Definitions.Def_WassersteinDRO_Duality_worstCaseRisk
import Definitions.Def_WassersteinDRO_Duality_empiricalDistribution

open MeasureTheory

namespace ResidualsDRO.Wass

/-- Notation, p. 5: `proj_𝒴`, the orthogonal projection onto a nonempty closed convex set `𝒴`,
encoded as a map `proj` with the nearest-point property: `proj v ∈ 𝒴` and
`‖v - proj v‖ ≤ ‖v - y‖` for every `y ∈ 𝒴`. On a nonempty closed convex subset of a Euclidean
space such a map exists and is unique (Mathlib: `exists_norm_eq_iInf_of_complete_convex`). -/
def IsNearestPointProj {Y : Type*} [NormedAddCommGroup Y] (𝒴 : Set Y) (proj : Y → Y) : Prop :=
  ∀ v, proj v ∈ 𝒴 ∧ ∀ y ∈ 𝒴, ‖v - proj v‖ ≤ ‖v - y‖

/-- §2.1, p. 7: `P_{Y|X=x}`, the conditional distribution of `Y = f*(X) + ε` given `X = x`,
which (ε independent of X) is the law of `f*(x) + ε` with `ε ∼ P_ε`. -/
noncomputable def condLaw {X Y : Type*} [AddCommGroup Y] [MeasurableSpace Y]
    (Pε : Measure Y) (fstar : X → Y) (x : X) : Measure Y :=
  Pε.map (fun e => fstar x + e)

/-- (3), p. 7: the true objective `g(z; x) = E[c(z, f*(x) + ε)]`, expectation under `P_ε`. -/
noncomputable def trueObjective {X Y Z : Type*} [AddCommGroup Y] [MeasurableSpace Y]
    (Pε : Measure Y) (fstar : X → Y) (c : Z → Y → ℝ) (x : X) (z : Z) : ℝ :=
  ∫ e, c z (fstar x + e) ∂Pε

/-- §2.2, p. 7: the empirical residual `ε̂ⁱ_n = yⁱ - f̂_n(xⁱ)` of the regression estimate `fhat`
on the data `(yⁱ, xⁱ)`, where `yⁱ = f*(xⁱ) + εⁱ` (model of §2.1). -/
def residual {X Y : Type*} [AddCommGroup Y] {n : ℕ} (fstar fhat : X → Y) (xs : Fin n → X)
    (eps : Fin n → Y) (i : Fin n) : Y :=
  (fstar (xs i) + eps i) - fhat (xs i)

/-- (6), p. 8: `ε̃ⁱ_n(x) := (f̂_n(x) + ε̂ⁱ_n) - (f*(x) + εⁱ)`. -/
def epsTilde {X Y : Type*} [AddCommGroup Y] {n : ℕ} (fstar fhat : X → Y) (xs : Fin n → X)
    (eps : Fin n → Y) (x : X) (i : Fin n) : Y :=
  (fhat x + residual fstar fhat xs eps i) - (fstar x + eps i)

/-- p. 8: the true empirical distribution `P*_n(x) := (1/n) Σᵢ δ_{f*(x) + εⁱ}`. -/
noncomputable def trueEmpirical {X Y : Type*} [AddCommGroup Y] [MeasurableSpace Y] {n : ℕ}
    (fstar : X → Y) (eps : Fin n → Y) (x : X) : Measure Y :=
  WassersteinDRO.Duality.empiricalDistribution (fun i => fstar x + eps i)

/-- p. 8: the estimated empirical distribution
`P̂^ER_n(x) := (1/n) Σᵢ δ_{proj_𝒴(f̂_n(x) + ε̂ⁱ_n)}`. -/
noncomputable def erEmpirical {X Y : Type*} [AddCommGroup Y] [MeasurableSpace Y] {n : ℕ}
    (proj : Y → Y) (fstar fhat : X → Y) (xs : Fin n → X) (eps : Fin n → Y) (x : X) :
    Measure Y :=
  WassersteinDRO.Duality.empiricalDistribution
    (fun i => proj (fhat x + residual fstar fhat xs eps i))

/-- pp. 13–14: the power mean `((1/n) Σᵢ vᵢ^p)^{1/p}` of nonnegative reals `v₁, …, v_n`. -/
noncomputable def powerMean {n : ℕ} (p : ℝ) (v : Fin n → ℝ) : ℝ :=
  ((n : ℝ)⁻¹ * ∑ i, v i ^ p) ^ (1 / p)

/-- (8), p. 9, with the Wasserstein ambiguity set of p. 10:
`v̂^DRO_n(x) = min_{z ∈ 𝒵} sup_{Q ∈ P(𝒴), d_{W,p}(Q, P̂^ER_n(x)) ≤ ζ} E_{Y∼Q}[c(z, Y)]`,
in `EReal` (`⊤` if `𝒵 = ∅`). The worst-case risk counts the `Q` under which `c(z, ·)` is
integrable. -/
noncomputable def erDROValue {Y Z : Type*} [NormedAddCommGroup Y] [MeasurableSpace Y]
    (𝒵 : Set Z) (c : Z → Y → ℝ) (ζ p : ℝ) (𝒴 : Set Y) (PER : Measure Y) : EReal :=
  ⨅ z ∈ 𝒵, WassersteinDRO.Duality.worstCaseRisk ζ p 𝒴 PER (c z)

end ResidualsDRO.Wass
```

### 214. DiscreteConvex_MConvexFunctions_SuppPos
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DiscreteConvex.MConvexFunctions.SuppPos`　第 0 层，5 篇，全局榜 第 234，另有 27 个文件里有副本（`SuppPos`、`SuppNeg`、`lowerActive`、`upperActive`）

```lean
import Mathlib

/-!
Murota, *Discrete Convex Analysis*, SIAM 2003, p.133, citing Eq. (1.19): the positive support
of a difference of integer vectors, in `DiscreteConvex.MConvexFunctions`.
-/

namespace DiscreteConvex.MConvexFunctions

/-- The positive support `supp⁺(x - y) = \{v : x(v) > y(v)\}`, as a `Finset` (`V` is finite). -/
def SuppPos {V : Type*} [Fintype V] [DecidableEq V] (x y : V → ℤ) : Finset V :=
  Finset.univ.filter (fun v => y v < x v)

end DiscreteConvex.MConvexFunctions
```

### 215. VehicleSharePricing_Static_ClosedNetwork
共 5 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VehicleSharePricing.Static.popStates`　第 0 层，3 篇，全局榜 第 235，另有 4 个文件里有副本（`states`、`allocations`、`popStates`、`stateSpace`）

```lean
import Mathlib

namespace VehicleSharePricing.Static

open Finset

/-- Population vectors of a closed network with finite station set `S` and `K` customers:
all `x : S → ℕ` with `∑ s, x s = K`. -/
def popStates (S : Type*) [Fintype S] [DecidableEq S] (K : ℕ) : Finset (S → ℕ) :=
  (Fintype.piFinset fun _ : S => Finset.range (K + 1)).filter fun x => ∑ s, x s = K

/-- Product-form weight of a population vector `x` of a closed network whose station `s` has
relative load `ρ s` (visit ratio divided by service rate) and is an infinite-server station when
`isIS s = true`, a single-server station otherwise:
`∏_{s single-server} ρ_s^{x_s} · ∏_{s infinite-server} ρ_s^{x_s} / x_s!`.
A station with load `0` contributes `0^0 = 1` when empty and `0` when occupied. -/
noncomputable def pfWeight {S : Type*} [Fintype S] (ρ : S → ℝ) (isIS : S → Bool)
    (x : S → ℕ) : ℝ :=
  ∏ s, if isIS s then ρ s ^ x s / ((x s).factorial : ℝ) else ρ s ^ x s

/-- Normalizing constant `G(K) = ∑_{x : ∑ x = K} weight(x)`. -/
noncomputable def pfNormConst {S : Type*} [Fintype S] [DecidableEq S] (ρ : S → ℝ)
    (isIS : S → Bool) (K : ℕ) : ℝ :=
  ∑ x ∈ popStates S K, pfWeight ρ isIS x

/-- Product-form stationary probability `π(x) = weight(x) / G(K)` of the population vector `x`
in the closed network with `K` customers. -/
noncomputable def pfProb {S : Type*} [Fintype S] [DecidableEq S] (ρ : S → ℝ)
    (isIS : S → Bool) (K : ℕ) (x : S → ℕ) : ℝ :=
  pfWeight ρ isIS x / pfNormConst ρ isIS K

/-- Probability, under the product form with `K` customers, that station `s` holds at least one
customer: `∑_{x : ∑ x = K, x_s ≥ 1} π(x)`. -/
noncomputable def pfBusyProb {S : Type*} [Fintype S] [DecidableEq S] (ρ : S → ℝ)
    (isIS : S → Bool) (K : ℕ) (s : S) : ℝ :=
  ∑ x ∈ (popStates S K).filter (fun x => 1 ≤ x s), pfProb ρ isIS K x

end VehicleSharePricing.Static
```

### 216. SingCtrlLevy_Barrier_Model
共 24 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `SingCtrlLevy.Barrier.rd`　第 0 层，3 篇，全局榜 第 236，另有 2 个文件里有副本（`rDeriv`、`rd`、`rderiv`）

```lean
import Mathlib

namespace SingCtrlLevy.Barrier

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The natural σ-algebra `F_t = σ(X_s : s ≤ t)` of the process `X`. -/
abbrev naturalSigma (X : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) : MeasurableSpace Ω :=
  ⨆ (s : ℝ≥0) (_ : s ≤ t), MeasurableSpace.comap (X s) inferInstance

/-- A strategy (p. 3): nondecreasing, right-continuous, adapted to the natural filtration of
`X`, with `R_{0-} = 0` (so `R_0 ≥ 0`; a jump at time `0` is allowed). -/
def IsStrategy (X : ℝ≥0 → Ω → ℝ) (R : ℝ≥0 → Ω → ℝ) : Prop :=
  (∀ ω, 0 ≤ R 0 ω) ∧ (∀ ω, Monotone fun t => R t ω) ∧
    (∀ ω (t : ℝ≥0), ContinuousWithinAt (fun s => R s ω) (Set.Ici t) t) ∧
    (∀ t, Measurable[naturalSigma X t] (R t))

/-- The path `t ↦ R_t` extended by `R_t = 0` for `t < 0` (`R_{0-} = 0`). -/
noncomputable def pathExt (R : ℝ≥0 → Ω → ℝ) (ω : Ω) (t : ℝ) : ℝ :=
  if t < 0 then 0 else R t.toNNReal ω

open Classical in
/-- The Lebesgue–Stieltjes measure `dR_t(ω)` on `ℝ` of the extended path; it carries the atom
`R_0 - R_{0-} = R_0` at `t = 0`. (Zero measure if the extended path is not monotone.) -/
noncomputable def dR (R : ℝ≥0 → Ω → ℝ) (ω : Ω) : Measure ℝ :=
  if h : Monotone (pathExt R ω) then h.stieltjesFunction.measure else 0

/-- The controlled process (2.2) under `P_x`: `U_t = x + X_t + R_t`. -/
def U (X : ℝ≥0 → Ω → ℝ) (x : ℝ) (R : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  x + X t ω + R t ω

/-- Admissibility from the start `x` (p. 4): `R` is a strategy and (2.4) holds,
`E_x[∫_0^∞ e^{-qt}|f(U_t)| dt + ∫_{[0,∞)} e^{-qt} dR_t] < ∞`. -/
def IsAdmissible (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (f : ℝ → ℝ) (q x : ℝ)
    (R : ℝ≥0 → Ω → ℝ) : Prop :=
  IsStrategy X R ∧
    ∫⁻ ω, ((∫⁻ t in Set.Ici (0 : ℝ),
        ENNReal.ofReal (Real.exp (-q * t) * |f (U X x R t.toNNReal ω)|))
      + ∫⁻ t in Set.Ici (0 : ℝ), ENNReal.ofReal (Real.exp (-q * t)) ∂(dR R ω)) ∂P < ⊤

/-- The expected cost (2.3):
`v_π(x) = E_x[∫_0^∞ e^{-qt} f(U_t) dt + C ∫_{[0,∞)} e^{-qt} dR_t]`. -/
noncomputable def cost (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (f : ℝ → ℝ) (q C x : ℝ)
    (R : ℝ≥0 → Ω → ℝ) : ℝ :=
  ∫ ω, ((∫ t in Set.Ici (0 : ℝ), Real.exp (-q * t) * f (U X x R t.toNNReal ω))
    + C * ∫ t in Set.Ici (0 : ℝ), Real.exp (-q * t) ∂(dR R ω)) ∂P

/-- The value function `v(x) = inf_{π ∈ A} v_π(x)` (p. 4), in `EReal`. -/
noncomputable def value (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (f : ℝ → ℝ) (q C x : ℝ) : EReal :=
  ⨅ (R : ℝ≥0 → Ω → ℝ) (_ : IsAdmissible P X f q x R), (cost P X f q C x R : EReal)

/-- The barrier strategy at `b` from the start `x` (p. 5):
`R^b_t = -inf_{s ∈ [0,t]} ((x + X_s - b) ∧ 0)`. -/
noncomputable def barrierR (X : ℝ≥0 → Ω → ℝ) (x b : ℝ) : ℝ≥0 → Ω → ℝ :=
  fun t ω => -⨅ s : Set.Icc (0 : ℝ≥0) t, min (x + X s ω - b) 0

/-- `v^{(1)}_b(x) = E_x[∫_0^∞ e^{-qt} f(U^b_t) dt]` (p. 6). -/
noncomputable def vb1 (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (f : ℝ → ℝ) (q x b : ℝ) : ℝ :=
  ∫ ω, (∫ t in Set.Ici (0 : ℝ), Real.exp (-q * t) * f (U X x (barrierR X x b) t.toNNReal ω)) ∂P

/-- `v^{(2)}_b(x) = E_x[∫_{[0,∞)} e^{-qt} dR^b_t]` (p. 6). -/
noncomputable def vb2 (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (q x b : ℝ) : ℝ :=
  ∫ ω, (∫ t in Set.Ici (0 : ℝ), Real.exp (-q * t) ∂(dR (barrierR X x b) ω)) ∂P

/-- `v_b(x) = v^{(1)}_b(x) + C v^{(2)}_b(x)` (3.6). -/
noncomputable def vb (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (f : ℝ → ℝ) (q C x b : ℝ) : ℝ :=
  vb1 P X f q x b + C * vb2 P X q x b

/-- Right-hand derivative `f'_+(y)`. -/
noncomputable def rd (f : ℝ → ℝ) (y : ℝ) : ℝ := derivWithin f (Set.Ioi y) y

/-- Left-hand derivative `f'_-(y)`. -/
noncomputable def ld (f : ℝ → ℝ) (y : ℝ) : ℝ := derivWithin f (Set.Iio y) y

/-- `E[∫_0^∞ e^{-qt} g(U^0_t + b) dt]`, with `U^0` the process reflected at `0` started at `0`;
for `g = f'_+` this is `ρ(b)` of (3.9). -/
noncomputable def rhoOf (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) (q : ℝ) (g : ℝ → ℝ) (b : ℝ) : ℝ :=
```
（后面还有 45 行没有显示）

### 217. MoreauProx_Decomposition_ConvexDuality
共 5 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `MoreauProx.Decomposition.GammaZero`　第 0 层，3 篇，全局榜 第 240，另有 1 个文件里有副本（`IsProperConvexLSC`、`GammaZero`）

```lean
import Mathlib

namespace MoreauProx.Decomposition

open scoped InnerProductSpace

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- `Γ₀(H)` (Moreau 1965, §2.a, pp. 275–276): the functions `f : H → ]−∞, +∞]` that are convex,
lower semicontinuous and not identically `+∞`. Values live in `EReal`; `f x ≠ ⊥` excludes `−∞`.
Convexity of an extended-valued function is convexity of its epigraph `{(x, r) | f x ≤ r}` in
`H × ℝ`. -/
structure GammaZero (f : H → EReal) : Prop where
  ne_bot : ∀ x, f x ≠ ⊥
  exists_ne_top : ∃ x, f x ≠ ⊤
  convex_epigraph : Convex ℝ {p : H × ℝ | f p.1 ≤ (p.2 : EReal)}
  lowerSemicontinuous : LowerSemicontinuous f

/-- The dual (conjugate) function of `f` (Moreau 1965, (2.2), p. 276):
`g(y) = sup_{x ∈ H} [(x | y) − f(x)]`, computed in `EReal` (a term with `f x = +∞` is `−∞`). -/
noncomputable def conj (f : H → EReal) (y : H) : EReal :=
  ⨆ x, ((⟪x, y⟫_ℝ : ℝ) : EReal) - f x

/-- The subdifferential `∂f(x)` (Moreau 1965, §2.c, p. 277): the points `y` conjugate to `x`
with respect to `f` and its dual, i.e. with `f(x) + g(y) = (x | y)`. -/
def subdiff (f : H → EReal) (x : H) : Set H :=
  {y | f x + conj f y = ((⟪x, y⟫_ℝ : ℝ) : EReal)}

/-- The proximal objective `Φ(u) = ½‖u − z‖² + f(u)` (Moreau 1965, 3.a, p. 278). -/
noncomputable def proxObjective (f : H → EReal) (z u : H) : EReal :=
  ((‖u - z‖ ^ 2 / 2 : ℝ) : EReal) + f u

/-- `x` is a proximal point of `z` relative to `f`: `x` minimizes `u ↦ ½‖u − z‖² + f(u)` over
`H` (Moreau 1965, 3.b, p. 278). For `f ∈ Γ₀(H)` this minimizer exists and is unique (3.a), and
`IsProx f z x` is exactly `x = prox_f z`. -/
def IsProx (f : H → EReal) (z x : H) : Prop :=
  ∀ u, proxObjective f z x ≤ proxObjective f z u

end MoreauProx.Decomposition
```

### 218. LewisTorczon_BoundPS_Box
共 4 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LewisTorczon.BoundPS.box`　第 0 层，3 篇，全局榜 第 241，另有 2 个文件里有副本（`hyperrect`、`box`）

```lean
import Mathlib

namespace LewisTorczon.BoundPS

/-- The feasible region `Ω = { x ∈ ℝⁿ | ℓ ≤ x ≤ u }` of problem (1)
(Lewis–Torczon, ICASE 96-20, p. 1). The bounds are extended reals, so `ℓ_j = -∞` and
`u_j = +∞` are allowed, as on p. 1 ("by permitting `ℓ_j, u_j = ±∞`"). Points of `ℝⁿ` carry the
Euclidean norm. The paper's coordinate `j = 1, …, n` is Lean's `j : Fin n` (0-based). -/
def box {n : ℕ} (lo hi : Fin n → EReal) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ j, lo j ≤ ((x j : ℝ) : EReal) ∧ ((x j : ℝ) : EReal) ≤ hi j}

/-- The scalar projection `p_j(t)` of p. 2: `ℓ_j` if `t < ℓ_j`, `t` if `ℓ_j ≤ t ≤ u_j`,
`u_j` if `t > u_j`, computed as `max ℓ_j (min u_j t)` in `EReal`. When `a < b` the value is
finite (e.g. `a = -∞`, `t < b` gives `t`; `a = -∞`, `b = +∞` gives `t`), so `toReal` loses
nothing. -/
noncomputable def clampCoord (a b : EReal) (t : ℝ) : ℝ :=
  (max a (min b (t : EReal))).toReal

/-- The projection onto `Ω`, `P(x) = Σ_j p_j(x_j) e_j` (p. 2). -/
noncomputable def boxProj {n : ℕ} (lo hi : Fin n → EReal) (x : EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun j => clampCoord (lo j) (hi j) (x j))

/-- The feasible level set `L_Ω(y) = { x ∈ Ω | f(x) ≤ f(y) }` (p. 2). -/
def levelSet {n : ℕ} (lo hi : Fin n → EReal) (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (y : EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | x ∈ box lo hi ∧ f x ≤ f y}

end LewisTorczon.BoundPS
```

### 219. DiscreteConvex_MConvexFunctions_DomZ
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `DiscreteConvex.MConvexFunctions.DomZ`　第 0 层，4 篇，全局榜 第 242，另有 17 个文件里有副本（`DomZ`）

```lean
import Mathlib

/-!
Murota, *Discrete Convex Analysis*, SIAM 2003, p.133: the effective domain of a function on the
integer lattice, in `DiscreteConvex.MConvexFunctions`.
-/

namespace DiscreteConvex.MConvexFunctions

/-- The effective domain `dom f = \{x ∈ Zⱽ : f(x) ≠ +∞\}` of `f : Zⱽ → R ∪ {+∞}`. -/
def DomZ {V : Type*} (f : (V → ℤ) → WithTop ℝ) : Set (V → ℤ) :=
  {x | f x ≠ ⊤}

end DiscreteConvex.MConvexFunctions
```

### 220. Reiman84_QueueLength_Paths
共 11 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `Reiman84.QueueLength.IsCPlus`　第 0 层，4 篇，全局榜 第 243

```lean
import Mathlib

namespace Reiman84.QueueLength

open Filter Topology MeasureTheory ProbabilityTheory Matrix

/-!
Reiman (1984), §1 (p. 442), §2 (p. 445) and §3 (p. 447): the path spaces, the mode of weak
convergence "⇒ in D", Brownian motion with drift and covariance, the reflection mapping of
Lemma 1, and the set `U(x)` of Proposition 1.

Vectors are `K`-dimensional **row** vectors, encoded as `Fin K → ℝ`; a row vector times a matrix
is `Matrix.vecMul`. A path is a function `ℝ → (Fin K → ℝ)`; only its values on the time domain
under consideration (`[0, 1]` for `D`, `[0, ∞)` for `C`) matter.
-/

/-- The clamp `t ↦ min (max t 0) 1` of `ℝ` onto `[0, 1]`. -/
noncomputable def clamp01 (t : ℝ) : ℝ := min (max t 0) 1

/-- The path on `[0, 1]` given by the values of `x` on `[0, 1]`, extended constantly outside
`[0, 1]` (so that the path is determined by its restriction to `[0, 1]`). -/
noncomputable def onUnit {K : ℕ} (x : ℝ → Fin K → ℝ) : ℝ → Fin K → ℝ :=
  fun t => x (clamp01 t)

/-- `x` is an element of `D = D^K`, §1 (p. 442): restricted to `[0, 1]` it is right continuous
(at every `t ∈ [0, 1)`) and has left-hand limits (at every `t ∈ (0, 1]`). -/
def IsCadlag01 {K : ℕ} (x : ℝ → Fin K → ℝ) : Prop :=
  (∀ t ∈ Set.Ico (0 : ℝ) 1, ContinuousWithinAt x (Set.Icc t 1) t) ∧
  (∀ t ∈ Set.Ioc (0 : ℝ) 1, ∃ l : Fin K → ℝ, Tendsto x (𝓝[Set.Ico 0 t] t) (𝓝 l))

/-- Convergence `xₙ → x` in `D` with the Skorohod (J₁) topology, §1 (p. 442): all paths lie in
`D`, and there are time changes `λₙ` (continuous, strictly increasing maps of `[0, 1]` onto
itself) with `sup_{t ≤ 1} |λₙ(t) − t| → 0` and `sup_{t ≤ 1} ‖xₙ(λₙ(t)) − x(t)‖ → 0`. The two
suprema are written in `ε`-form. -/
def SkorohodTendsto {K : ℕ} (xs : ℕ → ℝ → Fin K → ℝ) (x : ℝ → Fin K → ℝ) : Prop :=
  (∀ n, IsCadlag01 (xs n)) ∧ IsCadlag01 x ∧
  ∃ lam : ℕ → ℝ → ℝ,
    (∀ n, ContinuousOn (lam n) (Set.Icc 0 1) ∧ StrictMonoOn (lam n) (Set.Icc 0 1) ∧
      lam n 0 = 0 ∧ lam n 1 = 1) ∧
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      |lam n t - t| < ε ∧ ‖xs n (lam n t) - x t‖ < ε

/-- Weak convergence `Xⁿ ⇒ X` in `D` (§1, p. 442) of random elements `Xⁿ` of `D`, each defined
on its own probability space `(Ωⁿ, 𝓕ⁿ, Pⁿ)`, to a random element `X` of `D` on `(Ω', 𝓕', P')`,
in coupling (Skorohod representation) form: there is a probability space carrying random paths
`Yⁿ` and `Y` such that `Yⁿ` has the law of `Xⁿ` for all large `n`, `Y` has the law of `X`, and
`Yⁿ(ω) → Y(ω)` in `D` (J₁) for almost every `ω`. Laws are image measures on the σ-algebra of
the path space `ℝ → ℝ^K` generated by the evaluations. The processes are compared through
their restrictions to `[0, 1]` (`onUnit`). -/
def WeakConvD {K : ℕ} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] (P : ∀ n, Measure (Ω n))
    (X : ∀ n, Ω n → ℝ → Fin K → ℝ)
    {Ω' : Type} [MeasurableSpace Ω'] (P' : Measure Ω') (X' : Ω' → ℝ → Fin K → ℝ) : Prop :=
  ∃ (Ω₀ : Type) (_ : MeasurableSpace Ω₀) (Q : Measure Ω₀) (Y : ℕ → Ω₀ → ℝ → Fin K → ℝ)
    (Y' : Ω₀ → ℝ → Fin K → ℝ),
    IsProbabilityMeasure Q ∧ (∀ n, Measurable (Y n)) ∧ Measurable Y' ∧
    (∀ᶠ n in atTop, Q.map (Y n) = (P n).map (fun ω => onUnit (X n ω))) ∧
    Q.map Y' = P'.map (fun ω => onUnit (X' ω)) ∧
    ∀ᵐ ω ∂Q, SkorohodTendsto (fun n => Y n ω) (Y' ω)

/-- `ξ` is a `K`-dimensional Brownian motion with drift vector `c`, covariance matrix `𝒜` and
`ξ(0) = 0` (p. 447), on the time domain `[0, ∞)`:
* `P'` is a probability measure and every `ξ(t)` is a random vector;
* `ξ(0) = 0` and every path is continuous on `[0, ∞)`;
* increments over disjoint consecutive intervals `0 ≤ τ₀ ≤ τ₁ ≤ ⋯ ≤ τ_m` are independent;
* for `0 ≤ s ≤ t`, `ξ(t) − ξ(s)` is Gaussian with mean `(t − s) c` and covariance `(t − s) 𝒜`,
  stated through its characteristic function
  `E exp(i ⟨θ, ξ(t) − ξ(s)⟩) = exp(i (t − s) ⟨θ, c⟩ − (t − s) θ 𝒜 θᵀ / 2)` for all `θ ∈ ℝ^K`. -/
def IsDriftedBM {K : ℕ} (c : Fin K → ℝ) (A : Matrix (Fin K) (Fin K) ℝ)
    {Ω' : Type} [MeasurableSpace Ω'] (P' : Measure Ω') (ξ : Ω' → ℝ → Fin K → ℝ) : Prop :=
  IsProbabilityMeasure P' ∧
  (∀ t, Measurable (fun ω => ξ ω t)) ∧
  (∀ ω, ξ ω 0 = 0) ∧
  (∀ ω, ContinuousOn (ξ ω) (Set.Ici 0)) ∧
  (∀ (m : ℕ) (τ : Fin (m + 1) → ℝ), 0 ≤ τ 0 → Monotone τ →
    iIndepFun (fun (i : Fin m) (ω : Ω') => ξ ω (τ i.succ) - ξ ω (τ i.castSucc)) P') ∧
  (∀ s t : ℝ, 0 ≤ s → s ≤ t → ∀ θ : Fin K → ℝ,
    ∫ ω, Complex.exp (Complex.I * ((θ ⬝ᵥ (ξ ω t - ξ ω s) : ℝ) : ℂ)) ∂P' =
      Complex.exp (Complex.I * (((t - s) * (θ ⬝ᵥ c) : ℝ) : ℂ)
        - (((t - s) / 2 * (θ ⬝ᵥ (A *ᵥ θ)) : ℝ) : ℂ)))

```
（后面还有 35 行没有显示）

### 221. LearnStability_Characterization_Setting
共 9 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LearnStability.Characterization.sampleLaw`　第 0 层，5 篇，全局榜 第 244，另有 5 个文件里有副本（`sampleLaw`）

```lean
import Mathlib

open MeasureTheory Filter Topology

namespace LearnStability.Characterization

variable {H Z : Type*} [MeasurableSpace Z]

/-- The law `D^m` of an i.i.d. sample `S = (z_1, …, z_m)` of size `m` drawn from `D`
(Shalev-Shwartz et al. 2010, §2, p. 2637). -/
noncomputable def sampleLaw (D : Measure Z) (m : ℕ) : Measure (Fin m → Z) :=
  Measure.pi fun _ : Fin m => D

/-- The risk `F(h) = E_{z∼D}[f(h; z)]` of a hypothesis `h` (p. 2637). -/
noncomputable def risk (f : H → Z → ℝ) (D : Measure Z) (h : H) : ℝ :=
  ∫ z, f h z ∂D

/-- The empirical risk `F_S(h) = (1/m) ∑_{i=1}^m f(h; z_i)` on a sample `S` of size `m`
(p. 2638). -/
noncomputable def empRisk (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : H) : ℝ :=
  (∑ i, f h (S i)) / m

/-- The optimal risk `F* = inf_{h ∈ H} F(h)` (p. 2638). -/
noncomputable def optRisk (f : H → Z → ℝ) (D : Measure Z) : ℝ :=
  ⨅ h, risk f D h

/-- The minimal empirical risk `F_S(ĥ_S) = inf_{h ∈ H} F_S(h)` (p. 2639). No minimiser is
chosen: only the value of the infimum is used, as in the paper. -/
noncomputable def ermValue (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) : ℝ :=
  ⨅ h, empRisk f S h

/-- The standing assumptions on a learning problem `(H, Z, f)`:
* `bounded`: `|f(h; z)| ≤ B` for all `h, z` (the paper's standing assumption, p. 2637);
* `measurable`: each loss `z ↦ f(h; z)` is measurable;
* `measurable_ermValue`: for every `m`, the minimal empirical risk `S ↦ inf_h F_S(h)` is a
  measurable function of the sample.
The two measurability clauses are not in the paper; they are the minimal assumptions under
which the expectations of the paper are meaningful. -/
structure StandingAssumptions (f : H → Z → ℝ) (B : ℝ) : Prop where
  bounded : ∀ h z, |f h z| ≤ B
  measurable : ∀ h, Measurable (f h)
  measurable_ermValue : ∀ m : ℕ, Measurable (fun S : Fin m → Z => ermValue f S)

/-- A (deterministic) learning rule: for every sample size `m`, a map from samples
`S ∈ Z^m` to hypotheses (p. 2637). The value at `m = 0` is never used. -/
abbrev Rule (H Z : Type*) := (m : ℕ) → (Fin m → Z) → H

/-- A learning rule is measurable if, for every `m`, the map `(S, z) ↦ f(A(S); z)` is jointly
measurable. (Not in the paper; see `StandingAssumptions`.) -/
def MeasurableRule (f : H → Z → ℝ) (A : Rule H Z) : Prop :=
  ∀ m : ℕ, Measurable (fun p : (Fin m → Z) × Z => f (A m p.1) p.2)

/-- A rate `ε(m)`: monotonically non-increasing (for `m ≥ 1`) and tending to `0` (p. 2638). -/
def IsRate (ε : ℕ → ℝ) : Prop :=
  (∀ m n : ℕ, 1 ≤ m → m ≤ n → ε n ≤ ε m) ∧ Tendsto ε atTop (𝓝 0)

end LearnStability.Characterization
```

### 222. LargeBSP_Homog_Quantile
共 2 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `LargeBSP.Homog.quantile`　第 0 层，5 篇，全局榜 第 246，另有 4 个文件里有副本（`quantile`、`ginv`、`cdfInv`、`Ginv`）

```lean
import Mathlib

namespace LargeBSP.Homog

/-- The empirical distribution function of the first `N` coordinates of `x`,
`𝔽_{x,N}(y) = (1/N) · #{n < N : x n ≤ y}` (Abdallah–Asadpour–Reed, (4), p. 8; with `x := c` it is
the cost version (8), p. 9). Items are 0-indexed: `n < N` is the page's item `n + 1`. At `N = 0` the
value is `0 / 0 = 0`; every statement uses it as `N → ∞`. -/
noncomputable def empCdf (x : ℕ → ℝ) (N : ℕ) (y : ℝ) : ℝ :=
  (((Finset.range N).filter (fun n => x n ≤ y)).card : ℝ) / N

/-- The quantile function `F⁻¹(s) = inf {y ≥ 0 : F(y) ≥ s}` of a distribution function `F`
(p. 12, "for s ∈ (0,1)"). Used with `F = cdf ν` (`F_X⁻¹`) and with `F = empCdf x N` (`𝔽⁻¹_{X,N}`).
When the set is empty (e.g. `s > 1`) the value is `sInf ∅ = 0`; the set is bounded below by `0`,
so whenever it is nonempty the value is its infimum. -/
noncomputable def quantile (F : ℝ → ℝ) (s : ℝ) : ℝ :=
  sInf {y : ℝ | 0 ≤ y ∧ s ≤ F y}

end LargeBSP.Homog
```

### 223. dualCone
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ConvexOptimization.dualCone`　第 0 层，9 篇，全局榜 第 250，另有 2 个文件里有副本（`dualCone`）

```lean
import Mathlib

open scoped RealInnerProductSpace ENNReal
open MeasureTheory

namespace ConvexOptimization

/-- **Dual cone** of a set `K ⊆ ℝⁿ` (B&V §2.6.1): `K* = {y | ⟪x, y⟫ ≥ 0 ∀ x ∈ K}`. -/
def dualCone {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {y | ∀ x ∈ K, 0 ≤ ⟪x, y⟫}

end ConvexOptimization
```

### 224. OfflineCensoredPricing_Identifiability_Model
共 35 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `OfflineCensoredPricing.Identifiability.Sample`　第 0 层，3 篇，全局榜 第 251，另有 2 个文件里有副本（`Sample`）

```lean
import Mathlib

namespace OfflineCensoredPricing.Identifiability

open MeasureTheory ProbabilityTheory Set

/-!
# Bu, Simchi-Levi & Wang, *Offline Pricing and Demand Learning with Censored Data*

SSRN 3619625 (PDF of 2021-08-23), §2 (pp. 8–11) and §3 (pp. 11–16).

A retailer sells up to `y` units of one product at a price `p ∈ [p̲, p̄] ⊂ (0, ∞)`. Demand is
`D(p) = ξ − b p` with base demand `ξ ∼ F_ξ` and sensitivity `b ∈ [b̲, b̄] ⊂ (0, ∞)`. Sales are
`min{D(p), y}`. Offline data: for `K ≥ 2` different historical prices `pᵢ` with inventories `yᵢ`,
`Nᵢ` independent censored sales `S^j_i = min{ξ^j_i − b pᵢ, yᵢ}`.

Conventions: c.d.f.s are probability measures on `ℝ` (`F(x) = μ (−∞, x]`); "with probability at
least `1 − δ`" is an upper bound on the outer measure of the failure set; `max {arg max …}` is the
supremum of the set of maximizers.
-/

/-- The **public inputs** of the data-driven problem (§2, pp. 8–10): the inventory level `y`, the
price range `[plo, phi] = [p̲, p̄]`, the sensitivity range `[blo, bhi] = [b̲, b̄]`, and the historical
prices `p i = pᵢ` and inventory levels `yh i = yᵢ`, `i ∈ Fin K`. A data-driven algorithm sees only
these and the censored sales. -/
structure Public (K : ℕ) where
  /-- inventory level `y` -/
  y : ℝ
  /-- lower end `p̲` of the price range -/
  plo : ℝ
  /-- upper end `p̄` of the price range -/
  phi : ℝ
  /-- lower end `b̲` of the sensitivity range -/
  blo : ℝ
  /-- upper end `b̄` of the sensitivity range -/
  bhi : ℝ
  /-- historical prices `pᵢ` -/
  p : Fin K → ℝ
  /-- historical inventory levels `yᵢ` -/
  yh : Fin K → ℝ

/-- An **instance** of the problem: the public inputs together with the quantities unknown to the
retailer, namely the true price sensitivity `b`, the law `μξ` of the base demand `ξ`, and the
constant `g = g̲` of Assumption 1. -/
structure Instance (K : ℕ) extends Public K where
  /-- true price sensitivity `b` -/
  b : ℝ
  /-- law of the base demand `ξ` (its c.d.f. is `F_ξ`) -/
  μξ : Measure ℝ
  /-- the constant `g̲` of Assumption 1 -/
  g : ℝ

variable {K : ℕ}

/-! ### Data metrics (p. 10) and the constants of Lemma 2 and Theorem 2 (pp. 20, 32) -/

/-- The observable boundary `λ = max_{i ∈ [K]} {yᵢ + b pᵢ}` (p. 10). -/
noncomputable def lam (I : Instance K) : ℝ := ⨆ i, I.yh i + I.b * I.p i

/-- `γᵢ = P[ξ < yᵢ + b pᵢ]` (p. 10). -/
noncomputable def gammaI (I : Instance K) (i : Fin K) : ℝ :=
  I.μξ.real (Iio (I.yh i + I.b * I.p i))

/-- `γ = P[ξ < λ]` (`= max_i γᵢ`, p. 10). -/
noncomputable def gam (I : Instance K) : ℝ := I.μξ.real (Iio (lam I))

/-- `p̃ = (λ − y)/b` (p. 13). -/
noncomputable def pTilde (I : Instance K) : ℝ := (lam I - I.y) / I.b

/-- `λ̄ = max_{i ∈ [K]} {yᵢ + b̄ pᵢ}` (p. 20). -/
noncomputable def lamBar (I : Instance K) : ℝ := ⨆ i, I.yh i + I.bhi * I.p i

/-- The empirical price variance `(1/K) ∑ᵢ (pᵢ − (1/K) ∑ⱼ pⱼ)²` (pp. 18, 20). -/
noncomputable def priceVar (P : Public K) : ℝ :=
  (1 / (K : ℝ)) * ∑ i, (P.p i - (1 / (K : ℝ)) * ∑ j, P.p j) ^ 2

/-- `C₁ = 5 p̄² + (2y + 3 b̄ p̄ + 2 λ̄)² / b̲²` (p. 20). -/
noncomputable def C1 (I : Instance K) : ℝ :=
  5 * I.phi ^ 2 + (2 * I.y + 3 * I.bhi * I.phi + 2 * lamBar I) ^ 2 / I.blo ^ 2

```
（后面还有 133 行没有显示）

### 225. QueueingFundamentals_BirthDeath_Balance
共 6 个声明，3 个被 3 篇以上 work 用到。因为这些定义被选中：

* `QueueingFundamentals.BirthDeath.IsSteadyState`　第 0 层，4 篇，全局榜 第 252

```lean
import Mathlib

namespace QueueingFundamentals.BirthDeath

/-- The product `∏_{i=1}^{n} λ_{i-1}/μ_i` of (2.3), p.51; it equals `1` for `n = 0`
(the empty product, as the book states on p.51). -/
noncomputable def bdProd (lam mu : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∏ i ∈ Finset.Icc 1 n, lam (i - 1) / mu i

/-- The global balance equations (2.1), p.50, of the birth–death process with birth rates
`λ_n` (`n ≥ 0`) and death rates `μ_n` (`n ≥ 1`):
`(λ_n + μ_n) p_n = λ_{n-1} p_{n-1} + μ_{n+1} p_{n+1}` for `n ≥ 1`, and `λ_0 p_0 = μ_1 p_1`.
The value `mu 0` never enters. -/
def IsBalanced (lam mu : ℕ → ℝ) (p : ℕ → ℝ) : Prop :=
  (∀ n : ℕ, 1 ≤ n →
      (lam n + mu n) * p n = lam (n - 1) * p (n - 1) + mu (n + 1) * p (n + 1)) ∧
    lam 0 * p 0 = mu 1 * p 1

/-- A steady-state solution of the birth–death process (§1.9 and §2.1, pp.34, 50): a probability
distribution `{p_n}` on `{0, 1, 2, …}` (nonnegative, summing to one) that solves the balance
equations (2.1). -/
def IsSteadyState (lam mu : ℕ → ℝ) (p : ℕ → ℝ) : Prop :=
  (∀ n : ℕ, 0 ≤ p n) ∧ HasSum p 1 ∧ IsBalanced lam mu p

/-- The death rates (2.30), p.67, of the `M/M/c` queue: `μ_n = nμ` for `1 ≤ n < c` and `μ_n = cμ`
for `n ≥ c`, i.e. `μ_n = min(n, c) μ`. (Its value at `n = 0` is never used.) -/
noncomputable def mmcDeath (mu : ℝ) (c : ℕ) (n : ℕ) : ℝ :=
  ((min n c : ℕ) : ℝ) * mu

/-- The birth rates of a queue with truncation at `K` (§2.5, p.76): `λ_n = λ` for `n < K` and
`λ_n = 0` whenever `n ≥ K`. -/
noncomputable def truncArrival (lam : ℝ) (K : ℕ) (n : ℕ) : ℝ :=
  if n < K then lam else 0

/-- The death rates of the `M/M/∞` queue (§2.7, p.84): `μ_n = nμ` for all `n`. -/
noncomputable def infDeath (mu : ℝ) (n : ℕ) : ℝ :=
  (n : ℝ) * mu

end QueueingFundamentals.BirthDeath
```

### 226. NonsmoothNewton_Local_dirDeriv
共 2 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `NonsmoothNewton.Local.dirDeriv`　第 0 层，3 篇，全局榜 第 253，另有 1 个文件里有副本（`dirDeriv`）

```lean
import Mathlib
open Filter Topology

namespace NonsmoothNewton.Local

/-- The one-sided (classic) directional derivative of Qi–Sun (1993), Eq. (2.4), p. 355:
`HasDirDerivAt F x h d` means `d = F'(x; h) = lim_{t ↓ 0} (F (x + t h) - F x) / t`.
The limit is taken over `t > 0` only (it is *not* Mathlib's two-sided `lineDeriv`). -/
def HasDirDerivAt {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x h : E) (d : G) : Prop :=
  Tendsto (fun t : ℝ => t⁻¹ • (F (x + t • h) - F x)) (𝓝[>] 0) (𝓝 d)

/-- The value `F'(x; h)` of the one-sided directional derivative (2.4), as a `limUnder`.
It is meaningful only when the limit exists (`∃ d, HasDirDerivAt F x h d`); every statement
using it carries a hypothesis guaranteeing that. -/
noncomputable def dirDeriv {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x h : E) : G :=
  limUnder (𝓝[>] (0 : ℝ)) (fun t : ℝ => t⁻¹ • (F (x + t • h) - F x))

end NonsmoothNewton.Local
```

### 227. ManyServerQED_Scheduling_Diffusion
共 17 个声明，2 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ManyServerQED.Scheduling.grad`　第 0 层，6 篇，全局榜 第 255，另有 5 个文件里有副本（`grad`）

```lean
import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

namespace ManyServerQED.Scheduling

/-!
Atar, Mandelbaum & Reiman (2004), §1.4 (pp. 7–8), §2.4–§2.5 (pp. 15–17) and §3.3 (p. 27): the
diffusion control problem of the multi-class many-server queue in the QED regime.

Conventions. Classes are `Fin k` (paper class `i` is index `i − 1`). Vectors of `ℝ^k` are
`Fin k → ℝ`, and the paper's norm is the ℓ¹ norm `‖x‖ = ∑ᵢ |xᵢ|` (p. 7), written `l1norm`. The
simplex `𝕊^k = {x ∈ ℝ^k_+ : ∑ xᵢ = 1}` is Mathlib's `stdSimplex ℝ (Fin k)`. Time of the diffusion is
`ℝ≥0`; time integrals are taken over real `s ∈ [0, t]` through `Real.toNNReal`.
-/

/-- The ℓ¹ norm `‖x‖ = ∑ᵢ |xᵢ|` of §1.4 (p. 7). -/
def l1norm {k : ℕ} (x : Fin k → ℝ) : ℝ := ∑ i, |x i|

/-- The data of the limiting diffusion (16), (25)–(26) (p. 15–16): the drift constants
`ℓ = (ℓᵢ)`, the service rates `µᵢ ∈ (0, ∞)`, the abandonment rates `θᵢ ∈ [0, ∞)` and the
diffusion coefficients `rᵢ`. For the queueing model `ℓᵢ = λ̂ᵢ − ρᵢµ̂ᵢ` (p. 15) and
`rᵢ = (λᵢC²_{U,i} + λᵢ)^{1/2} > 0` (14); see `SystemSequence.diffData`. -/
structure DiffusionData (k : ℕ) where
  /-- `ℓ = (ℓ₁, …, ℓ_k)′` -/
  ell : Fin k → ℝ
  /-- `µ = diag(µᵢ)` -/
  mu : Fin k → ℝ
  /-- `θ = diag(θᵢ)` -/
  theta : Fin k → ℝ
  /-- `r = diag(rᵢ)` -/
  r : Fin k → ℝ
  mu_pos : ∀ i, 0 < mu i
  theta_nonneg : ∀ i, 0 ≤ theta i
  r_pos : ∀ i, 0 < r i

/-- The drift (26) (p. 16): `b(X, u) = ℓ + (µ − θ)(𝟙 · X)⁺ u − µX`, coordinatewise
`bᵢ(X, u) = ℓᵢ + (µᵢ − θᵢ)(𝟙 · X)⁺ uᵢ − µᵢ Xᵢ`. -/
def drift {k : ℕ} (D : DiffusionData k) (x u : Fin k → ℝ) : Fin k → ℝ :=
  fun i => D.ell i + (D.mu i - D.theta i) * max (∑ j, x j) 0 * u i - D.mu i * x i

/-- The change of variables (21) (p. 15): `L(x, u) = L̃((𝟙 · x)⁺u, x − (𝟙 · x)⁺u)`. -/
def costOfTilde {k : ℕ} (Lt : (Fin k → ℝ) → (Fin k → ℝ) → ℝ) (x u : Fin k → ℝ) : ℝ :=
  Lt (max (∑ j, x j) 0 • u) (x - max (∑ j, x j) 0 • u)

/-- The hypotheses "`L` is continuous and satisfies Assumption 2(i), (iii) and (iv)" of
Proposition 5 and Theorem 3 (pp. 16, 25, 27), for a running cost `L : ℝ^k × 𝕊^k → ℝ`, with the
Hölder exponent `ϱ` of (iii) and the growth exponent `m_L` of (iv) made explicit:
* `L` is continuous on `ℝ^k × 𝕊^k`;
* (i) `L(x, u) ≥ 0` for `(x, u) ∈ ℝ^k × 𝕊^k`;
* (iii) `ϱ ∈ (0, 1)` and for every compact `A ⊂ ℝ^k` there is `c` (depending only on `A`) with
  `|L(x, u) − L(y, u)| ≤ c‖x − y‖^ϱ` for `u ∈ 𝕊^k`, `x, y ∈ A`;
* (iv) `m_L ≥ 0` and there is `c > 0` with `L(x, u) ≤ c(1 + ‖x‖^{m_L})` for `u ∈ 𝕊^k`, `x ∈ ℝ^k`. -/
structure CostAssumptions {k : ℕ} (L : (Fin k → ℝ) → (Fin k → ℝ) → ℝ) (ϱ mL : ℝ) : Prop where
  cont : ContinuousOn (fun p : (Fin k → ℝ) × (Fin k → ℝ) => L p.1 p.2)
    (Set.univ ×ˢ stdSimplex ℝ (Fin k))
  nonneg : ∀ x u, u ∈ stdSimplex ℝ (Fin k) → 0 ≤ L x u
  rho_pos : 0 < ϱ
  rho_lt_one : ϱ < 1
  holder : ∀ A : Set (Fin k → ℝ), IsCompact A → ∃ c : ℝ, ∀ u ∈ stdSimplex ℝ (Fin k),
    ∀ x ∈ A, ∀ y ∈ A, |L x u - L y u| ≤ c * l1norm (x - y) ^ ϱ
  mL_nonneg : 0 ≤ mL
  growth : ∃ c : ℝ, 0 < c ∧ ∀ u ∈ stdSimplex ℝ (Fin k), ∀ x, L x u ≤ c * (1 + l1norm x ^ mL)

/-- Assumption 2 (p. 16) on the queueing cost `L̃ : ℝ^k × ℝ^k → ℝ`: (ii) `(φ, ψ) ↦ L̃(φ, ψ)` is
continuous, and the induced `L` of (21) satisfies (i), (iii), (iv) (its continuity, the "in
particular" of (ii), is included). -/
structure Assumption2 {k : ℕ} (Lt : (Fin k → ℝ) → (Fin k → ℝ) → ℝ) (ϱ mL : ℝ) : Prop where
  tilde_cont : Continuous (fun p : (Fin k → ℝ) × (Fin k → ℝ) => Lt p.1 p.2)
  cost : CostAssumptions (costOfTilde Lt) ϱ mL

/-- A **standard `k`-dimensional `(F_t)`-Brownian motion** (Definition 4(i)2, p. 17): every
coordinate is a real Brownian motion (Mathlib's `IsBrownianReal`: centred Gaussian
finite-dimensional laws with covariance `min s t`, a.s. continuous paths), the `k` coordinate paths
are independent, `W(t)` is `F_t`-measurable, and the increments `W(s + ·) − W(s)` after `s` are
independent of `F_s`. -/
structure IsStdFBrownian {k : ℕ} {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω)
    (F : Filtration ℝ≥0 mΩ) (W : ℝ≥0 → Ω → Fin k → ℝ) : Prop where
  brownian : ∀ i, IsBrownianReal (fun t ω => W t ω i) P
```
（后面还有 102 行没有显示）

### 228. LogConcaveOn
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `ConvexOptimization.LogConcaveOn`　第 0 层，8 篇，全局榜 第 259

```lean
import Mathlib

open scoped RealInnerProductSpace ENNReal
open MeasureTheory

namespace ConvexOptimization

/-- **Log-concave function on a set** (B&V §3.5.1, extended to allow zero values
via the `rpow` form): `f ≥ 0` on `s` and
`f x ^ a * f y ^ b ≤ f (a • x + b • y)` for all convex weights.
Note: the predicate does not require `s` to be convex; it is intended for (and
only well-behaved on) convex `s` — the combination point `a • x + b • y` is
constrained even when it lies outside `s`. -/
def LogConcaveOn {E : Type*} [AddCommMonoid E] [SMul ℝ E]
    (s : Set E) (f : E → ℝ) : Prop :=
  (∀ x ∈ s, 0 ≤ f x) ∧
  ∀ x ∈ s, ∀ y ∈ s, ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a + b = 1 →
    f x ^ a * f y ^ b ≤ f (a • x + b • y)

end ConvexOptimization
```

### 229. UnderstandingML_Online
共 20 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `UnderstandingML.labelR`　第 0 层，11 篇，全局榜 第 260，另有 13 个文件里有副本（`ind`、`bit`、`truth`、`yval`）

```lean
import Definitions.Def_UnderstandingML_SGD

/-!
# Shalev-Shwartz and Ben-David, *Understanding Machine Learning*, Chapter 21: online learning

Shalev-Shwartz and Ben-David, *Understanding Machine Learning: From Theory to Algorithms*,
Cambridge University Press 2014, doi:10.1017/CBO9781107298019, §21.1–§21.4.

**Online classification (§21.1, p. 288).** On round `t` the learner receives `xₜ ∈ X`, predicts
`pₜ`, and then the correct label `yₜ ∈ {0,1}` is revealed. For an online algorithm `A` and a
sequence `S = (x₁, h⋆(x₁)), …, (x_T, h⋆(x_T))` with `h⋆ ∈ H`, `M_A(S)` is the number of mistakes
of `A` on `S`, and `M_A(H)` is the supremum over all such sequences (Definition 21.1); a bound
`M_A(H) ≤ B < ∞` is a mistake bound, and `H` is online learnable if some `A` has one. The
algorithms **Consistent** (predict with any hypothesis consistent with the past, p. 289),
**Halving** (predict the majority of the version space, ties to `1`, p. 289) and **SOA** (predict
the label whose version space has the larger Littlestone dimension, ties to `1`, p. 292).

**Shattered trees and `Ldim` (Definitions 21.4–21.5, p. 291).** A shattered tree of depth `d` is
a complete binary tree of instances such that for every labeling `(y₁, …, y_d)` some `h ∈ H`
follows it along the path it determines: the node at depth `t` on that path is the book's
`v_{iₜ}`, `iₜ = 2^{t−1} + ∑_{j<t} yⱼ 2^{t−1−j}`, whose binary encoding is the path
`(y₁, …, y_{t−1})`. `Ldim(H)` is the maximal depth of a shattered tree.

**The unrealizable case (§21.2).** Predictions `pₜ ∈ [0,1]`, read as the probability of
predicting `1`; the loss on a round is `|pₜ − yₜ|` and the regret relative to `h` on a sequence
is `∑ₜ |pₜ − yₜ| − ∑ₜ |h(xₜ) − yₜ|` (21.1). **Weighted-Majority (p. 296)** over `d` experts with
costs `vₜ ∈ [0,1]^d`: `w̃⁽¹⁾ = (1, …, 1)`, `w⁽ᵗ⁾ = w̃⁽ᵗ⁾/Zₜ`, `w̃⁽ᵗ⁺¹⁾ᵢ = w̃⁽ᵗ⁾ᵢ e^{−η vₜ,ᵢ}`, and the
cost paid is `⟨w⁽ᵗ⁾, vₜ⟩`; unrolled, `w⁽ᵗ⁾ᵢ ∝ exp(−η ∑_{s<t} v_{s,i})`.

**Online convex optimization (§21.3, p. 300)** and **Online Gradient Descent**: `w⁽¹⁾ = 0`,
`w⁽ᵗ⁺½⁾ = w⁽ᵗ⁾ − η vₜ` with `vₜ ∈ ∂fₜ(w⁽ᵗ⁾)`, `w⁽ᵗ⁺¹⁾ = argmin_{w ∈ H} ‖w − w⁽ᵗ⁺½⁾‖`; regret
`∑ₜ fₜ(w⁽ᵗ⁾) − ∑ₜ fₜ(w⋆)` (21.5). **The online Perceptron (§21.4, p. 303)**: `w⁽¹⁾ = 0`,
`w⁽ᵗ⁺¹⁾ = w⁽ᵗ⁾ + yₜ xₜ` if `yₜ⟨w⁽ᵗ⁾, xₜ⟩ ≤ 0`, else unchanged.

**Conventions.** An online algorithm is a deterministic map from the history of past examples
and the current instance to a prediction; sequences are `Fin T`-indexed and the history at
round `t` is the list of the first `t` examples. Rounds and iterates are indexed from `0`. The
Perceptron's set `M` is the set of update rounds `yₜ⟨w⁽ᵗ⁾, xₜ⟩ ≤ 0`, which contains every
prediction mistake whatever `sign(0)` is. Projections and subgradients are those of Chapter 14
(`projOnto`, `IsSubgradient`).
-/

open MeasureTheory
open scoped InnerProductSpace

namespace UnderstandingML

/-! ### Online algorithms, mistakes and mistake bounds -/

section Classification

variable {X Y : Type*}

/-- An **online learning algorithm**: from the history of past examples and the current
instance, a prediction (§21.1). -/
abbrev OnlineAlg (X Y : Type*) := List (X × Y) → X → Y

/-- The history available at round `t`: the first `t` examples of the sequence `S`. -/
def history {T : ℕ} (S : Fin T → X × Y) (t : ℕ) : List (X × Y) := (List.ofFn S).take t

/-- `M_A(S)`, the number of prediction mistakes of `A` on the sequence `S` (Definition 21.1). -/
noncomputable def mistakes [DecidableEq Y] (A : OnlineAlg X Y) {T : ℕ} (S : Fin T → X × Y) : ℕ :=
  (Finset.univ.filter (fun t : Fin T ↦ A (history S t) (S t).1 ≠ (S t).2)).card

/-- `M_A(H)`, the supremum of `M_A(S)` over all sequences labeled by some `h⋆ ∈ H`
(Definition 21.1). -/
noncomputable def mistakeBound [DecidableEq Y] (A : OnlineAlg X Y) (H : Set (X → Y)) : ℕ∞ :=
  ⨆ (T : ℕ) (x : Fin T → X) (h : X → Y) (_ : h ∈ H),
    (mistakes A (fun t ↦ (x t, h (x t))) : ℕ∞)

/-- `H` is **online learnable** (Definition 21.1): some algorithm has a finite mistake bound. -/
def OnlineLearnable [DecidableEq Y] (H : Set (X → Y)) : Prop :=
  ∃ A : OnlineAlg X Y, mistakeBound A H < ⊤

/-- The **version space** `Vₜ`: the hypotheses of `H` consistent with the history (p. 289). -/
def versionSpace (H : Set (X → Y)) (hist : List (X × Y)) : Set (X → Y) :=
  {h ∈ H | ∀ e ∈ hist, h e.1 = e.2}

/-- `A` is a **Consistent** algorithm for `H` (p. 289): whenever the version space is nonempty,
its prediction is that of some hypothesis in the version space. -/
```
（后面还有 103 行没有显示）

### 230. WassersteinDRO_Duality_erealExpectation
共 1 个声明，1 个被 3 篇以上 work 用到。因为这些定义被选中：

* `WassersteinDRO.Duality.erealExpectation`　第 0 层，5 篇，全局榜 第 261

```lean
import Mathlib

open MeasureTheory

namespace WassersteinDRO.Duality

/-- The expectation `E_Q[f]` of an extended-real-valued function `f` under a measure `Q`,
with the convention of Kuhn, Mohajerin Esfahani, Nguyen & Shafieezadeh-Abadeh, *Wasserstein
Distributionally Robust Optimization*, INFORMS TutORials 2019 (arXiv:1908.08729v2), p. 1–2:
"To ensure that the expectations in (1) and (2) are defined for all measurable loss functions,
we set `E_P[ℓ(ξ)] = ∞` whenever the expectations of the positive and negative parts of `ℓ(ξ)`
are both infinite." Writing `f⁺ = max(f,0)` and `f⁻ = max(-f,0)` (as `ℝ≥0∞`-valued functions,
via `EReal.toENNReal`), the value is `+∞` whenever `∫ f⁺ dQ = ∞` (which covers the case where
both parts are infinite), and the extended real number `∫ f⁺ dQ - ∫ f⁻ dQ ∈ [-∞, ∞)`
otherwise. For a `Q`-integrable real-valued `f` this is the Bochner integral `∫ f dQ`; for a
measurable `f` with exactly one infinite part it is `±∞` as usual. No junk value: every
measurable `f` receives the value the paper assigns to it. -/
noncomputable def erealExpectation {E : Type*} [MeasurableSpace E] (Q : Measure E)
    (f : E → EReal) : EReal :=
  if ∫⁻ x, (f x).toENNReal ∂Q = ⊤ then ⊤
  else ((∫⁻ x, (f x).toENNReal ∂Q : ENNReal) : EReal) -
    ((∫⁻ x, (-(f x)).toENNReal ∂Q : ENNReal) : EReal)

end WassersteinDRO.Duality
```

### 231. VarianceRegularization_Localized_RobustRisk
共 3 个声明，0 个被 3 篇以上 work 用到。因为这些定义被选中：

* `VarianceRegularization.Localized.empMean`　第 0 层，3 篇，全局榜 第 264，另有 4 个文件里有副本（`empMean`）

```lean
import Mathlib
import Definitions.Def_VarianceRegularization_Expansion_chiSqBall
import Definitions.Def_VarianceRegularization_Expansion_robustSup

namespace VarianceRegularization.Localized

open MeasureTheory

/-- The robust risk of `f` at the sample `s = (x₁, …, x_n)`:
`sup_{P : D_φ(P ‖ P̂_n) ≤ ρ/n} E_P[f]`. -/
noncomputable def robustRisk {X : Type*} {n : ℕ} (ρ : ℝ) (s : Fin n → X) (f : X → ℝ) : ℝ :=
  VarianceRegularization.Expansion.robustSup n ρ (fun i => f (s i))

/-- The empirical mean `E_{P̂_n}[f] = (1/n) ∑ᵢ f(xᵢ)`. -/
noncomputable def empMean {X : Type*} {n : ℕ} (s : Fin n → X) (f : X → ℝ) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, f (s i)

/-- The empirical variance `Var_{P̂_n}(f) = E_{P̂_n}[f²] − (E_{P̂_n}[f])²` (normalized by `1/n`). -/
noncomputable def empVar {X : Type*} {n : ℕ} (s : Fin n → X) (f : X → ℝ) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, (f (s i)) ^ 2 - (empMean s f) ^ 2

end VarianceRegularization.Localized
```

## 定理（全部是平台上已证明的现有定理，直接采用）

### T1. AGT.brouwer_fixed_point
18 篇 | 全局榜 第 1

```lean
theorem).  Every continuous self-map of a nonempty compact convex subset of a
finite-dimensional real normed space has a fixed point.

The nonemptiness hypothesis is essential: the empty set is compact and
convex, and the (empty) self-map of it has no fixed point.  Mathlib currently
has no form of this theorem, which is precisely why it is worth having as a
milestone. -/
theorem brouwer_fixed_point {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] {K : Set E}
    (hKconv : Convex ℝ K) (hKcpt : IsCompact K) (hKne : K.Nonempty)
    (f : E → E) (hf : ContinuousOn f K) (hfK : Set.MapsTo f K K) :
    ∃ x ∈ K, f x = x := by
  sorry

end AGT
```

### T2. Brouwer.exists_fixedPoint_euclideanSpace
18 篇 | 全局榜 第 2

```lean
theorem Brouwer.exists_fixedPoint_euclideanSpace {d : ℕ} {K : Set (EuclideanSpace ℝ (Fin d))} (hKconv : Convex ℝ K)
    (hKcpt : IsCompact K) (hKne : K.Nonempty)
    (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (hf : ContinuousOn f K)
    (hfK : MapsTo f K K) : ∃ x ∈ K, f x = x
```

### T3. LinearOptimization.farkas_cone_corollary
11 篇 | 全局榜 第 3

```lean
theorem LinearOptimization.farkas_cone_corollary {m n : ℕ} (A : Fin n → (Fin m → ℝ))
    (b : Fin m → ℝ)
    (h : ∀ p : Fin m → ℝ, (∀ i, 0 ≤ p ⬝ᵥ A i) → 0 ≤ p ⬝ᵥ b) :
    ∃ lam : Fin n → ℝ, (∀ i, 0 ≤ lam i) ∧ b = ∑ i, lam i • A i
```

### T4. LinearOptimization.farkas_inequality_form
10 篇 | 全局榜 第 4

```lean
theorem LinearOptimization.farkas_inequality_form {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) (c : Fin n → ℝ) (d : ℝ)
    (hfeas : ∃ x : Fin n → ℝ, A.mulVec x ≤ b) :
    (∀ x : Fin n → ℝ, A.mulVec x ≤ b → c ⬝ᵥ x ≤ d) ↔
      ∃ p : Fin m → ℝ, 0 ≤ p ∧ Aᵀ.mulVec p = c ∧ p ⬝ᵥ b ≤ d
```

### T5. BanditAlgorithm.gittins_index_theorem
3 篇 | 全局榜 第 5

```lean
theorem BanditAlgorithm.gittins_index_theorem {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (πstar : MarkovBanditPolicy k S) (hπ : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) :
    markovBanditDiscountedValue P r α πstar x =
      ⨆ π : MarkovBanditPolicy k S, markovBanditDiscountedValue P r α π x
```

### T6. LinearOptimization.farkas_lemma
13 篇 | 全局榜 第 6

```lean
theorem LinearOptimization.farkas_lemma {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) :
    Xor' (∃ x : Fin n → ℝ, 0 ≤ x ∧ A.mulVec x = b)
      (∃ p : Fin m → ℝ, 0 ≤ Aᵀ.mulVec p ∧ p ⬝ᵥ b < 0)
```

### T7. PricingRM.DetHeuristic.gallego_bound
4 篇 | 全局榜 第 7

```lean
theorem gallego_bound {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → ℝ) (hX : MemLp X 2 P) (C : ℝ) :
    ∫ ω, max (X ω - C) 0 ∂P ≤
        (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) / 2 ∧
      (0 < ∫ ω, X ω ∂P → ∫ ω, X ω ∂P ≤ C →
        (∫ ω, max (X ω - C) 0 ∂P) / (∫ ω, X ω ∂P) ≤
            (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) /
              (2 * ∫ ω, X ω ∂P) ∧
          (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) /
              (2 * ∫ ω, X ω ∂P) ≤
            (Real.sqrt (variance X P) / ∫ ω, X ω ∂P) / 2) := by sorry

end PricingRM.DetHeuristic
```

### T8. SchalAvg.AvgOpt.lemma_2_3_ii
3 篇 | 全局榜 第 8

```lean
theorem lemma_2_3_ii {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    (μ : ProbabilityMeasure X) (μs : ℕ → ProbabilityMeasure X)
    (hμ : Tendsto μs atTop (𝓝 μ))
    (w : ℕ → X → ℝ≥0∞) (hw : ∀ n, Measurable (w n)) :
    ∫⁻ x, liminf (fun p : ℕ × X => w p.1 p.2) (atTop ×ˢ 𝓝 x) ∂(μ : Measure X) ≤
      liminf (fun n => ∫⁻ x, w n x ∂(μs n : Measure X)) atTop := by sorry

end SchalAvg.AvgOpt
```

### T9. ConvexCone.isClosed_finite_cone
11 篇 | 全局榜 第 9

```lean
theorem isClosed_finite_cone {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (u : κ → F) :
    IsClosed {w | ∃ c : κ → ℝ, 0 ≤ c ∧ w = ∑ k, c k • u k} := by sorry

end ConvexCone
```

### T10. GradErrors.Deterministic.descent_inequality
5 篇 | 全局榜 第 10

```lean
theorem descent_inequality {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (hf : ContDiff ℝ 1 f)
    (L : ℝ≥0) (hL : LipschitzWith L (gradient f)) (x z : EuclideanSpace ℝ (Fin n)) :
    f (x + z) ≤ f x + ⟪z, gradient f x⟫_ℝ + (L : ℝ) / 2 * ‖z‖ ^ 2 := by sorry

end GradErrors.Deterministic
```

### T11. LP.strong_duality_matrix
8 篇 | 全局榜 第 11

```lean
theorem strong_duality_matrix {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n ℝ) (b : m → ℝ) (c : n → ℝ)
    (hP : ∃ x, A *ᵥ x ≤ b) (hD : ∃ y, 0 ≤ y ∧ Aᵀ *ᵥ y = c) :
    ∃ x y, A *ᵥ x ≤ b ∧ 0 ≤ y ∧ Aᵀ *ᵥ y = c ∧ c ⬝ᵥ x = b ⬝ᵥ y ∧
      (∀ x', A *ᵥ x' ≤ b → c ⬝ᵥ x' ≤ c ⬝ᵥ x) := by sorry

end LP
```

### T12. BeckTeboulleMD.EMDA.lemma_4_1
3 篇 | 全局榜 第 12

```lean
theorem lemma_4_1 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (S : Set E) (hS : IsOpen S) (ψ : E → ℝ) (hψ : ContDiffOn ℝ 1 ψ S)
    (a b c : E) (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ closure S) :
    bregman ψ c a + bregman ψ a b - bregman ψ c b
      = (fderiv ℝ ψ b - fderiv ℝ ψ a) (c - a) := by sorry

end BeckTeboulleMD.EMDA
```

### T13. LP.farkas
11 篇 | 全局榜 第 13

```lean
theorem farkas (a : ι → Module.Dual ℝ E) (b : ι → ℝ) (e : κ → Module.Dual ℝ E) (d : κ → ℝ) :
    (¬ ∃ x : E, (∀ i, a i x ≤ b i) ∧ ∀ j, e j x = d j) ↔
      ∃ (y : ι → ℝ) (z : κ → ℝ), 0 ≤ y ∧
        ∑ i, y i • a i + ∑ j, z j • e j = 0 ∧ y ⬝ᵥ b + z ⬝ᵥ d < 0 := by sorry

end LP
```

### T14. LinearOptimization.farkas_inequality_form_fintype
8 篇 | 全局榜 第 14

```lean
theorem LinearOptimization.farkas_inequality_form_fintype
    {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}
    (A : Matrix ι (Fin n) ℝ) (b : ι → ℝ) (c : Fin n → ℝ) (d : ℝ)
    (hfeas : ∃ x : Fin n → ℝ, A.mulVec x ≤ b) :
    (∀ x : Fin n → ℝ, A.mulVec x ≤ b → c ⬝ᵥ x ≤ d) ↔
      ∃ p : ι → ℝ, 0 ≤ p ∧ Aᵀ.mulVec p = c ∧ p ⬝ᵥ b ≤ d
```

### T15. CalibratedCE.Forecast.flow_conservation_solvable
3 篇 | 全局榜 第 15

```lean
theorem flow_conservation_solvable (k : ℕ) (hk : 0 < k) (R : Fin k → Fin k → ℝ)
    (hR : ∀ i j, 0 ≤ R i j) :
    ∃ w : Fin k → ℝ, IsDist w ∧ ∀ i, w i * ∑ j, R i j = ∑ j, w j * R j i := by sorry

end CalibratedCE.Forecast
```

### T16. BertsekasDP.discounted_main_theorem
3 篇 | 全局榜 第 16

```lean
theorem discounted_main_theorem {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (α : ℝ) (hα : 0 < α ∧ α < 1)
    (hp1 : ∀ i, ∀ u ∈ M.U i, ∑ j, M.p i u j = 1) :
    ∃ Jstar : Fin n → ℝ,
      (∀ J₀ : Fin n → ℝ,
        Filter.Tendsto (fun k => (BertsekasDiscountedBellmanOp M α)^[k] J₀)
          Filter.atTop (nhds Jstar)) ∧
      BertsekasDiscountedBellmanOp M α Jstar = Jstar ∧
      (∀ J : Fin n → ℝ, BertsekasDiscountedBellmanOp M α J = J → J = Jstar) ∧
      (∀ π, BertsekasSSPAdmissible M π → ∀ i, ∃ Jπ : ℝ,
        Filter.Tendsto (fun N => BertsekasDiscountedNCost M α π N i)
          Filter.atTop (nhds Jπ) ∧ Jstar i ≤ Jπ) ∧
      (∃ μ : Fin n → C, (∀ i, μ i ∈ M.U i) ∧ ∀ i,
        Filter.Tendsto (fun N => BertsekasDiscountedNCost M α (fun _ => μ) N i)
          Filter.atTop (nhds (Jstar i))) ∧
      (∀ μ : Fin n → C, (∀ i, μ i ∈ M.U i) →
        ∃ Jμ : Fin n → ℝ,
          BertsekasDiscountedPolicyOp M α μ Jμ = Jμ ∧
          (∀ J : Fin n → ℝ,
            BertsekasDiscountedPolicyOp M α μ J = J → J = Jμ) ∧
          (∀ J₀ : Fin n → ℝ,
            Filter.Tendsto (fun k => (BertsekasDiscountedPolicyOp M α μ)^[k] J₀)
              Filter.atTop (nhds Jμ)) ∧
          (Jμ = Jstar ↔
            ∀ i, M.g i (μ i) + α * ∑ j, M.p i (μ i) j * Jstar j =
              BertsekasDiscountedBellmanOp M α Jstar i)) ∧
      (∀ (μ : ℕ → Fin n → C) (J : ℕ → Fin n → ℝ),
        (∀ k i, μ k i ∈ M.U i) →
        (∀ k, BertsekasDiscountedPolicyOp M α (μ k) (J k) = J k) →
        (∀ k i, M.g i (μ (k + 1) i) +
            α * ∑ j, M.p i (μ (k + 1) i) j * J k j =
          BertsekasDiscountedBellmanOp M α (J k) i) →
        (∀ k i, J (k + 1) i ≤ J k i) ∧
          ∃ k, BertsekasDiscountedBellmanOp M α (J k) = J k) := by sorry

end BertsekasDP
```

### T17. ConvexOptimization.s_procedure
4 篇 | 全局榜 第 17

```lean
theorem ConvexOptimization.s_procedure {nn : ℕ}
    (F₁ F₂ : Matrix (Fin nn) (Fin nn) ℝ) (hF₁ : F₁.IsSymm) (hF₂ : F₂.IsSymm)
    (g₁ g₂ : Fin nn → ℝ) (h₁ h₂ : ℝ)
    (xh : Fin nn → ℝ) (hxh : quadForm F₁ g₁ h₁ xh < 0) :
    (∀ x, quadForm F₁ g₁ h₁ x ≤ 0 → quadForm F₂ g₂ h₂ x ≤ 0) ↔
      ∃ lam : ℝ, 0 ≤ lam ∧
        (lam • symQuadBlock F₁ g₁ h₁ - symQuadBlock F₂ g₂ h₂).PosSemidef
```

### T18. DualSSD.Duality.secondPerformance_eq_expectedShortfall
3 篇 | 全局榜 第 18

```lean
theorem secondPerformance_eq_expectedShortfall {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Integrable X P) (η : ℝ) :
    Shared.secondPerformance P X η = ∫ ξ in Set.Iic η, (η - ξ) ∂(P.map X) ∧
      Shared.secondPerformance P X η = ∫ ω, max (η - X ω) 0 ∂P := by sorry

end DualSSD.Duality
```

### T19. Supermodularity.Cooperative.convex_game_core_and_shapley
3 篇 | 全局榜 第 19

```lean
theorem convex_game_core_and_shapley {n : ℕ} (f : Finset (Fin n) → ℝ)
    (hf : IsConvexGame f) :
    (∀ σ : Equiv.Perm (Fin n), GreedyPayoff σ f ∈ Core Finset.univ f) ∧
    (Core Finset.univ f).Nonempty ∧
    ShapleyValue f ∈ Core Finset.univ f := by sorry

end Supermodularity.Cooperative
```

### T20. Kakutani1941.FixedPoint.kakutani_fixed_point
4 篇 | 全局榜 第 20

```lean
theorem kakutani_fixed_point {m : ℕ} {S : Set (EuclideanSpace ℝ (Fin m))}
    (hSbounded : Bornology.IsBounded S) (hSclosed : IsClosed S)
    (hSconvex : Convex ℝ S) (hSnonempty : S.Nonempty)
    (Φ : EuclideanSpace ℝ (Fin m) → Set (EuclideanSpace ℝ (Fin m)))
    (hΦ : ∀ x ∈ S, IsClosedConvexSubset S (Φ x))
    (hΦne : ∀ x ∈ S, (Φ x).Nonempty)
    (husc : IsUpperSemicontinuous S Φ) :
    ∃ x₀ ∈ S, x₀ ∈ Φ x₀ := by sorry

end Kakutani1941.FixedPoint
```

### T21. SupplyChainTheory.chain_optimal_fractile
3 篇 | 全局榜 第 21

```lean
theorem chain_optimal_fractile (P : ContractData) (D : MeasureTheory.Measure ℝ) [MeasureTheory.IsProbabilityMeasure D]
    [MeasureTheory.NullSingletonClass D] (hD : MeasureTheory.Integrable (fun x => x) D) :
    (∀ Q, IsMaxOn (chainProfit P D) Set.univ Q ↔ 1 - ProbabilityTheory.cdf D Q = (P.c - P.v) / (P.r - P.v + P.p))
      ∧ ∃ Q0, IsMaxOn (chainProfit P D) Set.univ Q0 := by sorry

end SupplyChainTheory
```

### T22. NesterovFB.Rates.eq9_prox_grad_inequality
3 篇 | 全局榜 第 22

```lean
theorem eq9_prox_grad_inequality {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (Ψ : H → EReal) (Φ : H → ℝ) (L : NNReal) (s : ℝ) (P : H → H)
    (hΨ : ThreeOpSplitting.ConvexRates.IsProperClosedConvex Ψ)
    (hΦc : ConvexOn ℝ Set.univ Φ) (hΦd : ContDiff ℝ 1 Φ)
    (hL : LipschitzWith L (gradient Φ))
    (hs : 0 < s) (hsL' : s * L ≤ 1)
    (hP : ThreeOpSplitting.ConvexRates.IsProx s Ψ P) :
    ∀ x y : H, theta Ψ Φ (y - s • gradMap Φ P s y) ≤ theta Ψ Φ x
      + ((⟪gradMap Φ P s y, y - x⟫_ℝ - s / 2 * ‖gradMap Φ P s y‖ ^ 2 : ℝ) : EReal) := by sorry

end NesterovFB.Rates
```

### T23. Brouwer.exists_fixedPoint_closedBall
18 篇 | 全局榜 第 23

```lean
theorem Brouwer.exists_fixedPoint_closedBall {d : ℕ} (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContinuousOn f (closedBall 0 1)) (hmaps : MapsTo f (closedBall 0 1) (closedBall 0 1)) :
    ∃ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, f x = x
```

### T24. Convex.exists_continuous_retraction
18 篇 | 全局榜 第 24

```lean
theorem Convex.exists_continuous_retraction {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {K : Set F} (hne : K.Nonempty) (hc : IsComplete K) (hconv : Convex ℝ K) :
    ∃ p : F → F, Continuous p ∧ (∀ x, p x ∈ K) ∧ (∀ x ∈ K, p x = x)
```

### T25. ProbabilityTheory.nonempty_setOf_le_cdf
4 篇 | 全局榜 第 25

```lean
theorem ProbabilityTheory.nonempty_setOf_le_cdf (P : Measure ℝ) [IsProbabilityMeasure P] {u : ℝ} (hu1 : u < 1) :
    ({x | u ≤ cdf P x} : Set ℝ).Nonempty
```

### T26. Brouwer.exists_fixedPoint_closedBall_contDiff
18 篇 | 全局榜 第 26

```lean
theorem Brouwer.exists_fixedPoint_closedBall_contDiff {d : ℕ} (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContDiff ℝ 1 f) (hmaps : MapsTo f (closedBall 0 1) (closedBall 0 1)) :
    ∃ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, f x = x
```

### T27. AGT.vcg_incentive_compatible
3 篇 | 全局榜 第 27

```lean
theorem vcg_incentive_compatible {A ι : Type*} [Fintype ι] [DecidableEq ι]
    (V : ι → Set (A → ℝ)) (f : (ι → A → ℝ) → A)
    (p : ι → (ι → A → ℝ) → ℝ) (hvcg : IsVCG V f p) :
    MechIncentiveCompatible V f p := by
  sorry

end AGT
```

### T28. LinearOptimization.polyhedron_closed
14 篇 | 全局榜 第 28

```lean
theorem LinearOptimization.polyhedron_closed {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) :
    IsClosed (polyhedron A b)
```

### T29. LinearOptimization.polyhedron_linear_image
14 篇 | 全局榜 第 29

```lean
theorem LinearOptimization.polyhedron_linear_image {m n p : ℕ}
    (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (M : Matrix (Fin p) (Fin n) ℝ) :
    ∃ (m' : ℕ) (A' : Matrix (Fin m') (Fin p) ℝ) (b' : Fin m' → ℝ),
      M.mulVec '' polyhedron A b = polyhedron A' b'
```

### T30. QueueingFundamentals.Foundations.poisson_count_cdf
3 篇 | 全局榜 第 30

```lean
theorem poisson_count_cdf {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (lam : ℝ) (hlam : 0 < lam) (T : ℕ → Ω → ℝ)
    (hT : IsExpInterarrivals μ lam T) (n : ℕ) (t : ℝ) (ht : 0 ≤ t) :
    (μ {ω | countingProcess T t ω ≤ n}).toReal =
        ∫ x in Set.Ioi t, lam * (lam * x) ^ n / (n.factorial : ℝ) * Real.exp (-(lam * x)) ∧
      (μ {ω | countingProcess T t ω ≤ n}).toReal =
        ∑ i ∈ Finset.range (n + 1), (lam * t) ^ i * Real.exp (-(lam * t)) / (i.factorial : ℝ) ∧
      (μ {ω | countingProcess T t ω = n}).toReal =
        (lam * t) ^ n / (n.factorial : ℝ) * Real.exp (-(lam * t)) := by sorry

end QueueingFundamentals.Foundations
```

### T31. AGT.zero_sum_minimax
3 篇 | 全局榜 第 31

```lean
theorem zero_sum_minimax {m n : ℕ} (A : Matrix (Fin (m + 1)) (Fin (n + 1)) ℝ) :
    ∃ p ∈ stdSimplex ℝ (Fin (m + 1)), ∃ q ∈ stdSimplex ℝ (Fin (n + 1)),
      (∀ p' ∈ stdSimplex ℝ (Fin (m + 1)),
        p' ⬝ᵥ A.mulVec q ≤ p ⬝ᵥ A.mulVec q) ∧
      (∀ q' ∈ stdSimplex ℝ (Fin (n + 1)),
        p ⬝ᵥ A.mulVec q ≤ p ⬝ᵥ A.mulVec q') ∧
      IsMixedNash (zeroSumPayoff A) (matrixGameProfile p q) := by
  sorry

end AGT
```

### T32. CookPvsNP.stack_transfer
8 篇 | 全局榜 第 33

```lean
theorem stack_transfer {K A : Type} [DecidableEq K] (src : K) (targets : K → Bool)
    (s : K → List A) :
    (transferProg src targets).Exec s (transferStore src targets s) (3 * (s src).length + 1) := by sorry
end CookPvsNP
```

### T33. ConvexOptimization.sdp_strong_duality
3 篇 | 全局榜 第 34

```lean
theorem ConvexOptimization.sdp_strong_duality {n nn : ℕ} (c : Fin n → ℝ)
    (F : Fin n → Matrix (Fin nn) (Fin nn) ℝ) (hF : ∀ i, (F i).IsSymm)
    (G : Matrix (Fin nn) (Fin nn) ℝ) (hG : G.IsSymm)
    (xs : Fin n → ℝ) (hxs : (-(G + ∑ i, xs i • F i)).PosDef)
    (hbdd : BddBelow ((fun x : Fin n → ℝ => c ⬝ᵥ x) ''
      {x | (-(G + ∑ i, x i • F i)).PosSemidef})) :
    ∃ Z : Matrix (Fin nn) (Fin nn) ℝ, Z.PosSemidef ∧
      (∀ i, ((F i) * Z).trace + c i = 0) ∧
      (G * Z).trace =
        sInf ((fun x : Fin n → ℝ => c ⬝ᵥ x) ''
          {x | (-(G + ∑ i, x i • F i)).PosSemidef})
```

### T34. VBSDP.Duality.theorem_3_1
3 篇 | 全局榜 第 35

```lean
theorem theorem_3_1 {m n : ℕ} (c : Fin m → ℝ)
    (F₀ : Matrix (Fin n) (Fin n) ℝ) (F : Fin m → Matrix (Fin n) (Fin n) ℝ)
    (hF₀ : F₀.IsHermitian) (hF : ∀ i, (F i).IsHermitian) :
    (((∃ x, (lmi F₀ F x).PosDef) ∨
      (∃ Z : Matrix (Fin n) (Fin n) ℝ, Z.PosDef ∧ ∀ i, (F i * Z).trace = c i)) →
      pStar c F₀ F = dStar c F₀ F) ∧
    (((∃ x, (lmi F₀ F x).PosDef) ∧
      (∃ Z : Matrix (Fin n) (Fin n) ℝ, Z.PosDef ∧ ∀ i, (F i * Z).trace = c i)) →
      (Xopt c F₀ F).Nonempty ∧ (Zopt c F₀ F).Nonempty) := by sorry

end VBSDP.Duality
```

### T35. CookPvsNP.polyTimeComputable_comp
12 篇 | 全局榜 第 36

```lean
theorem polyTimeComputable_comp {Sym₁ Sym₂ Sym₃ : Type}
    (f : List Sym₁ → List Sym₂) (g : List Sym₂ → List Sym₃)
    (hf : PolyTimeComputable f) (hg : PolyTimeComputable g) :
    PolyTimeComputable (g ∘ f) := by
  sorry

end CookPvsNP
```

### T36. EthierKurtz.berry_esseen_bounded_independent
3 篇 | 全局榜 第 37

```lean
theorem berry_esseen_bounded_independent :
    ∀ {Ω : Type} [inst : MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [MeasureTheory.IsProbabilityMeasure P]
      {ι : Type} [inst_2 : Fintype ι] [DecidableEq ι] (ξ : ι → Ω → ℝ),
      ProbabilityTheory.iIndepFun ξ P →
        (∀ (i : ι), Measurable (ξ i)) →
          ∀ {δ : ℝ},
            (0 : ℝ) < δ →
              (∀ (i : ι) (ω : Ω), |ξ i ω| ≤ δ) →
                (∀ (i : ι), ∫ (ω : Ω), ξ i ω ∂P = (0 : ℝ)) →
                  ∑ i : ι, ∫ (ω : Ω), ξ i ω ^ (2 : ℕ) ∂P = (1 : ℝ) →
                    δ ≤ (1 : ℝ) →
                      ∀ (z : ℝ),
                        |ENNReal.toReal (P {ω : Ω | ∑ i : ι, ξ i ω < z}) -
                              (ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal (0 : ℝ) (1 : NNReal))) z| ≤
                          (7 : ℝ) * δ := by sorry

end EthierKurtz
```

### T37. ConvexOptimization.conic_slater_strong_duality
3 篇 | 全局榜 第 39

```lean
theorem ConvexOptimization.conic_slater_strong_duality {n d p : ℕ}
    (f₀ : EuclideanSpace ℝ (Fin n) → ℝ) (hf₀ : ConvexOn ℝ Set.univ f₀)
    (K : Set (EuclideanSpace ℝ (Fin d))) (hKconv : Convex ℝ K)
    (hKclosed : IsClosed K) (hKcone : ∀ t : ℝ, 0 < t → ∀ y ∈ K, t • y ∈ K)
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin d))
    (hf : ∀ x y : EuclideanSpace ℝ (Fin n), ∀ θ : ℝ, 0 ≤ θ → θ ≤ 1 →
      θ • f x + (1 - θ) • f y - f (θ • x + (1 - θ) • y) ∈ K)
    (a : Fin p → EuclideanSpace ℝ (Fin n)) (ha : LinearIndependent ℝ a)
    (b : Fin p → ℝ)
    (xs : EuclideanSpace ℝ (Fin n)) (hxs_slater : -f xs ∈ interior K)
    (hxs_eq : ∀ j, ⟪a j, xs⟫ = b j)
    (hbdd : BddBelow (f₀ '' {x | -f x ∈ K ∧ ∀ j, ⟪a j, x⟫ = b j})) :
    ∃ (z : EuclideanSpace ℝ (Fin d)) (nu : Fin p → ℝ), z ∈ dualCone K ∧
      (⨅ x : EuclideanSpace ℝ (Fin n),
        ((f₀ x + ⟪z, f x⟫ + ∑ j, nu j * (⟪a j, x⟫ - b j) : ℝ) : EReal)) =
      ((sInf (f₀ '' {x | -f x ∈ K ∧ ∀ j, ⟪a j, x⟫ = b j}) : ℝ) : EReal)
```

### T38. SennottDP.AvgFinite.prop_6_2_3_blackwell_optimal
3 篇 | 全局榜 第 40

```lean
theorem prop_6_2_3_blackwell_optimal {S : Type*} {Act : Type*} [Fintype S] (M : MDC S Act) :
    ∃ α₀ ∈ Set.Ioo (0 : ℝ) 1, ∃ f : StationaryPolicy M,
      (∀ α ∈ Set.Ioo α₀ 1, IsDiscountOptimal f.toPolicy α) ∧
      IsAverageOptimal f.toPolicy ∧
      ∀ i : S,
        Tendsto (fun α : ℝ => ENNReal.ofReal (1 - α) * discValue M α i) (𝓝[<] 1)
            (𝓝 (avgValue M i)) ∧
        Tendsto (fun n : ℕ => horizonCost f.toPolicy n i / (n : ℝ≥0∞)) atTop
            (𝓝 (avgValue M i)) := by sorry

end SennottDP.AvgFinite
```

### T39. ConvexOptAlg.SmoothGD.lemma_3_4
3 篇 | 全局榜 第 41

```lean
theorem lemma_3_4 {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (g : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) (β : ℝ)
    (hf : IsBetaSmooth f g β) (x y : EuclideanSpace ℝ (Fin n)) :
    |f x - f y - ⟪g y, x - y⟫_ℝ| ≤ β / 2 * ‖x - y‖ ^ 2 := by sorry

end ConvexOptAlg.SmoothGD
```

### T40. BanditAlgorithm.gittins_index_policy_dominates
3 篇 | 全局榜 第 42

```lean
theorem BanditAlgorithm.gittins_index_policy_dominates
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (πstar : MarkovBanditPolicy k S) (hπ : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) :
    ∀ π : MarkovBanditPolicy k S,
      markovBanditDiscountedValue P r α π x ≤
        markovBanditDiscountedValue P r α πstar x
```

### T41. CookPvsNP.stack_program_polytime
10 篇 | 全局榜 第 43

```lean
theorem stack_program_polytime {K A : Type} [Fintype K] [Fintype A] [DecidableEq K] [DecidableEq A]
    (p : StackProg K A) (ki ko : K) (f : List A → List A) (k : ℕ)
    (h : ∀ w : List A, ∃ s n, n ≤ w.length ^ k + k ∧
      p.Exec (fun j => if j = ki then w else []) s n ∧ s ko = f w) :
    PolyTimeComputable f := by sorry
end CookPvsNP
```

### T42. CookPvsNP.mem_P_of_polyReducible
6 篇 | 全局榜 第 44

```lean
theorem mem_P_of_polyReducible {Sym₁ Sym₂ : Type} [Fintype Sym₁] [Fintype Sym₂]
    (L₁ : Lang Sym₁) (L₂ : Lang Sym₂) (h : PolyReducible L₁ L₂) (h₂ : L₂ ∈ P Sym₂) :
    L₁ ∈ P Sym₁ := by sorry

end CookPvsNP
```

### T43. CookPvsNP.stack_basic_macros
8 篇 | 全局榜 第 45

```lean
theorem stack_basic_macros {K A : Type} [DecidableEq K] (k : K) (s : K → List A) :
    (∀ a : A, (pushProg k a).Exec s (Function.update s k (a :: s k)) 1) ∧
    (popProg k).Exec s (Function.update s k (s k).tail) 1 ∧
    (clearProg k).Exec s (Function.update s k []) (3 * (s k).length + 1) := by sorry
end CookPvsNP
```

### T44. CookPvsNP.stack_copy
8 篇 | 全局榜 第 46

```lean
theorem stack_copy {K A : Type} [DecidableEq K] (src dst scratch : K)
    (hsd : src ≠ dst) (hst : src ≠ scratch) (hdt : dst ≠ scratch)
    (s : K → List A) (he : s scratch = []) :
    (copyProg src dst scratch).Exec s
      (Function.update s dst (s src ++ s dst)) (6 * (s src).length + 3) := by sorry
end CookPvsNP
```

### T45. ExpConeIPM.Corrector.homogeneity_identities
3 篇 | 全局榜 第 48

```lean
theorem homogeneity_identities {N : ℕ} (K : Set (EuclideanSpace ℝ (Fin N)))
    (F : EuclideanSpace ℝ (Fin N) → ℝ) (ϑ : ℝ)
    (hK : SelfScaledIPM.ShortStep.IsProperCone K)
    (hF : SelfScaledIPM.ShortStep.IsLogHomBarrier K F ϑ)
    (x : EuclideanSpace ℝ (Fin N)) (hx : x ∈ interior K) (τ : ℝ) (hτ : 0 < τ) :
    gradient F (τ • x) = (1 / τ) • gradient F x ∧
      SelfScaledIPM.ShortStep.hess F (τ • x) = (1 / τ ^ 2) • SelfScaledIPM.ShortStep.hess F x ∧
      SelfScaledIPM.ShortStep.hess F x x = -gradient F x ∧
      fderiv ℝ (SelfScaledIPM.ShortStep.hess F) x x = (-2 : ℝ) • SelfScaledIPM.ShortStep.hess F x ∧
      ⟪gradient F x, x⟫_ℝ = -ϑ := by sorry

end ExpConeIPM.Corrector
```

### T46. ProbabilityTheory.bddBelow_setOf_le_cdf
3 篇 | 全局榜 第 50

```lean
theorem ProbabilityTheory.bddBelow_setOf_le_cdf (P : Measure ℝ) [IsProbabilityMeasure P] {u : ℝ} (hu0 : 0 < u) :
    BddBelow {x | u ≤ cdf P x}
```

### T47. Gradient.hasDerivAt_line
8 篇 | 全局榜 第 51

```lean
theorem Gradient.hasDerivAt_line {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} (hF : ∀ x, HasGradientAt F (G x) x)
    (x w : E) (t : ℝ) :
    HasDerivAt (fun s : ℝ => F (x + s • w)) ⟪G (x + t • w), w⟫ t
```

### T48. ProcessingNetworks.LyapunovCriteria.max_derivative_at_active_index
3 篇 | 全局榜 第 52

```lean
theorem max_derivative_at_active_index
    {d : ℕ} (f : Fin d → ℝ → ℝ) (t : ℝ) (ht : 0 < t) (i : Fin d)
    (hi : f i t = ⨆ j, f j t)
    (hfi : DifferentiableAt ℝ (f i) t) (hmax : DifferentiableAt ℝ (fun s => ⨆ j, f j s) t) :
    deriv (fun s => ⨆ j, f j s) t = deriv (f i) t := by sorry

end ProcessingNetworks.LyapunovCriteria
```

### T49. Gradient.convex_first_order
7 篇 | 全局榜 第 53

```lean
theorem Gradient.convex_first_order {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} (hF : ∀ x, HasGradientAt F (G x) x)
    (hc : ConvexOn ℝ Set.univ F) (x y : E) : F x + ⟪G x, y - x⟫ ≤ F y
```

### T50. ConvexOptimization.single_constraint_quadratic_strong_duality
4 篇 | 全局榜 第 54

```lean
theorem ConvexOptimization.single_constraint_quadratic_strong_duality {nn : ℕ}
    (A₀ A₁ : Matrix (Fin nn) (Fin nn) ℝ) (hA₀ : A₀.IsSymm) (hA₁ : A₁.IsSymm)
    (b₀ b₁ : Fin nn → ℝ) (c₀ c₁ : ℝ)
    (xh : Fin nn → ℝ) (hxh : quadForm A₁ b₁ c₁ xh < 0) (γ : ℝ) :
    (∀ x, quadForm A₁ b₁ c₁ x ≤ 0 → γ ≤ quadForm A₀ b₀ c₀ x) ↔
      ∃ lam : ℝ, 0 ≤ lam ∧
        (symQuadBlock A₀ b₀ (c₀ - γ) + lam • symQuadBlock A₁ b₁ c₁).PosSemidef
```

### T51. Lagrange.exists_multiplier
4 篇 | 全局榜 第 55

```lean
theorem exists_multiplier {X F : Type*}
    [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] [IsTopologicalAddGroup F]
    [ContinuousSMul ℝ F] [T2Space F] [FiniteDimensional ℝ F]
    (S : Set X) (f : X → ℝ) (G : X → F) (K : PointedCone ℝ F)
    -- Fan convexlike: mixtures stay in `S`, improve `f`, and stay at least as feasible
    (hcvx : ∀ x₁ ∈ S, ∀ x₂ ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∃ x ∈ S,
        G x - (t • G x₁ + (1 - t) • G x₂) ∈ K ∧ t * f x₁ + (1 - t) * f x₂ ≤ f x)
    -- generalized Slater: perturbation domain contains a neighbourhood of 0
    -- (this covers equalities, K = ⊥, via "moment vector in the interior")
    (hslater : (0 : F) ∈ interior {u | ∃ x ∈ S, G x - u ∈ K})
    (p : ℝ) (hp : ∀ x ∈ S, G x ∈ K → f x ≤ p) :
    ∃ y : Module.Dual ℝ F, (∀ k ∈ K, 0 ≤ y k) ∧ ∀ x ∈ S, f x + y (G x) ≤ p := by sorry

end Lagrange
```

### T52. SteinitzExchange.Extension.exc_iff_argmax_isIntegralBaseSet
3 篇 | 全局榜 第 57

```lean
theorem exc_iff_argmax_isIntegralBaseSet {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ) :
    SatisfiesEXC B ω ↔ ∀ p : V → ℝ, IsIntegralBaseSet (argmaxB B (perturb ω p)) := by sorry

end SteinitzExchange.Extension
```

### T53. RadGauss.RiskBound.mcdiarmid_inequality
3 篇 | 全局榜 第 58

```lean
theorem mcdiarmid_inequality {A : Type*} [MeasurableSpace A] (n : ℕ)
    (μ : Fin n → Measure A) [∀ i, IsProbabilityMeasure (μ i)]
    (f : (Fin n → A) → ℝ) (hf : Measurable f) (c : Fin n → ℝ)
    (hc : ∀ (i : Fin n) (x : Fin n → A) (a : A), |f x - f (Function.update x i a)| ≤ c i)
    (t : ℝ) (ht : 0 < t) :
    Measure.pi μ {x | t ≤ f x - ∫ y, f y ∂(Measure.pi μ)} ≤
      ENNReal.ofReal (Real.exp (-2 * t ^ 2 / ∑ i, c i ^ 2)) := by sorry

end RadGauss.RiskBound
```

### T54. SteinitzExchange.Duality.baseSet_iff_submodular_system
3 篇 | 全局榜 第 59

```lean
theorem baseSet_iff_submodular_system {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hne : B.Nonempty) :
    (IsIntegralBaseSet B ↔
      ∃ f : Finset V → ℤ, IsSubmodular f ∧ f ∅ = 0 ∧
        ∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, sumOn x X ≤ f X) ∧ sumOn x Finset.univ = f Finset.univ) ∧
    (IsIntegralBaseSet B ↔
      ∃ g : Finset V → ℤ, IsSupermodular g ∧ g ∅ = 0 ∧
        ∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, g X ≤ sumOn x X) ∧ sumOn x Finset.univ = g Finset.univ) ∧
    (∀ f : Finset V → ℤ, IsSubmodular f → f ∅ = 0 →
      (∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, sumOn x X ≤ f X) ∧ sumOn x Finset.univ = f Finset.univ) →
      ∀ X : Finset V, f X = B.sup' hne (fun x => sumOn x X)) ∧
    (∀ g : Finset V → ℤ, IsSupermodular g → g ∅ = 0 →
      (∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, g X ≤ sumOn x X) ∧ sumOn x Finset.univ = g Finset.univ) →
      ∀ X : Finset V, g X = B.inf' hne (fun x => sumOn x X)) := by sorry

end SteinitzExchange.Duality
```

### T55. Brouwer.exists_contDiff_approx
18 篇 | 全局榜 第 60

```lean
theorem Brouwer.exists_contDiff_approx {d : ℕ}
    (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContinuousOn f (closedBall 0 1)) (δ : ℝ) (hδ : 0 < δ) :
    ∃ G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d), ContDiff ℝ 1 G ∧
      ∀ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, ‖G x - f x‖ < δ
```

### T56. SennottDP.Tauberian.abelian_inequalities
3 篇 | 全局榜 第 63

```lean
theorem abelian_inequalities (u : ℕ → ℝ≥0∞) (hu0 : u 0 ≠ ⊤) :
    liminf (cesaroMean u) atTop ≤ liminf (abelMean u) (𝓝[<] (1 : ℝ≥0)) ∧
      liminf (abelMean u) (𝓝[<] (1 : ℝ≥0)) ≤ limsup (abelMean u) (𝓝[<] (1 : ℝ≥0)) ∧
      limsup (abelMean u) (𝓝[<] (1 : ℝ≥0)) ≤ limsup (cesaroMean u) atTop := by sorry

end SennottDP.Tauberian
```

### T57. Brouwer.no_retraction_closedBall_sphere
18 篇 | 全局榜 第 64

```lean
theorem Brouwer.no_retraction_closedBall_sphere {d : ℕ} (hd : 0 < d)
    (r : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (U : Set (EuclideanSpace ℝ (Fin d))) (hU : IsOpen U) (hBU : closedBall 0 1 ⊆ U)
    (hr : ContDiffOn ℝ 1 r U)
    (hmaps : MapsTo r (closedBall 0 1) (sphere 0 1))
    (hid : ∀ x ∈ sphere (0 : EuclideanSpace ℝ (Fin d)) 1, r x = x) : False
```

### T58. Brouwer.norm_add_smul_sq
18 篇 | 全局榜 第 65

```lean
theorem Brouwer.norm_add_smul_sq {d : ℕ} (x v : EuclideanSpace ℝ (Fin d)) (lam : ℝ) :
    ‖x + lam • v‖ ^ 2 = ‖x‖ ^ 2 + 2 * lam * inner ℝ x v + lam ^ 2 * ‖v‖ ^ 2
```

### T59. FullFormalization.convexOn_le_gradient
7 篇 | 全局榜 第 67

```lean
theorem FullFormalization.convexOn_le_gradient {f : E → ℝ} (hconv : ConvexOn ℝ Set.univ f)
    (hd : Differentiable ℝ f) (x y : E) :
    f x + ⟪∇ f x, y - x⟫ ≤ f y
```

### T60. SteinitzExchange.Extension.exc_add_linear
3 篇 | 全局榜 第 68

```lean
theorem exc_add_linear {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ)
    (hω : SatisfiesEXC B ω) (p : V → ℝ) :
    SatisfiesEXC B (perturb ω p) := by sorry

end SteinitzExchange.Extension
```

### T61. MatousekLP.Duality.farkas_geometric
7 篇 | 全局榜 第 69

```lean
theorem farkas_geometric {m n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin m))
    (b : EuclideanSpace ℝ (Fin m)) :
    Xor (b ∈ coneGen a)
      (∃ y : EuclideanSpace ℝ (Fin m), (∀ i, 0 ≤ inner ℝ y (a i)) ∧ inner ℝ y b < 0) := by sorry

end MatousekLP.Duality
```

### T62. ConvexOptimization.prekopa_leindler
4 篇 | 全局榜 第 71

```lean
theorem ConvexOptimization.prekopa_leindler {n : ℕ} (l : ℝ) (hl0 : 0 < l) (hl1 : l < 1)
    (f g h : EuclideanSpace ℝ (Fin n) → ℝ≥0∞)
    (hf : Measurable f) (hg : Measurable g) (hh : Measurable h)
    (hple : ∀ x y : EuclideanSpace ℝ (Fin n),
      f x ^ (1 - l) * g y ^ l ≤ h ((1 - l) • x + l • y)) :
    (∫⁻ x, f x) ^ (1 - l) * (∫⁻ x, g x) ^ l ≤ ∫⁻ x, h x
```

### T63. SteinitzExchange.Extension.argmax_isIntegralBaseSet
3 篇 | 全局榜 第 72

```lean
theorem argmax_isIntegralBaseSet {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ)
    (hω : SatisfiesEXC B ω) :
    IsIntegralBaseSet (argmaxB B ω) := by sorry

end SteinitzExchange.Extension
```

### T64. SteinitzExchange.Extension.exc_iff_exc_loc
3 篇 | 全局榜 第 73

```lean
theorem exc_iff_exc_loc {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ) :
    SatisfiesEXC B ω ↔ SatisfiesEXCLoc B ω := by sorry

end SteinitzExchange.Extension
```

### T65. MatousekLP.ZeroSum.minimax_theorem
3 篇 | 全局榜 第 74

```lean
theorem minimax_theorem {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (M : Matrix (Fin m) (Fin n) ℝ) :
    (∃ xt : Fin m → ℝ, IsWorstCaseOptimalAlice M xt) ∧
    (∃ yt : Fin n → ℝ, IsWorstCaseOptimalBob M yt) ∧
    (∀ (xt : Fin m → ℝ) (yt : Fin n → ℝ), IsWorstCaseOptimalAlice M xt →
      IsWorstCaseOptimalBob M yt → IsMixedNash M xt yt) ∧
    ∃ v : ℝ, ∀ (xt : Fin m → ℝ) (yt : Fin n → ℝ), IsWorstCaseOptimalAlice M xt →
      IsWorstCaseOptimalBob M yt →
        beta M xt = v ∧ payoff M xt yt = v ∧ alpha M yt = v := by sorry

end MatousekLP.ZeroSum
```

### T66. Gradient.descent_lemma
7 篇 | 全局榜 第 75

```lean
theorem Gradient.descent_lemma {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} {L : ℝ} (hF : ∀ x, HasGradientAt F (G x) x)
    (hG : ∀ x y, ‖G x - G y‖ ≤ L * ‖x - y‖) (x y : E) :
    F y ≤ F x + ⟪G x, y - x⟫ + L / 2 * ‖y - x‖ ^ 2
```

### T67. EReal.coe_finset_sum
3 篇 | 全局榜 第 77

```lean
theorem EReal.coe_finset_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    ((∑ i ∈ s, f i : ℝ) : EReal) = ∑ i ∈ s, (f i : EReal)
```

### T68. KellyStochasticNetworks.wardrop_equilibrium_exists
3 篇 | 全局榜 第 79

```lean
theorem wardrop_equilibrium_exists {J R Sd : ℕ} (A : Fin J → Fin R → ℝ) (s : Fin R → Fin Sd)
    (D : Fin J → ℝ → ℝ) (f : Fin Sd → ℝ)
    (hA : ∀ j r, A j r = 0 ∨ A j r = 1)
    (hD : ∀ j, Continuous (D j)) (hmono : ∀ j, Monotone (D j))
    (hf : ∀ σ, 0 ≤ f σ) (hserved : ∀ σ, ∃ r, s r = σ) :
    ∃ x : Fin R → ℝ, IsWardropEquilibrium A s D f x := by sorry

end KellyStochasticNetworks
```

### T69. ContinuousLinearMap.det_one_add_pos
18 篇 | 领域 fixed-point 第 13

```lean
theorem ContinuousLinearMap.det_one_add_pos {d : ℕ}
    (T : EuclideanSpace ℝ (Fin d) →L[ℝ] EuclideanSpace ℝ (Fin d)) (hT : ‖T‖ < 1) :
    0 < (1 + T).det
```

### T70. ConvexOptimization.prekopa_marginal_log_concave
3 篇 | 全局榜 第 80

```lean
theorem ConvexOptimization.prekopa_marginal_log_concave {n m : ℕ}
    (f : EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin m) → ℝ)
    (hf_meas : Measurable f)
    (hf_lc : LogConcaveOn Set.univ f)
    (hf_int : ∀ x : EuclideanSpace ℝ (Fin n),
      Integrable (fun y : EuclideanSpace ℝ (Fin m) => f (x, y))) :
    LogConcaveOn Set.univ
      (fun x : EuclideanSpace ℝ (Fin n) =>
        ∫ y : EuclideanSpace ℝ (Fin m), f (x, y))
```

### T71. Hoeffding.card_filter_sign_sum_le
3 篇 | 全局榜 第 81

```lean
theorem Hoeffding.card_filter_sign_sum_le {l : ℕ} (hl : 1 ≤ l) (c : Fin l → ℝ) (hc : ∀ i, |c i| ≤ 1) {t : ℝ}
    (ht : 0 ≤ t) :
    ((Finset.univ.filter fun s : Fin l → Bool =>
        t ≤ ∑ i, (if s i then (1 : ℝ) else -1) * c i).card : ℝ)
      ≤ (2 : ℝ) ^ l * Real.exp (-(t ^ 2 / (2 * l)))
```

### T72. Measurable.fin_append
3 篇 | 全局榜 第 82

```lean
theorem Measurable.fin_append {X : Type*} [MeasurableSpace X] (l : ℕ) :
    Measurable (fun p : (Fin l → X) × (Fin l → X) => (Fin.append p.1 p.2 : Fin (l + l) → X))
```

### T73. HasSum.fin_prod
3 篇 | 全局榜 第 87

```lean
theorem HasSum.fin_prod (R : ℕ) : ∀ (f : Fin R → ℕ → ℝ) (a : Fin R → ℝ),
    (∀ i n, 0 ≤ f i n) → (∀ i, HasSum (f i) (a i)) →
    HasSum (fun n : Fin R → ℕ => ∏ i, f i (n i)) (∏ i, a i)
```

### T74. BanditAlgorithm.summable_discounted_markovBanditRoundReward
3 篇 | 全局榜 第 89

```lean
theorem BanditAlgorithm.summable_discounted_markovBanditRoundReward
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π : MarkovBanditPolicy k S) (x : Fin k → S) :
    Summable (fun n ↦ α ^ n * markovBanditRoundReward P r π x n)
```

### T75. BanditAlgorithm.tendsto_gittins_terminal_retirement_potential_zero
3 篇 | 全局榜 第 90

```lean
theorem BanditAlgorithm.tendsto_gittins_terminal_retirement_potential_zero
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π : MarkovBanditPolicy k S) (x : Fin k → S) :
    Filter.Tendsto (fun N ↦ α ^ N *
      markovBanditExpectedRetirementPotential P r α π x N)
      Filter.atTop (nhds 0)
```

### T76. SteinitzExchange.Duality.frank_separation_integer
3 篇 | 全局榜 第 93

```lean
theorem frank_separation_integer {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (f g : Finset V → ℝ) (hf : IsSubmodular f) (hg : IsSupermodular g)
    (hf0 : f ∅ = 0) (hg0 : g ∅ = 0) (hgf : ∀ X : Finset V, g X ≤ f X)
    (hfi : ∀ X : Finset V, ∃ k : ℤ, f X = k) (hgi : ∀ X : Finset V, ∃ k : ℤ, g X = k) :
    ∃ xs : V → ℤ, ∀ X : Finset V,
      g X ≤ ((sumOn xs X : ℤ) : ℝ) ∧ ((sumOn xs X : ℤ) : ℝ) ≤ f X := by sorry

end SteinitzExchange.Duality
```

### T77. matrix_trace_duality_inequality
3 篇 | 全局榜 第 102

```lean
theorem matrix_trace_duality_inequality {n₁ n₂ : ℕ} (A B : Matrix (Fin n₁) (Fin n₂) ℝ) : matrixInner A B ≤ spectralNorm A * nuclearNorm B
```

### T78. BanditAlgorithm.gittins_stopping_ratio_le_index
3 篇 | 全局榜 第 104

```lean
theorem BanditAlgorithm.gittins_stopping_ratio_le_index
    {S : Type*} [MeasurableSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ}
    (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α) (x : S)
    (τ : (ℕ → S) → ℕ∞) (hτ : IsTrajStoppingTime τ)
    (hτ1 : ∀ ω, 1 ≤ τ ω) :
    (∫ ω, discountedStoppedSum α r τ ω ∂markovChainMeasure P x) /
        (∫ ω, discountedStoppedSum α (fun _ ↦ 1) τ ω
          ∂markovChainMeasure P x) ≤
      gittinsIndex P r α x
```

### T79. BanditAlgorithm.gittins_finite_prevailing_charge_accounting
3 篇 | 全局榜 第 105

```lean
theorem BanditAlgorithm.gittins_finite_prevailing_charge_accounting
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π πstar : MarkovBanditPolicy k S)
    (hπstar : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) (N : ℕ) :
    (∑ n ∈ Finset.range N,
        α ^ n * markovBanditRoundReward P r π x n) ≤
        markovBanditFinitePrevailingChargeValue P r α π x N ∧
      markovBanditFinitePrevailingChargeValue P r α πstar x N =
        (∑ n ∈ Finset.range N,
          α ^ n * markovBanditRoundReward P r πstar x n) +
        α ^ N * markovBanditExpectedRetirementPotential
          P r α πstar x N
```

### T80. OAI.PettyProjection.FixedPoint.no_C1_retraction_closedBall
18 篇 | 全局榜 第 112

```lean
theorem no_C1_retraction_closedBall {E : Type uE} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {r : E → E} {r' : E → E →L[ℝ] E}
    (hd : ∀ x ∈ closedBall (0:E) 1, HasFDerivWithinAt r (r' x) (closedBall (0:E) 1) x)
    (hc : ContinuousOn r' (closedBall (0:E) 1))
    (hnorm : ∀ x ∈ closedBall (0:E) 1, ‖r x‖ = 1)
    (hb : ∀ x : E, ‖x‖ = 1 → r x = x) : False := by
  sorry

end PettyProjection.FixedPoint
end

end OAI
end
```

