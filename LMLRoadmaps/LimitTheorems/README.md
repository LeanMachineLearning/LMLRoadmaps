# Roadmap: Limit theorems, ergodic theory and entropy

Develop the probability theory on which sequential statistics rests when the observations are
dependent, when a first-order rate is not precise enough, or when a family of laws is only
compact: pointwise ergodic theorems, the entropy rate and its equipartition theorem, finite Markov
chains along a path, the limit theorems for sums of independent variables beyond the law of large
numbers, Gaussian vectors, regular variation, compactness of families of measures, and adapted
sequences with their conditional laws. The headline results are:
- Birkhoff's pointwise ergodic theorem and Kingman's subadditive ergodic theorem;
- the theorem of Shannon, McMillan and Breiman on countable alphabets, and the exponent of the
  likelihoods of Markov laws of order `k` along a stationary sequence;
- the central limit theorem for vectors, with a degenerate covariance, and the convergence of means
  that goes with it;
- Chernoff's theorem on a closed half-line with no condition on the moments, the law of the
  iterated logarithm of Hartman and Wintner, and Esseen's inequality;
- the theorem of Kiefer and Wolfowitz on the supremum of a random walk;
- the uniform convergence, representation and Karamata theorems for regularly varying functions;
- confidence statements for an adapted sequence of observations through its conditional laws, valid
  under arbitrary dependence.

`README.md` is the definitive specification; `Suggested.lean` records selected interfaces and is
not an exhaustive checklist.

Suggested homes: the mathematical home of each item, for example `LMLExplore/Dynamics/BirkhoffSum/`
for ergodic theorems, `LMLExplore/InformationTheory/` for entropy,
`LMLExplore/Probability/MarkovChain/` for Markov laws, `LMLExplore/Probability/Independence/` and
`LMLExplore/Probability/LargeDeviations/` for sums of independent variables,
`LMLExplore/Probability/Distributions/Gaussian/` for Gaussian vectors,
`LMLExplore/Analysis/Asymptotics/` for regular variation, `LMLExplore/MeasureTheory/Measure/` for
families of measures and `LMLExplore/Probability/Process/` for adapted sequences.

## Scope and dependencies

This roadmap owns general probability and measure theory that the EValues and Identification
roadmaps use and that does not speak of e-values, bandits or decision processes. Each item is
stated for its own sake, at the generality of its literature.

| Material | Owner and interface consumed here |
| --- | --- |
| Birkhoff sums, the maximal ergodic theorem, ergodic and measure-preserving maps | Mathlib `Dynamics/BirkhoffSum/` (`birkhoffSum`, `birkhoffAverage`, `MeasureTheory.mul_measureReal_lt_birkhoffAverageSup_le_integral`), `Dynamics/Ergodic/` (`MeasurePreserving`, `Ergodic`) |
| The mean ergodic theorem in `L²` and `Lᵖ`, the invariant σ-algebra, ergodicity of Bernoulli shifts | Tau Ceti `Probability/Ergodic/` |
| Laws of sequences: products, Markov chains, disintegration | Mathlib `Probability/ProductMeasure.lean`, `Probability/Kernel/IonescuTulcea/`, `Probability/Kernel/CondDistrib.lean`; ReinforcementLearning roadmap, Layer 1.1 (`markovChainLaw`) |
| Finite Markov chains: Poisson equation of a uniformly ergodic kernel, hitting times of a measurable set as minimal solutions, closed communicating classes, invariant laws | ReinforcementLearning roadmap, Layers 1.3, 1.8 and 2.3–2.5 |
| The central limit theorem on the line, Lindeberg's theorem and the replacement step, the Cramér–Wold device, Gaussian measures | Mathlib `Probability/CentralLimitTheorem.lean`, `Probability/CramerWold.lean`, `Probability/Distributions/Gaussian/` (`multivariateGaussian`, `stdGaussian`, `HasGaussianLaw`); Tau Ceti `Probability/CentralLimitTheorem/Lindeberg.lean`, `Probability/Moments/Lindeberg.lean` (`TauCeti.Probability.abs_integral_sub_integral_le`) |
| Log-concave functions, the Prékopa–Leindler inequality for Lebesgue measure | Tau Ceti `Analysis/Convex/LogConcave.lean` (`TauCeti.LogConcave`), `MeasureTheory/Integral/PrekopaLeindler/` |
| Continuity sets under vague convergence | Tau Ceti `MeasureTheory/Measure/Vague.lean` |
| Cramér's theorem for levels away from the mean, Freedman's inequality for a real martingale | Identification roadmap, Layer 8.3; ReinforcementLearning roadmap, Layer 3.1 |
| Relative entropy: chain rule, data processing, marginals, finite partitions | Mathlib `InformationTheory/KullbackLeibler/`; EValues roadmap, Layer 1.1 |

