import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLog
import Mathlib.Dynamics.BirkhoffSum.Average
import Mathlib.Dynamics.Ergodic.Ergodic
import Mathlib.InformationTheory.KullbackLeibler.Basic
import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
import Mathlib.MeasureTheory.MeasurableSpace.Invariants
import Mathlib.Probability.Distributions.Gaussian.Multivariate
import Mathlib.Probability.HasCondDistrib
import Mathlib.Probability.IdentDistrib
import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.Moments.Variance
import Mathlib.Probability.ProductMeasure
import TauCeti.Probability.Process.MarkovChain

/-!
# Limit theorems, ergodic theory and entropy: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a milestone
nor the roadmap. The admitted proofs are targets, not claimed implementations.

The map `initSeg` is that of LMLExplore, restated here so that this file imports only Mathlib and
Tau Ceti. The law of a Markov chain is Tau Ceti's `markovChainLaw`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory InformationTheory Filter Set
open scoped ENNReal NNReal Topology

namespace LMLRoadmaps.LimitTheorems

variable {Ω : Type*} {mΩ : MeasurableSpace Ω}

/-! ## Layer 0: families of measures -/

/-- The family `S` is uniformly absolutely continuous with respect to the family `R`
(Layer 0.3). -/
def UniformlyAC (S R : Set (Measure Ω)) : Prop :=
  ∀ ε : ℝ≥0∞, 0 < ε → ∃ δ : ℝ≥0∞, 0 < δ ∧
    ∀ s, MeasurableSet s → (∀ Q ∈ R, Q s ≤ δ) → ∀ P ∈ S, P s ≤ ε

/-- **Limits along an ultrafilter** (Layer 0.1): for a family of measures of mass at most one that
is uniformly absolutely continuous with respect to one finite measure, the limits of the masses
along an ultrafilter are the masses of a measure. -/
theorem exists_measure_forall_tendsto_ultrafilter {ι : Type*} (𝒰 : Ultrafilter ι)
    {μ : ι → Measure Ω} (hμ : ∀ i, μ i univ ≤ 1) {m : Measure Ω} [IsFiniteMeasure m]
    (h : UniformlyAC (range μ) {m}) :
    ∃ ν : Measure Ω, ∀ s, MeasurableSet s → Tendsto (fun i ↦ μ i s) 𝒰 (𝓝 (ν s)) :=
  sorry

/-- **A change of measure for products** (Layer 0.4): for `r > KL(Q, R)`, the product `Q^{⊗n}` is
below `exp (n r) • R^{⊗n}` up to a measure whose mass tends to zero. -/
theorem exists_pi_le_smul_pi_add {Q R : Measure Ω} [IsProbabilityMeasure Q]
    [IsProbabilityMeasure R]
    {r : ℝ} (hr : klDiv Q R < ENNReal.ofReal r) :
    ∃ ζ : (n : ℕ) → Measure (Fin n → Ω), Tendsto (fun n ↦ ζ n univ) atTop (𝓝 0) ∧
      ∀ n, Measure.pi (fun _ : Fin n ↦ Q) ≤
        ENNReal.ofReal (Real.exp (n * r)) • Measure.pi (fun _ : Fin n ↦ R) + ζ n :=
  sorry

/-! ## Layer 1: pointwise ergodic theorems -/

