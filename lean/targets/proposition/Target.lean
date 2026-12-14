import Mathlib

/-- The K-Fibonacci recurrence with integer coefficient K. -/
def question434Fib (K : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => K * question434Fib K (n + 1) + question434Fib K n

/-- The least positive return of the residue pair of consecutive terms. -/
noncomputable def question434Period (K : ℤ) (m : ℕ) : ℕ :=
  sInf {n : ℕ | 0 < n ∧ question434Fib K n % (m : ℤ) = 0 ∧
    question434Fib K (n + 1) % (m : ℤ) = 1 % (m : ℤ)}

/-- The least positive index at which the term is zero modulo m. -/
noncomputable def question434Rank (K : ℤ) (m : ℕ) : ℕ :=
  sInf {n : ℕ | 0 < n ∧ question434Fib K n % (m : ℤ) = 0}

/-- The number of zeros in the half-open interval of indices of one period. -/
noncomputable def question434ZeroCount (K : ℤ) (m : ℕ) : ℕ :=
  ((Finset.range (question434Period K m)).filter
    (fun n => question434Fib K n % (m : ℤ) = 0)).card

/-- Exact classification for Benfield and Lippard, arXiv:2407.20048v2,
    Question 4.34, for the unique decomposition m = 2^e * u with u odd. -/
def wishpool_target_prop : Prop :=
  ∀ (K : ℤ) (e u : ℕ), Even K → 2 ≤ e → Odd u →
    let m : ℕ := 2 ^ e * u
    let c := e + 1 - padicValNat 2 (Nat.gcd (2 ^ e) K.natAbs)
    2 ∣ question434Rank K m ∧
      question434ZeroCount K m =
        (if max c (padicValNat 2 (question434Rank K u)) < padicValNat 2 (question434Period K u)
          then 2 else 1) ∧
      ((question434ZeroCount K m = 1 ∧ ¬ (4 ∣ question434Period K m)) ↔
        (2 ^ e : ℤ) ∣ K ∧ ¬ (4 ∣ question434Period K u))
