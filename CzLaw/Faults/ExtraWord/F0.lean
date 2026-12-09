import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1961_141.S0
import CzLaw.Acts.A1961_141.S1
import CzLaw.Acts.A1963_99.S1
import CzLaw.Acts.A2004_500.S0
import CzLaw.Acts.A2006_262.S0
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2009_40.S0
import CzLaw.Acts.A2012_89.S0
import CzLaw.Acts.A2012_89.S10
import CzLaw.Acts.A2012_89.S9
import CzLaw.Acts.A2012_90.S2
import CzLaw.Acts.A2019_110.S0
import CzLaw.Acts.A2021_283.S0

namespace CzLaw.Faults.ExtraWord.F0
open CzLaw

noncomputable def f_25db5c2c1169 : Fault :=
  { id := "f_25db5c2c1169"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1961_141.S0.s13, "", none⟩
    words := "soudnictví Soudnictví"
    evidence := .compilerNote "repeated word 'soudnictví Soudnictví'"
    note := "Repeated adjacent word 'soudnictví Soudnictví' in § 13 zákona č. 141/1961 Sb." }

noncomputable def f_e79f1813ef2e : Fault :=
  { id := "f_e79f1813ef2e"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1961_141.S0.s209, "1", some 0⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 209 odst. 1 zákona č. 141/1961 Sb." }

noncomputable def f_6877d00d5292 : Fault :=
  { id := "f_6877d00d5292"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1961_141.S0.s27b, "", none⟩
    words := "úředník Úředník"
    evidence := .compilerNote "repeated word 'úředník Úředník'"
    note := "Repeated adjacent word 'úředník Úředník' in § 27b zákona č. 141/1961 Sb." }

noncomputable def f_44905b3646b7 : Fault :=
  { id := "f_44905b3646b7"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1961_141.S0.s291, "", none⟩
    words := "řízení Řízení"
    evidence := .compilerNote "repeated word 'řízení Řízení'"
    note := "Repeated adjacent word 'řízení Řízení' in § 291 zákona č. 141/1961 Sb." }

noncomputable def f_09b39a3fc7f1 : Fault :=
  { id := "f_09b39a3fc7f1"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1961_141.S1.s6, "1/c", some 3⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 6 odst. 1 písm. c) zákona č. 141/1961 Sb." }

noncomputable def f_54a1c84c4f98 : Fault :=
  { id := "f_54a1c84c4f98"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A1963_99.S1.s50i, "", none⟩
    words := "Oznámení Oznámení"
    evidence := .compilerNote "repeated word 'Oznámení Oznámení'"
    note := "Repeated adjacent word 'Oznámení Oznámení' in § 50i zákona č. 99/1963 Sb." }

noncomputable def f_20c25fe568f8 : Fault :=
  { id := "f_20c25fe568f8"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2004_500.S0.s112, "", none⟩
    words := "exekuce Exekuce"
    evidence := .compilerNote "repeated word 'exekuce Exekuce'"
    note := "Repeated adjacent word 'exekuce Exekuce' in § 112 zákona č. 500/2004 Sb." }

noncomputable def f_dc6d581d030b : Fault :=
  { id := "f_dc6d581d030b"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s141, "4", some 3⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 141 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_58dd49e04b4b : Fault :=
  { id := "f_58dd49e04b4b"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s142, "3", some 2⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 142 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_a08dca986648 : Fault :=
  { id := "f_a08dca986648"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s142, "4", some 3⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 142 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_0bd831b590fa : Fault :=
  { id := "f_0bd831b590fa"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s161, "3", some 2⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 161 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_bd45b2196552 : Fault :=
  { id := "f_bd45b2196552"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s183, "1", some 0⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 183 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_74c4df58aef9 : Fault :=
  { id := "f_74c4df58aef9"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S0.s317a, "3", some 2⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 317a odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_f559396ed014 : Fault :=
  { id := "f_f559396ed014"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S1.s69, "3", some 2⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 69 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_0719c51ef010 : Fault :=
  { id := "f_0719c51ef010"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2006_262.S1.s70, "2", some 1⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 70 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_07d6a0e218ad : Fault :=
  { id := "f_07d6a0e218ad"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2009_40.S0.s136, "", none⟩
    words := "Spisy Spisy"
    evidence := .compilerNote "repeated word 'Spisy Spisy'"
    note := "Repeated adjacent word 'Spisy Spisy' in § 136 zákona č. 40/2009 Sb." }

noncomputable def f_794ac56a45e7 : Fault :=
  { id := "f_794ac56a45e7"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2012_89.S0.s1010, "", none⟩
    words := "Spoludržba Spoludržba"
    evidence := .compilerNote "repeated word 'Spoludržba Spoludržba'"
    note := "Repeated adjacent word 'Spoludržba Spoludržba' in § 1010 zákona č. 89/2012 Sb." }

noncomputable def f_6d1c320746f4 : Fault :=
  { id := "f_6d1c320746f4"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2012_89.S9.s671, "", none⟩
    words := "manželství Manželství"
    evidence := .compilerNote "repeated word 'manželství Manželství'"
    note := "Repeated adjacent word 'manželství Manželství' in § 671 zákona č. 89/2012 Sb." }

noncomputable def f_99b3b07176fc : Fault :=
  { id := "f_99b3b07176fc"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2012_89.S10.s991, "", none⟩
    words := "držba Držba"
    evidence := .compilerNote "repeated word 'držba Držba'"
    note := "Repeated adjacent word 'držba Držba' in § 991 zákona č. 89/2012 Sb." }

noncomputable def f_602b48dbe997 : Fault :=
  { id := "f_602b48dbe997"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2012_90.S2.s689, "3", some 6⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 689 odst. 3 zákona č. 90/2012 Sb." }

noncomputable def f_54e0d2200f7f : Fault :=
  { id := "f_54e0d2200f7f"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2019_110.S0.s58, "1", some 0⟩
    words := "se se"
    evidence := .compilerNote "repeated word 'se se'"
    note := "Repeated adjacent word 'se se' in § 58 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_bdb6717a450d : Fault :=
  { id := "f_bdb6717a450d"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2021_283.S0.s20, "", none⟩
    words := "Vláda Vláda"
    evidence := .compilerNote "repeated word 'Vláda Vláda'"
    note := "Repeated adjacent word 'Vláda Vláda' in § 20 zákona č. 283/2021 Sb." }

noncomputable def f_dc52e148521f : Fault :=
  { id := "f_dc52e148521f"
    kind := .extraWord
    site := ⟨CzLaw.Acts.A2021_283.S0.s213, "", none⟩
    words := "povolení Povolení"
    evidence := .compilerNote "repeated word 'povolení Povolení'"
    note := "Repeated adjacent word 'povolení Povolení' in § 213 zákona č. 283/2021 Sb." }

theorem ok0 : [f_25db5c2c1169, f_e79f1813ef2e, f_6877d00d5292, f_44905b3646b7, f_09b39a3fc7f1, f_54a1c84c4f98, f_20c25fe568f8, f_dc6d581d030b, f_58dd49e04b4b, f_a08dca986648].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_0bd831b590fa, f_bd45b2196552, f_74c4df58aef9, f_f559396ed014, f_0719c51ef010, f_07d6a0e218ad, f_794ac56a45e7, f_6d1c320746f4, f_99b3b07176fc, f_602b48dbe997].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_54e0d2200f7f, f_bdb6717a450d, f_dc52e148521f].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_25db5c2c1169, f_e79f1813ef2e, f_6877d00d5292, f_44905b3646b7, f_09b39a3fc7f1, f_54a1c84c4f98, f_20c25fe568f8, f_dc6d581d030b, f_58dd49e04b4b, f_a08dca986648, f_0bd831b590fa, f_bd45b2196552, f_74c4df58aef9, f_f559396ed014, f_0719c51ef010, f_07d6a0e218ad, f_794ac56a45e7, f_6d1c320746f4, f_99b3b07176fc, f_602b48dbe997, f_54e0d2200f7f, f_bdb6717a450d, f_dc52e148521f]

end CzLaw.Faults.ExtraWord.F0
