# Layered OR Core (trial)

A trial of how to build the OR Core in layers without knowing the subject of a
work in advance. Every definition of the snapshot is reduced to its *shape*
(the text with local names erased). Definitions with the same shape are copies
of each other, whatever they are called. The layer of a definition is how many
levels of local definitions lie under it. One Core definition is written per
widely copied shape, and Lean checks, copy by copy, that the copy is the Core
definition.

This directory stands next to `submissions/orcore` (the list of 100 items) and
does not change it.

## Method

Everything below is automatic except steps 6 and 8.

1. **Shape.** For each `def`, `abbrev`, `structure` and `class` of the 11,060
   definition files (90,650 declarations): rename bound and local names in
   order of first use, replace type variables and `Fin n` by placeholders,
   read `Matrix m n ℝ` as `m → n → ℝ`, unfold type synonyms such as
   `abbrev E (n) := EuclideanSpace ℝ (Fin n)`, and replace a reference to
   another local definition by the shape of that definition. Example: the 30
   definitions named `IsDist`, `IsProbVec`, `IsDistribution`, `IsStateDist`, ...
   all become `x2:T1 → ℝ ⊢ Prop ( ∀ x1 , 0 ≤ x2 x1 ) ∧ ∑ x1 , x2 x1 = 1`.
2. **Layer.** A shape with no reference to a local definition is in layer 0
   (it is built on Mathlib only). Otherwise its layer is one more than the
   highest layer it refers to.
3. **Selection.** A shape enters the Core when it is a `def` or `abbrev`,
   occurs in at least 2 definition files, and those files are used by the
   goal or milestone theorems of at least 8 works. Shapes a selected shape is
   built on are pulled in. Type synonyms and records of plain real parameters
   are left out.
4. **Core definition.** The text of one copy, chosen for the weakest
   assumptions (general index type before `Fin n`, weakest type classes, no
   classical decidability). References to local definitions are redirected to
   the Core definition of their shape. Lean then tries to delete each instance
   binder; binders whose removal still compiles are dropped (14 binders in 11
   definitions).
5. **Bridges.** For every copy, a theorem `Local args ↔ ORCore.X args` (or `=`
   for functions), proved by `Iff.rfl` or `rfl`. A bridge is kept only if Lean
   accepts it, so a wrong grouping cannot survive.
6. **Names.** Chosen by hand from the local names (`curate.json` in the tools).
   Three selected shapes were dropped by hand: `x * y`, `x / y` and a type
   synonym.
7. **Rungs.** A second key erases the carrier as well (`EuclideanSpace ℝ ι`
   read as `ι → ℝ`, infinite sums as sums, `ℝ≥0` as `ℝ`). Shapes that agree
   on this key are the same concept on different carriers. This finds 20 such
   concepts with at least 5 works, almost all "function `ι → ℝ`" against
   "`EuclideanSpace ℝ ι`".
8. **Hand-written lemmas** (14, with proofs): anchors from a Core definition to
   the Mathlib notion it equals, joins between different shapes of one
   concept, and the step from the finite rung to the measure rung through
   `ORCore.toMeasure` and `ORCore.toKernel`.

The scripts are in `tools/`.

## What the snapshot looks like in layers

| layer | declarations | of which copies (same shape in ≥ 2 files) | shapes shared by ≥ 5 works |
|---|---:|---:|---:|
| 0 | 26,774 | 6,584 (24.6%) | 192 |
| 1 | 25,908 | 3,558 (13.7%) | 8 |
| 2 | 13,352 | 1,318 (9.9%) | 1 |
| 3 | 7,726 | 596 (7.7%) | 0 |
| 4 and above | 16,890 | 676 (4.0%) | 0 |

4,778 shapes occur in two or more files; they cover 12,732 declarations in
4,019 definition files. Copying is concentrated in layer 0: the same basic
vocabulary (a probability vector, a dot product, a norm, a stochastic matrix,
an indicator vector) is written again in each work. Above layer 0 two works
rarely agree, because their definitions already stand on different copies.

## What was added

- **87 definition files.** 85 Core definitions from shapes (78 in layer 0, 6 in
  layer 1, 1 in layer 2), plus `toMeasure` and `toKernel` for the rung lemmas.
- **766 theorems, all with proofs.** 752 bridges, one per copy (583 definition
  files, used by 614 of the 1,981 works with seeds), and 14 hand-written
  lemmas.
