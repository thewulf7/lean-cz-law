/-!
# The kernel: provisions, places, references

Core definitions for formally checking Czech laws in force (Sbírka zákonů).
Generated modules represent acts and sections as data (`Sec`), cross-references
between provisions (`Ref`), rules (`Norm`), and faults (`Fault`); theorems beside
the data are checked directly by Lean's kernel via `decide +kernel`.

A place (`Loc`) carries the precomputed index `idx : Option Nat` of its
subdivision in `sec.subs`, giving O(1) lookup in the kernel even for large
sections. `Loc.valid_has` and `Loc.inForce_live` prove that the indexed check
implies the linear search over `Sec.subs`.
-/

namespace CzLaw

/-- Status of a Czech legal provision (mapped from e-Sbírka validity states). -/
inductive Status where
  | inForce | repealed | omitted | transferred | renumbered | reserved | vacant | unknown
  deriving DecidableEq, Repr, Inhabited

/-- A section (`§`) or article (`čl.`) of a Czech act: its canonical identifier
(e.g. `"/cz/sb/2012/89/s1"`), its status, and every subdivision below it as a
slash-separated path (e.g. `"1/a/2"` for `odst. 1 písm. a) bod 2`) paired with
its status. -/
structure Sec where
  id : String
  status : Status
  subs : List (String × Status)
  deriving Repr, Inhabited

namespace Sec

/-- The subdivision `path` exists (`""` is the section itself). -/
def has (s : Sec) (path : String) : Bool :=
  path == "" || s.subs.any (fun x => x.1 == path)

/-- The subdivision `path` exists and is in force. -/
def live (s : Sec) (path : String) : Bool :=
  s.status == .inForce && (path == "" || s.subs.any (fun x => x.1 == path && x.2 == .inForce))

/-- How many subdivisions carry the designation path `path` (two or more means a duplicate designation). -/
def count (s : Sec) (path : String) : Nat :=
  (s.subs.filter (fun x => x.1 == path)).length

theorem live_has {s : Sec} {p : String} (h : s.live p = true) : s.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, h | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl h
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Sec

/-- The entry at 0-based position `i`. -/
def nth : List (String × Status) → Nat → Option (String × Status)
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem : ∀ (l : List (String × Status)) (i : Nat) (x : String × Status), nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | _ :: _, 0, _, h => by
    simp only [nth, Option.some.injEq] at h
    subst h
    exact List.mem_cons.2 (Or.inl rfl)
  | _ :: ys, i + 1, x, h => by
    simp only [nth] at h
    exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

/-- A place in Czech law: a section, a subdivision path (`""` for the section itself),
and its 0-based position in `sec.subs` (`none` for the section itself). -/
structure Loc where
  sec : Sec
  path : String
  idx : Option Nat
  deriving Repr, Inhabited

namespace Loc

/-- The place exists: the section itself, or the subdivision found at `idx`. -/
def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.sec.subs i with
    | some x => x.1 == l.path
    | none => false

/-- The place exists and is in force. -/
def inForce (l : Loc) : Bool :=
  l.sec.status == .inForce &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.sec.subs i with
    | some x => x.1 == l.path && x.2 == .inForce
    | none => false

theorem valid_has {l : Loc} (h : l.valid = true) : l.sec.has l.path = true := by
  obtain ⟨s, p, i⟩ := l
  cases i with
  | none =>
    simp only [valid, beq_iff_eq] at h
    simp [Sec.has, h]
  | some i =>
    simp only [valid] at h
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, beq_iff_eq] at h
      simp only [Sec.has, Bool.or_eq_true, List.any_eq_true, beq_iff_eq]
      exact Or.inr ⟨x, nth_mem _ _ _ hx, h⟩

theorem inForce_live {l : Loc} (h : l.inForce = true) : l.sec.live l.path = true := by
  obtain ⟨s, p, i⟩ := l
  simp only [inForce, Bool.and_eq_true] at h
  obtain ⟨hs, h⟩ := h
  cases i with
  | none =>
    simp only [beq_iff_eq] at h
    simp only [Sec.live, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hs ⊢
    exact ⟨hs, Or.inl h⟩
  | some i =>
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, Bool.and_eq_true, beq_iff_eq] at h
      simp only [Sec.live, Bool.and_eq_true, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at hs ⊢
      exact ⟨hs, Or.inr ⟨x, nth_mem _ _ _ hx, h⟩⟩

end Loc

/-- A cross-reference read from `src` to `dst`. -/
structure Ref where
  src : Loc
  dst : Loc
  deriving Repr, Inhabited

/-- A reference is sound when the citing place exists and the cited place exists and is in force. -/
def Ref.ok (r : Ref) : Bool := r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    r.src.sec.has r.src.path = true ∧ r.dst.sec.live r.dst.path = true := by
  simp only [Ref.ok, Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩

theorem Ref.all_sound {rs : List Ref} (h : rs.all Ref.ok = true) :
    ∀ r ∈ rs, r.src.sec.has r.src.path = true ∧ r.dst.sec.live r.dst.path = true := by
  intro r hr
  exact Ref.ok_sound (List.all_eq_true.1 h r hr)

end CzLaw
