import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Words
import CzLaw.Kernel.Chars
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Norm

/-!
# Kernel self-test

Exercises `Basic`, `Index`, `Words`, `Chars`, `Fault`, and `Norm` on representative
Czech statutory samples, proved via `by decide +kernel` (and `rfl` for `Fault.counted`).
-/

namespace CzLaw.SelfTest

noncomputable def sec1 : Sec :=
  { id := "/cz/sb/2012/89/s1"
    status := .inForce
    subs := [("1", .inForce), ("2", .inForce)] }

noncomputable def sec2 : Sec :=
  { id := "/cz/sb/2012/89/s2"
    status := .inForce
    subs := [("1", .inForce), ("2", .repealed), ("3", .inForce)] }

noncomputable def secDup : Sec :=
  { id := "/cz/sb/2012/89/s99"
    status := .inForce
    subs := [("1", .inForce), ("1/a", .inForce), ("1/a", .inForce)] }

noncomputable def idxPart0 : IndexPart :=
  { pfx := "/cz/sb/2012/89/s"
    prev := ""
    next := ""
    secs := [sec1, sec2, secDup]
    groups := [{ key := "1", nums := ["1"] }, { key := "2", nums := ["2"] }, { key := "99", nums := ["99"] }]
    ok := by decide +kernel }

noncomputable def actIdx : Index :=
  { pfx := "/cz/sb/2012/89/s"
    parts := [idxPart0]
    ok := by decide +kernel }

/-- Sample valid cross-reference: § 1 odst. 1 -> § 2 odst. 1. -/
noncomputable def sampleRef : Ref :=
  { src := { sec := sec1, path := "1", idx := some 0 }
    dst := { sec := sec2, path := "1", idx := some 0 } }

theorem sampleRef_ok : sampleRef.ok = true := by decide +kernel

/-- Sample danglingRef (missing subdivision): § 1 odst. 1 cites nonexistent § 2 odst. 9. -/
noncomputable def sampleDanglingSub : Fault :=
  { id := "selftest_dangling_sub"
    kind := .danglingRef
    site := { sec := sec1, path := "1", idx := some 0 }
    words := "podle § 2 odst. 9"
    evidence := .missing sec2 "9"
    note := "§ 2 odst. 9 does not exist" }

theorem sampleDanglingSub_ok : sampleDanglingSub.ok = true := by decide +kernel

/-- Sample danglingRef (missing section via Index.lacks): cites nonexistent § 50. -/
noncomputable def sampleDanglingSec : Fault :=
  { id := "selftest_dangling_sec"
    kind := .danglingRef
    site := { sec := sec1, path := "1", idx := some 0 }
    words := "podle § 50"
    evidence := .notAmong "50" "/cz/sb/2012/89" actIdx 0 1
    note := "§ 50 does not exist in act index" }

theorem sampleDanglingSec_ok : sampleDanglingSec.ok = true := by decide +kernel

/-- Sample refToInactive: § 1 odst. 2 cites repealed § 2 odst. 2. -/
noncomputable def sampleRefToInactive : Fault :=
  { id := "selftest_inactive"
    kind := .refToInactive
    site := { sec := sec1, path := "2", idx := some 1 }
    words := "podle § 2 odst. 2"
    evidence := .inactive sec2 "2"
    note := "§ 2 odst. 2 is repealed" }

theorem sampleRefToInactive_ok : sampleRefToInactive.ok = true := by decide +kernel

/-- Sample duplicateDesignation: § 99 has two subdivisions at path "1/a". -/
noncomputable def sampleDuplicate : Fault :=
  { id := "selftest_duplicate"
    kind := .duplicateDesignation
    site := { sec := secDup, path := "1/a", idx := some 1 }
    words := "a) druhá věta"
    evidence := .duplicate secDup "1/a"
    note := "duplicate písm. a) under § 99 odst. 1" }

theorem sampleDuplicate_ok : sampleDuplicate.ok = true := by decide +kernel

/-- Sample unbalanced parenthesis fault proved via `chars!` + `Fault.counted`. -/
noncomputable def sampleParens : Fault :=
  { id := "selftest_parens"
    kind := .punctuation
    site := { sec := sec1, path := "1", idx := some 0 }
    words := "(1) Ustanovení (dále jen „zákon“ platí."
    evidence := .parens (chars! "(1) Ustanovení (dále jen „zákon“ platí.")
    note := "unclosed parenthesis after Czech quotation" }

theorem sampleParens_ok : sampleParens.ok = true := by decide +kernel
theorem sampleParens_counted : sampleParens.counted := rfl

/-- Balanced Czech quotation with parentheses inside quotes is not flagged. -/
theorem czechQuotes_balanced :
    unbalancedParens (chars! "(1) Pojem (dále jen „započitatelná (praxe“).") = false := by
  decide +kernel

/-- Czech `saysRepealed` and `printsDesig` checks. -/
theorem words_czech_checks :
    saysRepealed (chars! "(2) zrušen") = true ∧
    saysRepealed (chars! "b) vypuštěno") = true ∧
    printsDesig (chars! "1") (chars! "(1) Česká republika je svrchovaný stát.") = true ∧
    printsDesig (chars! "a") (chars! "a) první písmeno") = true := by
  decide +kernel

/-- Sample `Norm` / `Coverage` check. -/
noncomputable def sampleCoverage : Coverage :=
  { sec := sec1
    items :=
      [ { loc := { sec := sec1, path := "1", idx := some 0 }
          rules :=
            [ { kind := .duty
                who := "každý"
                what := "respektovat soukromá práva"
                refs := [{ sec := sec2, path := "1", idx := some 0 }]
                quote := "Ustanovení soukromého práva..." } ] },
        { loc := { sec := sec1, path := "2", idx := some 1 }
          rules := [] } ]
    worded := [some 0, some 1] }

theorem sampleCoverage_ok : sampleCoverage.ok = true ∧ sampleCoverage.complete = true := by
  decide +kernel

end CzLaw.SelfTest
