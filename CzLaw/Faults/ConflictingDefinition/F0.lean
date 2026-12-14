import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_182.S1

namespace CzLaw.Faults.ConflictingDefinition.F0
open CzLaw

noncomputable def f_307f8b5d8893 : Fault :=
  { id := "f_307f8b5d8893"
    kind := .conflictingDefinition
    site := ⟨CzLaw.Acts.A1999_326.S0.s1, "1", some 0⟩
    words := "(dále jen „policie“)"
    evidence := .overlap ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩ "(dále jen „policie“)" "conflicting definition of 'policie'"
    note := "Term „policie“ is defined inconsistently in § 1 odst. 1 zákona č. 326/1999 Sb. and § 188 bod 2 zákona č. 326/1999 Sb. without scope qualification" }

noncomputable def f_b8595e33c7b7 : Fault :=
  { id := "f_b8595e33c7b7"
    kind := .conflictingDefinition
    site := ⟨CzLaw.Acts.A1999_326.S0.s6, "4", some 3⟩
    words := "(dále jen „zařízení“)"
    evidence := .overlap ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩ "(dále jen „zařízení“)" "conflicting definition of 'zařízení'"
    note := "Term „zařízení“ is defined inconsistently in § 6 odst. 4 zákona č. 326/1999 Sb. and § 188 bod 2 zákona č. 326/1999 Sb. without scope qualification" }

noncomputable def f_ab47830e7cbf : Fault :=
  { id := "f_ab47830e7cbf"
    kind := .conflictingDefinition
    site := ⟨CzLaw.Acts.A2000_129.S0.s12, "2/c", some 4⟩
    words := "(dále jen „komise“)"
    evidence := .overlap ⟨CzLaw.Acts.A2000_129.S0.s59, "1/d", some 4⟩ "(dále jen „komise“)" "conflicting definition of 'komise'"
    note := "Term „komise“ is defined inconsistently in § 12 odst. 2 písm. c) zákona č. 129/2000 Sb. and § 59 odst. 1 písm. d) zákona č. 129/2000 Sb. without scope qualification" }

noncomputable def f_92c1ce1a0cdb : Fault :=
  { id := "f_92c1ce1a0cdb"
    kind := .conflictingDefinition
    site := ⟨CzLaw.Acts.A2006_182.S0.s21, "1", some 0⟩
    words := "(dále jen „ministerstvo“)"
    evidence := .overlap ⟨CzLaw.Acts.A2006_182.S1.s419, "1", some 0⟩ "(dále jen „ministerstvo“)" "conflicting definition of 'ministerstvo'"
    note := "Term „ministerstvo“ is defined inconsistently in § 21 odst. 1 zákona č. 182/2006 Sb. and § 419 odst. 1 zákona č. 182/2006 Sb. without scope qualification" }

theorem ok0 : [f_307f8b5d8893, f_b8595e33c7b7, f_ab47830e7cbf, f_92c1ce1a0cdb].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_307f8b5d8893, f_b8595e33c7b7, f_ab47830e7cbf, f_92c1ce1a0cdb]

end CzLaw.Faults.ConflictingDefinition.F0
