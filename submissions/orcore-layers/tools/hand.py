"""Hand-written part of the layered Core: the two embeddings into the measure rung, the anchors to Mathlib
and the lemmas that join different shapes of one concept."""
L = lambda lv, n: f'Definitions.Def_ORCore_L{lv}_{n}'
DEFS = [
 dict(name='toMeasure', level=0, title='toMeasure: the measure of a finite weight function',
      stmt='Rung lemma support. A weight function $p$ on a finite type gives the measure $\\sum_a p(a)\\,\\delta_a$. Under this map the finite rung of a concept (weights, sums) becomes its measure rung (measures, integrals).',
      imports=[], body='''open MeasureTheory

namespace ORCore

noncomputable section

/-- The measure `∑ a, p a • δ_a` of a finite weight function. -/
def toMeasure {α : Type*} [Fintype α] [MeasurableSpace α] (p : α → ℝ) : Measure α :=
  ∑ a, ENNReal.ofReal (p a) • Measure.dirac a

end

end ORCore
'''),
 dict(name='toKernel', level=1, title='toKernel: the Markov kernel of a finite transition function',
      stmt='Rung lemma support. A transition function $P$ on a finite state space gives the kernel $a \\mapsto \\sum_b P(a,b)\\,\\delta_b$, the object Mathlib uses for Markov chains on general state spaces.',
      imports=[L(0, 'toMeasure')], body='''open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- The kernel whose row at `a` is the measure of the weights `P a`. -/
def toKernel {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α]
    (P : α → α → ℝ) : Kernel α α :=
  Kernel.ofFunOfCountable fun a => toMeasure (P a)

end

end ORCore
'''),
]
T = []
def thm(name, kind, title, stmt, imports, sig, proof, opens=''):
    T.append(dict(name='ORCore.' + name, kind=kind, title=title, stmt=stmt, imports=imports, sig=sig, proof=proof, opens=opens))
# ---- anchors: a layer 0 definition is a Mathlib notion
thm('isDist_iff_mem_stdSimplex', 'anchor', 'A finite distribution is a point of the standard simplex',
    '`ORCore.IsDist p` holds exactly when `p` lies in Mathlib\'s `stdSimplex ℝ α`.', [L(0, 'IsDist')],
    '    {α : Type*} [Fintype α] (p : α → ℝ) :\n    ORCore.IsDist p ↔ p ∈ stdSimplex ℝ α', '  Iff.rfl')
thm('dot_eq_dotProduct', 'anchor', 'The dot product is Mathlib\'s dotProduct',
    '`ORCore.dot x y` equals `x ⬝ᵥ y`.', [L(0, 'dot')],
    '    {α : Type*} [Fintype α] (x y : α → ℝ) :\n    ORCore.dot x y = x ⬝ᵥ y', '  rfl')
thm('isStochastic_iff_mem_rowStochastic', 'anchor', 'A stochastic matrix is a member of Mathlib\'s rowStochastic',
    '`ORCore.IsStochastic P` holds exactly when the matrix of `P` lies in `Matrix.rowStochastic ℝ α`.', [L(0, 'IsStochastic')],
    '    {α : Type*} [Fintype α] [DecidableEq α] (P : α → α → ℝ) :\n    ORCore.IsStochastic P ↔ Matrix.of P ∈ Matrix.rowStochastic ℝ α',
    '  Matrix.mem_rowStochastic_iff_sum.symm')
thm('l2Norm_eq_norm', 'anchor', 'The Euclidean norm is the norm of EuclideanSpace',
    '`ORCore.l2Norm x` equals the norm of `x` seen as a point of `EuclideanSpace ℝ α`.', [L(0, 'l2Norm')],
    '    {α : Type*} [Fintype α] (x : α → ℝ) :\n    ORCore.l2Norm x = ‖(WithLp.toLp 2 x : EuclideanSpace ℝ α)‖',
    '  by\n  rw [EuclideanSpace.norm_eq]\n  simp [ORCore.l2Norm, sq_abs]')
thm('stdNormalCdf_eq', 'anchor', 'The standard normal distribution function is the cdf of gaussianReal 0 1',
    '`ORCore.stdNormalCdf x` equals `cdf (gaussianReal 0 1) x`.', [L(0, 'stdNormalCdf')],
    '    (x : ℝ) :\n    ORCore.stdNormalCdf x = ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1) x', '  rfl')
# ---- joins: two shapes, one concept
thm('isStochastic_iff_forall_isDist', 'join', 'A matrix is stochastic when each row is a distribution',
    '`ORCore.IsStochastic P` holds exactly when every row `P a` satisfies `ORCore.IsDist`.', [L(0, 'IsDist'), L(0, 'IsStochastic')],
    '    {α : Type*} [Fintype α] (P : α → α → ℝ) :\n    ORCore.IsStochastic P ↔ ∀ a, ORCore.IsDist (P a)',
    '  ⟨fun h a => ⟨h.1 a, h.2 a⟩, fun h => ⟨fun a => (h a).1, fun a => (h a).2⟩⟩')
