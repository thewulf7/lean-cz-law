import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1961_141.S0
import CzLaw.Acts.A1992_586.S0
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A2004_500.S0
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2012_90.S2

namespace CzLaw.Faults.WrongReference.F0
open CzLaw

noncomputable def f_8dd5ddd10d7e : Fault :=
  { id := "f_8dd5ddd10d7e"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A1961_141.S0.s222, "3", some 2⟩
    words := "3"
    evidence := .compilerNote "self-reference '3'"
    note := "Provision § 222 odst. 3 zákona č. 141/1961 Sb. cites itself explicitly via '3'" }

noncomputable def f_6764dfb1d406 : Fault :=
  { id := "f_6764dfb1d406"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "20", some 23⟩
    words := "§ 18 odst. 3"
    evidence := .missing CzLaw.Acts.A1992_586.S0.s18 "3"
    note := "Reference '§ 18 odst. 3' cites subdivision '3' which does not exist in § 18 zákona České národní rady č. 586/1992 Sb. (closest existing path: '2/e/3')" }

noncomputable def f_f420353700ae : Fault :=
  { id := "f_f420353700ae"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A1999_326.S0.s168, "3", some 2⟩
    words := "§ 46f odst. 2 písm. i)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s46f "2/i"
    note := "Reference '§ 46f odst. 2 písm. i)' cites subdivision '2/i' which does not exist in § 46f zákona č. 326/1999 Sb. (closest existing path: '1/i')" }

noncomputable def f_04ef9e9dd406 : Fault :=
  { id := "f_04ef9e9dd406"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A1999_326.S0.s42a, "7/c", some 18⟩
    words := "odstavce 1 písm. c) až i"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42a "1/c$par_42a/1"
    note := "Reference 'odstavce 1 písm. c) až i' cites subdivision '1/c$par_42a/1' which does not exist in § 42a zákona č. 326/1999 Sb. (closest existing path: '1')" }

noncomputable def f_037af031c3df : Fault :=
  { id := "f_037af031c3df"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A1999_326.S0.s47, "6/b", some 7⟩
    words := "§ 42i odst. 3 písm. a)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42i "3/a"
    note := "Reference '§ 42i odst. 3 písm. a)' cites subdivision '3/a' which does not exist in § 42i zákona č. 326/1999 Sb. (closest existing path: '1/a')" }

noncomputable def f_a5d3b511ae83 : Fault :=
  { id := "f_a5d3b511ae83"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A2004_500.S0.s37, "7", some 6⟩
    words := "odstavce 7"
    evidence := .compilerNote "self-reference 'odstavce 7'"
    note := "Provision § 37 odst. 7 zákona č. 500/2004 Sb. cites itself explicitly via 'odstavce 7'" }

noncomputable def f_7d86607d4cc8 : Fault :=
  { id := "f_7d86607d4cc8"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A2006_182.S0.s330, "3", some 2⟩
    words := "odstavce 3"
    evidence := .compilerNote "self-reference 'odstavce 3'"
    note := "Provision § 330 odst. 3 zákona č. 182/2006 Sb. cites itself explicitly via 'odstavce 3'" }

noncomputable def f_00f7cea1baf0 : Fault :=
  { id := "f_00f7cea1baf0"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A2006_262.S1.s363, "", none⟩
    words := "odstavce 1"
    evidence := .compilerNote "self-reference 'odstavce 1'"
    note := "Provision § 363 zákona č. 262/2006 Sb. cites itself explicitly via 'odstavce 1'" }

noncomputable def f_531b6aec927b : Fault :=
  { id := "f_531b6aec927b"
    kind := .wrongReference
    site := ⟨CzLaw.Acts.A2012_90.S2.s70b, "3", some 11⟩
    words := "odstavce 1 písm. c) až i"
    evidence := .missing CzLaw.Acts.A2012_90.S2.s70b "1/c$par_70b/1"
    note := "Reference 'odstavce 1 písm. c) až i' cites subdivision '1/c$par_70b/1' which does not exist in § 70b zákona č. 90/2012 Sb. (closest existing path: '1')" }

theorem ok0 : [f_8dd5ddd10d7e, f_6764dfb1d406, f_f420353700ae, f_04ef9e9dd406, f_037af031c3df, f_a5d3b511ae83, f_7d86607d4cc8, f_00f7cea1baf0, f_531b6aec927b].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8dd5ddd10d7e, f_6764dfb1d406, f_f420353700ae, f_04ef9e9dd406, f_037af031c3df, f_a5d3b511ae83, f_7d86607d4cc8, f_00f7cea1baf0, f_531b6aec927b]

end CzLaw.Faults.WrongReference.F0