- New proofs of theorems of the snapshot: 0.
- `layers.json`: every Core definition with its layer, carrier, shape, source
  copy, local names and bridges.

### Hand-written lemmas

**Anchors: a Core definition is a Mathlib notion**

| Theorem | Statement |
|---|---|
| `ORCore.isDist_iff_mem_stdSimplex` | A finite distribution is a point of the standard simplex |
| `ORCore.dot_eq_dotProduct` | The dot product is Mathlib's dotProduct |
| `ORCore.isStochastic_iff_mem_rowStochastic` | A stochastic matrix is a member of Mathlib's rowStochastic |
| `ORCore.l2Norm_eq_norm` | The Euclidean norm is the norm of EuclideanSpace |
| `ORCore.stdNormalCdf_eq` | The standard normal distribution function is the cdf of gaussianReal 0 1 |

**Joins: two shapes of one concept**

| Theorem | Statement |
|---|---|
| `ORCore.isStochastic_iff_forall_isDist` | A matrix is stochastic when each row is a distribution |
| `ORCore.isRowStochastic_iff_forall_isDist` | A rectangular stochastic matrix is a family of distributions |
| `ORCore.sqNorm_eq_dot_self` | The squared norm is the dot product of a vector with itself |
| `ORCore.l2NormOfSq_eq_l2Norm` | Two forms of the Euclidean norm agree (square root of the squared norm) |
| `ORCore.l2NormDot_eq_l2Norm` | Two forms of the Euclidean norm agree (square root of the dot product) |

**Rungs: the same concept on another carrier**

| Theorem | Statement |
|---|---|
| `ORCore.l1NormE_eq_l1Norm` | The l1 norm on EuclideanSpace is the l1 norm of the coordinate function |
| `ORCore.isProbabilityMeasure_toMeasure` | A finite distribution gives a probability measure |
| `ORCore.integral_toMeasure` | The integral against the measure of a weight function is the weighted sum |
| `ORCore.isMarkovKernel_toKernel` | A stochastic matrix gives a Markov kernel |

For the Markov chain example this gives a ladder:
`ORCore.IsDist` (finite, 30 copies) and `ORCore.IsStochastic` (finite, 10
copies) in layer 0; `IsStochastic P ↔ ∀ a, IsDist (P a)` joins them;
`isStochastic_iff_mem_rowStochastic` anchors to Mathlib; and
`isMarkovKernel_toKernel` carries a stochastic matrix to a Mathlib Markov
kernel, the measure rung. The countable rung is not written.

### Core definitions from shapes

"carrier" is read from the tokens of the copies: `finite` (finite sums,
`Fintype`, `Finset`), `measure` (measures, integrals), `none` (neither).

### Layer 0

