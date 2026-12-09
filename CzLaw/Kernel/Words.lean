/-!
# Words: character-level checks for Czech statutory text

Functions `leads` and `occurs` are written directly with `List.rec` / `List.casesOn`
for fast step-by-step reduction inside Lean's kernel. `unbalancedParens` handles
Czech quotation marks (`„...“`), typographic English quotes (`“...”`), and ASCII
double quotes (`"..."`).
-/

namespace CzLaw

/-- `p` is a prefix of `l` (via `List.rec` for fast kernel reduction). -/
noncomputable def leads (p : List Char) : List Char → Bool :=
  List.rec (motive := fun _ => List Char → Bool) (fun _ => true)
    (fun x _ ih l => List.casesOn (motive := fun _ => Bool) l false (fun c cs => x == c && ih cs)) p

/-- `p` occurs as a contiguous sublist of `l` (via `List.rec`). -/
noncomputable def occurs (p l : List Char) : Bool :=
  List.rec (motive := fun _ => Bool) p.isEmpty (fun c cs ih => leads p (c :: cs) || ih) l

/-- Split a slash-separated path into character lists: `"1/a/2"` -> `[['1'], ['a'], ['2']]`. -/
def segsAux : List Char → List Char → List (List Char)
  | [], acc => [acc.reverse]
  | c :: cs, acc => if c = '/' then acc.reverse :: segsAux cs [] else segsAux cs (c :: acc)

def segs (path : String) : List (List Char) :=
  if path == "" then [] else segsAux path.toList []

/-- The last designation of a path: `"1/a/2"` -> `['2']`. -/
def lastSeg (path : String) : List Char := (segs path).getLast?.getD []

/-- `sc` is `p` or an ancestor subdivision of `p` (`""` is the section itself). -/
def within (sc p : String) : Bool := (segs sc).isPrefixOf (segs p)

def swapCase (c : Char) : Char :=
  if c.isLower then c.toUpper else if c.isUpper then c.toLower else c

/-- `line` prints Czech subdivision designation `d`:
`"(d)"` anywhere (odstavec), or at line start `"d)"` (písmeno), `"d."` (bod), or `"(d "`. -/
noncomputable def printsDesig (d line : List Char) : Bool :=
  occurs ('(' :: (d ++ [')'])) line ||
  leads (d ++ [')']) line ||
  leads (d ++ ['.']) line ||
  leads ('(' :: (d ++ [' '])) line

/-- `line` indicates a Czech provision was repealed or omitted (`zrušen` / `vypuštěn`). -/
noncomputable def saysRepealed (line : List Char) : Bool :=
  occurs ['z', 'r', 'u', 'š', 'e', 'n'] line ||
  occurs ['Z', 'r', 'u', 'š', 'e', 'n'] line ||
  occurs ['v', 'y', 'p', 'u', 'š', 't', 'ě', 'n'] line ||
  occurs ['V', 'y', 'p', 'u', 'š', 't', 'ě', 'n'] line

/-- Single-pass parenthesis balance check ignoring parentheses inside quotations
(`„...“`, `“...”`, or `"..."`). `q` is the awaited closing quote mark, `d` the open depth. -/
def parensUnbalanced : List Char → Option Char → Nat → Bool
  | [], _, d => d != 0
  | c :: cs, some e, d => if c = e then parensUnbalanced cs none d else parensUnbalanced cs (some e) d
  | c :: cs, none, d =>
    if c = '„' then parensUnbalanced cs (some '“') d
    else if c = '“' then parensUnbalanced cs (some '”') d
    else if c = '"' then parensUnbalanced cs (some '"') d
    else if c = '(' then parensUnbalanced cs none (d + 1)
    else if c = ')' then (match d with | 0 => true | d + 1 => parensUnbalanced cs none d)
    else parensUnbalanced cs none d

/-- `true` iff parentheses in `cs` fail to balance outside quotation marks. -/
def unbalancedParens (cs : List Char) : Bool := parensUnbalanced cs none 0

end CzLaw
