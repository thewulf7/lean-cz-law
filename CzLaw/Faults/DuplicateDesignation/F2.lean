import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2012_89.S8
import CzLaw.Acts.A2012_90.S0
import CzLaw.Acts.A2012_90.S1
import CzLaw.Acts.A2012_90.S2
import CzLaw.Acts.A2019_110.S0
import CzLaw.Acts.A2021_283.S0

namespace CzLaw.Faults.DuplicateDesignation.F2
open CzLaw

noncomputable def f_25e5702054a1 : Fault :=
  { id := "f_25e5702054a1"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2012_89.S8.s480, "2", some 4⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2012_89.S8.s480 "2"
    note := "Duplicate subdivision '2' in § 480 zákona č. 89/2012 Sb." }

noncomputable def f_f63fa7417806 : Fault :=
  { id := "f_f63fa7417806"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2012_90.S0.s202, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2012_90.S0.s202 "2"
    note := "Duplicate subdivision '2' in § 202 zákona č. 90/2012 Sb." }

noncomputable def f_3e1a58e65523 : Fault :=
  { id := "f_3e1a58e65523"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2012_90.S1.s620, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2012_90.S1.s620 "1"
    note := "Duplicate subdivision '1' in § 620 zákona č. 90/2012 Sb." }

noncomputable def f_ea05fe1e96ee : Fault :=
  { id := "f_ea05fe1e96ee"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2012_90.S2.s639, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2012_90.S2.s639 "2"
    note := "Duplicate subdivision '2' in § 639 zákona č. 90/2012 Sb." }

noncomputable def f_b3abee510649 : Fault :=
  { id := "f_b3abee510649"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2019_110.S0.s18, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2019_110.S0.s18 "2"
    note := "Duplicate subdivision '2' in § 18 zákona č. 110/2019 Sb." }

noncomputable def f_9f71c2224929 : Fault :=
  { id := "f_9f71c2224929"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2021_283.S0.s159, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2021_283.S0.s159 "2"
    note := "Duplicate subdivision '2' in § 159 zákona č. 283/2021 Sb." }

noncomputable def f_85f6e9d245f8 : Fault :=
  { id := "f_85f6e9d245f8"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2021_283.S0.s193, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2021_283.S0.s193 "1"
    note := "Duplicate subdivision '1' in § 193 zákona č. 283/2021 Sb." }

noncomputable def f_c46b3460afbf : Fault :=
  { id := "f_c46b3460afbf"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2021_283.S0.s34, "a", some 0⟩
    words := "a"
    evidence := .duplicate CzLaw.Acts.A2021_283.S0.s34 "a"
    note := "Duplicate subdivision 'a' in § 34 zákona č. 283/2021 Sb." }

theorem ok0 : [f_25e5702054a1, f_f63fa7417806, f_3e1a58e65523, f_ea05fe1e96ee, f_b3abee510649, f_9f71c2224929, f_85f6e9d245f8, f_c46b3460afbf].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_25e5702054a1, f_f63fa7417806, f_3e1a58e65523, f_ea05fe1e96ee, f_b3abee510649, f_9f71c2224929, f_85f6e9d245f8, f_c46b3460afbf]

end CzLaw.Faults.DuplicateDesignation.F2