| Core definition | carrier | copies | files | works | bridges | local names |
|---|---|---:|---:|---:|---:|---|
| `ORCore.IsDist` | finite | 30 | 30 | 60 | 30 | `IsDist`, `IsProbVec`, `IsDistribution`, `IsStateDist` |
| `ORCore.dot` | finite | 41 | 41 | 44 | 41 | `dot`, `pairing`, `objective`, `expect` |
| `ORCore.l2Norm` | finite | 52 | 52 | 35 | 52 | `norm2`, `eucNorm`, `euclNorm`, `euclidNorm` |
| `ORCore.l1Norm` | finite | 27 | 27 | 35 | 27 | `l1`, `l1Norm`, `l1norm`, `norm1` |
| `ORCore.itoStepSum` | measure | 2 | 2 | 34 | 2 | `itoStepSum` |
| `ORCore.lpValue` | finite | 2 | 2 | 27 | 2 | `lpValue`, `supportInf` |
| `ORCore.productWeight` | finite | 3 | 3 | 26 | 3 | `productMeasure`, `productWeight`, `profileProb` |
| `ORCore.sumOn` | finite | 28 | 27 | 23 | 28 | `mass`, `SumOver`, `xSum`, `xsum` |
| `ORCore.indicatorVec` | finite | 21 | 21 | 23 | 21 | `incidenceVector`, `indicator`, `indicatorVec`, `IncidenceVec` |
| `ORCore.IsConvexBody` | finite | 3 | 3 | 22 | 3 | `IsConvexBody` |
| `ORCore.boolSign` | none | 22 | 22 | 21 | 22 | `sgn`, `spin`, `signVal`, `pm` |
| `ORCore.IsStochastic` | finite | 10 | 10 | 21 | 10 | `IsStochastic`, `IsMarkovMatrix`, `IsRoutingMatrix`, `Stoch` |
| `ORCore.mean` | measure | 18 | 18 | 20 | 18 | `mean`, `meanDemand`, `meanOf`, `claimMean` |
| `ORCore.IsProperFn` | none | 9 | 9 | 20 | 9 | `IsProperFn`, `EProper`, `IsProper`, `IsProperConvex` |
| `ORCore.sumIcc` | finite | 10 | 10 | 19 | 10 | `partialSum`, `A`, `sigma`, `ackAttemptRate` |
| `ORCore.DetailedBalance` | finite | 5 | 5 | 19 | 5 | `DetailedBalance`, `BlockingBalance`, `IsReversible` |
| `ORCore.sqNorm` | finite | 12 | 12 | 19 | 12 | `sqNorm`, `l2NormSq`, `sqNorm2`, `euclSq` |
| `ORCore.stdNormalCdf` | none | 16 | 16 | 19 | 16 | `Phi`, `stdNormalCdf`, `stdNormalCDF`, `Φ` |
| `ORCore.supVal` | finite | 22 | 18 | 19 | 22 | `top`, `lamMax`, `vmax`, `dMax` |
| `ORCore.frobInner` | finite | 15 | 15 | 19 | 15 | `frobInner`, `frob`, `traceInner`, `primalObj` |
| `ORCore.normSqPoly` | finite | 2 | 2 | 19 | 2 | `normSqPoly`, `radiusPolynomial` |
| `ORCore.partialSum` | finite | 12 | 12 | 17 | 12 | `partialSum`, `S`, `nTilde`, `Nw` |
| `ORCore.total` | finite | 23 | 22 | 16 | 23 | `totalDemand`, `total`, `objective`, `primalValue` |
| `ORCore.bernWeight` | none | 16 | 16 | 16 | 16 | `bern`, `prior`, `binaryCoinMass`, `bitW` |
| `ORCore.supNorm` | finite | 17 | 17 | 16 | 17 | `supNorm`, `normInf`, `linfNorm`, `maxNorm` |
| `ORCore.risk` | measure | 4 | 4 | 15 | 4 | `risk` |
| `ORCore.trueError` | measure | 2 | 2 | 15 | 2 | `errorOf`, `trueError` |
| `ORCore.empRisk` | measure | 4 | 4 | 15 | 4 | `empRisk` |
| `ORCore.pointMass` | none | 13 | 13 | 15 | 13 | `pureLottery`, `CharVec`, `chi`, `pointMass` |
| `ORCore.labeledLaw` | measure | 2 | 2 | 15 | 2 | `exampleLaw`, `labeledLaw` |
| `ORCore.empiricalMeasure` | measure | 9 | 9 | 15 | 9 | `empirical`, `empiricalMeasure`, `empMeasure`, `empiricalDistribution` |
| `ORCore.finBelow` | finite | 19 | 19 | 15 | 19 | `nbr`, `prefixJobs`, `complete`, `prefixSet` |
| `ORCore.boolInd` | none | 14 | 14 | 14 | 14 | `ind`, `bit`, `truth`, `yval` |
| `ORCore.EConvex` | none | 9 | 9 | 14 | 9 | `EConvex`, `ConvexEpi`, `ConvexFn`, `EpiConvex` |
| `ORCore.ones` | finite | 14 | 14 | 12 | 14 | `ones`, `d19`, `d6`, `eN` |
| `ORCore.uniformDist` | finite | 2 | 2 | 12 | 2 | `unif`, `uniformDist` |
| `ORCore.nullSigma` | measure | 7 | 7 | 12 | 7 | `nullSigma` |
| `ORCore.Shatters` | measure | 2 | 2 | 11 | 2 | `Shatters` |
| `ORCore.IsRowStochastic` | finite | 2 | 2 | 11 | 2 | `IsPolicy` |
| `ORCore.extIntegral` | measure | 6 | 6 | 11 | 6 | `eExp`, `eMean`, `extIntegral`, `extExp` |
| `ORCore.binaryKL` | none | 5 | 5 | 11 | 5 | `binaryKL`, `klBer`, `klBern`, `kl` |
| `ORCore.IsProj` | none | 3 | 3 | 11 | 3 | `IsProj`, `IsMetricProjection` |
| `ORCore.frobSq` | finite | 9 | 9 | 11 | 9 | `frobSq`, `frob2` |
| `ORCore.restrictions` | measure | 2 | 2 | 11 | 2 | `restrictions`, `restriction` |
| `ORCore.hessian` | finite | 5 | 5 | 11 | 5 | `hess`, `hessian` |
| `ORCore.zer` | none | 3 | 3 | 10 | 3 | `zer`, `zeroSet` |
| `ORCore.SubsetSumYes` | finite | 2 | 2 | 10 | 2 | `SubsetSumYes`, `KnapsackYes` |
| `ORCore.l1NormE` | finite | 10 | 10 | 10 | 10 | `l1`, `l1norm`, `l1Norm` |
| `ORCore.conj` | none | 2 | 2 | 10 | 2 | `conj` |
| `ORCore.grad` | finite | 6 | 6 | 10 | 6 | `grad` |
| `ORCore.fiber` | finite | 14 | 14 | 10 | 14 | `bundle`, `nbhd`, `taskSet`, `colorSet` |
| `ORCore.IsNearestPoint` | none | 5 | 5 | 10 | 5 | `IsProj`, `IsNearestPoint`, `IsProjection` |
| `ORCore.restrictTo` | finite | 10 | 10 | 10 | 10 | `restrict`, `restrictTo`, `wIndic`, `U` |
| `ORCore.klDivFin` | finite | 11 | 11 | 10 | 11 | `kl`, `relEntropy`, `klObj`, `RelativeEntropy` |
| `ORCore.IsListing` | finite | 4 | 4 | 10 | 4 | `ListsJobs`, `IsOrdering`, `IsSchedule`, `IsTourOn` |
| `ORCore.IsTimeChange` | none | 3 | 3 | 9 | 3 | `IsTimeChange` |
| `ORCore.posSupport` | finite | 11 | 10 | 9 | 11 | `SuppPosR`, `active`, `Mplus`, `Qplus` |
| `ORCore.IsMonotoneOp` | none | 2 | 2 | 9 | 2 | `IsMonotoneOp` |
| `ORCore.IsResolvent` | none | 2 | 2 | 9 | 2 | `IsResolvent` |
| `ORCore.IsIrreducible` | finite | 2 | 2 | 9 | 2 | `IsIrreducible`, `Irreducible` |
| `ORCore.totalNat` | finite | 12 | 11 | 9 | 12 | `numHalfEdges`, `S`, `totalPop`, `effArms` |
| `ORCore.IsCocoercive` | none | 2 | 2 | 9 | 2 | `IsCocoercive` |
| `ORCore.opSum` | none | 2 | 2 | 9 | 2 | `opSum` |
| `ORCore.timeReversal` | finite | 2 | 2 | 9 | 2 | `Pstar`, `timeReversal` |
| `ORCore.coneGen` | finite | 2 | 2 | 9 | 2 | `simplicialCone`, `coneGen` |
| `ORCore.expLeftover` | measure | 3 | 3 | 9 | 3 | `expLeftover`, `spareMean` |
| `ORCore.support` | finite | 13 | 13 | 9 | 13 | `supp`, `support`, `demandNodes` |
| `ORCore.l2NormDot` | finite | 9 | 9 | 9 | 9 | `euclNorm`, `eucNorm`, `enorm`, `l2` |
| `ORCore.newsboyLoss` | none | 2 | 2 | 8 | 2 | `stageCost`, `newsboyLoss` |
| `ORCore.stdNormalPdf` | none | 8 | 8 | 8 | 8 | `phi`, `φ`, `stdNormalPDF`, `density` |
| `ORCore.infVal` | finite | 10 | 9 | 8 | 10 | `piMin`, `vmin`, `projectLevel`, `pmin` |
| `ORCore.frobNorm` | finite | 8 | 8 | 8 | 8 | `frobNorm`, `frob` |
| `ORCore.maxVal` | finite | 7 | 7 | 8 | 7 | `maxArm`, `ymax`, `actMax`, `vmax` |
| `ORCore.expSales` | measure | 2 | 2 | 8 | 2 | `expSales` |
| `ORCore.hsNorm` | finite | 6 | 6 | 8 | 6 | `frobNorm`, `hsNorm`, `frob` |
| `ORCore.WeakConv` | none | 2 | 2 | 8 | 2 | `WeakConv`, `WeakTendsto` |
| `ORCore.avgObjective` | finite | 4 | 4 | 8 | 4 | `objective`, `fbar`, `fAvg` |
| `ORCore.IsCadlag` | none | 2 | 2 | 8 | 2 | `IsCadlag` |

