import Lean
open Lean Elab Term

/-!
# Quoted words as characters

`chars! "..."` and `lines! ["...", "..."]` elaborate string literals directly into
`List Char` / `List (List Char)` at elaboration time, avoiding expensive UTF-8
decoding inside Lean's kernel.
-/

namespace CzLaw

/-- Build the `Expr` `[Char.ofNat n₁, Char.ofNat n₂, ...]` for the characters of `s`. -/
def charsExpr (s : String) : Expr :=
  s.toList.foldr (fun c acc => mkApp3 (mkConst ``List.cons [Level.zero]) (mkConst ``Char)
    (mkApp (mkConst ``Char.ofNat) (mkRawNatLit c.toNat)) acc)
    (mkApp (mkConst ``List.nil [Level.zero]) (mkConst ``Char))

/-- `chars! "text"`: list of characters of the string literal. -/
syntax (name := charsLit) "chars! " str : term

@[term_elab charsLit] def elabChars : TermElab := fun stx _ => do
  match stx with
  | `(chars! $s:str) => return charsExpr s.getString
  | _ => throwUnsupportedSyntax

/-- `lines! ["line1", "line2"]`: list of character lists for each string literal. -/
syntax (name := linesLit) "lines! " "[" str,* "]" : term

@[term_elab linesLit] def elabLines : TermElab := fun stx _ => do
  match stx with
  | `(lines! [$ss:str,*]) =>
    let lc := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
    return ss.getElems.foldr (fun s acc => mkApp3 (mkConst ``List.cons [Level.zero]) lc (charsExpr s.getString) acc)
      (mkApp (mkConst ``List.nil [Level.zero]) lc)
  | _ => throwUnsupportedSyntax

end CzLaw
