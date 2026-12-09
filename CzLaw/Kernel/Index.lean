import CzLaw.Kernel.Basic

/-!
# Per-act section index, kernel-checked against the structure

To prove that a cited section does not exist in an act (e.g. Občanský zákoník
with 3,081 sections) without scanning every shard, each structure shard carries
an `IndexPart` whose `Group`s are checked against its `Sec` list (`Group.indexes`).
The act's `Index` chains all parts in ascending key order (`Index.ok`), and
`Index.lacks` proves non-existence by inspecting only the slice of parts that
could hold the target key.
-/

namespace CzLaw

/-- Grouping key for a section/article number: any leading non-digit prefix
(e.g. `"s"` or `"c"` or `""`) followed by its leading digits (e.g. `"s123a"` -> `"s123"`,
`"42b"` -> `"42"`). -/
def keyOf (n : String) : List Char :=
  let cs := n.toList
  let pfx := cs.takeWhile (fun c => !c.isDigit)
  let rest := cs.dropWhile (fun c => !c.isDigit)
  pfx ++ rest.takeWhile Char.isDigit

/-- Strictly ascending in lexicographic character order. -/
def ascending : List (List Char) → Bool
  | a :: b :: t => decide (a < b) && ascending (b :: t)
  | _ => true

/-- Section numbers sharing one key, in order. -/
structure Group where
  key : String
  nums : List String
  deriving Repr, Inhabited

/-- `groups` index exactly `secs` in order: keys strictly ascend, every number
belongs to its group's key, and prepending `pfx` reproduces `secs.map Sec.id`. -/
def Group.indexes (pfx : String) (groups : List Group) (secs : List Sec) : Bool :=
  ascending (groups.map (·.key.toList)) &&
  groups.all (fun g => g.nums.all (fun n => keyOf n == g.key.toList)) &&
  (groups.flatMap (fun g => g.nums.map (pfx ++ ·)) == secs.map Sec.id)

/-- One shard's section index, carrying neighbour boundary IDs (`""` at either end). -/
structure IndexPart where
  pfx : String
  prev : String
  next : String
  secs : List Sec
  groups : List Group
  ok : Group.indexes pfx groups secs = true

namespace IndexPart
def firstId (p : IndexPart) : String := (p.secs.head?.map Sec.id).getD ""
def lastId (p : IndexPart) : String := (p.secs.getLast?.map Sec.id).getD ""
def firstKey (p : IndexPart) : List Char := (p.groups.head?.map (·.key.toList)).getD []
def lastKey (p : IndexPart) : List Char := (p.groups.getLast?.map (·.key.toList)).getD []
end IndexPart

/-- Consecutive parts match boundary IDs, keys never decrease across parts,
and the last part ends the act (`next == ""`). -/
def chained : List IndexPart → Bool
  | a :: b :: t => a.next == b.firstId && b.prev == a.lastId && !decide (b.firstKey < a.lastKey) && chained (b :: t)
  | [a] => a.next == ""
  | [] => false

/-- Complete kernel-checked index of an act's sections. -/
structure Index where
  pfx : String
  parts : List IndexPart
  ok : (parts.all (fun p => p.pfx == pfx) && (parts.head?.map (·.prev == "")).getD false &&
    chained parts) = true

/-- `num` is absent from the act indexed by `x`: parts before `i` end below `keyOf num`,
parts from `i + n` start above `keyOf num`, and no matching group in `parts[i .. i + n)`
contains `num`. -/
def Index.lacks (x : Index) (num : String) (i n : Nat) : Bool :=
  let k := keyOf num
  (i == 0 || (x.parts[i - 1]?.map (fun p => decide (p.lastKey < k))).getD false) &&
  (x.parts[i + n]?.map (fun p => decide (k < p.firstKey))).getD true &&
  ((x.parts.drop i).take n).all
    (fun p => p.groups.all (fun g => g.key.toList != k || !g.nums.contains num))

end CzLaw