/-- **Birkhoff's theorem** (Layer 1.1): the averages along the orbit converge almost everywhere to
the conditional expectation given the invariant sets. -/
theorem ae_tendsto_birkhoffAverage {T : Ω → Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    (hT : MeasurePreserving T μ μ) {f : Ω → ℝ} (hf : Integrable f μ) :
    ∀ᵐ ω ∂μ, Tendsto (fun n ↦ birkhoffAverage ℝ T f n ω) atTop
      (𝓝 ((μ[f | MeasurableSpace.invariants T]) ω)) :=
  sorry

/-- **Kingman's theorem** (Layer 1.2), for a transformation that need not be ergodic: `g n / n`
converges almost everywhere in `[-∞, ∞)` to an invariant function. -/
theorem exists_ae_tendsto_div_of_subadditive {T : Ω → Ω} {μ : Measure Ω} [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) {g : ℕ → Ω → ℝ} (hg : ∀ n, Measurable (g n))
    (hg1 : Integrable (fun ω ↦ max (g 1 ω) 0) μ)
    (hsub : ∀ m n, 1 ≤ m → 1 ≤ n → ∀ᵐ ω ∂μ, g (m + n) ω ≤ g m ω + g n (T^[m] ω)) :
    ∃ L : Ω → EReal, Measurable[MeasurableSpace.invariants T] L ∧ (∀ᵐ ω ∂μ, L ω < ⊤) ∧
      ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ ↦ ((g n ω / n : ℝ) : EReal)) atTop (𝓝 (L ω)) :=
  sorry

/-! ## Layers 2 and 3: entropy, words and Markov laws -/

section Sequences

variable {A : Type*} [Countable A] [MeasurableSpace A] [MeasurableSingletonClass A]

/-- The first `n` terms of a sequence. -/
def initSeg (n : ℕ) (ω : ℕ → A) : Fin n → A := fun i ↦ ω i

/-- The shift of the sequences. -/
def shift (ω : ℕ → A) : ℕ → A := fun n ↦ ω (n + 1)

/-- The Shannon entropy of a law on a countable space (Layer 2.1). -/
def shannonEntropy {B : Type*} [MeasurableSpace B] (μ : Measure B) : ℝ≥0∞ :=
  ∑' x, μ {x} * (ENNReal.log (μ {x})⁻¹).toENNReal

/-- The entropy rate of a law of sequences, a limit for a stationary law (Layer 2.2). -/
def entropyRate (Q : Measure (ℕ → A)) : ℝ≥0∞ :=
  liminf (fun n : ℕ ↦ shannonEntropy (Q.map (initSeg n)) / n) atTop

/-- The probability under `P` of the first `n` letters of `ω` (Layer 3.3). -/
def wordProb (P : Measure (ℕ → A)) (n : ℕ) (ω : ℕ → A) : ℝ≥0∞ :=
  P {η | ∀ i < n, η i = ω i}

/-- For a stationary law, the entropies of the blocks divided by their lengths converge to the
entropy rate (Layer 2.2). -/
theorem tendsto_shannonEntropy_div {Q : Measure (ℕ → A)} [IsProbabilityMeasure Q]
    (hQ : MeasurePreserving shift Q Q) :
    Tendsto (fun n : ℕ ↦ shannonEntropy (Q.map (initSeg n)) / n) atTop (𝓝 (entropyRate Q)) :=
  sorry

/-- **The theorem of Shannon, McMillan and Breiman** on a countable alphabet (Layer 2.3), for an
ergodic law. -/
theorem ae_tendsto_neg_log_wordProb_div {Q : Measure (ℕ → A)} [IsProbabilityMeasure Q]
    (hQ : Ergodic shift Q) (hH : shannonEntropy (Q.map (fun ω ↦ ω 0)) ≠ ∞) :
    ∀ᵐ ω ∂Q, Tendsto (fun n : ℕ ↦ -(wordProb Q n ω).log / (n : EReal)) atTop
      (𝓝 (entropyRate Q : EReal)) :=
  sorry

/-- The last `k` of the first `n + k` letters. -/
def lastLetters (n k : ℕ) (x : Fin (n + k) → A) : Fin k → A := fun i ↦ x (Fin.natAdd n i)

omit [Countable A] [MeasurableSingletonClass A] in
theorem measurable_lastLetters (n k : ℕ) : Measurable (lastLetters (A := A) n k) :=
  Measurable.of_eval fun _ ↦ measurable_pi_apply _