thm('isRowStochastic_iff_forall_isDist', 'join', 'A rectangular stochastic matrix is a family of distributions',
    '`ORCore.IsRowStochastic π` holds exactly when every row `π s` satisfies `ORCore.IsDist`. Policies and transition kernels of finite Markov decision processes are of this form.', [L(0, 'IsDist'), L(0, 'IsRowStochastic')],
    '    {α β : Type*} [Fintype β] (π : α → β → ℝ) :\n    ORCore.IsRowStochastic π ↔ ∀ a, ORCore.IsDist (π a)', '  Iff.rfl')
thm('sqNorm_eq_dot_self', 'join', 'The squared norm is the dot product of a vector with itself',
    '`ORCore.sqNorm x` equals `ORCore.dot x x`.', [L(0, 'sqNorm'), L(0, 'dot')],
    '    {α : Type*} [Fintype α] (x : α → ℝ) :\n    ORCore.sqNorm x = ORCore.dot x x', '  by\n  simp [ORCore.sqNorm, ORCore.dot, pow_two]')
thm('l2NormOfSq_eq_l2Norm', 'join', 'Two forms of the Euclidean norm agree (square root of the squared norm)',
    '`ORCore.l2NormOfSq x` equals `ORCore.l2Norm x`.', [L(1, 'l2NormOfSq'), L(0, 'l2Norm')],
    '    {n : ℕ} (x : Fin n → ℝ) :\n    ORCore.l2NormOfSq x = ORCore.l2Norm x', '  rfl')
thm('l2NormDot_eq_l2Norm', 'join', 'Two forms of the Euclidean norm agree (square root of the dot product)',
    '`ORCore.l2NormDot x` equals `ORCore.l2Norm x`.', [L(0, 'l2NormDot'), L(0, 'l2Norm')],
    '    {α : Type*} [Fintype α] (x : α → ℝ) :\n    ORCore.l2NormDot x = ORCore.l2Norm x', '  by\n  simp [ORCore.l2NormDot, ORCore.l2Norm, dotProduct, pow_two]')
thm('l1NormE_eq_l1Norm', 'rung', 'The l1 norm on EuclideanSpace is the l1 norm of the coordinate function',
    'Space rung. `ORCore.l1NormE x` for `x` in `EuclideanSpace ℝ (Fin n)` equals `ORCore.l1Norm` of its coordinates.', [L(0, 'l1NormE'), L(0, 'l1Norm')],
    '    {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :\n    ORCore.l1NormE x = ORCore.l1Norm (fun i => x i)', '  rfl')
# ---- rungs: finite to measure
thm('isProbabilityMeasure_toMeasure', 'rung', 'A finite distribution gives a probability measure',
    'Carrier rung. If `ORCore.IsDist p` then `ORCore.toMeasure p` is a probability measure.', [L(0, 'IsDist'), L(0, 'toMeasure')],
    '    {α : Type*} [Fintype α] [MeasurableSpace α] (p : α → ℝ) (hp : ORCore.IsDist p) :\n    MeasureTheory.IsProbabilityMeasure (ORCore.toMeasure p)',
    '  by\n  constructor\n  simp only [ORCore.toMeasure, MeasureTheory.Measure.coe_finsetSum, MeasureTheory.Measure.coe_smul, Finset.sum_apply,\n    Pi.smul_apply, MeasureTheory.measure_univ, smul_eq_mul, mul_one]\n  rw [← ENNReal.ofReal_sum_of_nonneg fun a _ => hp.1 a, hp.2, ENNReal.ofReal_one]')
thm('integral_toMeasure', 'rung', 'The integral against the measure of a weight function is the weighted sum',
    'Carrier rung. For nonnegative weights `p` on a finite type, `∫ a, f a ∂(ORCore.toMeasure p) = ORCore.dot p f`. So an expectation written as a sum and one written as an integral are the same number.', [L(0, 'dot'), L(0, 'toMeasure')],
    '    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (p f : α → ℝ)\n    (hp : ∀ a, 0 ≤ p a) :\n    ∫ a, f a ∂(ORCore.toMeasure p) = ORCore.dot p f',
    '  by\n  unfold ORCore.toMeasure ORCore.dot\n  rw [MeasureTheory.integral_finsetSum_measure]\n  · refine Finset.sum_congr rfl fun a _ => ?_\n    rw [MeasureTheory.integral_smul_measure, MeasureTheory.integral_dirac, ENNReal.toReal_ofReal (hp a), smul_eq_mul]\n  · intro a _\n    exact (MeasureTheory.Integrable.of_finite).smul_measure ENNReal.ofReal_ne_top')
thm('isMarkovKernel_toKernel', 'rung', 'A stochastic matrix gives a Markov kernel',
    'Carrier rung. If `ORCore.IsStochastic P` then `ORCore.toKernel P` is a Markov kernel in the sense of Mathlib.', [L(0, 'IsStochastic'), L(0, 'IsDist'), L(0, 'toMeasure'), L(1, 'toKernel'), 'Theorems.Thm_ORCore_isProbabilityMeasure_toMeasure'],
    '    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (P : α → α → ℝ)\n    (hP : ORCore.IsStochastic P) :\n    ProbabilityTheory.IsMarkovKernel (ORCore.toKernel P)',
    '  ⟨fun a => by\n    change MeasureTheory.IsProbabilityMeasure (ORCore.toMeasure (P a))\n    exact ORCore.isProbabilityMeasure_toMeasure (P a) ⟨hP.1 a, hP.2 a⟩⟩')