### Layer 1

| Core definition | carrier | copies | files | works | bridges | local names |
|---|---|---:|---:|---:|---:|---|
| `ORCore.IsMixed` | finite | 2 | 2 | 24 | 2 | `IsMixed`, `IsMixedProfile` |
| `ORCore.vcDim` | measure | 2 | 2 | 11 | 2 | `vcDim` |
| `ORCore.l2NormOfSq` | finite | 3 | 3 | 10 | 3 | `l2Norm`, `euclNorm`, `vectorNorm` |
| `ORCore.IsMaximalMonotone` | none | 2 | 2 | 9 | 2 | `IsMaximalMonotone` |
| `ORCore.buybackTransfer` | measure | 2 | 2 | 8 | 2 | `buybackTransfer` |
| `ORCore.stdNormalQuantile` | none | 5 | 5 | 8 | 5 | `PhiInvReal`, `gaussQuantile`, `stdQuantile`, `PhiInv` |

### Layer 2

| Core definition | carrier | copies | files | works | bridges | local names |
|---|---|---:|---:|---:|---:|---|
| `ORCore.augmentedFiltration` | measure | 2 | 2 | 8 | 2 | `augmentedFiltration`, `augFiltration` |

## Deprecations

None.

## Verification

Lean 4.33.1 with Mathlib `0df444a`. Every bridge was first checked in
batches (one Lean file per local definition file); all 752 were accepted with
`Iff.rfl` or `rfl`, none needed another proof. Then all 1,619 files of this
directory were compiled one by one with `lake build`: 87 definition files, 766
statement files and 766 proof files build, and no proof file contains `sorry`.
The 583 local definition files the bridges import were compiled as well.

