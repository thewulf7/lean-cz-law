import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1992_586.S0
import CzLaw.Acts.A2006_182.S0

namespace CzLaw.Faults.Expired.F0
open CzLaw

noncomputable def f_8952ae851465 : Fault :=
  { id := "f_8952ae851465"
    kind := .expired
    site := ⟨CzLaw.Acts.A1992_586.S0.s20, "8", some 7⟩
    words := "do 28. 2. 2022"
    evidence := .compilerNote "expired deadline 'do 28. 2. 2022'"
    note := "Live obligation in § 20 odst. 8 zákona České národní rady č. 586/1992 Sb. carries a past deadline (do 28. 2. 2022, year 2022)" }

noncomputable def f_9906129f033d : Fault :=
  { id := "f_9906129f033d"
    kind := .expired
    site := ⟨CzLaw.Acts.A1992_586.S0.s38ab, "3", some 4⟩
    words := "do 3. července 2023"
    evidence := .compilerNote "expired deadline 'do 3. července 2023'"
    note := "Live obligation in § 38ab odst. 3 zákona České národní rady č. 586/1992 Sb. carries a past deadline (do 3. července 2023, year 2023)" }

noncomputable def f_6377a3a2d4df : Fault :=
  { id := "f_6377a3a2d4df"
    kind := .expired
    site := ⟨CzLaw.Acts.A2006_182.S0.s127a, "1", some 0⟩
    words := "do 30. června 2021"
    evidence := .compilerNote "expired deadline 'do 30. června 2021'"
    note := "Live obligation in § 127a odst. 1 zákona č. 182/2006 Sb. carries a past deadline (do 30. června 2021, year 2021)" }

noncomputable def f_87755e13a735 : Fault :=
  { id := "f_87755e13a735"
    kind := .expired
    site := ⟨CzLaw.Acts.A2006_182.S0.s127a, "8", some 15⟩
    words := "do 31. srpna 2020"
    evidence := .compilerNote "expired deadline 'do 31. srpna 2020'"
    note := "Live obligation in § 127a odst. 8 zákona č. 182/2006 Sb. carries a past deadline (do 31. srpna 2020, year 2020)" }

theorem ok0 : [f_8952ae851465, f_9906129f033d, f_6377a3a2d4df, f_87755e13a735].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8952ae851465, f_9906129f033d, f_6377a3a2d4df, f_87755e13a735]

end CzLaw.Faults.Expired.F0
