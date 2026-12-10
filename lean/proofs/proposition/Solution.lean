-- trureturing-ref: 2882afff00aba75d4fbf75339d3ca237942c4588
import Target
import D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation

/-!
trureturing proves `result : ¬ claim` in `D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation`
at the pinned commit: at row 767 the Rule 30 support has 763 cells and the Rule 22 support has 768,
so the difference is -5 although 767 is not of the form `2 ^ k - 1`. The upstream `row`, `g30`,
`g22`, `supportCard`, `eps` and `claim` have the same equations as the topic's definitions. The
two recursive row functions are identified by induction on the time step through their equation
lemmas, which gives equal support counts; the remaining comparison is by unfolding.
-/

theorem Rule30Bridge.row_eq (g : Bool → Bool → Bool → Bool) (m : ℕ) (r : ℤ) :
    rule30Rule22Row g m r =
      D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.row g m r := by
  induction m generalizing r with
  | zero =>
    first
    | rfl
    | simp only [rule30Rule22Row, D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.row]
  | succ m ih =>
    simp only [rule30Rule22Row, D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.row, ih]
    try rfl

theorem Rule30Bridge.supportCard_eq (g : Bool → Bool → Bool → Bool) (m : ℕ) :
    rule30Rule22SupportCard g m =
      D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.supportCard g m := by
  show Set.ncard {r : ℤ | rule30Rule22Row g m r = true} =
    Set.ncard {r : ℤ | D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.row g m r = true}
  simp only [Rule30Bridge.row_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation.result
  intro m hm
  have e := h m hm
  rw [rule30Rule22Eps, Rule30Bridge.supportCard_eq, Rule30Bridge.supportCard_eq] at e
  exact e