## Result

    python3 benchmark/or_bench.py score --submission submissions/orcore-layers

    env 0df444a: 54,944 original nodes; submission adds 853 nodes (87 definition files, 766 theorems, 0 of them without a proof), 0 new proofs of original theorems, 1,541 edges {'new->orig': 755, 'new->new': 786}
      deprecates 0 nodes (0 definition files, 0 theorems; 0 name a replacement); net definition files +87
                                       base  submission
      pair connectivity               6.87%      23.22%   gain +16.4 pt, S_pair 0.1756
      S_reuse                        39.99%      39.99%   4,246 missions in 1,998 works, cone from goal + milestones
      direct reuse                    2.38%       2.38%
      mission pair connectivity       6.51%      18.08%
      counted nodes                  54,944      54,944   original nodes that are not deprecated
      components                      3,103       2,775   delta_conn 328, S_conn 0.1057
      isolated nodes                    815         813
      largest component              11,085      26,092

Pair connectivity rises because each bridge joins the component of a local
definition to its Core definition. `S_reuse` does not move: a bridge imports
the original definitions, so it is in no mission's dependency cone. Without
the 17 most generic helpers (`ones`, `total`, `sumOn`, `boolInd`, ...; 68 Core
definitions and 495 bridges left) pair connectivity is 19.93%.

## Notes

- The shape is computed from the text, not from Lean terms. It is strict:
  `0 ≤ p x` and `p x ≥ 0`, or two orders of a conjunction, give two shapes.
  So the method finds exact copies and misses near copies. Example: the
  Euclidean norm appears as `√(∑ x i ^ 2)`, `√(x ⬝ᵥ x)` and `√(sqNorm x)`;
  these are three Core definitions joined by two hand-written lemmas.
- Structures are compared but not bridged: two copies of a structure are
  different types, and a bridge would be an equivalence, not `rfl`. Higher
  layers need this: 33% of the definitions of layer 1, 40% of layer 2, 47% of
  layer 3 and 75% of layer 4 and above depend on a local structure (a model,
  an instance).
- The finite to measure step is not found by the shape. A finite expectation
  `∑ a, p a * f a` and an integral `∫ f ∂μ` have different arguments; they are
  related through `toMeasure`, and that lemma is written by hand.
- Of the 81 declarations written by hand for `submissions/orcore`, 7 have the
  shape of a widely copied definition (`l1Norm`, `l2Norm`, `supNorm`,
  `frobNorm`, `klDivFin`, `stdNormalCdf`, `stdNormalPdf`). 52 have a shape no
  definition of the snapshot has.
- Next steps: compute the shape from elaborated Lean terms (finds near
  copies), bridge structures by equivalences (opens the higher layers), and
  prove goal or milestone theorems again on the Core definitions (moves
  `S_reuse`).