/-- The law `P` of a sequence is Markov of order `k` with transition kernel `κ` (Layer 3.4). The
law of the first `k` letters is free. -/
def IsMarkovLaw (k : ℕ) (κ : Kernel (Fin k → A) A) (P : Measure (ℕ → A)) : Prop :=
  ∀ n, HasCondDistrib (fun ω : ℕ → A ↦ ω (n + k)) (initSeg (n + k))
    (κ.comap (lastLetters n k) (measurable_lastLetters n k)) P

/-- Existence and uniqueness of the Markov law of order `k` with a given kernel and a given law of
the first `k` letters (Layer 3.4). -/
theorem existsUnique_isMarkovLaw {k : ℕ} (κ : Kernel (Fin k → A) A) [IsMarkovKernel κ]
    (μ : Measure (Fin k → A)) [IsProbabilityMeasure μ] :
    ∃! P : Measure (ℕ → A), IsProbabilityMeasure P ∧ IsMarkovLaw k κ P ∧ P.map (initSeg k) = μ :=
  sorry

/-- The law of the observations of a hidden Markov model with initial law `μ`, transition kernel
`T` and emission kernel `B`, on arbitrary measurable spaces (Layer 3.5). -/
def hiddenMarkovLaw {S Y : Type*} [MeasurableSpace S] [MeasurableSpace Y] (μ : Measure S)
    (T : Kernel S S) [IsMarkovKernel T] (B : Kernel S Y) [IsMarkovKernel B] : Measure (ℕ → Y) :=
  (TauCeti.Probability.markovChainLaw (μ ⊗ₘ B)
    ((T ⊗ₖ B.prodMkLeft S).comap Prod.fst measurable_fst)).map fun ω t ↦ (ω t).2

/-- The cross-entropy of a kernel of order `k` under a law of sequences (Layer 3.6). -/
def crossEntropy (k : ℕ) (Q : Measure (ℕ → A)) (κ : Kernel (Fin k → A) A) : ℝ≥0∞ :=
  ∫⁻ ω, (ENNReal.log (κ (initSeg k ω) {ω k})⁻¹).toENNReal ∂Q

/-- **The likelihood of a Markov law of order `k` along a stationary ergodic sequence** has the
cross-entropy of its kernel as exponent, when it charges the first `k` letters (Layer 3.6). -/
theorem ae_tendsto_neg_log_wordProb_div_crossEntropy {k : ℕ} {Q P : Measure (ℕ → A)}
    [IsProbabilityMeasure Q] [IsProbabilityMeasure P] (hQ : Ergodic shift Q)
    {κ : Kernel (Fin k → A) A} [IsMarkovKernel κ] (hP : IsMarkovLaw k κ P) :
    ∀ᵐ ω ∂Q, wordProb P k ω ≠ 0 →
      Tendsto (fun n : ℕ ↦ -(wordProb P n ω).log / (n : EReal)) atTop
        (𝓝 (crossEntropy k Q κ : EReal)) :=
  sorry

/-- A stationary law of finite entropy is a Markov law of order `k` exactly when its conditional
entropy of order `k`, here the smallest cross-entropy of a kernel of order `k`, is its entropy rate
(Layer 3.6). -/
theorem iInf_crossEntropy_eq_entropyRate_iff {k : ℕ} {Q : Measure (ℕ → A)} [IsProbabilityMeasure Q]
    (hQ : MeasurePreserving shift Q Q) (hH : shannonEntropy (Q.map (fun ω ↦ ω 0)) ≠ ∞) :
    (⨅ (κ : Kernel (Fin k → A) A) (_ : IsMarkovKernel κ), crossEntropy k Q κ) = entropyRate Q ↔
      ∃ κ : Kernel (Fin k → A) A, IsMarkovKernel κ ∧ IsMarkovLaw k κ Q :=
  sorry

end Sequences

/-! ## Layer 4: sums of independent variables -/

section IID

