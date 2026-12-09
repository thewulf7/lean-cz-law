import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Words

/-!
# Faults, by logical type

Every fault found in Czech law has a `FaultKind` belonging to one of five
families (`reference`, `numbering`, `wording`, `logic`, `outdated`), and an
`Evidence` certificate. For structural and character-level evidence
(`Evidence.proves = true`), `Evidence.check` proves the fault in Lean's kernel;
notes, reviewed readings, overlapping definitions, and Constitutional Court
holdings (`Evidence.proves = false`) are recorded and partially checked against
the official structure.
-/

namespace CzLaw

inductive Family where
  | reference | numbering | wording | logic | outdated
  deriving DecidableEq, Repr, Inhabited

inductive FaultKind where
  -- reference (3)
  | danglingRef | refToInactive | wrongReference
  -- numbering (2)
  | duplicateDesignation | designationGap
  -- wording (5)
  | wrongWord | missingWord | extraWord | punctuation | figureSlip
  -- logic (6)
  | contradiction | gap | impossibleRule | circular | conflictingDefinition | invertedRule
  -- outdated (3)
  | expired | staleName | heldUnconstitutional
  deriving DecidableEq, Repr, Inhabited

def FaultKind.family : FaultKind → Family
  | .danglingRef | .refToInactive | .wrongReference => .reference
  | .duplicateDesignation | .designationGap => .numbering
  | .wrongWord | .missingWord | .extraWord | .punctuation | .figureSlip => .wording
  | .contradiction | .gap | .impossibleRule | .circular | .conflictingDefinition | .invertedRule => .logic
  | .expired | .staleName | .heldUnconstitutional => .outdated

instance : Repr Index := ⟨fun x _ => "index of " ++ x.pfx⟩

inductive Evidence where
  /-- the cited subdivision does not exist in the cited section -/
  | missing (s : Sec) (path : String)
  /-- the cited subdivision exists but is not in force (repealed, omitted, transferred, reserved) -/
  | inactive (s : Sec) (path : String)
  /-- the cited section does not exist in the act's kernel-checked `Index` (`Index.lacks`) -/
  | notAmong (num : String) (container : String) (idx : Index) (i n : Nat)
  /-- two or more subdivisions of one section carry the same designation path -/
  | duplicate (s : Sec) (path : String)
  /-- the words name a level at which the designation does not exist, while another level has it -/
  | levelSlip (s : Sec) (said fits : String)
  /-- a designation is skipped: the section has `before` and `after` and not `skipped` -/
  | gap (s : Sec) (before skipped after : String)
  /-- the parentheses of `chars` do not balance (`unbalancedParens`), tied to `words` by `Fault.counted` -/
  | parens (chars : List Char)
  /-- an official compiler/editorial note on the enacted text -/
  | compilerNote (note : String)
  /-- a reading of the quoted words, confirmed by a second reading against the text -/
  | reading (quote why : String)
  /-- the same term defined at `other` in an overlapping scope; `why` is the reviewed reading -/
  | overlap (other : Loc) (term why : String)
  /-- the provision at `l` is still in force, though Ústavní soud held it unconstitutional in `case` -/
  | held (l : Loc) (case holding : String)
  deriving Repr, Inhabited

/-- Whether the evidence proves the fault structurally/mechanically in the kernel
(as opposed to recording a note, reviewed reading, overlap, or court holding). -/
def Evidence.proves : Evidence → Bool
  | .compilerNote _ | .reading _ _ | .overlap _ _ _ | .held _ _ _ => false
  | _ => true

/-- Kernel check for a piece of evidence. -/
def Evidence.check (_words : String) : Evidence → Bool
  | .missing s p => !s.has p
  | .inactive s p => s.has p && !s.live p
  | .notAmong m _ x i n => x.lacks m i n
  | .duplicate s p => decide (s.count p ≥ 2)
  | .levelSlip s a b => !s.has a && s.has b
  | .gap s a p b => s.has a && !s.has p && s.has b
  | .parens cs => unbalancedParens cs
  | .compilerNote n => n != ""
  | .reading q _ => q != ""
  | .overlap o t _ => o.valid && t != ""
  | .held l c h => l.inForce && c != "" && h != ""

structure Fault where
  /-- stable id (hash of kind, citing provision, target, and words) -/
  id : String
  kind : FaultKind
  /-- where the faulty words sit -/
  site : Loc
  /-- the words quoted from the official e-Sbírka text -/
  words : String
  evidence : Evidence
  /-- one-line explanation for a reader -/
  note : String := ""
  /-- whether the words sit in an enabling/authority clause (zmocňovací ustanovení) -/
  authorityNote : Bool := false
  deriving Repr, Inhabited

def Fault.ok (f : Fault) : Bool := f.site.valid && f.evidence.check f.words

/-- For `parens` evidence, ties the character list checked by `unbalancedParens`
to `f.words` (`f.words = String.ofList cs`, proved by `rfl`). -/
def Fault.counted (f : Fault) : Prop :=
  match f.evidence with
  | .parens cs => f.words = String.ofList cs
  | _ => True

end CzLaw
