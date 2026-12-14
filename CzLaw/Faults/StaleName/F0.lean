import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1992_586.S0
import CzLaw.Acts.A1993_1.S0
import CzLaw.Acts.A1993_2.S0
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2012_89.S7
import CzLaw.Acts.A2013_186.S0

namespace CzLaw.Faults.StaleName.F0
open CzLaw

noncomputable def f_3c2206101cfc : Fault :=
  { id := "f_3c2206101cfc"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "20", some 19⟩
    words := "Kčs"
    evidence := .compilerNote "stale name 'Kčs'"
    note := "Obsolete name 'Kčs' still appears in active provision § 41 bod 20 zákona České národní rady č. 586/1992 Sb.: Czechoslovak koruna (Kčs) ceased to exist in February 1993" }

noncomputable def f_8f1c166244c6 : Fault :=
  { id := "f_8f1c166244c6"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_1.S0.c106, "1", some 0⟩
    words := "Česká národní rada"
    evidence := .compilerNote "stale name 'Česká národní rada'"
    note := "Obsolete name 'Česká národní rada' still appears in active provision Čl. 106 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_587eadea4ad0 : Fault :=
  { id := "f_587eadea4ad0"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_1.S0.c106, "4", some 3⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision Čl. 106 odst. 4 ústavního zákona České národní rady č. 1/1993 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_7a94dc366f48 : Fault :=
  { id := "f_7a94dc366f48"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_1.S0.c112, "1", some 0⟩
    words := "Federálního shromáždění"
    evidence := .compilerNote "stale name 'Federálního shromáždění'"
    note := "Obsolete name 'Federálního shromáždění' still appears in active provision Čl. 112 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb.: Federal Assembly (Federální shromáždění) dissolved on 31 Dec 1992" }

noncomputable def f_a777ffe131ec : Fault :=
  { id := "f_a777ffe131ec"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_1.S0.c112, "1", some 0⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision Čl. 112 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_5f3e71ec6729 : Fault :=
  { id := "f_5f3e71ec6729"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_1.S0.c112, "2", some 1⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision Čl. 112 odst. 2 ústavního zákona České národní rady č. 1/1993 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_f3f15928d38b : Fault :=
  { id := "f_f3f15928d38b"
    kind := .staleName
    site := ⟨CzLaw.Acts.A1993_2.S0.c41, "2", some 1⟩
    words := "Federálního shromáždění"
    evidence := .compilerNote "stale name 'Federálního shromáždění'"
    note := "Obsolete name 'Federálního shromáždění' still appears in active provision Příloha  Čl. 41 odst. 2 usnesení Předsednictva České národní rady č. 2/1993 Sb.: Federal Assembly (Federální shromáždění) dissolved on 31 Dec 1992" }

noncomputable def f_3727e81f087f : Fault :=
  { id := "f_3727e81f087f"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2000_129.S0.s96, "1", some 0⟩
    words := "okresního úřadu"
    evidence := .compilerNote "stale name 'okresního úřadu'"
    note := "Obsolete name 'okresního úřadu' still appears in active provision § 96 odst. 1 zákona č. 129/2000 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_bd01a83425d6 : Fault :=
  { id := "f_bd01a83425d6"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2000_129.S0.s96, "2", some 1⟩
    words := "Okresní úřad"
    evidence := .compilerNote "stale name 'Okresní úřad'"
    note := "Obsolete name 'Okresní úřad' still appears in active provision § 96 odst. 2 zákona č. 129/2000 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_5793d7b948a9 : Fault :=
  { id := "f_5793d7b948a9"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2000_129.S0.s96, "3", some 2⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 96 odst. 3 zákona č. 129/2000 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_3e63d84bbb0c : Fault :=
  { id := "f_3e63d84bbb0c"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "11", some 10⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 3080 bod 11 zákona č. 89/2012 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_1ec46fd384f3 : Fault :=
  { id := "f_1ec46fd384f3"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "139", some 138⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 3080 bod 139 zákona č. 89/2012 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_616ce2544570 : Fault :=
  { id := "f_616ce2544570"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "165", some 164⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 3080 bod 165 zákona č. 89/2012 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_ae39fca38dc3 : Fault :=
  { id := "f_ae39fca38dc3"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "184", some 183⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 3080 bod 184 zákona č. 89/2012 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_9f270584f4e7 : Fault :=
  { id := "f_9f270584f4e7"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "185", some 184⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 3080 bod 185 zákona č. 89/2012 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_37f15880ec85 : Fault :=
  { id := "f_37f15880ec85"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "188", some 187⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 3080 bod 188 zákona č. 89/2012 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_a2bea54381d5 : Fault :=
  { id := "f_a2bea54381d5"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "190", some 189⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 3080 bod 190 zákona č. 89/2012 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_6cc563fedc80 : Fault :=
  { id := "f_6cc563fedc80"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "191", some 190⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 3080 bod 191 zákona č. 89/2012 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_dadf9094036c : Fault :=
  { id := "f_dadf9094036c"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "26", some 25⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 3080 bod 26 zákona č. 89/2012 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_31d71be458bd : Fault :=
  { id := "f_31d71be458bd"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "65", some 64⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 3080 bod 65 zákona č. 89/2012 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

noncomputable def f_bd2eba4b0290 : Fault :=
  { id := "f_bd2eba4b0290"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "1", some 0⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 80 bod 1 zákona č. 186/2013 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_543d68be2384 : Fault :=
  { id := "f_543d68be2384"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "2", some 1⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 80 bod 2 zákona č. 186/2013 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_67a1b47460f7 : Fault :=
  { id := "f_67a1b47460f7"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "3", some 2⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 80 bod 3 zákona č. 186/2013 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_d7cc4ff39a3b : Fault :=
  { id := "f_d7cc4ff39a3b"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "4", some 3⟩
    words := "České národní rady"
    evidence := .compilerNote "stale name 'České národní rady'"
    note := "Obsolete name 'České národní rady' still appears in active provision § 80 bod 4 zákona č. 186/2013 Sb.: Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993" }

noncomputable def f_88f95b7eefe5 : Fault :=
  { id := "f_88f95b7eefe5"
    kind := .staleName
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "6", some 5⟩
    words := "okresních úřadů"
    evidence := .compilerNote "stale name 'okresních úřadů'"
    note := "Obsolete name 'okresních úřadů' still appears in active provision § 80 bod 6 zákona č. 186/2013 Sb.: District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)" }

theorem ok0 : [f_3c2206101cfc, f_8f1c166244c6, f_587eadea4ad0, f_7a94dc366f48, f_a777ffe131ec, f_5f3e71ec6729, f_f3f15928d38b, f_3727e81f087f, f_bd01a83425d6, f_5793d7b948a9].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_3e63d84bbb0c, f_1ec46fd384f3, f_616ce2544570, f_ae39fca38dc3, f_9f270584f4e7, f_37f15880ec85, f_a2bea54381d5, f_6cc563fedc80, f_dadf9094036c, f_31d71be458bd].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_bd2eba4b0290, f_543d68be2384, f_67a1b47460f7, f_d7cc4ff39a3b, f_88f95b7eefe5].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_3c2206101cfc, f_8f1c166244c6, f_587eadea4ad0, f_7a94dc366f48, f_a777ffe131ec, f_5f3e71ec6729, f_f3f15928d38b, f_3727e81f087f, f_bd01a83425d6, f_5793d7b948a9, f_3e63d84bbb0c, f_1ec46fd384f3, f_616ce2544570, f_ae39fca38dc3, f_9f270584f4e7, f_37f15880ec85, f_a2bea54381d5, f_6cc563fedc80, f_dadf9094036c, f_31d71be458bd, f_bd2eba4b0290, f_543d68be2384, f_67a1b47460f7, f_d7cc4ff39a3b, f_88f95b7eefe5]

end CzLaw.Faults.StaleName.F0