variable {P : Measure Ω} [IsProbabilityMeasure P]

/-- **Chernoff's theorem on a closed half-line** (Layer 4.1), for products of i.i.d. variables in
`(0, ∞]`, with no condition on the moments and no hypothesis on the sign of the mean. -/
theorem tendsto_log_measure_prod_le_one_div {Y : ℕ → Ω → ℝ≥0∞} (hY : ∀ i, Measurable (Y i))
    (h0 : ∀ i ω, Y i ω ≠ 0) (hindep : iIndepFun Y P) (hident : ∀ i, IdentDistrib (Y i) (Y 0) P P) :
    Tendsto (fun t : ℕ ↦ (P {ω | ∏ i ∈ Finset.range t, Y i ω ≤ 1}).log / (t : EReal)) atTop
      (𝓝 (⨅ s : ℝ≥0, ∫⁻ ω, (Y 0 ω)⁻¹ ^ (s : ℝ) * (if Y 0 ω = ∞ then 0 else 1) ∂P).log) :=
  sorry

/-- **The supremum of a random walk with negative drift** has a finite mean when the positive part
of the increments is square integrable [KW56] (Layer 4.3, `r = 1`). The mean of the increments may
be `-∞`. -/
theorem lintegral_iSup_sum_ne_top {X : ℕ → Ω → ℝ} (hX : ∀ i, Measurable (X i))
    (hindep : iIndepFun X P) (hident : ∀ i, IdentDistrib (X i) (X 0) P P)
    (hdrift : ∫⁻ ω, ENNReal.ofReal (X 0 ω) ∂P < ∫⁻ ω, ENNReal.ofReal (-X 0 ω) ∂P)
    (hsq : ∫⁻ ω, ENNReal.ofReal (X 0 ω) ^ 2 ∂P ≠ ∞) :
    ∫⁻ ω, ⨆ n, ENNReal.ofReal (∑ i ∈ Finset.range n, X i ω) ∂P ≠ ∞ :=
  sorry

/-- **The law of the iterated logarithm** [HW41] (Layer 4.4). -/
theorem ae_limsup_sum_div_sqrt_eq {X : ℕ → Ω → ℝ} (hX : MemLp (X 0) 2 P) (hindep : iIndepFun X P)
    (hident : ∀ i, IdentDistrib (X i) (X 0) P P) :
    ∀ᵐ ω ∂P, limsup (fun n : ℕ ↦ (((∑ i ∈ Finset.range n, (X i ω - P[X 0])) /
      √(2 * n * Real.log (Real.log n)) : ℝ) : EReal)) atTop = (√(Var[X 0; P]) : ℝ) :=
  sorry

/-! ## Layer 5: Gaussian vectors -/

/-- **The central limit theorem for vectors** (Layer 5.1), with a covariance that may be
degenerate. -/
theorem tendstoInDistribution_sum_div_sqrt {ι : Type*} [Fintype ι] [DecidableEq ι]
    {X : ℕ → Ω → EuclideanSpace ℝ ι} (hX : MemLp (X 0) 2 P) (hindep : iIndepFun X P)
    (hident : ∀ i, IdentDistrib (X i) (X 0) P P) :
    TendstoInDistribution (fun (n : ℕ) ω ↦ (√n)⁻¹ • ∑ i ∈ Finset.range n, (X i ω - P[X 0])) atTop
      (id : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι) (fun _ ↦ P)
      (multivariateGaussian 0 (Matrix.of fun j k ↦ cov[fun ω ↦ X 0 ω j, fun ω ↦ X 0 ω k; P])) :=
  sorry

