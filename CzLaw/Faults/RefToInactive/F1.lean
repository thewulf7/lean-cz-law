import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1993_1.S0
import CzLaw.Acts.A1999_106.S0
import CzLaw.Acts.A2000_128.S0
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_182.S1
import CzLaw.Acts.A2006_262.S0
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2009_280.S0

namespace CzLaw.Faults.RefToInactive.F1
open CzLaw

noncomputable def f_bb14d60ca866 : Fault :=
  { id := "f_bb14d60ca866"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/107/2014-06-13"
    evidence := .compilerNote "target act 107/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 107/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_d623e0ff43f4 : Fault :=
  { id := "f_d623e0ff43f4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2018/327/0000-00-00"
    evidence := .compilerNote "target act 327/2018 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 327/2018 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8a2d747a7ca1 : Fault :=
  { id := "f_8a2d747a7ca1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5/b", some 24⟩
    words := "školského zákona"
    evidence := .compilerNote "target act 186/1960 Sb. repealed on 1984-09-01"
    note := "Active provision § 11 odst. 5 písm. b) zákona č. 106/1999 Sb. references repealed act 186/1960 Sb. (repealed/ended 1984-09-01)" }

noncomputable def f_ba86dc6c5d4b : Fault :=
  { id := "f_ba86dc6c5d4b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_128.S0.s151, "5", some 4⟩
    words := "§ 20f a násl."
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 151 odst. 5 zákona č. 128/2000 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_d7c632aa5c11 : Fault :=
  { id := "f_d7c632aa5c11"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_128.S0.s151, "5", some 4⟩
    words := "občanského zákoníku"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 151 odst. 5 zákona č. 128/2000 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_6d59d1807dfa : Fault :=
  { id := "f_6d59d1807dfa"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_128.S0.s154, "1", some 0⟩
    words := "Zákon č. 367/1990 Sb., o obcích"
    evidence := .compilerNote "target act 367/1990 Sb. repealed on 2000-11-12"
    note := "Active provision § 154 bod 1 zákona č. 128/2000 Sb. references repealed act 367/1990 Sb. (repealed/ended 2000-11-12)" }

noncomputable def f_4994de8a9628 : Fault :=
  { id := "f_4994de8a9628"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_128.S0.s31, "2/c", some 4⟩
    words := "stavebního zákona"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 31 odst. 2 písm. c) zákona č. 128/2000 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_4cae2feb97b0 : Fault :=
  { id := "f_4cae2feb97b0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_128.S0.s31a, "1/a", some 1⟩
    words := "stavebního zákona"
    evidence := .compilerNote "target act 183/2006 Sb. repealed on 2024-01-01"
    note := "Active provision § 31a odst. 1 písm. a) zákona č. 128/2000 Sb. references repealed act 183/2006 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_f4177d0d8c99 : Fault :=
  { id := "f_f4177d0d8c99"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2000_129.S0.s92a, "a", some 0⟩
    words := "správního řádu"
    evidence := .compilerNote "target act 71/1967 Sb. repealed on 2006-01-01"
    note := "Active provision § 92a písm. a) zákona č. 129/2000 Sb. references repealed act 71/1967 Sb. (repealed/ended 2006-01-01)" }

noncomputable def f_a9ae56a7f035 : Fault :=
  { id := "f_a9ae56a7f035"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S0.s256, "1", some 0⟩
    words := "občanského zákoníku"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 256 odst. 1 zákona č. 182/2006 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_a18d29373eaa : Fault :=
  { id := "f_a18d29373eaa"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s365, "1", some 0⟩
    words := "zákonem upravujícím platební styk"
    evidence := .compilerNote "target act 284/2009 Sb. repealed on 2018-01-13"
    note := "Active provision § 365 odst. 1 zákona č. 182/2006 Sb. references repealed act 284/2009 Sb. (repealed/ended 2018-01-13)" }

noncomputable def f_c6daffe70ee1 : Fault :=
  { id := "f_c6daffe70ee1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "1", some 0⟩
    words := "Zákon č. 328/1991 Sb., o konkursu a vyrovnání"
    evidence := .compilerNote "target act 328/1991 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 1 zákona č. 182/2006 Sb. references repealed act 328/1991 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_fb30fadca417 : Fault :=
  { id := "f_fb30fadca417"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "2", some 1⟩
    words := "Zákon č. 122/1993 Sb., kterým se mění a doplňuje zákon č. 328/1991 Sb., o konkursu a vyrovnání"
    evidence := .compilerNote "target act 122/1993 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 2 zákona č. 182/2006 Sb. references repealed act 122/1993 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_06c37eff4e9e : Fault :=
  { id := "f_06c37eff4e9e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "3", some 2⟩
    words := "Zákon č. 12/1998 Sb., kterým se mění a doplňuje zákon č. 328/1991 Sb., o konkursu a vyrovnání, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 12/1998 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 3 zákona č. 182/2006 Sb. references repealed act 12/1998 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_e37574505348 : Fault :=
  { id := "f_e37574505348"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "4", some 3⟩
    words := "Zákon č. 214/2000 Sb., kterým se mění zákon č. 328/1991 Sb., o konkursu a vyrovnání, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 214/2000 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 4 zákona č. 182/2006 Sb. references repealed act 214/2000 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_0227cf0c2ffd : Fault :=
  { id := "f_0227cf0c2ffd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "5", some 4⟩
    words := "Zákon č. 368/2000 Sb., kterým se mění zákon č. 530/1990 Sb., o dluhopisech, ve znění pozdějších předpisů, a zákon č. 328/1991 Sb., o konkursu a vyrovnání, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 368/2000 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 5 zákona č. 182/2006 Sb. references repealed act 368/2000 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_dd47659632ab : Fault :=
  { id := "f_dd47659632ab"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s433, "6", some 5⟩
    words := "Vyhláška č. 476/1991 Sb., kterou se provádějí některá ustanovení zákona o konkursu a vyrovnání"
    evidence := .compilerNote "target act 476/1991 Sb. repealed on 2008-01-01"
    note := "Active provision § 433 bod 6 zákona č. 182/2006 Sb. references repealed act 476/1991 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_9139e30bd560 : Fault :=
  { id := "f_9139e30bd560"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_182.S1.s49, "2", some 1⟩
    words := "občanského zákoníku"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 49 odst. 2 zákona č. 182/2006 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_37582e8540cd : Fault :=
  { id := "f_37582e8540cd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/e", some 7⟩
    words := "školského zákona"
    evidence := .compilerNote "target act 186/1960 Sb. repealed on 1984-09-01"
    note := "Active provision § 109 odst. 3 písm. e) zákona č. 262/2006 Sb. references repealed act 186/1960 Sb. (repealed/ended 1984-09-01)" }

noncomputable def f_33ba8b4a8c56 : Fault :=
  { id := "f_33ba8b4a8c56"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "4", some 13⟩
    words := "zákona č. 65/1965 Sb., zákoník práce"
    evidence := .compilerNote "target act 65/1965 Sb. repealed on 2007-01-01"
    note := "Active provision § 364 odst. 4 zákona č. 262/2006 Sb. references repealed act 65/1965 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_16f50d103df2 : Fault :=
  { id := "f_16f50d103df2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/a", some 1⟩
    words := "nařízení vlády č. 495/2001 Sb., kterým se stanoví rozsah a bližší podmínky poskytování osobních ochranných pracovních prostředků, mycích, čisticích a dezinfekčních prostředků"
    evidence := .compilerNote "target act 495/2001 Sb. repealed on 2021-11-01"
    note := "Active provision § 394 odst. 1 písm. a) zákona č. 262/2006 Sb. references repealed act 495/2001 Sb. (repealed/ended 2021-11-01)" }

noncomputable def f_e400e531b934 : Fault :=
  { id := "f_e400e531b934"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/b", some 2⟩
    words := "nařízení vlády č. 447/2000 Sb., o způsobu usměrňování výše prostředků vynakládaných na platy a na odměny za pracovní pohotovost zaměstnanců odměňovaných podle zákona o platu a odměně za pracovní pohotovost v rozpočtových a v některých dalších organizacích a orgánech"
    evidence := .compilerNote "target act 447/2000 Sb. repealed on 2011-01-01"
    note := "Active provision § 394 odst. 1 písm. b) zákona č. 262/2006 Sb. references repealed act 447/2000 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_620a34812873 : Fault :=
  { id := "f_620a34812873"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/c", some 3⟩
    words := "nařízení vlády č. 494/2001 Sb., kterým se stanoví způsob evidence, hlášení a zasílání záznamu o úrazu, vzor záznamu o úrazu a okruh orgánů a institucí, kterým se ohlašuje pracovní úraz a zasílá záznam o úrazu"
    evidence := .compilerNote "target act 494/2001 Sb. repealed on 2011-01-01"
    note := "Active provision § 394 odst. 1 písm. c) zákona č. 262/2006 Sb. references repealed act 494/2001 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_47a4fc2cd277 : Fault :=
  { id := "f_47a4fc2cd277"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/d", some 4⟩
    words := "nařízení vlády č. 469/2002 Sb., kterým se stanoví katalog prací a kvalifikační předpoklady a kterým se mění nařízení vlády o platových poměrech zaměstnanců ve veřejných službách a správě"
    evidence := .compilerNote "target act 469/2002 Sb. repealed on 2011-01-01"
    note := "Active provision § 394 odst. 1 písm. d) zákona č. 262/2006 Sb. references repealed act 469/2002 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_5d2223a98eea : Fault :=
  { id := "f_5d2223a98eea"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/e", some 5⟩
    words := "nařízení vlády č. 289/2002 Sb., kterým se stanoví rozsah a způsob poskytování údajů do Informačního systému o platech"
    evidence := .compilerNote "target act 289/2002 Sb. repealed on 2015-07-01"
    note := "Active provision § 394 odst. 1 písm. e) zákona č. 262/2006 Sb. references repealed act 289/2002 Sb. (repealed/ended 2015-07-01)" }

noncomputable def f_9eb538b0c370 : Fault :=
  { id := "f_9eb538b0c370"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/e", some 5⟩
    words := "nařízení vlády č. 514/2004 Sb."
    evidence := .compilerNote "target act 514/2004 Sb. repealed on 2015-07-01"
    note := "Active provision § 394 odst. 1 písm. e) zákona č. 262/2006 Sb. references repealed act 514/2004 Sb. (repealed/ended 2015-07-01)" }

noncomputable def f_39eb8fca96e7 : Fault :=
  { id := "f_39eb8fca96e7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s394, "1/g", some 7⟩
    words := "vyhlášky č. 288/2003 Sb."
    evidence := .compilerNote "target act 288/2003 Sb. repealed on 2015-09-01"
    note := "Active provision § 394 odst. 1 písm. g) zákona č. 262/2006 Sb. references repealed act 288/2003 Sb. (repealed/ended 2015-09-01)" }

noncomputable def f_6a8964426abd : Fault :=
  { id := "f_6a8964426abd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "1", some 0⟩
    words := "zákon č. 65/1965 Sb., zákoník práce"
    evidence := .compilerNote "target act 65/1965 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 1 zákona č. 262/2006 Sb. references repealed act 65/1965 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_99049d189e8e : Fault :=
  { id := "f_99049d189e8e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "10", some 9⟩
    words := "zákon č. 1/1992 Sb."
    evidence := .compilerNote "target act 1/1992 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 10 zákona č. 262/2006 Sb. references repealed act 1/1992 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_411381f02038 : Fault :=
  { id := "f_411381f02038"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "11", some 10⟩
    words := "zákon č. 119/1992 Sb., o cestovních náhradách"
    evidence := .compilerNote "target act 119/1992 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 11 zákona č. 262/2006 Sb. references repealed act 119/1992 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_17601d4ddffc : Fault :=
  { id := "f_17601d4ddffc"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "12", some 11⟩
    words := "zákon č. 44/1994 Sb., kterým se mění a doplňuje zákon č. 119/1992 Sb., o cestovních náhradách"
    evidence := .compilerNote "target act 44/1994 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 12 zákona č. 262/2006 Sb. references repealed act 44/1994 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_fcfd689bf581 : Fault :=
  { id := "f_fcfd689bf581"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "14", some 13⟩
    words := "zákon č. 36/2000 Sb., kterým se mění zákon č. 119/1992 Sb., o cestovních náhradách, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 36/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 14 zákona č. 262/2006 Sb. references repealed act 36/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_af9e2352c54f : Fault :=
  { id := "f_af9e2352c54f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "15", some 14⟩
    words := "zákon č. 475/2001 Sb., o pracovní době a době odpočinku zaměstnanců s nerovnoměrně rozvrženou pracovní dobou v dopravě"
    evidence := .compilerNote "target act 475/2001 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 15 zákona č. 262/2006 Sb. references repealed act 475/2001 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_bb82ce6bbf0f : Fault :=
  { id := "f_bb82ce6bbf0f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "16", some 15⟩
    words := "nařízení vlády č. 108/1994 Sb., kterým se provádí zákoník práce a některé další zákony"
    evidence := .compilerNote "target act 108/1994 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 16 zákona č. 262/2006 Sb. references repealed act 108/1994 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_7c99be0be7e9 : Fault :=
  { id := "f_7c99be0be7e9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "17", some 16⟩
    words := "nařízení vlády č. 461/2000 Sb., kterým se mění nařízení vlády č. 108/1994 Sb., kterým se provádí zákoník práce a některé další zákony"
    evidence := .compilerNote "target act 461/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 17 zákona č. 262/2006 Sb. references repealed act 461/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_bd62c453f3e5 : Fault :=
  { id := "f_bd62c453f3e5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "18", some 17⟩
    words := "nařízení vlády č. 342/2004 Sb., kterým se mění nařízení vlády č. 108/1994 Sb., kterým se provádí zákoník práce a některé další zákony, ve znění nařízení vlády č. 461/2000 Sb."
    evidence := .compilerNote "target act 342/2004 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 18 zákona č. 262/2006 Sb. references repealed act 342/2004 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_c672609e3125 : Fault :=
  { id := "f_c672609e3125"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "19", some 18⟩
    words := "nařízení vlády č. 516/2004 Sb., kterým se mění nařízení vlády č. 108/1994 Sb., kterým se provádí zákoník práce a některé další zákony, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 516/2004 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 19 zákona č. 262/2006 Sb. references repealed act 516/2004 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_05feff99108f : Fault :=
  { id := "f_05feff99108f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "2", some 1⟩
    words := "zákon č. 153/1969 Sb., kterým se mění a doplňuje zákoník práce"
    evidence := .compilerNote "target act 153/1969 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 2 zákona č. 262/2006 Sb. references repealed act 153/1969 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_c4686c61f461 : Fault :=
  { id := "f_c4686c61f461"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "20", some 19⟩
    words := "nařízení vlády č. 252/1992 Sb., o podmínkách pro poskytování a výši zvláštního příplatku za vykonávání činností ve ztížených a zdraví škodlivých pracovních podmínkách"
    evidence := .compilerNote "target act 252/1992 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 20 zákona č. 262/2006 Sb. references repealed act 252/1992 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4c01a0d68ccd : Fault :=
  { id := "f_4c01a0d68ccd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "21", some 20⟩
    words := "nařízení vlády č. 77/1994 Sb., kterým se mění a doplňuje nařízení vlády České republiky č. 252/1992 Sb., o podmínkách pro poskytování a výši zvláštního příplatku za vykonávání činností ve ztížených a zdraví škodlivých pracovních podmínkách"
    evidence := .compilerNote "target act 77/1994 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 21 zákona č. 262/2006 Sb. references repealed act 77/1994 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_00fa2d85f2a0 : Fault :=
  { id := "f_00fa2d85f2a0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "22", some 21⟩
    words := "nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci"
    evidence := .compilerNote "target act 333/1993 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 22 zákona č. 262/2006 Sb. references repealed act 333/1993 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_d5ce92866e3f : Fault :=
  { id := "f_d5ce92866e3f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "23", some 22⟩
    words := "nařízení vlády č. 308/1995 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci"
    evidence := .compilerNote "target act 308/1995 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 23 zákona č. 262/2006 Sb. references repealed act 308/1995 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_f5aec0763975 : Fault :=
  { id := "f_f5aec0763975"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "24", some 23⟩
    words := "nařízení vlády č. 356/1997 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění nařízení vlády č. 308/1995 Sb."
    evidence := .compilerNote "target act 356/1997 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 24 zákona č. 262/2006 Sb. references repealed act 356/1997 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_b0d11aba6bca : Fault :=
  { id := "f_b0d11aba6bca"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "25", some 24⟩
    words := "nařízení vlády č. 318/1998 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 318/1998 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 25 zákona č. 262/2006 Sb. references repealed act 318/1998 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_fcc789f53815 : Fault :=
  { id := "f_fcc789f53815"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "26", some 25⟩
    words := "nařízení vlády č. 132/1999 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 132/1999 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 26 zákona č. 262/2006 Sb. references repealed act 132/1999 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_d2872602c9f4 : Fault :=
  { id := "f_d2872602c9f4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "27", some 26⟩
    words := "nařízení vlády č. 312/1999 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 312/1999 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 27 zákona č. 262/2006 Sb. references repealed act 312/1999 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_e8238318f357 : Fault :=
  { id := "f_e8238318f357"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "28", some 27⟩
    words := "nařízení vlády č. 163/2000 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 163/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 28 zákona č. 262/2006 Sb. references repealed act 163/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_cd7f4ddf883a : Fault :=
  { id := "f_cd7f4ddf883a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "29", some 28⟩
    words := "nařízení vlády č. 430/2000 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 430/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 29 zákona č. 262/2006 Sb. references repealed act 430/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4f10aa9b8737 : Fault :=
  { id := "f_4f10aa9b8737"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "3", some 2⟩
    words := "zákon č. 72/1982 Sb., kterým se mění a doplňuje § 105 zákoníku práce"
    evidence := .compilerNote "target act 72/1982 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 3 zákona č. 262/2006 Sb. references repealed act 72/1982 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_80ab5c4a2f6c : Fault :=
  { id := "f_80ab5c4a2f6c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "30", some 29⟩
    words := "nařízení vlády č. 437/2001 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 437/2001 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 30 zákona č. 262/2006 Sb. references repealed act 437/2001 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_294bf953cbb3 : Fault :=
  { id := "f_294bf953cbb3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "31", some 30⟩
    words := "nařízení vlády č. 560/2002 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 560/2002 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 31 zákona č. 262/2006 Sb. references repealed act 560/2002 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_fe75988f15c6 : Fault :=
  { id := "f_fe75988f15c6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "32", some 31⟩
    words := "nařízení vlády č. 464/2003 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 464/2003 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 32 zákona č. 262/2006 Sb. references repealed act 464/2003 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_42b6d4b901b2 : Fault :=
  { id := "f_42b6d4b901b2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "33", some 32⟩
    words := "nařízení vlády č. 700/2004 Sb., kterým se mění nařízení vlády č. 333/1993 Sb., o stanovení minimálních mzdových tarifů a mzdového zvýhodnění za práci ve ztíženém a zdraví škodlivém pracovním prostředí a za práci v noci, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 700/2004 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 33 zákona č. 262/2006 Sb. references repealed act 700/2004 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_6fe60a7f8198 : Fault :=
  { id := "f_6fe60a7f8198"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "34", some 33⟩
    words := "nařízení vlády č. 303/1995 Sb., o minimální mzdě"
    evidence := .compilerNote "target act 303/1995 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 34 zákona č. 262/2006 Sb. references repealed act 303/1995 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_58384e3c2c9d : Fault :=
  { id := "f_58384e3c2c9d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "35", some 34⟩
    words := "nařízení vlády č. 320/1997 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě"
    evidence := .compilerNote "target act 320/1997 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 35 zákona č. 262/2006 Sb. references repealed act 320/1997 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_41b0d99dff92 : Fault :=
  { id := "f_41b0d99dff92"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "36", some 35⟩
    words := "nařízení vlády č. 317/1998 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění nařízení vlády č. 320/1997 Sb."
    evidence := .compilerNote "target act 317/1998 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 36 zákona č. 262/2006 Sb. references repealed act 317/1998 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_838d470f8f82 : Fault :=
  { id := "f_838d470f8f82"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "37", some 36⟩
    words := "nařízení vlády č. 131/1999 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 131/1999 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 37 zákona č. 262/2006 Sb. references repealed act 131/1999 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_f99a14275959 : Fault :=
  { id := "f_f99a14275959"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "38", some 37⟩
    words := "nařízení vlády č. 313/1999 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 313/1999 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 38 zákona č. 262/2006 Sb. references repealed act 313/1999 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_3d1ff50d310b : Fault :=
  { id := "f_3d1ff50d310b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "39", some 38⟩
    words := "nařízení vlády č. 162/2000 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 162/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 39 zákona č. 262/2006 Sb. references repealed act 162/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_245695b74ee5 : Fault :=
  { id := "f_245695b74ee5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "4", some 3⟩
    words := "zákon č. 111/1984 Sb., o prodloužení základní výměry dovolené na zotavenou a o doplnění § 5 zákoníku práce"
    evidence := .compilerNote "target act 111/1984 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 4 zákona č. 262/2006 Sb. references repealed act 111/1984 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4564aa876ea2 : Fault :=
  { id := "f_4564aa876ea2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "40", some 39⟩
    words := "nařízení vlády č. 429/2000 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 429/2000 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 40 zákona č. 262/2006 Sb. references repealed act 429/2000 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_23add9a6f88d : Fault :=
  { id := "f_23add9a6f88d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "41", some 40⟩
    words := "nařízení vlády č. 436/2001 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 436/2001 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 41 zákona č. 262/2006 Sb. references repealed act 436/2001 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_cd0974af4b72 : Fault :=
  { id := "f_cd0974af4b72"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "42", some 41⟩
    words := "nařízení vlády č. 559/2002 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 559/2002 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 42 zákona č. 262/2006 Sb. references repealed act 559/2002 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_5119b8aed80c : Fault :=
  { id := "f_5119b8aed80c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "43", some 42⟩
    words := "nařízení vlády č. 463/2003 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 463/2003 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 43 zákona č. 262/2006 Sb. references repealed act 463/2003 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_52a4ec786a05 : Fault :=
  { id := "f_52a4ec786a05"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "44", some 43⟩
    words := "nařízení vlády č. 699/2004 Sb., kterým se mění nařízení vlády č. 303/1995 Sb., o minimální mzdě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 699/2004 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 44 zákona č. 262/2006 Sb. references repealed act 699/2004 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_902d21dba604 : Fault :=
  { id := "f_902d21dba604"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "45", some 44⟩
    words := "nařízení vlády č. 330/2003 Sb., o platových poměrech zaměstnanců ve veřejných službách a správě"
    evidence := .compilerNote "target act 330/2003 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 45 zákona č. 262/2006 Sb. references repealed act 330/2003 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_d9050f4c957a : Fault :=
  { id := "f_d9050f4c957a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "46", some 45⟩
    words := "nařízení vlády č. 637/2004 Sb., kterým se mění nařízení vlády č. 330/2003 Sb., o platových poměrech zaměstnanců ve veřejných službách a správě"
    evidence := .compilerNote "target act 637/2004 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 46 zákona č. 262/2006 Sb. references repealed act 637/2004 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4839f8f067a6 : Fault :=
  { id := "f_4839f8f067a6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "47", some 46⟩
    words := "nařízení vlády č. 213/2005 Sb., kterým se mění nařízení vlády č. 330/2003 Sb., o platových poměrech zaměstnanců ve veřejných službách a správě, ve znění nařízení vlády č. 637/2004 Sb., a nařízení vlády č. 469/2002 Sb., kterým se stanoví katalog prací a kvalifikační předpoklady a kterým se mění nařízení vlády o platových poměrech zaměstnanců ve veřejných službách a správě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 213/2005 Sb. repealed on 2011-01-01"
    note := "Active provision § 395 bod 47 zákona č. 262/2006 Sb. references repealed act 213/2005 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_82375aa8ad4e : Fault :=
  { id := "f_82375aa8ad4e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "47", some 46⟩
    words := "čl. I"
    evidence := .compilerNote "target act 213/2005 Sb. repealed on 2011-01-01"
    note := "Active provision § 395 bod 47 zákona č. 262/2006 Sb. references repealed act 213/2005 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_42904345a34a : Fault :=
  { id := "f_42904345a34a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "48", some 47⟩
    words := "nařízení vlády č. 307/2005 Sb., kterým se mění nařízení vlády č. 330/2003 Sb., o platových poměrech zaměstnanců ve veřejných službách a správě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 307/2005 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 48 zákona č. 262/2006 Sb. references repealed act 307/2005 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_9ea44f97b83e : Fault :=
  { id := "f_9ea44f97b83e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "49", some 48⟩
    words := "nařízení vlády č. 537/2005 Sb., kterým se mění nařízení vlády č. 330/2003 Sb., o platových poměrech zaměstnanců ve veřejných službách a správě, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 537/2005 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 49 zákona č. 262/2006 Sb. references repealed act 537/2005 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_efb2f2319f4e : Fault :=
  { id := "f_efb2f2319f4e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "5", some 4⟩
    words := "zákon č. 22/1985 Sb., kterým se mění a doplňuje § 92 a 105 zákoníku práce"
    evidence := .compilerNote "target act 22/1985 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 5 zákona č. 262/2006 Sb. references repealed act 22/1985 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_597225477399 : Fault :=
  { id := "f_597225477399"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "50", some 49⟩
    words := "vyhláška č. 140/1968 Sb., o pracovních úlevách a hospodářském zabezpečení studujících při zaměstnání"
    evidence := .compilerNote "target act 140/1968 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 50 zákona č. 262/2006 Sb. references repealed act 140/1968 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_faa7490c7123 : Fault :=
  { id := "f_faa7490c7123"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "52", some 51⟩
    words := "vyhláška č. 172/1973 Sb., o uvolňování pracovníků ze zaměstnání k výkonu funkce v Revolučním odborovém hnutí"
    evidence := .compilerNote "target act 172/1973 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 52 zákona č. 262/2006 Sb. references repealed act 172/1973 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4353d545f5ca : Fault :=
  { id := "f_4353d545f5ca"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "53", some 52⟩
    words := "vyhláška č. 75/1967 Sb., o dodatkové dovolené pracovníků, kteří konají práce zdraví škodlivé nebo zvlášť obtížné, a o náhradě za ztrátu na výdělku po skončení pracovní neschopnosti u některých nemocí z povolání"
    evidence := .compilerNote "target act 75/1967 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 53 zákona č. 262/2006 Sb. references repealed act 75/1967 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_a92189b67eff : Fault :=
  { id := "f_a92189b67eff"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "54", some 53⟩
    words := "vyhláška č. 45/1987 Sb., o zásadách pro zkrácení pracovní doby bez snížení mzdy ze zdravotních důvodů pracovníkům do 21 let věku v podzemí hlubinných dolů"
    evidence := .compilerNote "target act 45/1987 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 54 zákona č. 262/2006 Sb. references repealed act 45/1987 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_5217bf3ca057 : Fault :=
  { id := "f_5217bf3ca057"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "55", some 54⟩
    words := "vyhláška č. 95/1987 Sb., o dodatkové dovolené pracovníků, kteří pracují s chemickými karcinogeny"
    evidence := .compilerNote "target act 95/1987 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 55 zákona č. 262/2006 Sb. references repealed act 95/1987 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_26283ef2cec1 : Fault :=
  { id := "f_26283ef2cec1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "56", some 55⟩
    words := "vyhláška č. 96/1987 Sb., o zásadách pro zkrácení pracovní doby bez snížení mzdy ze zdravotních důvodů pracovníkům, kteří pracují s chemickými karcinogeny"
    evidence := .compilerNote "target act 96/1987 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 56 zákona č. 262/2006 Sb. references repealed act 96/1987 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_19dc12481da0 : Fault :=
  { id := "f_19dc12481da0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "57", some 56⟩
    words := "vyhláška č. 108/1989 Sb."
    evidence := .compilerNote "target act 108/1989 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 57 zákona č. 262/2006 Sb. references repealed act 108/1989 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_43002bc4f309 : Fault :=
  { id := "f_43002bc4f309"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "57", some 56⟩
    words := "vyhláška č. 96/1987 Sb., o zásadách pro zkrácení pracovní doby bez snížení mzdy ze zdravotních důvodů pracovníkům, kteří pracují s chemickými karcinogeny"
    evidence := .compilerNote "target act 96/1987 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 57 zákona č. 262/2006 Sb. references repealed act 96/1987 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_8e8ac0ea8755 : Fault :=
  { id := "f_8e8ac0ea8755"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "58", some 57⟩
    words := "vyhláška č. 104/1993 Sb., kterou se stanoví období s nižší potřebou práce organizací lesního hospodářství ve vlastnictví státu"
    evidence := .compilerNote "target act 104/1993 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 58 zákona č. 262/2006 Sb. references repealed act 104/1993 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_d7794e507e7d : Fault :=
  { id := "f_d7794e507e7d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "59", some 58⟩
    words := "vyhláška č. 275/1993 Sb., kterou se stanoví období s nižší potřebou práce organizací vojenských lesů a statků"
    evidence := .compilerNote "target act 275/1993 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 59 zákona č. 262/2006 Sb. references repealed act 275/1993 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_3e459fc618ce : Fault :=
  { id := "f_3e459fc618ce"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "6", some 5⟩
    words := "zákon č. 52/1987 Sb., kterým se mění a doplňují některá ustanovení zákoníku práce"
    evidence := .compilerNote "target act 52/1987 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 6 zákona č. 262/2006 Sb. references repealed act 52/1987 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_17db15d58693 : Fault :=
  { id := "f_17db15d58693"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "60", some 59⟩
    words := "vyhláška č. 18/1991 Sb., o jiných úkonech v obecném zájmu"
    evidence := .compilerNote "target act 18/1991 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 60 zákona č. 262/2006 Sb. references repealed act 18/1991 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_926256ba681b : Fault :=
  { id := "f_926256ba681b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "61", some 60⟩
    words := "vyhláška č. 367/1999 Sb., kterou se stanoví období s nižší potřebou práce provozovatelům a dopravcům na dráze celostátní a regionální"
    evidence := .compilerNote "target act 367/1999 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 61 zákona č. 262/2006 Sb. references repealed act 367/1999 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_0ace8cc5ee22 : Fault :=
  { id := "f_0ace8cc5ee22"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "7", some 6⟩
    words := "zákon č. 231/1992 Sb., kterým se mění a doplňuje zákoník práce a zákon o zaměstnanosti"
    evidence := .compilerNote "target act 231/1992 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 7 zákona č. 262/2006 Sb. references repealed act 231/1992 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_78f350a36a15 : Fault :=
  { id := "f_78f350a36a15"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "8", some 7⟩
    words := "zákon č. 74/1994 Sb., kterým se mění a doplňuje zákoník práce č. 65/1965 Sb., ve znění pozdějších předpisů, a některé další zákony"
    evidence := .compilerNote "target act 74/1994 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 8 zákona č. 262/2006 Sb. references repealed act 74/1994 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4627ae278e79 : Fault :=
  { id := "f_4627ae278e79"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "9", some 8⟩
    words := "zákon č. 74/1994 Sb., kterým se mění a doplňuje zákoník práce č. 65/1965 Sb., ve znění pozdějších předpisů, a některé další zákony"
    evidence := .compilerNote "target act 74/1994 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 9 zákona č. 262/2006 Sb. references repealed act 74/1994 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_4723dc51c94b : Fault :=
  { id := "f_4723dc51c94b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s395, "9", some 8⟩
    words := "zákon č. 220/1995 Sb."
    evidence := .compilerNote "target act 220/1995 Sb. repealed on 2007-01-01"
    note := "Active provision § 395 bod 9 zákona č. 262/2006 Sb. references repealed act 220/1995 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_8b9444fb9410 : Fault :=
  { id := "f_8b9444fb9410"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2006_262.S1.s396, "2", some 1⟩
    words := "441/1990 Sb."
    evidence := .compilerNote "repealed treaty 441/1990 Sb. ended 2009-04-24"
    note := "Účinné ustanovení § 396 odst. 2 zákona č. 262/2006 Sb. odkazuje na zrušenou nebo neúčinnou mezinárodní smlouvu 441/1990 Sb. (ukončena 2009-04-24)." }

noncomputable def f_ebba6da35617 : Fault :=
  { id := "f_ebba6da35617"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s264, "17", some 16⟩
    words := "zákoně č. 337/1992 Sb., o správě daní a poplatků"
    evidence := .compilerNote "target act 337/1992 Sb. repealed on 2011-01-01"
    note := "Active provision § 264 odst. 17 zákona č. 280/2009 Sb. references repealed act 337/1992 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_0f85035e7b53 : Fault :=
  { id := "f_0f85035e7b53"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "1", some 0⟩
    words := "Zákon č. 337/1992 Sb., o správě daní a poplatků"
    evidence := .compilerNote "target act 337/1992 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 1 zákona č. 280/2009 Sb. references repealed act 337/1992 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_32e62ef2ed18 : Fault :=
  { id := "f_32e62ef2ed18"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "2", some 1⟩
    words := "zákon č. 337/1992 Sb., o správě daní a poplatků"
    evidence := .compilerNote "target act 337/1992 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 2 zákona č. 280/2009 Sb. references repealed act 337/1992 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_8d7ebe80fd0e : Fault :=
  { id := "f_8d7ebe80fd0e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "2", some 1⟩
    words := "Zákon č. 255/1994 Sb."
    evidence := .compilerNote "target act 255/1994 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 2 zákona č. 280/2009 Sb. references repealed act 255/1994 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_01b127f3673d : Fault :=
  { id := "f_01b127f3673d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "3", some 2⟩
    words := "zákon č. 337/1992 Sb., o správě daní a poplatků"
    evidence := .compilerNote "target act 337/1992 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 3 zákona č. 280/2009 Sb. references repealed act 337/1992 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_061cc90a77b8 : Fault :=
  { id := "f_061cc90a77b8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "3", some 2⟩
    words := "Zákon č. 323/1996 Sb."
    evidence := .compilerNote "target act 323/1996 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 3 zákona č. 280/2009 Sb. references repealed act 323/1996 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_2ade81d06abc : Fault :=
  { id := "f_2ade81d06abc"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "4", some 3⟩
    words := "Vyhláška č. 299/1993 Sb., kterou se zmocňují územní finanční orgány k promíjení příslušenství daně"
    evidence := .compilerNote "target act 299/1993 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 4 zákona č. 280/2009 Sb. references repealed act 299/1993 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_9c1a74ee23fe : Fault :=
  { id := "f_9c1a74ee23fe"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "5", some 4⟩
    words := "Vyhláška č. 209/2003 Sb., kterou se mění vyhláška č. 299/1993 Sb., kterou se zmocňují územní finanční orgány k promíjení příslušenství daně"
    evidence := .compilerNote "target act 209/2003 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 5 zákona č. 280/2009 Sb. references repealed act 209/2003 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_d2a145d2e8c1 : Fault :=
  { id := "f_d2a145d2e8c1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "6", some 5⟩
    words := "Vyhláška č. 25/1994 Sb., o formě provádění evidence daní a o převodu daní jejich příjemcům"
    evidence := .compilerNote "target act 25/1994 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 6 zákona č. 280/2009 Sb. references repealed act 25/1994 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_778cff680804 : Fault :=
  { id := "f_778cff680804"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "7", some 6⟩
    words := "vyhláška č. 25/1994 Sb., o formě provádění evidence daní a o převodu daní jejich příjemcům"
    evidence := .compilerNote "target act 25/1994 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 7 zákona č. 280/2009 Sb. references repealed act 25/1994 Sb. (repealed/ended 2011-01-01)" }

theorem ok0 : [f_bb14d60ca866, f_d623e0ff43f4, f_8a2d747a7ca1, f_ba86dc6c5d4b, f_d7c632aa5c11, f_6d59d1807dfa, f_4994de8a9628, f_4cae2feb97b0, f_f4177d0d8c99, f_a9ae56a7f035].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_a18d29373eaa, f_c6daffe70ee1, f_fb30fadca417, f_06c37eff4e9e, f_e37574505348, f_0227cf0c2ffd, f_dd47659632ab, f_9139e30bd560, f_37582e8540cd, f_33ba8b4a8c56].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_16f50d103df2, f_e400e531b934, f_620a34812873, f_47a4fc2cd277, f_5d2223a98eea, f_9eb538b0c370, f_39eb8fca96e7, f_6a8964426abd, f_99049d189e8e, f_411381f02038].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_17601d4ddffc, f_fcfd689bf581, f_af9e2352c54f, f_bb82ce6bbf0f, f_7c99be0be7e9, f_bd62c453f3e5, f_c672609e3125, f_05feff99108f, f_c4686c61f461, f_4c01a0d68ccd].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_00fa2d85f2a0, f_d5ce92866e3f, f_f5aec0763975, f_b0d11aba6bca, f_fcc789f53815, f_d2872602c9f4, f_e8238318f357, f_cd7f4ddf883a, f_4f10aa9b8737, f_80ab5c4a2f6c].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_294bf953cbb3, f_fe75988f15c6, f_42b6d4b901b2, f_6fe60a7f8198, f_58384e3c2c9d, f_41b0d99dff92, f_838d470f8f82, f_f99a14275959, f_3d1ff50d310b, f_245695b74ee5].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_4564aa876ea2, f_23add9a6f88d, f_cd0974af4b72, f_5119b8aed80c, f_52a4ec786a05, f_902d21dba604, f_d9050f4c957a, f_4839f8f067a6, f_82375aa8ad4e, f_42904345a34a].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_9ea44f97b83e, f_efb2f2319f4e, f_597225477399, f_faa7490c7123, f_4353d545f5ca, f_a92189b67eff, f_5217bf3ca057, f_26283ef2cec1, f_19dc12481da0, f_43002bc4f309].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8e8ac0ea8755, f_d7794e507e7d, f_3e459fc618ce, f_17db15d58693, f_926256ba681b, f_0ace8cc5ee22, f_78f350a36a15, f_4627ae278e79, f_4723dc51c94b, f_8b9444fb9410].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_ebba6da35617, f_0f85035e7b53, f_32e62ef2ed18, f_8d7ebe80fd0e, f_01b127f3673d, f_061cc90a77b8, f_2ade81d06abc, f_9c1a74ee23fe, f_d2a145d2e8c1, f_778cff680804].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_bb14d60ca866, f_d623e0ff43f4, f_8a2d747a7ca1, f_ba86dc6c5d4b, f_d7c632aa5c11, f_6d59d1807dfa, f_4994de8a9628, f_4cae2feb97b0, f_f4177d0d8c99, f_a9ae56a7f035, f_a18d29373eaa, f_c6daffe70ee1, f_fb30fadca417, f_06c37eff4e9e, f_e37574505348, f_0227cf0c2ffd, f_dd47659632ab, f_9139e30bd560, f_37582e8540cd, f_33ba8b4a8c56, f_16f50d103df2, f_e400e531b934, f_620a34812873, f_47a4fc2cd277, f_5d2223a98eea, f_9eb538b0c370, f_39eb8fca96e7, f_6a8964426abd, f_99049d189e8e, f_411381f02038, f_17601d4ddffc, f_fcfd689bf581, f_af9e2352c54f, f_bb82ce6bbf0f, f_7c99be0be7e9, f_bd62c453f3e5, f_c672609e3125, f_05feff99108f, f_c4686c61f461, f_4c01a0d68ccd, f_00fa2d85f2a0, f_d5ce92866e3f, f_f5aec0763975, f_b0d11aba6bca, f_fcc789f53815, f_d2872602c9f4, f_e8238318f357, f_cd7f4ddf883a, f_4f10aa9b8737, f_80ab5c4a2f6c, f_294bf953cbb3, f_fe75988f15c6, f_42b6d4b901b2, f_6fe60a7f8198, f_58384e3c2c9d, f_41b0d99dff92, f_838d470f8f82, f_f99a14275959, f_3d1ff50d310b, f_245695b74ee5, f_4564aa876ea2, f_23add9a6f88d, f_cd0974af4b72, f_5119b8aed80c, f_52a4ec786a05, f_902d21dba604, f_d9050f4c957a, f_4839f8f067a6, f_82375aa8ad4e, f_42904345a34a, f_9ea44f97b83e, f_efb2f2319f4e, f_597225477399, f_faa7490c7123, f_4353d545f5ca, f_a92189b67eff, f_5217bf3ca057, f_26283ef2cec1, f_19dc12481da0, f_43002bc4f309, f_8e8ac0ea8755, f_d7794e507e7d, f_3e459fc618ce, f_17db15d58693, f_926256ba681b, f_0ace8cc5ee22, f_78f350a36a15, f_4627ae278e79, f_4723dc51c94b, f_8b9444fb9410, f_ebba6da35617, f_0f85035e7b53, f_32e62ef2ed18, f_8d7ebe80fd0e, f_01b127f3673d, f_061cc90a77b8, f_2ade81d06abc, f_9c1a74ee23fe, f_d2a145d2e8c1, f_778cff680804]

end CzLaw.Faults.RefToInactive.F1