Outside this roadmap:
- ergodic theorems for flows, for group actions, and ratio ergodic theorems for infinite measures;
- Harris recurrence and Markov chains on uncountable spaces beyond the laws defined in Layer 3;
- limit theorems in Banach spaces, functional limit theorems beyond the comparison of Layer 4.5,
  and rates of convergence in the central limit theorem;
- Tauberian theorems beyond those of Karamata, and de Haan's class.

## Conventions

**Indices.** Sequences are functions on `ℕ`, and time `n` has seen the terms `0, …, n - 1`: the
filtration of a sequence is LMLExplore's `Filtration.piLT`, and the first `n` terms are `initSeg n`.
A filtration `ℱ` has `X n` measurable for `ℱ (n + 1)`.

**Shift and stationarity.** The shift is `ω ↦ (n ↦ ω (n + 1))`. A law `Q` of sequences is
*stationary* if the shift preserves it (`MeasurePreserving`) and *ergodic* if the shift is
`Ergodic` for it. Do not define separate predicates.

**Values.** Entropies, relative entropies and mean times are `ℝ≥0∞`-valued; the logarithms of
probabilities are `EReal`-valued, through `ENNReal.log`. An almost sure limit in `[-∞, ∞]` is a
`Tendsto` in `EReal`. A hypothesis of finite entropy or of integrability appears only where the
theorem is false without it.

**Alphabets.** Laws on letters are stated on a countable type with measurable singletons
(`[Countable A] [MeasurableSingletonClass A]`); a finite alphabet is a special case, never the
primary statement, except where the theorem says so.

**Independence.** Statements on i.i.d. variables take `X : ℕ → Ω → E` with `iIndepFun X P` and
`∀ i, IdentDistrib (X i) (X 0) P P`, on any probability space; the version for the coordinates of
`Measure.infinitePi` is a corollary.

## Layers and dependencies

| Layer | Content | Prerequisites |
| --- | --- | --- |
| 0 | Families of measures and of null sets | none |
| 1 | Pointwise ergodic theorems | none |
| 2 | Shannon entropy and the entropy rate | Layer 1 |
| 3 | Markov laws along a path | Layers 1–2; ReinforcementLearning 1.1, 1.3, 1.8, 2.3 |
| 4 | Sums of independent variables | none |
| 5 | Gaussian vectors and the central limit theorem for vectors | Layer 4 |
| 6 | Regular variation and heavy tails | none |
| 7 | Adapted sequences and their conditional laws | Layer 4 |

## Layer 0: Families of measures and of null sets