/-- **The mean of the maximum of a centered Gaussian vector** is zero exactly when its coordinates
are almost surely equal (Layer 5.3). -/
theorem integral_iSup_multivariateGaussian_eq_zero_iff {ι : Type*} [Fintype ι] [Nonempty ι]
    [DecidableEq ι] {S : Matrix ι ι ℝ} (hS : S.PosSemidef) :
    ∫ x, ⨆ j, x j ∂multivariateGaussian (0 : EuclideanSpace ℝ ι) S = 0 ↔
      ∀ᵐ x ∂multivariateGaussian (0 : EuclideanSpace ℝ ι) S, ∀ j k, x j = x k :=
  sorry

end IID

/-! ## Layer 6: regular variation -/

/-- A measurable function, eventually positive along `l`, is regularly varying of index `ρ`
[BGT87] (Layer 6.1). -/
structure IsRegularlyVarying (f : ℝ → ℝ) (ρ : ℝ) (l : Filter ℝ) : Prop where
  measurable : Measurable f
  eventually_pos : ∀ᶠ x in l, 0 < f x
  tendsto_div : ∀ t : ℝ, 0 < t → Tendsto (fun x ↦ f (t * x) / f x) l (𝓝 (t ^ ρ))

/-- **The uniform convergence theorem** (Layer 6.1). -/
theorem IsRegularlyVarying.tendstoUniformlyOn {f : ℝ → ℝ} {ρ : ℝ}
    (hf : IsRegularlyVarying f ρ atTop) {K : Set ℝ} (hK : IsCompact K) (hK0 : K ⊆ Ioi 0) :
    TendstoUniformlyOn (fun x t ↦ f (t * x) / f x) (fun t ↦ t ^ ρ) atTop K :=
  sorry

/-! ## Layer 7: adapted sequences -/

/-- The sequence `X` is adapted, `X s` being known at the time `s + 1`, with conditional laws `G s`
given the past at the time `s` (Layer 7.1). The dependence between the observations is arbitrary. -/
structure HasCondLaws {𝓧 : Type*} [MeasurableSpace 𝓧] (X : ℕ → Ω → 𝓧) (G : ℕ → Ω → Measure 𝓧)
    (ℱ : Filtration ℕ mΩ) (P : Measure Ω) : Prop where
  isProbabilityMeasure : IsProbabilityMeasure P
  measurable (s : ℕ) : Measurable[ℱ (s + 1)] (X s)
  exists_kernel (s : ℕ) : ∃ κ : Kernel[ℱ s] Ω 𝓧, IsMarkovKernel κ ∧ (∀ᵐ ω ∂P, κ ω = G s ω) ∧
    ∀ B, MeasurableSet B → ∀ t, MeasurableSet[ℱ s] t → P (t ∩ X s ⁻¹' B) = ∫⁻ ω in t, κ ω B ∂P

/-- **Ville's inequality after a time, conditionally on the past** (Layer 7.2): for functions of
the past and of the next observation with conditional means at most one, the products from the time
`m` on reach `c` with probability at most `1/c` on every event of the time `m`. -/
theorem HasCondLaws.measure_inter_exists_le_prod_le {𝓧 : Type*} [MeasurableSpace 𝓧]
    {X : ℕ → Ω → 𝓧} {G : ℕ → Ω → Measure 𝓧} {ℱ : Filtration ℕ mΩ} {P : Measure Ω}
    (h : HasCondLaws X G ℱ P) {f : ℕ → Ω → 𝓧 → ℝ≥0∞}
    (hf : ∀ s, Measurable[(ℱ s).prod inferInstance] (fun p : Ω × 𝓧 ↦ f s p.1 p.2)) {m : ℕ}
    (hfG : ∀ s ≥ m, ∀ᵐ ω ∂P, ∫⁻ x, f s ω x ∂(G s ω) ≤ 1) {t : Set Ω} (ht : MeasurableSet[ℱ m] t)
    (c : ℝ≥0∞) :
    c * P (t ∩ {ω | ∃ n ≥ m, c ≤ ∏ s ∈ Finset.Ico m n, f s ω (X s ω)}) ≤ P t :=
  sorry

end LMLRoadmaps.LimitTheorems
