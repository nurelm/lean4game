import GameApi
import GameServer.CheckProof.FindHints

open Lean Elab Meta Tactic GameServer

Game "Test"
World "HintValues"
Level 1

Statement (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 5
  Hint "good choice"
  refine ⟨A, ?_⟩
  Hint "good choice, stage 2"
  exact h A

elab "checkHints" : tactic => do
  let hints ← findHints (← getMainGoal) (← getCurLevel)
  if hints.isEmpty then
    logInfo "no hints"
  else
    for hint in hints do
      logInfo hint.text

/-- info: good choice -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 5
  checkHints
  exact ⟨A, h A⟩

/-- info: no hints -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 4
  checkHints
  exact ⟨A, h A⟩

/-- info: good choice, stage 2 -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 5
  refine ⟨A, ?_⟩
  checkHints
  exact h A

/-- info: no hints -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 4
  refine ⟨A, ?_⟩
  checkHints
  exact h A

/-- info: no hints -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  have A : Nat := 5
  checkHints
  exact ⟨A, h A⟩

/-- info: no hints -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  let A : Nat := 3 + 2
  checkHints
  exact ⟨A, h A⟩

Game "Test"
World "HintValues"
Level 2

Statement (s : Nat → Nat → Nat) (f : Nat → Nat) (P : (Nat → Nat) → Prop) (h : ∀ k : Nat → Nat, P k) : ∃ g : Nat → Nat, P g := by
  let c : Nat → Nat := fun a ↦ s (f a) a
  Hint "good function"
  refine ⟨c, ?_⟩
  Hint "good function, stage 2"
  exact h c

/-- info: good function -/
#guard_msgs in
example (t : Nat → Nat → Nat) (g : Nat → Nat) (P : (Nat → Nat) → Prop) (h : ∀ k : Nat → Nat, P k) : ∃ r : Nat → Nat, P r := by
  let d : Nat → Nat := fun a ↦ t (g a) a
  checkHints
  exact ⟨d, h d⟩

/-- info: good function, stage 2 -/
#guard_msgs in
example (t : Nat → Nat → Nat) (g : Nat → Nat) (P : (Nat → Nat) → Prop) (h : ∀ k : Nat → Nat, P k) : ∃ r : Nat → Nat, P r := by
  let d : Nat → Nat := fun a ↦ t (g a) a
  refine ⟨d, ?_⟩
  checkHints
  exact h d

/-- info: no hints -/
#guard_msgs in
example (t : Nat → Nat → Nat) (_g : Nat → Nat) (P : (Nat → Nat) → Prop) (h : ∀ k : Nat → Nat, P k) : ∃ r : Nat → Nat, P r := by
  let d : Nat → Nat := fun a ↦ t a a
  checkHints
  exact ⟨d, h d⟩

/-- info: no hints -/
#guard_msgs in
example (t : Nat → Nat → Nat) (_g : Nat → Nat) (P : (Nat → Nat) → Prop) (h : ∀ k : Nat → Nat, P k) : ∃ r : Nat → Nat, P r := by
  let d : Nat → Nat := fun a ↦ t a a
  refine ⟨d, ?_⟩
  checkHints
  exact h d

Game "Test"
World "HintValues"
Level 3

Statement (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  have A : Nat := 5
  Hint "any value works"
  exact ⟨A, h A⟩

/-- info: any value works -/
#guard_msgs in
example (P : Nat → Prop) (h : ∀ n : Nat, P n) : ∃ A : Nat, P A := by
  have A : Nat := 4
  checkHints
  exact ⟨A, h A⟩
