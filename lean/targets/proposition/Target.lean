import Mathlib.Data.Nat.PrimeFin
import Mathlib.Order.Lattice.Nat
import Mathlib.Logic.Function.Iterate

def distinctPrimeCount (n : ℕ) : ℕ := n.primeFactors.card

noncomputable def matchingSuccessor (n : ℕ) : ℕ :=
  sInf {m : ℕ | n < m ∧ distinctPrimeCount m = distinctPrimeCount n}

noncomputable def matchingMove (n : ℕ) : ℕ :=
  n + matchingSuccessor n

def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 1 < n ∧ ¬ Nat.Prime n ∧
    ∀ i : ℕ, 2 ≤ distinctPrimeCount (matchingMove^[i] n)
