import CzLaw.Kernel.Basic

/-!
# Rules and coverage

A `Norm` represents one Hohfeld-style rule stated by a subdivision of a Czech
statute or regulation (`NKind`), referencing the provisions it relies on (`refs`)
and quoting the official text (`quote`). `Coverage` accounts for all worded
subdivisions of a section (`Coverage.ok` and `Coverage.complete`).
-/

namespace CzLaw

inductive NKind where
  | duty | prohibition | permission | power | right | exemption | definition | penalty | effect | establishment
  | appropriation | procedure | purpose | other
  deriving DecidableEq, Repr, Inhabited

structure Norm where
  kind : NKind
  who : String
  what : String
  cond : List String := []
  exc : List String := []
  when : String := ""
  amt : String := ""
  scope : String := ""
  refs : List Loc := []
  quote : String
  deriving Repr, Inhabited

/-- One subdivision and the rules it states (`read = false`: not yet read). -/
structure Item where
  loc : Loc
  rules : List Norm
  read : Bool := true
  deriving Repr, Inhabited

/-- `xs` occurs in `ys` in order. -/
def subseq : List (Option Nat) → List (Option Nat) → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a == b then subseq as bs else subseq (a :: as) bs

structure Coverage where
  sec : Sec
  items : List Item
  /-- positions of the subdivisions with words of their own, in order (`none`: the section's own words) -/
  worded : List (Option Nat)
  deriving Repr, Inhabited

/-- Every item sits on a valid subdivision of this section, and every referenced place is valid. -/
def Coverage.ok (c : Coverage) : Bool :=
  c.items.all (fun it => it.loc.sec.id == c.sec.id && it.loc.valid && it.rules.all (fun n => n.refs.all Loc.valid))

/-- Every subdivision with words has its item, in order. -/
def Coverage.complete (c : Coverage) : Bool :=
  subseq c.worded (c.items.map (fun it => it.loc.idx))

end CzLaw
