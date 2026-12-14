import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2013_186.S0
import CzLaw.Acts.A2019_110.S0
import CzLaw.Acts.A2021_283.S0
import CzLaw.Acts.A2022_65.S0

namespace CzLaw.Faults.RefToInactive.F4
open CzLaw

noncomputable def f_d55bda668a0e : Fault :=
  { id := "f_d55bda668a0e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "13", some 12⟩
    words := "Část čtyřicátá sedmá"
    evidence := .compilerNote "target act 124/2008 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 13 zákona č. 186/2013 Sb. references repealed act 124/2008 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_942af94114e2 : Fault :=
  { id := "f_942af94114e2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "14", some 13⟩
    words := "Nařízení vlády č. 337/1993 Sb., kterým se prodlužují lhůty stanovené pro volbu a udělení státního občanství České republiky státním občanům Slovenské republiky"
    evidence := .compilerNote "target act 337/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 14 zákona č. 186/2013 Sb. references repealed act 337/1993 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_82f67b538118 : Fault :=
  { id := "f_82f67b538118"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "15", some 14⟩
    words := "Vyhláška č. 137/1993 Sb., kterou se stanoví kritéria pro prokazování znalosti českého jazyka žadatelů o udělení státního občanství České republiky"
    evidence := .compilerNote "target act 137/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 15 zákona č. 186/2013 Sb. references repealed act 137/1993 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_8dde6749b155 : Fault :=
  { id := "f_8dde6749b155"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "2", some 1⟩
    words := "Zákon č. 272/1993 Sb., kterým se mění a doplňuje zákon České národní rady č. 40/1993 Sb., o nabývání a pozbývání státního občanství České republiky"
    evidence := .compilerNote "target act 272/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 2 zákona č. 186/2013 Sb. references repealed act 272/1993 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_d82db7138f47 : Fault :=
  { id := "f_d82db7138f47"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "5", some 4⟩
    words := "Zákon č. 194/1999 Sb., kterým se mění zákon č. 40/1993 Sb., o nabývání a pozbývání státního občanství České republiky, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 194/1999 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 5 zákona č. 186/2013 Sb. references repealed act 194/1999 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_f1259f073c82 : Fault :=
  { id := "f_f1259f073c82"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "7", some 6⟩
    words := "Zákon č. 357/2003 Sb., kterým se mění zákon č. 40/1993 Sb., o nabývání a pozbývání státního občanství České republiky, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 357/2003 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 7 zákona č. 186/2013 Sb. references repealed act 357/2003 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_b8511d5bb802 : Fault :=
  { id := "f_b8511d5bb802"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2013_186.S0.s80, "9", some 8⟩
    words := "Zákon č. 124/2008 Sb., kterým se mění zákon č. 269/1994 Sb., o Rejstříku trestů, ve znění pozdějších předpisů, a některé další zákony"
    evidence := .compilerNote "target act 124/2008 Sb. repealed on 2014-01-01"
    note := "Active provision § 80 bod 9 zákona č. 186/2013 Sb. references repealed act 124/2008 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_11dcf7a4393c : Fault :=
  { id := "f_11dcf7a4393c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s66, "4", some 3⟩
    words := "zákona č. 101/2000 Sb., o ochraně osobních údajů a o změně některých zákonů"
    evidence := .compilerNote "target act 101/2000 Sb. repealed on 2019-04-24"
    note := "Active provision § 66 odst. 4 zákona č. 110/2019 Sb. references repealed act 101/2000 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_983b6cab13a1 : Fault :=
  { id := "f_983b6cab13a1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s66, "5", some 4⟩
    words := "zákona č. 101/2000 Sb."
    evidence := .compilerNote "target act 101/2000 Sb. repealed on 2019-04-24"
    note := "Active provision § 66 odst. 5 zákona č. 110/2019 Sb. references repealed act 101/2000 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_0adc028569ee : Fault :=
  { id := "f_0adc028569ee"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s66, "7", some 6⟩
    words := "zákona č. 101/2000 Sb."
    evidence := .compilerNote "target act 101/2000 Sb. repealed on 2019-04-24"
    note := "Active provision § 66 odst. 7 zákona č. 110/2019 Sb. references repealed act 101/2000 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_56aa86d677e2 : Fault :=
  { id := "f_56aa86d677e2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s67, "1", some 0⟩
    words := "Zákon č. 101/2000 Sb."
    evidence := .compilerNote "target act 101/2000 Sb. repealed on 2019-04-24"
    note := "Active provision § 67 bod 1 zákona č. 110/2019 Sb. references repealed act 101/2000 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_f01a23b9b4f4 : Fault :=
  { id := "f_f01a23b9b4f4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s67, "1", some 0⟩
    words := "o ochraně osobních údajů a o změně některých zákonů"
    evidence := .compilerNote "target act 101/2000 Sb. repealed on 2019-04-24"
    note := "Active provision § 67 bod 1 zákona č. 110/2019 Sb. references repealed act 101/2000 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_bb9a7320526c : Fault :=
  { id := "f_bb9a7320526c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2019_110.S0.s67, "25", some 24⟩
    words := "Nařízení vlády č. 277/2011 Sb., o stanovení vzoru průkazu kontrolujícího Úřadu pro ochranu osobních údajů"
    evidence := .compilerNote "target act 277/2011 Sb. repealed on 2019-04-24"
    note := "Active provision § 67 bod 25 zákona č. 110/2019 Sb. references repealed act 277/2011 Sb. (repealed/ended 2019-04-24)" }

noncomputable def f_3a074329559f : Fault :=
  { id := "f_3a074329559f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s1, "1", some 0⟩
    words := "stavební řád"
    evidence := .compilerNote "target act 50/1976 Sb. repealed on 2007-01-01"
    note := "Active provision § 1 odst. 1 zákona č. 283/2021 Sb. references repealed act 50/1976 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_42bccbc766e1 : Fault :=
  { id := "f_42bccbc766e1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s1, "3", some 2⟩
    words := "stavebního zákona"
    evidence := .compilerNote "target act 50/1976 Sb. repealed on 2007-01-01"
    note := "Active provision § 1 odst. 3 zákona č. 283/2021 Sb. references repealed act 50/1976 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_1fcc21b5517d : Fault :=
  { id := "f_1fcc21b5517d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s17, "4", some 3⟩
    words := "o státní službě"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 17 odst. 4 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_709f0e680dbd : Fault :=
  { id := "f_709f0e680dbd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s17, "5", some 4⟩
    words := "o státní službě"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 17 odst. 5 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_e4bc2c2d87a4 : Fault :=
  { id := "f_e4bc2c2d87a4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s213, "b", some 1⟩
    words := "horního zákona"
    evidence := .compilerNote "target act 41/1957 Sb. repealed on 1988-07-01"
    note := "Active provision § 213 písm. b) zákona č. 283/2021 Sb. references repealed act 41/1957 Sb. (repealed/ended 1988-07-01)" }

noncomputable def f_c54e73161d65 : Fault :=
  { id := "f_c54e73161d65"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s30a, "2/a", some 2⟩
    words := "stavební řád"
    evidence := .compilerNote "target act 50/1976 Sb. repealed on 2007-01-01"
    note := "Active provision § 30a odst. 2 písm. a) zákona č. 283/2021 Sb. references repealed act 50/1976 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_2938fd280d43 : Fault :=
  { id := "f_2938fd280d43"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "§ 191"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_2e3cc5dda917 : Fault :=
  { id := "f_2e3cc5dda917"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "196"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_3ff21ff96494 : Fault :=
  { id := "f_3ff21ff96494"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "o státní službě"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_413efd268b1e : Fault :=
  { id := "f_413efd268b1e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "201"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_42948d42cb7e : Fault :=
  { id := "f_42948d42cb7e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "části deváté"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_6656f08a4c7b : Fault :=
  { id := "f_6656f08a4c7b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "195a"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_8207a72490a6 : Fault :=
  { id := "f_8207a72490a6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "§ 200"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_f47e95ecf81b : Fault :=
  { id := "f_f47e95ecf81b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s313, "2", some 1⟩
    words := "§ 190 odst. 1 písm. d)"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 313 odst. 2 zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_46fd2b9ed6a9 : Fault :=
  { id := "f_46fd2b9ed6a9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s316, "1", some 0⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 316 odst. 1 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_21772a080930 : Fault :=
  { id := "f_21772a080930"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s316, "4", some 3⟩
    words := "§ 6 odst. 2"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 316 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_6b2aad52fd8f : Fault :=
  { id := "f_6b2aad52fd8f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s316, "4", some 3⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 316 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_589831aa6e60 : Fault :=
  { id := "f_589831aa6e60"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s316, "5", some 4⟩
    words := "§ 23a"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 316 odst. 5 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_d3ec09cfdd21 : Fault :=
  { id := "f_d3ec09cfdd21"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s316, "5", some 4⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 316 odst. 5 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_b6ccc5a77504 : Fault :=
  { id := "f_b6ccc5a77504"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s318, "2", some 1⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 318 odst. 2 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_40910e4f88f0 : Fault :=
  { id := "f_40910e4f88f0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s318, "4", some 3⟩
    words := "§ 34"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 318 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_9a18b1b56a4f : Fault :=
  { id := "f_9a18b1b56a4f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s318, "4", some 3⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 318 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_b1b5ca23800a : Fault :=
  { id := "f_b1b5ca23800a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s323, "10", some 9⟩
    words := "§ 53 odst. 2"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 323 odst. 10 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_e228dcfc54c7 : Fault :=
  { id := "f_e228dcfc54c7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s323, "10", some 9⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 323 odst. 10 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_213fd8eb7506 : Fault :=
  { id := "f_213fd8eb7506"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s324, "", none⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 324 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_e7cd7e23172b : Fault :=
  { id := "f_e7cd7e23172b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s326, "1", some 0⟩
    words := "zákona č. 50/1976 Sb."
    evidence := .compilerNote "target act 50/1976 Sb. repealed on 2007-01-01"
    note := "Active provision § 326 odst. 1 zákona č. 283/2021 Sb. references repealed act 50/1976 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_577c0df70526 : Fault :=
  { id := "f_577c0df70526"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s326, "4", some 3⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 326 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_aff7626dd4c9 : Fault :=
  { id := "f_aff7626dd4c9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s326, "4", some 3⟩
    words := "§ 99 odst. 3"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 326 odst. 4 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_511dcd9c04f9 : Fault :=
  { id := "f_511dcd9c04f9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s332, "1", some 0⟩
    words := "zákona č. 183/2006 Sb., o územním plánování a stavebním řádu"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 332 odst. 1 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_0eb08aa00e79 : Fault :=
  { id := "f_0eb08aa00e79"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s332a, "", none⟩
    words := "§ 194"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 332a zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_bdb21af87c18 : Fault :=
  { id := "f_bdb21af87c18"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s332a, "", none⟩
    words := "zákona č. 183/2006 Sb."
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 332a zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_57c31da7955c : Fault :=
  { id := "f_57c31da7955c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "1", some 0⟩
    words := "stavební zákon"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 1 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_d46a902acd9d : Fault :=
  { id := "f_d46a902acd9d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "1", some 0⟩
    words := "Zákon č. 183/2006 Sb., o územním plánování a stavebním řádu"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 1 zákona č. 283/2021 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8387f1522265 : Fault :=
  { id := "f_8387f1522265"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "2", some 1⟩
    words := "Zákon č. 68/2007 Sb., kterým se mění zákon č. 183/2006 Sb., o územním plánování a stavebním řádu (stavební zákon)"
    evidence := .compilerNote "target act 68/2007 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 2 zákona č. 283/2021 Sb. references repealed act 68/2007 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_a46e6adaaebd : Fault :=
  { id := "f_a46e6adaaebd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "31", some 30⟩
    words := "Vyhláška č. 590/2002 Sb., o technických požadavcích pro vodní díla"
    evidence := .compilerNote "target act 590/2002 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 31 zákona č. 283/2021 Sb. references repealed act 590/2002 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_5e33e85344d0 : Fault :=
  { id := "f_5e33e85344d0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "32", some 31⟩
    words := "Vyhláška č. 367/2005 Sb., kterou se mění vyhláška č. 590/2002 Sb., o technických požadavcích pro vodní díla"
    evidence := .compilerNote "target act 367/2005 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 32 zákona č. 283/2021 Sb. references repealed act 367/2005 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_cbde997687bf : Fault :=
  { id := "f_cbde997687bf"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "33", some 32⟩
    words := "Vyhláška č. 498/2006 Sb., o autorizovaných inspektorech"
    evidence := .compilerNote "target act 498/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 33 zákona č. 283/2021 Sb. references repealed act 498/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_07d97fd57942 : Fault :=
  { id := "f_07d97fd57942"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "34", some 33⟩
    words := "Vyhláška č. 499/2006 Sb., o dokumentaci staveb"
    evidence := .compilerNote "target act 499/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 34 zákona č. 283/2021 Sb. references repealed act 499/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_4e85380b2af6 : Fault :=
  { id := "f_4e85380b2af6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "35", some 34⟩
    words := "Vyhláška č. 62/2013 Sb., kterou se mění vyhláška č. 499/2006 Sb., o dokumentaci staveb"
    evidence := .compilerNote "target act 62/2013 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 35 zákona č. 283/2021 Sb. references repealed act 62/2013 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_da763e7411f3 : Fault :=
  { id := "f_da763e7411f3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "37", some 36⟩
    words := "Vyhláška č. 500/2006 Sb."
    evidence := .compilerNote "target act 500/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 37 zákona č. 283/2021 Sb. references repealed act 500/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_2c3e4ad07dd1 : Fault :=
  { id := "f_2c3e4ad07dd1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "38", some 37⟩
    words := "Vyhláška č. 458/2012 Sb., kterou se mění vyhláška č. 500/2006 Sb., o územně analytických podkladech, územně plánovací dokumentaci a způsobu evidence územně plánovací činnosti"
    evidence := .compilerNote "target act 458/2012 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 38 zákona č. 283/2021 Sb. references repealed act 458/2012 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_80a816161d78 : Fault :=
  { id := "f_80a816161d78"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "39", some 38⟩
    words := "Vyhláška č. 13/2018 Sb., kterou se mění vyhláška č. 500/2006 Sb., o územně analytických podkladech, územně plánovací dokumentaci a způsobu evidence územně plánovací činnosti, ve znění vyhlášky č. 458/2012 Sb."
    evidence := .compilerNote "target act 13/2018 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 39 zákona č. 283/2021 Sb. references repealed act 13/2018 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_76f3aa13d67f : Fault :=
  { id := "f_76f3aa13d67f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "40", some 39⟩
    words := "Vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území"
    evidence := .compilerNote "target act 501/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 40 zákona č. 283/2021 Sb. references repealed act 501/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_90ead4262fb9 : Fault :=
  { id := "f_90ead4262fb9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "41", some 40⟩
    words := "Vyhláška č. 269/2009 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území"
    evidence := .compilerNote "target act 269/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 41 zákona č. 283/2021 Sb. references repealed act 269/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_2e10e4bf80a5 : Fault :=
  { id := "f_2e10e4bf80a5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "42", some 41⟩
    words := "vyhlášky č. 269/2009 Sb."
    evidence := .compilerNote "target act 269/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 42 zákona č. 283/2021 Sb. references repealed act 269/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_99158b45d929 : Fault :=
  { id := "f_99158b45d929"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "42", some 41⟩
    words := "vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území"
    evidence := .compilerNote "target act 501/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 42 zákona č. 283/2021 Sb. references repealed act 501/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_d513b8dcc363 : Fault :=
  { id := "f_d513b8dcc363"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "42", some 41⟩
    words := "Vyhláška č. 22/2010 Sb."
    evidence := .compilerNote "target act 22/2010 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 42 zákona č. 283/2021 Sb. references repealed act 22/2010 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_237b4c05678e : Fault :=
  { id := "f_237b4c05678e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "43", some 42⟩
    words := "Vyhláška č. 20/2011 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 20/2011 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 43 zákona č. 283/2021 Sb. references repealed act 20/2011 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_611811ede6ab : Fault :=
  { id := "f_611811ede6ab"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "44", some 43⟩
    words := "Vyhláška č. 431/2012 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 431/2012 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 44 zákona č. 283/2021 Sb. references repealed act 431/2012 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_ad8ec177e577 : Fault :=
  { id := "f_ad8ec177e577"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "45", some 44⟩
    words := "Vyhláška č. 360/2021 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 360/2021 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 45 zákona č. 283/2021 Sb. references repealed act 360/2021 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_a9b347153415 : Fault :=
  { id := "f_a9b347153415"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "46", some 45⟩
    words := "Vyhláška č. 164/2022 Sb., kterou se mění vyhláška č. 360/2021 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 164/2022 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 46 zákona č. 283/2021 Sb. references repealed act 164/2022 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_71a6a9d8a06b : Fault :=
  { id := "f_71a6a9d8a06b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "47", some 46⟩
    words := "Vyhláška č. 503/2006 Sb."
    evidence := .compilerNote "target act 503/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 47 zákona č. 283/2021 Sb. references repealed act 503/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8ed075688284 : Fault :=
  { id := "f_8ed075688284"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "48", some 47⟩
    words := "Vyhláška č. 63/2013 Sb., kterou se mění vyhláška č. 503/2006 Sb., o podrobnější úpravě územního řízení, veřejnoprávní smlouvy a územního opatření"
    evidence := .compilerNote "target act 63/2013 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 48 zákona č. 283/2021 Sb. references repealed act 63/2013 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_205b5d121b4f : Fault :=
  { id := "f_205b5d121b4f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "49", some 48⟩
    words := "Vyhláška č. 66/2018 Sb., kterou se mění vyhláška č. 503/2006 Sb., o podrobnější úpravě územního rozhodování, územního opatření a stavebního řádu, ve znění vyhlášky č. 63/2013 Sb."
    evidence := .compilerNote "target act 66/2018 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 49 zákona č. 283/2021 Sb. references repealed act 66/2018 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_77c42976fa8c : Fault :=
  { id := "f_77c42976fa8c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "5", some 4⟩
    words := "Zákon č. 345/2009 Sb., kterým se mění zákon č. 72/1994 Sb., kterým se upravují některé spoluvlastnické vztahy k budovám a některé vlastnické vztahy k bytům a nebytovým prostorům a doplňují některé zákony (zákon o vlastnictví bytů), ve znění pozdějších předpisů, a zákon č. 183/2006 Sb., o územním plánování a stavebním řádu (stavební zákon), ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 345/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 5 zákona č. 283/2021 Sb. references repealed act 345/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_f47e90ffa03f : Fault :=
  { id := "f_f47e90ffa03f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "50", some 49⟩
    words := "Vyhláška č. 146/2008 Sb., o rozsahu a obsahu projektové dokumentace dopravních staveb"
    evidence := .compilerNote "target act 146/2008 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 50 zákona č. 283/2021 Sb. references repealed act 146/2008 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_5c81713d796e : Fault :=
  { id := "f_5c81713d796e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "51", some 50⟩
    words := "Vyhláška č. 251/2018 Sb., kterou se mění vyhláška č. 146/2008 Sb., o rozsahu a obsahu projektové dokumentace dopravních staveb"
    evidence := .compilerNote "target act 251/2018 Sb. repealed on 2023-07-01"
    note := "Active provision § 334 bod 51 zákona č. 283/2021 Sb. references repealed act 251/2018 Sb. (repealed/ended 2023-07-01)" }

noncomputable def f_69dce17204f0 : Fault :=
  { id := "f_69dce17204f0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "52", some 51⟩
    words := "Vyhláška č. 268/2009 Sb., o technických požadavcích na stavby"
    evidence := .compilerNote "target act 268/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 52 zákona č. 283/2021 Sb. references repealed act 268/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_411ea8158a19 : Fault :=
  { id := "f_411ea8158a19"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "53", some 52⟩
    words := "Vyhláška č. 20/2012 Sb., kterou se mění vyhláška č. 268/2009 Sb., o technických požadavcích na stavby"
    evidence := .compilerNote "target act 20/2012 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 53 zákona č. 283/2021 Sb. references repealed act 20/2012 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_51ea22e3e79d : Fault :=
  { id := "f_51ea22e3e79d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "54", some 53⟩
    words := "Vyhláška č. 323/2017 Sb., kterou se mění vyhláška č. 268/2009 Sb., o technických požadavcích na stavby, ve znění vyhlášky č. 20/2012 Sb."
    evidence := .compilerNote "target act 323/2017 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 54 zákona č. 283/2021 Sb. references repealed act 323/2017 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_643547a2a7e5 : Fault :=
  { id := "f_643547a2a7e5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "55", some 54⟩
    words := "Vyhláška č. 398/2009 Sb., o obecných technických požadavcích zabezpečujících bezbariérové užívání staveb"
    evidence := .compilerNote "target act 398/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 55 zákona č. 283/2021 Sb. references repealed act 398/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_4d0ea933c503 : Fault :=
  { id := "f_4d0ea933c503"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "56", some 55⟩
    words := "Vyhláška č. 239/2017 Sb., o technických požadavcích pro stavby pro plnění funkcí lesa"
    evidence := .compilerNote "target act 239/2017 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 56 zákona č. 283/2021 Sb. references repealed act 239/2017 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_252092c88dd2 : Fault :=
  { id := "f_252092c88dd2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "57", some 56⟩
    words := "Vyhláška č. 418/2022 Sb., kterou se mění vyhláška č. 500/2006 Sb., o územně analytických podkladech, územně plánovací dokumentaci a způsobu evidence územně plánovací činnosti, ve znění pozdějších předpisů, vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů, a vyhláška č. 360/2021 Sb., kterou se mění vyhláška č. 501/2006 Sb., o obecných požadavcích na využívání území, ve znění pozdějších předpisů, ve znění vyhlášky č. 164/2022 Sb."
    evidence := .compilerNote "target act 418/2022 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 57 zákona č. 283/2021 Sb. references repealed act 418/2022 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_c910500d5617 : Fault :=
  { id := "f_c910500d5617"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "58", some 57⟩
    words := "10/2016 Sb."
    evidence := .compilerNote "target act 10/2016 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 58 zákona č. 283/2021 Sb. references repealed act 10/2016 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_2f65c57d5684 : Fault :=
  { id := "f_2f65c57d5684"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "59", some 58⟩
    words := "14/2018 Sb."
    evidence := .compilerNote "target act 14/2018 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 59 zákona č. 283/2021 Sb. references repealed act 14/2018 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_2f8a6dcfc5b9 : Fault :=
  { id := "f_2f8a6dcfc5b9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "59", some 58⟩
    words := "10/2016 Sb."
    evidence := .compilerNote "target act 10/2016 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 59 zákona č. 283/2021 Sb. references repealed act 10/2016 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_b3d311bc67ef : Fault :=
  { id := "f_b3d311bc67ef"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s334, "6", some 5⟩
    words := "Zákon č. 379/2009 Sb., kterým se mění zákon č. 183/2006 Sb., o územním plánování a stavebním řádu (stavební zákon), ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 379/2009 Sb. repealed on 2024-01-01"
    note := "Active provision § 334 bod 6 zákona č. 283/2021 Sb. references repealed act 379/2009 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_824f3faa859c : Fault :=
  { id := "f_824f3faa859c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2021_283.S0.s52, "1/c", some 3⟩
    words := "o státní službě"
    evidence := .compilerNote "target act 234/2014 Sb. repealed on 2026-11-01"
    note := "Active provision § 52 odst. 1 písm. c) zákona č. 283/2021 Sb. references repealed act 234/2014 Sb. (repealed/ended 2026-11-01)" }

noncomputable def f_c10d28a83d74 : Fault :=
  { id := "f_c10d28a83d74"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2022_65.S0.s6b, "1", some 0⟩
    words := "stavebního zákona"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 6b odst. 1 zákona č. 65/2022 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_0dd8dad4c227 : Fault :=
  { id := "f_0dd8dad4c227"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2022_65.S0.s7x, "2/b", some 3⟩
    words := "§ 16"
    evidence := .compilerNote "target act 40/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 7x odst. 2 písm. b) zákona č. 65/2022 Sb. references repealed act 40/1993 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_dc123becf3ad : Fault :=
  { id := "f_dc123becf3ad"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2022_65.S0.s7x, "2/c", some 4⟩
    words := "§ 28"
    evidence := .compilerNote "target act 40/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 7x odst. 2 písm. c) zákona č. 65/2022 Sb. references repealed act 40/1993 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_da3fd364dd21 : Fault :=
  { id := "f_da3fd364dd21"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2022_65.S0.s7y, "4/b", some 5⟩
    words := "§ 16"
    evidence := .compilerNote "target act 40/1993 Sb. repealed on 2014-01-01"
    note := "Active provision § 7y odst. 4 písm. b) zákona č. 65/2022 Sb. references repealed act 40/1993 Sb. (repealed/ended 2014-01-01)" }

theorem ok0 : [f_d55bda668a0e, f_942af94114e2, f_82f67b538118, f_8dde6749b155, f_d82db7138f47, f_f1259f073c82, f_b8511d5bb802, f_11dcf7a4393c, f_983b6cab13a1, f_0adc028569ee].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_56aa86d677e2, f_f01a23b9b4f4, f_bb9a7320526c, f_3a074329559f, f_42bccbc766e1, f_1fcc21b5517d, f_709f0e680dbd, f_e4bc2c2d87a4, f_c54e73161d65, f_2938fd280d43].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_2e3cc5dda917, f_3ff21ff96494, f_413efd268b1e, f_42948d42cb7e, f_6656f08a4c7b, f_8207a72490a6, f_f47e95ecf81b, f_46fd2b9ed6a9, f_21772a080930, f_6b2aad52fd8f].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_589831aa6e60, f_d3ec09cfdd21, f_b6ccc5a77504, f_40910e4f88f0, f_9a18b1b56a4f, f_b1b5ca23800a, f_e228dcfc54c7, f_213fd8eb7506, f_e7cd7e23172b, f_577c0df70526].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_aff7626dd4c9, f_511dcd9c04f9, f_0eb08aa00e79, f_bdb21af87c18, f_57c31da7955c, f_d46a902acd9d, f_8387f1522265, f_a46e6adaaebd, f_5e33e85344d0, f_cbde997687bf].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_07d97fd57942, f_4e85380b2af6, f_da763e7411f3, f_2c3e4ad07dd1, f_80a816161d78, f_76f3aa13d67f, f_90ead4262fb9, f_2e10e4bf80a5, f_99158b45d929, f_d513b8dcc363].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_237b4c05678e, f_611811ede6ab, f_ad8ec177e577, f_a9b347153415, f_71a6a9d8a06b, f_8ed075688284, f_205b5d121b4f, f_77c42976fa8c, f_f47e90ffa03f, f_5c81713d796e].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_69dce17204f0, f_411ea8158a19, f_51ea22e3e79d, f_643547a2a7e5, f_4d0ea933c503, f_252092c88dd2, f_c910500d5617, f_2f65c57d5684, f_2f8a6dcfc5b9, f_b3d311bc67ef].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_824f3faa859c, f_c10d28a83d74, f_0dd8dad4c227, f_dc123becf3ad, f_da3fd364dd21].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_d55bda668a0e, f_942af94114e2, f_82f67b538118, f_8dde6749b155, f_d82db7138f47, f_f1259f073c82, f_b8511d5bb802, f_11dcf7a4393c, f_983b6cab13a1, f_0adc028569ee, f_56aa86d677e2, f_f01a23b9b4f4, f_bb9a7320526c, f_3a074329559f, f_42bccbc766e1, f_1fcc21b5517d, f_709f0e680dbd, f_e4bc2c2d87a4, f_c54e73161d65, f_2938fd280d43, f_2e3cc5dda917, f_3ff21ff96494, f_413efd268b1e, f_42948d42cb7e, f_6656f08a4c7b, f_8207a72490a6, f_f47e95ecf81b, f_46fd2b9ed6a9, f_21772a080930, f_6b2aad52fd8f, f_589831aa6e60, f_d3ec09cfdd21, f_b6ccc5a77504, f_40910e4f88f0, f_9a18b1b56a4f, f_b1b5ca23800a, f_e228dcfc54c7, f_213fd8eb7506, f_e7cd7e23172b, f_577c0df70526, f_aff7626dd4c9, f_511dcd9c04f9, f_0eb08aa00e79, f_bdb21af87c18, f_57c31da7955c, f_d46a902acd9d, f_8387f1522265, f_a46e6adaaebd, f_5e33e85344d0, f_cbde997687bf, f_07d97fd57942, f_4e85380b2af6, f_da763e7411f3, f_2c3e4ad07dd1, f_80a816161d78, f_76f3aa13d67f, f_90ead4262fb9, f_2e10e4bf80a5, f_99158b45d929, f_d513b8dcc363, f_237b4c05678e, f_611811ede6ab, f_ad8ec177e577, f_a9b347153415, f_71a6a9d8a06b, f_8ed075688284, f_205b5d121b4f, f_77c42976fa8c, f_f47e90ffa03f, f_5c81713d796e, f_69dce17204f0, f_411ea8158a19, f_51ea22e3e79d, f_643547a2a7e5, f_4d0ea933c503, f_252092c88dd2, f_c910500d5617, f_2f65c57d5684, f_2f8a6dcfc5b9, f_b3d311bc67ef, f_824f3faa859c, f_c10d28a83d74, f_0dd8dad4c227, f_dc123becf3ad, f_da3fd364dd21]

end CzLaw.Faults.RefToInactive.F4