1. **Limits along an ultrafilter.** For a family `μ i` of measures of mass at most `1` and an
   ultrafilter `𝒰`, prove that `s ↦ lim_𝒰 μ i s` is an additive content on the measurable sets
   (Mathlib's `AddContent`), and a measure when the family is uniformly absolutely continuous with
   respect to one finite measure (item 3), in particular when `μ i ≤ m` for a finite `m`; the
   integrals of bounded measurable functions then converge too. Prove that finitely supported
   probability measures on a compact metrizable space have, along an ultrafilter, a limit law for
   the integrals of bounded functions that are continuous.
2. **Vague compactness** [Kal17]. On a locally compact, separable, metrizable space, define vague
   convergence of measures finite on compact sets by the integrals of the continuous functions with
   compact support. Prove that every sequence of measures of mass at most `1` has a subsequence that
   converges vaguely to a measure of mass at most `1`, that the masses of open sets are lower
   semicontinuous and those of compact sets upper semicontinuous along vague limits, and that vague
   convergence with convergence of the total masses is convergence in distribution.
3. **Uniform absolute continuity.** A family `𝒫` of measures is *uniformly absolutely continuous*
   with respect to a family `𝒬` when for every `ε > 0` some `δ > 0` has: `Q s ≤ δ` for every `Q ∈ 𝒬`
   implies `P s ≤ ε` for every `P ∈ 𝒫`. For one finite measure `m` in place of `𝒬`, prove the
   equivalence with the uniform integrability of the densities (Mathlib's `UnifIntegrable`), for
   families of bounded mass. Prove that uniform absolute continuity passes to finite products of
   probability measures. Prove the local form: if, on sets `A i`, `ρ i B ≤ θ i` implies `P i B ≤ η`
   for the measurable `B ⊆ A i`, then a measurable subset `B` of the box `∏ i, A i` has probability
   at most `K η + (∏ i, (θ i)⁻¹) (⊗ i, ρ i) B` under `⊗ i, P i`, with `K` the number of factors.
4. **Products with one factor replaced, and changes of measure.** For infinite products, prove that
   the relative entropy between two products that differ by one factor is that of these factors,
   that setwise convergence of one factor gives setwise convergence of the product, and that the
   product of the laws `μ i` with the factor `j` replaced by `ν j ≤ C • μ j`, one finite `C`,
   converges setwise to the product of the `μ i` as `j → ∞`. For a probability measure `Q`, a finite
   measure `R` and `r > ∫ log (dQ/dR) dQ`, prove the change of measure
   `Q^{⊗n} ≤ exp (n r) • R^{⊗n} + ζ n`, with measures `ζ n` whose masses tend to `0`.
5. **Null sets and cardinals.** Prove in ZFC, with no continuum hypothesis:
   - for a nonzero σ-finite atomless measure `μ` with measurable singletons, some injective family
     of points indexed by a well-order has a range of positive outer measure, while its initial
     segments are null;
   - for an outer regular measure on a second-countable space, some Borel subset of `(ℕ → Bool) × X`
     has null sections, such that every null set is contained in one of them;
   - on a second-countable space, some countable family of open sets determines the inequality
     `μ ≤ ν` between measures with `ν` finite and outer regular;
   - for countably many Lebesgue-null sets of tuples of real numbers, some law on `[0, 1]`, singular
     to Lebesgue measure, has products that charge none of them;
   - a countably generated space carries at most continuum many finite measures.

## Layer 1: Pointwise ergodic theorems

Let `T` preserve a probability measure `μ` (`MeasurePreserving T μ μ`).

1. **Birkhoff's theorem** [Bir31]. For an integrable real function `f`, prove that
   `birkhoffAverage ℝ T f n x` converges for almost every `x` to the conditional expectation of `f`
   given the invariant sets, and that the convergence holds in `L¹`. For a finite measure the same
   statements hold; for an ergodic `T` and a probability measure the limit is `∫ f dμ`. Extend the
   almost sure convergence to measurable `f ≥ 0` of infinite integral, with limit `∞` in the ergodic
   case.
2. **Kingman's theorem** [Kin68; Ste89]. Let `g n`, `n ≥ 1`, be measurable with `g 1⁺` integrable
   and `g (m + n) ≤ g m + g n ∘ T^m` almost everywhere. Prove that `g n / n` converges almost
   everywhere, in `[-∞, ∞)`, to an invariant function whose integral is
   `⨅ n ≥ 1, (∫ g n) / n`, and in `L¹` when this infimum is finite. For an ergodic `T` the limit is
   this constant. Birkhoff's theorem is the additive case.
3. **Ergodic Markov chains.** For a Markov kernel `κ` on a countable space with an invariant
   probability measure `π`, prove that the shift is ergodic for the law of the chain started from
   `π` if and only if the states charged by `π` form one communicating class.

Completion checks: for an i.i.d. sequence, Birkhoff's theorem is the strong law of large numbers;
Kingman's theorem applied to `n ↦ log ‖A (n - 1) ⋯ A 0‖` for a stationary sequence of matrices gives
the top Lyapunov exponent.

## Layer 2: Shannon entropy and the entropy rate

1. **Entropy on countable spaces.** Define the Shannon entropy
   `H(μ) = ∑ x, μ {x} * log (1 / μ {x})` of a law on a countable space, with values in `[0, ∞]`, the
   conditional entropy `H(Y | X)` as the mean of the entropies of the conditional laws, and prove:
   the chain rule `H(X, Y) = H(X) + H(Y | X)`; `H(Y | X) ≤ H(Y)`; strong subadditivity
   `H(X, Y, Z) + H(X) ≤ H(X, Y) + H(X, Z)`; `H ≤ log |A|` on a finite alphabet; monotonicity under
   maps; lower semicontinuity for pointwise convergence and continuity on a finite alphabet. Prove
   that `KL(μ, ν)` plus `H(μ)` is the cross-entropy `∑ x, μ {x} * log (1 / ν {x})`, `∞` included.
2. **The entropy rate.** For a stationary law `Q` on a countable alphabet, prove that
   `H(X_0, …, X_{n-1}) / n` decreases to a limit `h(Q)`, the entropy rate, and that
   `H(X_n | X_0, …, X_{n-1})` decreases to the same limit when `H(X_0) < ∞`. When `H(X_0) < ∞`,
   prove also `h(Q) = H(X_1 | X_0)` for a stationary Markov chain, and `h(Q) = H(X_0)` exactly for
   i.i.d. letters.
3. **The theorem of Shannon, McMillan and Breiman** [Bre57; Chu61; AC88]. For a stationary law on a
   countable alphabet with `H(X_0) < ∞`, prove that `-(1/n) log Q(X_0, …, X_{n-1})` converges almost
   surely and in `L¹`, to an invariant function of mean `h(Q)`; the limit is `h(Q)` for an ergodic
   law.
4. **Conditioning on the future.** For every stationary law on a countable alphabet, with no
   condition on its entropy, prove that the conditional probabilities of `X_0` given
   `X_1, …, X_m` converge almost surely to a limit `q`, and that almost surely
   `limsup (1/n) (log Q(X_0, …, X_{n-1}) - ∑ t < n, log q ∘ shift^t) ≤ 0` [AC88].

Completion checks: the entropy rate of an i.i.d. sequence is `H(X_0)`; a periodic sequence has
entropy rate `0`.

## Layer 3: Markov laws along a path

The chain rule, hitting times and communicating classes of this layer are those of the
ReinforcementLearning roadmap (Layers 1 and 2); this layer adds what a path of a chain that need not
be irreducible, and a law of order `k`, need.

1. **Finite chains, up to a stopping time.** Let `κ` be a Markov kernel on a finite space.
   - Prove that every real function on the space is `h + (u - κ u)` with `κ h = h`, and that a
     harmonic function is constant on each closed class. The chain may have several closed classes
     and any period.
   - Prove the Hoeffding bound for the additive functionals: for every function `F` of two states
     there are a harmonic function `h` and constants `b, c` such that for every initial law and
     every `s ≥ 0`, `P(s + b ≤ |∑ t < n, (F (X t) (X (t + 1)) - h (X t))|) ≤ 2 exp (-s² / (c n))`.
   - For an irreducible chain with invariant law `π`, prove that the mean hitting times `m x` of `x`
     are finite and solve `m x y + 𝟙{y = x} / π{x} = 1 + ∫ m x dκ y`, and that the mean number of
     visits to `x` before a stopping time `τ` of finite mean is
     `π{x} (E[τ] + E[m x (X τ)] - E[m x (X 0)])`, so at most `π{x} (E[τ] + max_y m x y)`.
2. **The class in which the path ends.** For a finite chain and every initial law, prove that
   almost surely the states visited infinitely often form one closed communicating class, that the
   frequencies of the transitions `(X t, X (t + 1))` before `n` converge to those of the unique
   invariant law carried by that class, and that, with the function `h` of item 1, the probabilities
   `P(|(1/n) ∑ t < n, (F (X t) (X (t + 1)) - h (X t))| ≥ ε)` have a finite sum over `n` for every
   `ε > 0`. LMLExplore's convergence for an irreducible chain on a
   countable space (`Probability/MarkovChain/TransitionFrequency.lean`) is the case of one class.
3. **Words.** For a law `P` of sequences on a countable alphabet, define the probability
   `P(x_0, …, x_{n-1})` of the first `n` letters (`wordProb P n`). Prove the change of measure
   between two laws through the ratio of these probabilities at a fixed time and at a stopping time,
   as an inequality without absolute continuity and as an equality with it.
4. **Markov laws of order `k`.** Define a law of sequences to be Markov of order `k` with kernel
   `κ : Kernel (Fin k → A) A` when the conditional law of `X_{n+k}` given the past is `κ` at the
   last `k` letters, for every `n`; the law of the first `k` letters is free. Prove existence and
   uniqueness for a given law of the first `k` letters, the product formula for the probability of a
   word, that a law of order `k` is of order `k'` for `k' ≥ k`, and that the sequence of the words
   of length `k` is a Markov chain (order `1`), so that items 1 and 2 apply to every order on a
   finite alphabet.
5. **Hidden Markov laws.** Define the law of the observations of a hidden Markov model from an
   initial law, a transition kernel on the hidden states and an emission kernel, on arbitrary
   measurable spaces, with the formula for the joint density of the first `n` observations by the
   forward recursion.
6. **Likelihoods along a stationary sequence.** For a stationary ergodic law `Q` on a countable
   alphabet and a kernel `κ` of order `k`, let the cross-entropy of `κ` be
   `c_Q(κ) = E_Q[log (1 / κ(X_k | X_0, …, X_{k-1}))]`. Prove `c_Q(κ) = H_Q(X_k | X_0, …, X_{k-1}) +
   E_Q[KL(Q(X_k ∈ · | X_0, …, X_{k-1}), κ(· | X_0, …, X_{k-1}))]`, and that almost surely
   `-(1/n) log P(X_0, …, X_{n-1})` converges to `c_Q(κ)` for every Markov law `P` of order `k` and
   kernel `κ` that charges the first `k` letters; on a finite alphabet, for all these laws at once,
   the kernels included, with one null set. When `H(X_0) < ∞`, prove that
   `H_Q(X_k | X_0, …, X_{k-1}) = h(Q)` if and only if `Q` is a Markov law of order `k`.

## Layer 4: Sums of independent variables

1. **Chernoff's theorem on a closed half-line** [Che52; DZ98]. For i.i.d. variables
   `X i` with values in `(-∞, ∞]` and no condition on the moments, prove `(1/t) log P(∑ i < t, X i ≤
   0) → log ⨅ s ≥ 0, E[exp (-s X)]`, with `exp (-s ∞) = 0` for every `s ≥ 0`. State it for products
   of i.i.d. variables in `(0, ∞]` too: the exponent of `P(∏ i < t, Y i ≤ 1)` is
   `-log ⨅ s ≥ 0, E[Y^{-s}]`. Cramér's theorem at a level (Identification 8.3) has the levels away
   from the mean; here the level `0` may be the mean, an atom or the end of the support. Give the
   calculus of the exponential rates `(1/t) log (x t)` in `EReal` of sequences with values in
   `[0, ∞]`: powers, constants, factors of rate `0`, and the equivalence of a limit with exponential
   bounds, infinite rates included.
2. **The cycle lemma and running minima.** Prove that a finite sequence whose sum is at most `0`
   has a cyclic rotation whose partial sums are all at most `0` (and the same for products at most
   `1`), and deduce `P(∑ i < t, X i ≤ 0) ≤ t P(∀ n ≤ t, ∑ i < n, X i ≤ 0)` for i.i.d. variables, so
   that the two events have the same exponent.
3. **The supremum of a random walk** [KW56]. For i.i.d. increments with `E[X⁺] < E[X⁻] ≤ ∞` and
   `E[(X⁺)^{r+1}] < ∞`, `r > 0`, prove that `sup_n ∑ i < n, X i` has a finite moment of order `r`.
   The case `r = 1` gives an integrable supremum when the positive part is square integrable.
4. **The law of the iterated logarithm** [HW41]. For i.i.d. square integrable real variables of
   standard deviation `σ`, prove that almost surely
   `limsup (∑ i < n, (X i - E X)) / √(2 n log log n) = σ`, both halves.
5. **Small balls and Lindeberg's comparison.**
   - Prove Esseen's inequality [Ess66]: `sup_x P(|X - x| ≤ a) ≤ C a ∫_{|u| ≤ 1/a} |φ_X(u)| du` for
     every law, with an absolute constant, and deduce that for independent variables bounded by `b`
     whose sum has variance `V > 0`, `sup_x P(|∑ X i - x| ≤ a) ≤ C (a + b) / √V`, with an absolute
     constant.
   - Let `B` be a real Brownian motion and `v b` the probability that `|B|` exceeds `b` before the
     time `1`. Prove that a martingale with increments bounded by `c` and predictable conditional
     variances of sum at most `1` leaves `[-b, b]` with probability at most `v b + ε c`, and at
     least `v b - ε c` when the sum is `1`, with `ε c → 0` as `c → 0` uniformly over the
     martingales. The proof replaces one increment at a time by a Gaussian one
     (`TauCeti.Probability.abs_integral_sub_integral_le`) in a smoothed exit probability. Prove the
     Markov property of the exit probabilities of `B` at a fixed time, and that the maximum of `|B|`
     over `[0, 1]` has no atom.
6. **Partial sums of powers and exponentials.** For a sequence `a n = O(n^r)`, `r > -1`, prove
   `∑ i < n, a i = O(n^{r+1})`; prove the comparisons of `∑ j, (x + j)^{-q}` and
   `∑ j, exp (-c (x + j))` with the integrals, for `q > 1` and `c > 0`.

Completion check: for `X = ±1` with probability `1/2`, item 1 gives the exponent `0`, item 2 the
probability of a ballot sequence up to the factor `t`, and item 4 the constant `1`.

## Layer 5: Gaussian vectors and the central limit theorem for vectors

1. **The central limit theorem for vectors** [Bil95]. For i.i.d. square integrable
   variables in a finite-dimensional real inner product space, prove that
   `(∑ i < n, (X i - E X)) / √n` converges in distribution to the centered Gaussian law with the
   covariance of `X`, possibly degenerate, from Mathlib's theorem on the line and
   `tendstoInDistribution_iff_tendstoInDistribution_inner`. For square integrable functions `f i`,
   `i` in a finite type, define the Gaussian vector `Z` with `Cov(Z i, Z j) = Cov_Q(f i, f j)`;
   prove that `Z i = Z j` almost surely exactly when `f i - f j` is `Q`-almost surely constant, that
   the limit of the normalized sums of `f` is `Z`, and give the covariance of the multinomial law of
   a random letter.
2. **Means along convergence in distribution.** Prove that uniform integrability and convergence in
   distribution give convergence of the means, that without it `E|X| ≤ liminf E|X n|`, and the
   one-sided versions that need the uniform integrability of one tail only.
3. **Maxima of Gaussian vectors.** For a centered Gaussian vector, prove that the maximum of the
   coordinates has a Gaussian law if and only if the coordinates are almost surely equal, that its
   mean is then `0` and positive otherwise, and for two coordinates the mean `s / √(2π)`, with `s²`
   the variance of their difference. More generally, if `Y` and `Z` are jointly Gaussian with the
   same mean, and some Gaussian variable of any mean is almost surely at least both, prove `Y = Z`
   almost surely.
4. **Densities of Gaussian laws in finite dimension.** Prove, uniformly over all Gaussian laws of
   `ℝ^d` with an invertible covariance of smallest eigenvalue `λ` and unit eigenvector `u`, that the
   density at `x` is at most `(2πλ)^{-d/2} exp (-⟪u, x - m⟫² / (2λ))`, `m` the mean, and that a
   Gaussian law with a singular covariance is carried by an affine hyperplane.
5. **Log-concavity.** Prove the Prékopa–Leindler inequality for the Gaussian measures of a
   finite-dimensional space, from Tau Ceti's for Lebesgue measure, and that the Gaussian measure of
   the sections of a convex set is a log-concave function of the section.
6. **Gaussian convolutions and Tweedie's formula.** For a law `π` on `ℝ` and `σ > 0`, let
   `m = π * N(0, σ²)`. Prove that `m` has a smooth positive density `f`, that the posterior mean of
   a parameter of law `π` given an observation `x` is `x + σ² (log f)'(x)` and the posterior
   variance `σ² + σ⁴ (log f)''(x)`, and that `f` is log-concave if and only if the posterior
   variance is at most `σ²` at every `x`, in particular when `π` is log-concave. For certified
   numerical values of the Gaussian distribution function, prove that the partial sums of the series
   of `∫_0^x exp (-a u²) du` are alternately upper and lower bounds.
7. **Standard vectors of a Euclidean space.** For the standard Gaussian law of `ℝ^d`, prove
   integration by parts in a direction, that `k ≤ d` independent vectors are almost surely linearly
   independent, that the mass of the points at distance at most `ε` of a line is at most
   `C_d ε^{d-1}` for `d ≥ 2`, and that `k` independent standard vectors of the orthogonal complement
   of `m` other independent standard vectors are, for `d → ∞`, close in total variation to `k`
   independent standard vectors of `ℝ^d`.

## Layer 6: Regular variation and heavy tails

1. **Regularly varying functions** [BGT87]. Define a measurable function `f`, eventually
   positive along a filter, to be regularly varying of index `ρ` at `∞` (and at `0⁺`) when
   `f (t x) / f x → t^ρ` for every `t > 0`. Prove:
   - the uniform convergence theorem, on compact sets of `t` in `(0, ∞)`;
   - the representation theorem and Potter's bounds;
   - Karamata's theorem for `∫_0^x` and `∫_x^∞` of `t^p f t`, with its converse, and Karamata's
     theorem for Laplace–Stieltjes transforms at `0⁺` and `∞`, in both directions.
2. **Heavy-tailed laws.** Prove the tail of Student's laws with `ν` degrees of freedom,
   `P(X > x) ~ c x^{-ν}`. Define the horseshoe law of scale `τ`, the mixture of the laws
   `N(0, τ² λ²)` for `λ` half-Cauchy [CPS10], and prove the formula for its density with the
   exponential integral, for the scale `1` its bounds `2c / (x² + 2) ≤ h(x) ≤ 2c / x²` with
   `c = (2π³)^{-1/2}`, and that it is regularly varying of index `-2` at `∞`.
3. **Functions of real variables.** Prove that a locally Lipschitz function on an interval whose
   derivative is bounded by `L` almost everywhere is `L`-Lipschitz, and that the minimizers of
   convex functions on `ℝ` that converge pointwise to a convex function with a unique minimizer
   converge to it. For a finite measure on `ℝ` with a density equivalent to `c |x|^p` at `0`,
   `p > -1`, prove that the mass of `[-ε, ε]` is equivalent to `2c ε^{p+1} / (p + 1)`. Prove that a
   function monotone on a measurable set, and equal to a measurable function outside of it, is
   measurable; and that a function of class `C²` at every point of a compact set `K` of a normed
   space is, on the convex subsets of `K`, Lipschitz and equal to its first-order expansion up to
   `C ‖y - x‖²`, with one constant.

## Layer 7: Adapted sequences and their conditional laws

1. **Conditional laws of an adapted sequence.** Let `X n` be `ℱ (n + 1)`-measurable, `ℱ` any
   filtration, with values in a standard Borel space. Define the conditional laws `G n` of `X n`
   given `ℱ n` as random measures (`HasCondLaws`), and prove the integration rule
   `E[F(X n)] = E[∫ F dG n]` for functions `F` of the past and of the observation, uniqueness, the
   change of filtration, and the case of the filtration generated by `X`, where they are the values
   of Mathlib's `condDistrib` at the past.
2. **Ville and Freedman for random sets.** If `f n` are `[0, ∞]`-valued functions of the past at `n`
   and of an observation with `∫ f n dG n ≤ 1` almost surely, prove that `∏ i ∈ [m, n), f i (X i)`
   is a supermartingale after `m`, hence Ville's inequality after any time `m`, conditionally on the
   past at `m`. Deduce, for a random set `B` known at the time `m`, the exponential inequality for
   the number of observations in `B` minus the sum of its conditional probabilities, and Freedman's
   inequality with the observed variance [Fre75].
3. **The empirical distribution function.** For a real sequence adapted to `ℱ`, define the empirical
   distribution function `F̂_t` and the average `F̄_t` of the conditional distribution functions.
   Prove that both are right-continuous with left limits, that the suprema over `v ∈ ℝ` of the
   differences are suprema over a countable set and are measurable, and that some `k - 1` points,
   measurable functions of `F̄_t`, cut the line into open intervals of mass at most `1/k` under
   `F̄_t`. Prove that a probability measure on the line is a measurable function of its distribution
   function at the rationals, and that at most `M` sets of measure at least `β` meet the requirement
   that every interval of measure larger than `β + 1/M` contains one of them.
4. **Choosing the observations** [Kuh53]. Let the conditional laws take their values in a family
   `γ y`, `y` in a standard Borel space, with `y` chosen from the past and from auxiliary variables.
   Prove that for every nonnegative function of the choices and observations of `n` rounds, some
   deterministic measurable choice from the observations does at least as well as the randomized
   one. Prove that a sequence equal to an i.i.d. sequence until a stopping time and to another one
   after it is i.i.d. when the two sequences are independent and have the same law.
5. **Uniform ranks.** Prove that the first `t` terms of an i.i.d. sequence with an atomless law on
   `ℝ` have uniformly random ranks for every `t`, and that two laws of sequences with this property
   agree on the σ-algebra of the ranks.
6. **Empirical moments.** Define the empirical mean and the empirical central moments of a real
   sequence, and prove their strong laws for pairwise independent bounded variables with the same
   law, from Mathlib's strong law.
7. **Random times on sequences of independent variables.** For the filtration of the coordinates
   under `Measure.infinitePi`, prove that waiting for `n` terms and then applying to the next ones a
   stopping time chosen from the first `n` is a stopping time, with the Markov property at the time
   `n` for functions chosen from the first `n` terms, and that an event of the first `n` terms that
   is almost sure for an i.i.d. law contains the words of atoms of this law. For a random time `T`
   with values in `ℕ∞`, prove that its mean is `∑ k, P(T > k)`; that
   `P(T > s + m) ≤ q P(T > s)` for all `s`, with `q < 1`, bounds the mean of `T` by
   `∑ t < s, P(T > t) + m P(T > s) / (1 - q)`; and that a mean larger than `n / ε` gives a time `k`
   with `P(T > k) > 0` and `P(T ≤ k + n | T > k) ≤ ε`. For measurable `φ k` with values in `[0, 1]`,
   prove that one event has probability zero under every measure with `∑ k, ∫ φ k < ∞`, and
   probability at least `limsup ∫ φ k` under every probability measure.

Completion checks: when `F̄_t` is the common distribution function of i.i.d. observations, item 3
gives the usual empirical process; the randomized choice of item 4 with a single choice `y` gives
the observations of a fixed law.

## References

- [AC88] P. H. Algoet and T. M. Cover, *A sandwich proof of the Shannon–McMillan–Breiman theorem*,
  Ann. Probab. 16 (1988).
- [BGT87] N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular Variation*, Cambridge University
  Press (1987).
- [Bil95] P. Billingsley, *Probability and Measure*, 3rd ed., Wiley (1995).
- [Bir31] G. D. Birkhoff, *Proof of the ergodic theorem*, Proc. Nat. Acad. Sci. 17 (1931).
- [Bre57] L. Breiman, *The individual ergodic theorem of information theory*, Ann. Math. Statist. 28
  (1957).
- [Che52] H. Chernoff, *A measure of asymptotic efficiency for tests of a hypothesis based on the
  sum of observations*, Ann. Math. Statist. 23 (1952).
- [Chu61] K. L. Chung, *A note on the ergodic theorem of information theory*, Ann. Math. Statist. 32
  (1961).
- [CPS10] C. M. Carvalho, N. G. Polson and J. G. Scott, *The horseshoe estimator for sparse
  signals*, Biometrika 97 (2010).
- [DZ98] A. Dembo and O. Zeitouni, *Large Deviations Techniques and Applications*, 2nd ed., Springer
  (1998).
- [Ess66] C.-G. Esseen, *On the Kolmogorov–Rogozin inequality for the concentration function*,
  Z. Wahrscheinlichkeitstheorie verw. Gebiete 5 (1966).
- [EVR26] *Answers to open questions in e-values and anytime-valid inference*, the notes and the
  Lean library `EValuesResearch` of github.com/RemyDegenne/evalues_research, 2026; written and
  refereed by AI agents. The EValues roadmap cites it in full. Its proofs of the items above that
  they need are a source for the Lean code; the targets are those of the literature.
- [Fre75] D. A. Freedman, *On tail probabilities for martingales*, Ann. Probab. 3 (1975).
- [HW41] P. Hartman and A. Wintner, *On the law of the iterated logarithm*, Amer. J. Math. 63
  (1941).
- [Kal17] O. Kallenberg, *Random Measures, Theory and Applications*, Springer (2017).
- [Kin68] J. F. C. Kingman, *The ergodic theory of subadditive stochastic processes*, J. Roy.
  Statist. Soc. Ser. B 30 (1968).
- [Kuh53] H. W. Kuhn, *Extensive games and the problem of information*, in Contributions to the
  Theory of Games II, Princeton University Press (1953).
- [KW56] J. Kiefer and J. Wolfowitz, *On the characteristics of the general queueing process, with
  applications to random walk*, Ann. Math. Statist. 27 (1956).
- [Ste89] J. M. Steele, *Kingman's subadditive ergodic theorem*, Ann. Inst. H. Poincaré Probab.
  Statist. 25 (1989).
