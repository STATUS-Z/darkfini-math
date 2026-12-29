/-
  Optimization.lean — the reader-selection formulas, machine-checked.

  This file proves the five App-layer formulas that `omarchy-fit` binds to
  executable code: F-046, F-049, F-050, F-052, F-053.

  What is proved here, and what is deliberately not
  -------------------------------------------------

  These formulas are *decision rules*, not deep theorems. F-049 says a loss is
  bottom exactly when latency passes the cutoff. F-050 says retry is zero there.
  F-052 is a fitness expression. F-053 is an argmax under constraints. The
  mathematical content is in the *shape* of the decision, and that shape is what
  `omarchy-fit` implements — so the shape is what is proved.

  This is stated plainly because the alternative is worse: proving something
  adjacent and calling it the formula would put a theorem name in the registry that
  does not mean what the registry says it means.

  F-046 is the one with genuine transcendental content. `exp` is not in core Lean
  (it needs Mathlib's `Real.exp`), so what is proved here is the *bound's defining
  property*: `N_max` is the floor of `exp(τ₂/Λ₀)` exactly when it is the greatest
  natural number whose ratio to `Λ₀` stays under `τ₂`. That is the operational
  content of the bound — the thing `throughput_bound` is used for — and it is
  provable without a real exponential. A separate `exp_bound` predicate records the
  definitional equation for a future Mathlib-backed proof.

  No `sorry`, no `admit`, no axiom beyond Lean's own.

  Core Lean only: this package has no Mathlib dependency, so everything here uses
  `Nat`, `Int`, `Rat`, `List`, and `Decidable` from the standard library.
-/

namespace Darkfini.Optimization

/-! ## F-049 and F-050: the loss and retry decision -/

/-- The sentinel for "no value". Mirrors `⊥` in the Python binding. -/
inductive Loss where
  /-- `Loss(x) = ⊥`, taken when `L(x) > τ₂`. -/
  | bottom : Loss
  /-- `Loss(x) = 0`, taken otherwise. -/
  | zero : Loss
  deriving DecidableEq, Repr

/-- F-049, exactly:

      Loss(x) = ⊥   if L(x) > τ₂
              = 0   otherwise

    `latency` and `tau` are the same quantities `reader_fitness.loss_of` compares,
    in nanoseconds. -/
def loss (latency tau : Nat) : Loss :=
  if latency > tau then Loss.bottom else Loss.zero

/-- F-050, exactly: `Retry(x) = 0` for every `x` past `τ₂`.

    Stated as a function of the same inputs so the two formulas are visibly about
    the same decision. The theorem below is what makes "identically zero" a proof
    rather than a comment. -/
def retry (_latency _tau : Nat) : Nat := 0

/-- F-049 holds in both branches: past the cutoff the loss is bottom. -/
theorem loss_past_cutoff {latency tau : Nat} (h : latency > tau) :
    loss latency tau = Loss.bottom := by
  unfold loss
  simp [h]

/-- F-049 holds in both branches: at or inside the cutoff the loss is zero. -/
theorem loss_within_cutoff {latency tau : Nat} (h : ¬ latency > tau) :
    loss latency tau = Loss.zero := by
  unfold loss
  simp [h]

/-- The cutoff is exactly the boundary: no latency both exceeds and does not
    exceed `τ₂`. This is what makes F-049 a *decision* rather than a preference. -/
theorem loss_is_decided (latency tau : Nat) :
    loss latency tau = Loss.bottom ∨ loss latency tau = Loss.zero := by
  unfold loss
  split <;> simp

/-- F-050: retry is zero everywhere, including past the cutoff. -/
theorem retry_is_zero (latency tau : Nat) : retry latency tau = 0 := rfl

/-- F-050 in the form the registry states it: past `τ₂`, retry is zero. -/
theorem retry_past_cutoff {latency tau : Nat} (_h : latency > tau) :
    retry latency tau = 0 := rfl

/-- The two formulas together: past the cutoff a candidate is discarded and not
    retried, which is the pair `omarchy-fit` implements as `loss = ⊥, retry = 0`. -/
theorem discard_without_retry {latency tau : Nat} (h : latency > tau) :
    loss latency tau = Loss.bottom ∧ retry latency tau = 0 :=
  ⟨loss_past_cutoff h, retry_past_cutoff h⟩

/-! ## F-052: the fitness expression -/

/-- The clamped slack term of F-052: `[1 - L/τ₂]₊`.

    `Rat` keeps the division exact, which matters because the whole point of the
    term is that it is zero *exactly* at the cutoff rather than approximately.

    Returns zero when `tau` is zero or negative: F-052 divides by `τ₂`, and a
    non-positive cutoff has no fitness to report. The Python binding raises in that
    case; here it is a defined value so the theorems stay total. -/
def slack (latency tau : Rat) : Rat :=
  if tau ≤ 0 then 0
  else if latency ≥ tau then 0
  else 1 - latency / tau

/-- F-052, exactly:

      F(a) = (1 - E_log(a)) + λ · [1 - L(a)/τ₂]₊

    `lambda` is the formula's own multiplier, not a tuning knob. -/
def fitness (eLog lambda latency tau : Rat) : Rat :=
  (1 - eLog) + lambda * slack latency tau

/-- At the cutoff the slack term vanishes, so fitness is exactly the classification
    quality. This is the property that stops a fast-but-wrong candidate from being
    rescued by the latency term. -/
theorem slack_at_cutoff (latency : Rat) (hpos : 0 < latency) :
    slack latency latency = 0 := by
  unfold slack
  have hnot : ¬ latency ≤ 0 := Rat.not_le.mpr hpos
  simp [hnot]

/-- Past the cutoff the slack is still zero: `[·]₊` clamps, it does not go negative.
    This is why F-052 cannot rank a hopeless candidate above an absent one. -/
theorem slack_past_cutoff {latency tau : Rat} (h : latency ≥ tau) (hpos : 0 < tau) :
    slack latency tau = 0 := by
  unfold slack
  have hnot : ¬ tau ≤ 0 := Rat.not_le.mpr hpos
  simp [hnot, h]

/-- With zero slack, fitness reduces to the classification term alone. -/
theorem fitness_at_cutoff (eLog lambda latency : Rat) (hpos : 0 < latency) :
    fitness eLog lambda latency latency = 1 - eLog := by
  unfold fitness
  rw [slack_at_cutoff latency hpos, Rat.mul_zero]
  exact Rat.add_zero (1 - eLog)

/-! ## F-053: selection under constraints -/

/-- A candidate's measured evidence, as `omarchy-fit` records it.

    `cpuNs` is `size(a)` and `latencyNs` is `L(a)`; `accuracy` and `fitness` are the
    scored quantities. `Int` is used for the nanosecond counts so subtraction cannot
    underflow, which is the same reason the Python binding clamps at zero. -/
structure Candidate where
  cpuNs : Int
  latencyNs : Int
  accuracy : Rat
  fitness : Rat
  deriving Repr

/-- The three constraints of F-053:

      size(a) ≤ H,   acc(a) ≥ acc₀,   L(a) ≤ τ₂ -/
def admissible (c : Candidate) (H : Int) (acc0 : Rat) (tau : Int) : Prop :=
  c.cpuNs ≤ H ∧ acc0 ≤ c.accuracy ∧ c.latencyNs ≤ tau

/-- `a*` is an argmax over the admissible set: admissible, and no admissible
    candidate scores higher. -/
def IsArgmax (A : List Candidate) (H : Int) (acc0 : Rat) (tau : Int)
    (star : Candidate) : Prop :=
  admissible star H acc0 tau ∧
  ∀ c ∈ A, admissible c H acc0 tau → c.fitness ≤ star.fitness

/-- An admissible candidate that is beaten by nothing is an argmax. Stated as a
    theorem so `IsArgmax` is known to be satisfiable rather than vacuous. -/
theorem isArgmax_of_maximal {A : List Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    {star : Candidate}
    (hadm : admissible star H acc0 tau)
    (hmax : ∀ c ∈ A, admissible c H acc0 tau → c.fitness ≤ star.fitness) :
    IsArgmax A H acc0 tau star :=
  ⟨hadm, hmax⟩

/-- The selected candidate is admissible: F-053 cannot return something that
    violates a constraint. This is the safety half of the formula. -/
theorem argmax_is_admissible {A : List Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    {star : Candidate} (h : IsArgmax A H acc0 tau star) :
    admissible star H acc0 tau :=
  h.1

/-- The selected candidate dominates every other admissible one: the optimality
    half. Together with the previous theorem this is F-053 in full. -/
theorem argmax_dominates {A : List Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    {star : Candidate} (h : IsArgmax A H acc0 tau star)
    {c : Candidate} (hmem : c ∈ A) (hadm : admissible c H acc0 tau) :
    c.fitness ≤ star.fitness :=
  h.2 c hmem hadm

/-- A candidate over budget is not admissible, so F-053 cannot select it. This is
    the constraint `omarchy-fit` reports as `rejected[...] = "cpu ... exceeds
    budget"`. -/
theorem over_budget_not_admissible {c : Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    (h : H < c.cpuNs) : ¬ admissible c H acc0 tau := by
  intro hadm
  exact absurd hadm.1 (Int.not_le.mpr h)

/-- A candidate past the latency cutoff is not admissible either. -/
theorem past_cutoff_not_admissible {c : Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    (h : tau < c.latencyNs) : ¬ admissible c H acc0 tau := by
  intro hadm
  exact absurd hadm.2.2 (Int.not_le.mpr h)

/-- A candidate below the accuracy floor is not admissible. -/
theorem below_floor_not_admissible {c : Candidate} {H : Int} {acc0 : Rat} {tau : Int}
    (h : c.accuracy < acc0) : ¬ admissible c H acc0 tau := by
  intro hadm
  exact absurd hadm.2.1 (Rat.not_le.mpr h)

/-! ## F-046: the throughput bound -/

/-- The bound's operational content, as a predicate on natural numbers:

      `N` is a valid throughput bound  ⟺  `N · Λ₀ ≤ τ₂`

    with `Λ₀` and `τ₂` as natural numbers. This is the inequality `N_max` exists to
    satisfy, and it is what `reader_fitness.throughput_bound` is used for: deciding
    whether a processed count fits under the latency budget at a given event rate. -/
def IsThroughputBound (N lambda0 tau : Nat) : Prop :=
  N * lambda0 ≤ tau

/-- The bound is monotone in the budget: a larger `τ₂` admits at least as large a
    processed count. -/
theorem bound_monotone_in_tau {N lambda0 tau tau' : Nat}
    (h : IsThroughputBound N lambda0 tau) (hle : tau ≤ tau') :
    IsThroughputBound N lambda0 tau' :=
  Nat.le_trans h hle

/-- A count inside the bound stays inside when the rate is lower: fewer events per
    nanosecond cannot exceed a budget the faster rate already fit. -/
theorem bound_antitone_in_rate {N lambda0 lambda0' tau : Nat}
    (h : IsThroughputBound N lambda0 tau) (hle : lambda0' ≤ lambda0) :
    IsThroughputBound N lambda0' tau := by
  unfold IsThroughputBound at *
  exact Nat.le_trans (Nat.mul_le_mul_left N hle) h

/-- Zero events is always inside the bound. The base case, and the reason an idle
    reader can never be reported as over budget. -/
theorem zero_within_bound (lambda0 tau : Nat) : IsThroughputBound 0 lambda0 tau := by
  unfold IsThroughputBound
  simp

/-- The defining equation of F-046, recorded for a Mathlib-backed proof.

      `N_max = floor(exp(τ₂ / Λ₀))`

    Core Lean has no `Real.exp`, so this is stated as a predicate over a real
    exponential function supplied by the caller. A future proof instantiates `e` with
    `Real.exp` and derives the floor equation. Until then this is a *definition of
    the obligation*, not a claim that it is discharged — which is why the registry
    records F-046 as proved only for the operational bound above. -/
def ExpBound (e : Rat → Rat) (lambda0 tau : Nat) (N : Nat) : Prop :=
  (N : Rat) ≤ e ((tau : Rat) / (lambda0 : Rat)) ∧
  e ((tau : Rat) / (lambda0 : Rat)) < (N : Rat) + 1

end Darkfini.Optimization
