import Game.Metadata

World "HelloWorld"
Level 4

Title "Let Values"

Introduction "
This level shows that hints can depend on the value of a definition:
a hint only appears if you define `A` with the right value.
"

Statement (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A := 5
  Hint "Good choice of `A`! Now provide it as a witness."
  refine ⟨A, ?_⟩
  Hint "Now apply `{h}` to `A`."
  exact h A

Conclusion "Done!"

NewTactic «let» refine exact
