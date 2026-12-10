import Mathlib

/-- Single-seed evolution at every integer site. -/
def rule30Rule22Row (g : Bool → Bool → Bool → Bool) : ℕ → ℤ → Bool
  | 0, r => decide (r = 0)
  | m + 1, r => g (rule30Rule22Row g m (r - 1)) (rule30Rule22Row g m r)
      (rule30Rule22Row g m (r + 1))

/-- The Boolean rules in Proposition 1 and equation (1). -/
def rule30Rule22G30 (a b c : Bool) : Bool := a ^^ b ^^ c ^^ (b && c)

def rule30Rule22G22 (a b c : Bool) : Bool := a ^^ b ^^ c ^^ (a && b && c)

/-- Count active cells over the full row in Definition 2. -/
noncomputable def rule30Rule22SupportCard (g : Bool → Bool → Bool → Bool) (m : ℕ) : ℕ :=
  Set.ncard {r : ℤ | rule30Rule22Row g m r = true}

/-- The signed difference in equation (11). -/
noncomputable def rule30Rule22Eps (m : ℕ) : ℤ :=
  (rule30Rule22SupportCard rule30Rule22G30 m : ℤ) -
    (rule30Rule22SupportCard rule30Rule22G22 m : ℤ)

/-- Does the nonpositivity pattern in Remark 3 hold at every positive time? -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m → (rule30Rule22Eps m ≤ 0 ↔ ∃ k : ℕ, 1 ≤ k ∧ m = 2 ^ k - 1)
