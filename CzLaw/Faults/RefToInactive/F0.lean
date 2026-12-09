import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1961_141.S0
import CzLaw.Acts.A1961_141.S1
import CzLaw.Acts.A1963_99.S0
import CzLaw.Acts.A1963_99.S1
import CzLaw.Acts.A1992_586.S0
import CzLaw.Acts.A1993_1.S0

namespace CzLaw.Faults.RefToInactive.F0
open CzLaw

noncomputable def f_2bc1723b6b62 : Fault :=
  { id := "f_2bc1723b6b62"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S0.s100, "3", some 2⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 100 odst. 3 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_73a804870e62 : Fault :=
  { id := "f_73a804870e62"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S0.s258, "1/d", some 4⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 258 odst. 1 písm. d) zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_3cf6d4374d0e : Fault :=
  { id := "f_3cf6d4374d0e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S0.s265b, "1/i", some 9⟩
    words := "trestním zákoně"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 265b odst. 1 písm. i) zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_48f83ea53ade : Fault :=
  { id := "f_48f83ea53ade"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s320, "1", some 0⟩
    words := "o výkonu trestu odnětí svobody"
    evidence := .compilerNote "target act 59/1965 Sb. repealed on 2000-01-01"
    note := "Active provision § 320 odst. 1 zákona č. 141/1961 Sb. references repealed act 59/1965 Sb. (repealed/ended 2000-01-01)" }

noncomputable def f_46db3dac2037 : Fault :=
  { id := "f_46db3dac2037"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s320, "3", some 2⟩
    words := "tr. zák."
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 320 odst. 3 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_813a40b81fa0 : Fault :=
  { id := "f_813a40b81fa0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s320, "3", some 2⟩
    words := "§ 36 odst. 2"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 320 odst. 3 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_726f1c925cac : Fault :=
  { id := "f_726f1c925cac"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s363, "", none⟩
    words := "tr. zák."
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 363 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_f91ca5d192bf : Fault :=
  { id := "f_f91ca5d192bf"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s363, "", none⟩
    words := "§ 69 odst. 3"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 363 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_0a0712ee3008 : Fault :=
  { id := "f_0a0712ee3008"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s465, "1", some 0⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 465 odst. 1 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_a9df07611bfa : Fault :=
  { id := "f_a9df07611bfa"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s465, "2", some 1⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 465 odst. 2 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_c0c314910562 : Fault :=
  { id := "f_c0c314910562"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s467, "", none⟩
    words := "Zákon č. 64/1956 Sb., o trestním řízení soudním"
    evidence := .compilerNote "target act 64/1956 Sb. repealed on 1962-01-01"
    note := "Active provision § 467 zákona č. 141/1961 Sb. references repealed act 64/1956 Sb. (repealed/ended 1962-01-01)" }

noncomputable def f_0dd5bf3ab3ef : Fault :=
  { id := "f_0dd5bf3ab3ef"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s7a, "2/b", some 3⟩
    words := "zákona o platebním styku"
    evidence := .compilerNote "target act 124/2002 Sb. repealed on 2009-11-01"
    note := "Active provision § 7a odst. 2 písm. b) zákona č. 141/1961 Sb. references repealed act 124/2002 Sb. (repealed/ended 2009-11-01)" }

noncomputable def f_2c44d54eb6d1 : Fault :=
  { id := "f_2c44d54eb6d1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1961_141.S1.s99, "3", some 2⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 99 odst. 3 zákona č. 141/1961 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_0f05db3bd4d8 : Fault :=
  { id := "f_0f05db3bd4d8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S0.s262a, "1", some 0⟩
    words := "notářského řádu"
    evidence := .compilerNote "target act 120/1983 Sb. repealed on 2024-01-01"
    note := "Active provision § 262a odst. 1 zákona č. 99/1963 Sb. references repealed act 120/1983 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_0ef5c1ba411b : Fault :=
  { id := "f_0ef5c1ba411b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "1", some 0⟩
    words := "občanský soudní řád"
    evidence := .compilerNote "target act 142/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 1 zákona č. 99/1963 Sb. references repealed act 142/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_206c1fc0df39 : Fault :=
  { id := "f_206c1fc0df39"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "1", some 0⟩
    words := "zákon č. 142/1950 Sb."
    evidence := .compilerNote "target act 142/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 1 zákona č. 99/1963 Sb. references repealed act 142/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_3efb7e4894fc : Fault :=
  { id := "f_3efb7e4894fc"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "10", some 9⟩
    words := "vládní nařízení č. 176/1950 Sb."
    evidence := .compilerNote "target act 176/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 10 zákona č. 99/1963 Sb. references repealed act 176/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_e9c8a61ff863 : Fault :=
  { id := "f_e9c8a61ff863"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "11", some 10⟩
    words := "vládní nařízení č. 177/1950 Sb."
    evidence := .compilerNote "target act 177/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 11 zákona č. 99/1963 Sb. references repealed act 177/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_9ce9da8252f3 : Fault :=
  { id := "f_9ce9da8252f3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "12", some 11⟩
    words := "nařízení ministra spravedlnosti č. 178/1950 Sb."
    evidence := .compilerNote "target act 178/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 12 zákona č. 99/1963 Sb. references repealed act 178/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_9d01143a1fe1 : Fault :=
  { id := "f_9d01143a1fe1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "13", some 12⟩
    words := "nařízení ministra spravedlnosti č. 180/1950 Sb., o exekuci na peněžité pohledávky a plat"
    evidence := .compilerNote "target act 180/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 13 zákona č. 99/1963 Sb. references repealed act 180/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_49f99612314f : Fault :=
  { id := "f_49f99612314f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "14", some 13⟩
    words := "nařízení ministra spravedlnosti č. 95/1952 Sb., kterým se vydává jednací řád pro soudy"
    evidence := .compilerNote "target act 95/1952 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 14 zákona č. 99/1963 Sb. references repealed act 95/1952 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_d25467f0f2d1 : Fault :=
  { id := "f_d25467f0f2d1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "15", some 14⟩
    words := "nařízení ministra spravedlnosti č. 12/1953 Sb., o rozsahu a podmínkách přípustnosti exekuce na pohledávky z dodávek zemědělských výrobků státu"
    evidence := .compilerNote "target act 12/1953 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 15 zákona č. 99/1963 Sb. references repealed act 12/1953 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_86d2c0128269 : Fault :=
  { id := "f_86d2c0128269"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "16", some 15⟩
    words := "356/1952 Ú. l. (č. 409/1952 Ú. v.)"
    evidence := .compilerNote "target act 356/1952 Ú. l. repealed on 1964-04-01"
    note := "Active provision § 375 bod 16 zákona č. 99/1963 Sb. references repealed act 356/1952 Ú. l. (repealed/ended 1964-04-01)" }

noncomputable def f_8e881be8bc01 : Fault :=
  { id := "f_8e881be8bc01"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "17", some 16⟩
    words := "149/1958 Ú. l."
    evidence := .compilerNote "target act 149/1958 Ú. l. repealed on 1964-04-01"
    note := "Active provision § 375 bod 17 zákona č. 99/1963 Sb. references repealed act 149/1958 Ú. l. (repealed/ended 1964-04-01)" }

noncomputable def f_272fad64ca72 : Fault :=
  { id := "f_272fad64ca72"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "18", some 17⟩
    words := "nařízení ministra spravedlnosti č. 41/1960 Sb., o sídlech a obvodech lidových soudů a sídlech a obvodech krajských soudů"
    evidence := .compilerNote "target act 41/1960 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 18 zákona č. 99/1963 Sb. references repealed act 41/1960 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_fb769e125922 : Fault :=
  { id := "f_fb769e125922"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "2", some 1⟩
    words := "zákon č. 68/1952 Sb."
    evidence := .compilerNote "target act 68/1952 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 2 zákona č. 99/1963 Sb. references repealed act 68/1952 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_52284a42b4d8 : Fault :=
  { id := "f_52284a42b4d8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "3", some 2⟩
    words := "zákona č. 84/1952 Sb."
    evidence := .compilerNote "target act 84/1952 Sb. repealed on 1990-01-01"
    note := "Active provision § 375 bod 3 zákona č. 99/1963 Sb. references repealed act 84/1952 Sb. (repealed/ended 1990-01-01)" }

noncomputable def f_f9f9c18f2898 : Fault :=
  { id := "f_f9f9c18f2898"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "3", some 2⟩
    words := "§ 6 odst. 2"
    evidence := .compilerNote "target act 84/1952 Sb. repealed on 1990-01-01"
    note := "Active provision § 375 bod 3 zákona č. 99/1963 Sb. references repealed act 84/1952 Sb. (repealed/ended 1990-01-01)" }

noncomputable def f_82e3d042eddd : Fault :=
  { id := "f_82e3d042eddd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "4", some 3⟩
    words := "zákona č. 85/1952 Sb., o pojišťovnictví"
    evidence := .compilerNote "target act 85/1952 Sb. repealed on 1967-01-01"
    note := "Active provision § 375 bod 4 zákona č. 99/1963 Sb. references repealed act 85/1952 Sb. (repealed/ended 1967-01-01)" }

noncomputable def f_b18d0f7b1317 : Fault :=
  { id := "f_b18d0f7b1317"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "4", some 3⟩
    words := "§ 7"
    evidence := .compilerNote "target act 85/1952 Sb. repealed on 1967-01-01"
    note := "Active provision § 375 bod 4 zákona č. 99/1963 Sb. references repealed act 85/1952 Sb. (repealed/ended 1967-01-01)" }

noncomputable def f_0d60ec3882b3 : Fault :=
  { id := "f_0d60ec3882b3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "5", some 4⟩
    words := "zákona č. 115/1953 Sb., o právu autorském"
    evidence := .compilerNote "target act 115/1953 Sb. repealed on 1965-07-01"
    note := "Active provision § 375 bod 5 zákona č. 99/1963 Sb. references repealed act 115/1953 Sb. (repealed/ended 1965-07-01)" }

noncomputable def f_85f6e3fa2062 : Fault :=
  { id := "f_85f6e3fa2062"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "5", some 4⟩
    words := "§ 57 až 60"
    evidence := .compilerNote "target act 115/1953 Sb. repealed on 1965-07-01"
    note := "Active provision § 375 bod 5 zákona č. 99/1963 Sb. references repealed act 115/1953 Sb. (repealed/ended 1965-07-01)" }

noncomputable def f_7bd8a82fc9e7 : Fault :=
  { id := "f_7bd8a82fc9e7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "6", some 5⟩
    words := "zákonné opatření předsednictva Národního shromáždění č. 57/1955 Sb."
    evidence := .compilerNote "target act 57/1955 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 6 zákona č. 99/1963 Sb. references repealed act 57/1955 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_61150fdd6e4e : Fault :=
  { id := "f_61150fdd6e4e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "7", some 6⟩
    words := "zákonné opatření předsednictva Národního shromáždění č. 63/1955 Sb., o soudní exekuci odepsáním z účtu u peněžního ústavu"
    evidence := .compilerNote "target act 63/1955 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 7 zákona č. 99/1963 Sb. references repealed act 63/1955 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_9fd6d8d0ec85 : Fault :=
  { id := "f_9fd6d8d0ec85"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "8", some 7⟩
    words := "zákon č. 46/1959 Sb."
    evidence := .compilerNote "target act 46/1959 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 8 zákona č. 99/1963 Sb. references repealed act 46/1959 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_bc98e04472fd : Fault :=
  { id := "f_bc98e04472fd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s375, "9", some 8⟩
    words := "vládní nařízení č. 175/1950 Sb."
    evidence := .compilerNote "target act 175/1950 Sb. repealed on 1964-04-01"
    note := "Active provision § 375 bod 9 zákona č. 99/1963 Sb. references repealed act 175/1950 Sb. (repealed/ended 1964-04-01)" }

noncomputable def f_10032789b1ea : Fault :=
  { id := "f_10032789b1ea"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1963_99.S1.s88, "h", some 7⟩
    words := "o veřejných dražbách"
    evidence := .compilerNote "target act 26/2000 Sb. repealed on 2025-01-01"
    note := "Active provision § 88 písm. h) zákona č. 99/1963 Sb. references repealed act 26/2000 Sb. (repealed/ended 2025-01-01)" }

noncomputable def f_d75a112bb307 : Fault :=
  { id := "f_d75a112bb307"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s19b, "1/g/1", some 15⟩
    words := "č. 481/2000 Sb."
    evidence := .compilerNote "target act 481/2000 Sb. repealed on 2016-04-01"
    note := "Active provision § 19b odst. 1 písm. g) bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 481/2000 Sb. (repealed/ended 2016-04-01)" }

noncomputable def f_7a5167693825 : Fault :=
  { id := "f_7a5167693825"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y", some 59⟩
    words := "zákona č. 499/1990 Sb."
    evidence := .compilerNote "target act 499/1990 Sb. repealed on 2024-01-01"
    note := "Active provision § 24 odst. 2 písm. y) zákona České národní rady č. 586/1992 Sb. references repealed act 499/1990 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_53601824df47 : Fault :=
  { id := "f_53601824df47"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s30d, "1", some 0⟩
    words := "zákona č. 22/1958 Sb., o kulturních památkách"
    evidence := .compilerNote "target act 22/1958 Sb. repealed on 1988-01-01"
    note := "Active provision § 30d odst. 1 zákona České národní rady č. 586/1992 Sb. references repealed act 22/1958 Sb. (repealed/ended 1988-01-01)" }

noncomputable def f_f13124c364fd : Fault :=
  { id := "f_f13124c364fd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s34f, "2/a", some 2⟩
    words := "školského zákona"
    evidence := .compilerNote "target act 186/1960 Sb. repealed on 1984-09-01"
    note := "Active provision § 34f odst. 2 písm. a) zákona České národní rady č. 586/1992 Sb. references repealed act 186/1960 Sb. (repealed/ended 1984-09-01)" }

noncomputable def f_87d1fceaf792 : Fault :=
  { id := "f_87d1fceaf792"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s4, "1/f/6", some 28⟩
    words := "odškodnění"
    evidence := .compilerNote "target act 440/2001 Sb. repealed on 2014-01-01"
    note := "Active provision § 4 odst. 1 písm. f) bod 6 zákona České národní rady č. 586/1992 Sb. references repealed act 440/2001 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_4e3d121db8b5 : Fault :=
  { id := "f_4e3d121db8b5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "18", some 21⟩
    words := "zákoníku práce"
    evidence := .compilerNote "target act 65/1965 Sb. repealed on 2007-01-01"
    note := "Active provision § 40 odst. 18 zákona České národní rady č. 586/1992 Sb. references repealed act 65/1965 Sb. (repealed/ended 2007-01-01)" }

noncomputable def f_6e7f3dc0d58e : Fault :=
  { id := "f_6e7f3dc0d58e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "2", some 1⟩
    words := "zákona č. 389/1990 Sb., o dani z příjmů obyvatelstva"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 2 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_c04c4d8c8cbd : Fault :=
  { id := "f_c04c4d8c8cbd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "2", some 1⟩
    words := "§ 28 odst. 5"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 2 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_043a25ab97dd : Fault :=
  { id := "f_043a25ab97dd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "3", some 2⟩
    words := "zákona č. 389/1990 Sb., o dani z příjmů obyvatelstva"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 3 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_f70828fe67a6 : Fault :=
  { id := "f_f70828fe67a6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "3", some 2⟩
    words := "zákona č. 145/1961 Sb."
    evidence := .compilerNote "target act 145/1961 Sb. repealed on 1991-01-01"
    note := "Active provision § 40 odst. 3 zákona České národní rady č. 586/1992 Sb. references repealed act 145/1961 Sb. (repealed/ended 1991-01-01)" }

noncomputable def f_68354eb7db73 : Fault :=
  { id := "f_68354eb7db73"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "5", some 4⟩
    words := "zákona č. 389/1990 Sb."
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 5 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_999da0d2a375 : Fault :=
  { id := "f_999da0d2a375"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "5", some 4⟩
    words := "§ 28 odst. 7"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 5 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_a21e55cfa8a9 : Fault :=
  { id := "f_a21e55cfa8a9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "5", some 4⟩
    words := "§ 28 odst. 4"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 5 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_b3a3f792016e : Fault :=
  { id := "f_b3a3f792016e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "5", some 4⟩
    words := "Zákon č. 389/1990 Sb., o dani z příjmů obyvatelstva"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 5 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_126de6be5222 : Fault :=
  { id := "f_126de6be5222"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "zákona č. 36/1965 Sb., o dani z příjmů z literární a umělecké činnosti"
    evidence := .compilerNote "target act 36/1965 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 36/1965 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_1430c5d3dc01 : Fault :=
  { id := "f_1430c5d3dc01"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "§ 22 odst. 3"
    evidence := .compilerNote "target act 76/1952 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 76/1952 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_2555c41bb9e5 : Fault :=
  { id := "f_2555c41bb9e5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "§ 27"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_92684b13be3a : Fault :=
  { id := "f_92684b13be3a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "zákona č. 76/1952 Sb., o dani ze mzdy"
    evidence := .compilerNote "target act 76/1952 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 76/1952 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_b22929decc64 : Fault :=
  { id := "f_b22929decc64"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "§ 16 odst. 2"
    evidence := .compilerNote "target act 36/1965 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 36/1965 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_c84747ed68c8 : Fault :=
  { id := "f_c84747ed68c8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "6", some 5⟩
    words := "zákona č. 389/1990 Sb., o dani z příjmů obyvatelstva"
    evidence := .compilerNote "target act 389/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 6 zákona České národní rady č. 586/1992 Sb. references repealed act 389/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_ab71ea8a868c : Fault :=
  { id := "f_ab71ea8a868c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "8", some 11⟩
    words := "vyhláška č. 586/1990 Sb., o odpisování základních prostředků"
    evidence := .compilerNote "target act 586/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 40 odst. 8 zákona České národní rady č. 586/1992 Sb. references repealed act 586/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_623dfc1dba79 : Fault :=
  { id := "f_623dfc1dba79"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "1", some 0⟩
    words := "zákona č. 578/1991 Sb."
    evidence := .compilerNote "target act 578/1991 Sb. repealed on 2024-01-01"
    note := "Active provision § 41 bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 578/1991 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8ea4bd2fa770 : Fault :=
  { id := "f_8ea4bd2fa770"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "1", some 0⟩
    words := "zákona č. 71/1957 Sb."
    evidence := .compilerNote "target act 71/1957 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 71/1957 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_ce85b4dc0e9c : Fault :=
  { id := "f_ce85b4dc0e9c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "1", some 0⟩
    words := "zákona č. 101/1964 Sb."
    evidence := .compilerNote "target act 101/1964 Sb. repealed on 1976-01-01"
    note := "Active provision § 41 bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 101/1964 Sb. (repealed/ended 1976-01-01)" }

noncomputable def f_eae185b35d67 : Fault :=
  { id := "f_eae185b35d67"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "1", some 0⟩
    words := "zákon č. 76/1952 Sb., o dani ze mzdy"
    evidence := .compilerNote "target act 76/1952 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 76/1952 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_2f734bb09049 : Fault :=
  { id := "f_2f734bb09049"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "10", some 9⟩
    words := "nařízení vlády České republiky č. 554/1991 Sb., o osvobození některých příjmů od daně z příjmů obyvatelstva a daňových úlevách pro začínající samostatně hospodařící rolníky"
    evidence := .compilerNote "target act 554/1991 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 10 zákona České národní rady č. 586/1992 Sb. references repealed act 554/1991 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_177fd78a1f5c : Fault :=
  { id := "f_177fd78a1f5c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "11", some 10⟩
    words := "161/1976 Sb., kterou se provádí zákon o dani ze mzdy"
    evidence := .compilerNote "target act 161/1976 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 11 zákona České národní rady č. 586/1992 Sb. references repealed act 161/1976 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_59de6e437dec : Fault :=
  { id := "f_59de6e437dec"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "11", some 10⟩
    words := "vyhlášky č. 86/1984 Sb."
    evidence := .compilerNote "target act 86/1984 Sb. repealed on 2024-01-01"
    note := "Active provision § 41 bod 11 zákona České národní rady č. 586/1992 Sb. references repealed act 86/1984 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_e44a3b9e3af3 : Fault :=
  { id := "f_e44a3b9e3af3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "11", some 10⟩
    words := "zákona č. 578/1991 Sb."
    evidence := .compilerNote "target act 578/1991 Sb. repealed on 2024-01-01"
    note := "Active provision § 41 bod 11 zákona České národní rady č. 586/1992 Sb. references repealed act 578/1991 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_e9a87ad333d7 : Fault :=
  { id := "f_e9a87ad333d7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "11", some 10⟩
    words := "č. 161/1976 Sb."
    evidence := .compilerNote "target act 161/1976 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 11 zákona České národní rady č. 586/1992 Sb. references repealed act 161/1976 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_983ac5301490 : Fault :=
  { id := "f_983ac5301490"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "12", some 11⟩
    words := "vyhlášky č. 86/1984 Sb."
    evidence := .compilerNote "target act 86/1984 Sb. repealed on 2024-01-01"
    note := "Active provision § 41 bod 12 zákona České národní rady č. 586/1992 Sb. references repealed act 86/1984 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_f1655eaae94d : Fault :=
  { id := "f_f1655eaae94d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "12", some 11⟩
    words := "vyhláška ministerstva financí č. 184/1968 Sb., k provedení zákona o dani z příjmů z literární a umělecké činnosti"
    evidence := .compilerNote "target act 184/1968 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 12 zákona České národní rady č. 586/1992 Sb. references repealed act 184/1968 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_c2ec54ff6153 : Fault :=
  { id := "f_c2ec54ff6153"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "13", some 12⟩
    words := "vyhláška federálního ministerstva financí č. 215/1988 Sb., kterou se provádí zákon o zemědělské dani"
    evidence := .compilerNote "target act 215/1988 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 13 zákona České národní rady č. 586/1992 Sb. references repealed act 215/1988 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_c84829240c23 : Fault :=
  { id := "f_c84829240c23"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "14", some 13⟩
    words := "vyhláška federálního ministerstva financí č. 192/1989 Sb., kterou se provádí zákon o odvodech do státního rozpočtu"
    evidence := .compilerNote "target act 192/1989 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 14 zákona České národní rady č. 586/1992 Sb. references repealed act 192/1989 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_ce575f7b0780 : Fault :=
  { id := "f_ce575f7b0780"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "15", some 14⟩
    words := "vyhláška federálního ministerstva financí č. 193/1989 Sb., kterou se provádí zákon o důchodové dani"
    evidence := .compilerNote "target act 193/1989 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 15 zákona České národní rady č. 586/1992 Sb. references repealed act 193/1989 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_39eadabf6d95 : Fault :=
  { id := "f_39eadabf6d95"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "16", some 15⟩
    words := "vyhláška federálního ministerstva financí č. 211/1989 Sb., o financování některých zařízení společenské spotřeby a některých činností"
    evidence := .compilerNote "target act 211/1989 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 16 zákona České národní rady č. 586/1992 Sb. references repealed act 211/1989 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_046be9d29380 : Fault :=
  { id := "f_046be9d29380"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "17", some 16⟩
    words := "vyhláška federálního ministerstva financí č. 586/1990 Sb., o odpisování základních prostředků"
    evidence := .compilerNote "target act 586/1990 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 17 zákona České národní rady č. 586/1992 Sb. references repealed act 586/1990 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_6990f917ce04 : Fault :=
  { id := "f_6990f917ce04"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "18", some 17⟩
    words := "1/1972 Sb."
    evidence := .compilerNote "target act 1/1972 Sb. repealed on 1990-11-24"
    note := "Active provision § 41 bod 18 zákona České národní rady č. 586/1992 Sb. references repealed act 1/1972 Sb. (repealed/ended 1990-11-24)" }

noncomputable def f_0aa064caf950 : Fault :=
  { id := "f_0aa064caf950"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "2", some 1⟩
    words := "zákona č. 88/1952 Sb., o materiálním zabezpečení příslušníků ozbrojených sil"
    evidence := .compilerNote "target act 88/1952 Sb. repealed on 1992-11-01"
    note := "Active provision § 41 bod 2 zákona České národní rady č. 586/1992 Sb. references repealed act 88/1952 Sb. (repealed/ended 1992-11-01)" }

noncomputable def f_7b60405d2ab9 : Fault :=
  { id := "f_7b60405d2ab9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "2", some 1⟩
    words := "§ 8"
    evidence := .compilerNote "target act 88/1952 Sb. repealed on 1992-11-01"
    note := "Active provision § 41 bod 2 zákona České národní rady č. 586/1992 Sb. references repealed act 88/1952 Sb. (repealed/ended 1992-11-01)" }

noncomputable def f_15f6af896bf8 : Fault :=
  { id := "f_15f6af896bf8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "22", some 21⟩
    words := "zákona č. 121/1975 Sb., o sociálním zabezpečení"
    evidence := .compilerNote "target act 121/1975 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 22 zákona České národní rady č. 586/1992 Sb. references repealed act 121/1975 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_a7ea5d63c5d7 : Fault :=
  { id := "f_a7ea5d63c5d7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "24", some 23⟩
    words := "1/1978 Sb."
    evidence := .compilerNote "target act 1/1978 Sb. repealed on 1992-01-01"
    note := "Active provision § 41 bod 24 zákona České národní rady č. 586/1992 Sb. references repealed act 1/1978 Sb. (repealed/ended 1992-01-01)" }

noncomputable def f_e08d1cab91f5 : Fault :=
  { id := "f_e08d1cab91f5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "25", some 24⟩
    words := "15/1978 Sb."
    evidence := .compilerNote "target act 15/1978 Sb. repealed on 1990-10-15"
    note := "Active provision § 41 bod 25 zákona České národní rady č. 586/1992 Sb. references repealed act 15/1978 Sb. (repealed/ended 1990-10-15)" }

noncomputable def f_3163dee980a6 : Fault :=
  { id := "f_3163dee980a6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "27", some 26⟩
    words := "11/1979 Sb."
    evidence := .compilerNote "target act 11/1979 Sb. repealed on 1995-01-01"
    note := "Active provision § 41 bod 27 zákona České národní rady č. 586/1992 Sb. references repealed act 11/1979 Sb. (repealed/ended 1995-01-01)" }

noncomputable def f_bd6841214b2c : Fault :=
  { id := "f_bd6841214b2c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "29", some 28⟩
    words := "zákona č. 121/1975 Sb., o sociálním zabezpečení"
    evidence := .compilerNote "target act 121/1975 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 29 zákona České národní rady č. 586/1992 Sb. references repealed act 121/1975 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_cd5621877ef3 : Fault :=
  { id := "f_cd5621877ef3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "32", some 31⟩
    words := "14/1983 Sb."
    evidence := .compilerNote "target act 14/1983 Sb. repealed on 1991-11-01"
    note := "Active provision § 41 bod 32 zákona České národní rady č. 586/1992 Sb. references repealed act 14/1983 Sb. (repealed/ended 1991-11-01)" }

noncomputable def f_8f4cb609992f : Fault :=
  { id := "f_8f4cb609992f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "33", some 32⟩
    words := "zákona č. 108/1984 Sb., o zvýšení některých nízkých důchodů a o dalších změnách v sociálním zabezpečení"
    evidence := .compilerNote "target act 108/1984 Sb. repealed on 1988-10-01"
    note := "Active provision § 41 bod 33 zákona České národní rady č. 586/1992 Sb. references repealed act 108/1984 Sb. (repealed/ended 1988-10-01)" }

noncomputable def f_7cd51665fc26 : Fault :=
  { id := "f_7cd51665fc26"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "36", some 35⟩
    words := "26/1985 Sb."
    evidence := .compilerNote "target act 26/1985 Sb. repealed on 1994-06-01"
    note := "Active provision § 41 bod 36 zákona České národní rady č. 586/1992 Sb. references repealed act 26/1985 Sb. (repealed/ended 1994-06-01)" }

noncomputable def f_24697d631d0f : Fault :=
  { id := "f_24697d631d0f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "4", some 3⟩
    words := "zákona č. 100/1970 Sb., o služebním poměru příslušníků Sboru národní bezpečnosti"
    evidence := .compilerNote "target act 100/1970 Sb. repealed on 1992-07-01"
    note := "Active provision § 41 bod 4 zákona České národní rady č. 586/1992 Sb. references repealed act 100/1970 Sb. (repealed/ended 1992-07-01)" }

noncomputable def f_f2330c19e90b : Fault :=
  { id := "f_f2330c19e90b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "4", some 3⟩
    words := "§ 51"
    evidence := .compilerNote "target act 100/1970 Sb. repealed on 1992-07-01"
    note := "Active provision § 41 bod 4 zákona České národní rady č. 586/1992 Sb. references repealed act 100/1970 Sb. (repealed/ended 1992-07-01)" }

noncomputable def f_27e80bda7edb : Fault :=
  { id := "f_27e80bda7edb"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s41, "9", some 8⟩
    words := "nařízení vlády České socialistické republiky č. 207/1989 Sb., o provádění odvodu ze zisku na základě finančního plánu"
    evidence := .compilerNote "target act 207/1989 Sb. repealed on 1993-01-01"
    note := "Active provision § 41 bod 9 zákona České národní rady č. 586/1992 Sb. references repealed act 207/1989 Sb. (repealed/ended 1993-01-01)" }

noncomputable def f_14a94c130ad2 : Fault :=
  { id := "f_14a94c130ad2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s4a, "p/1", some 27⟩
    words := "nařízení vlády č. 481/2000 Sb., o použití prostředků Státního fondu rozvoje bydlení formou dotace ke krytí části nákladů spojených s výstavbou bytů"
    evidence := .compilerNote "target act 481/2000 Sb. repealed on 2016-04-01"
    note := "Active provision § 4a písm. p) bod 1 zákona České národní rady č. 586/1992 Sb. references repealed act 481/2000 Sb. (repealed/ended 2016-04-01)" }

noncomputable def f_75ea6bc21e4e : Fault :=
  { id := "f_75ea6bc21e4e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1992_586.S0.s6a, "3/c/3", some 16⟩
    words := "horního zákona"
    evidence := .compilerNote "target act 41/1957 Sb. repealed on 1988-07-01"
    note := "Active provision § 6a odst. 3 písm. c) bod 3 zákona České národní rady č. 586/1992 Sb. references repealed act 41/1957 Sb. (repealed/ended 1988-07-01)" }

noncomputable def f_05fe3f847e9b : Fault :=
  { id := "f_05fe3f847e9b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2018/327/2018-12-28"
    evidence := .compilerNote "target act 327/2018 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 327/2018 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_24b4fb719eea : Fault :=
  { id := "f_24b4fb719eea"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/128/0000-00-00"
    evidence := .compilerNote "target act 128/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 128/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_2db8291f92ba : Fault :=
  { id := "f_2db8291f92ba"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2016/99/0000-00-00"
    evidence := .compilerNote "target act 99/2016 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 99/2016 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_31871dca4b29 : Fault :=
  { id := "f_31871dca4b29"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/128/2014-07-11"
    evidence := .compilerNote "target act 128/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 128/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_60120417eeec : Fault :=
  { id := "f_60120417eeec"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/107/2014-06-28"
    evidence := .compilerNote "target act 107/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 107/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_69043afb8fce : Fault :=
  { id := "f_69043afb8fce"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2016/99/2016-04-06"
    evidence := .compilerNote "target act 99/2016 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 99/2016 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8a239c29e889 : Fault :=
  { id := "f_8a239c29e889"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/107/0000-00-00"
    evidence := .compilerNote "target act 107/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 107/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8b6b70595d0a : Fault :=
  { id := "f_8b6b70595d0a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2016/99/2016-05-01"
    evidence := .compilerNote "target act 99/2016 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 99/2016 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_8fd48068af15 : Fault :=
  { id := "f_8fd48068af15"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2014/128/2014-09-01"
    evidence := .compilerNote "target act 128/2014 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 128/2014 Sb. (repealed/ended 2024-01-01)" }

noncomputable def f_a26126eb20f9 : Fault :=
  { id := "f_a26126eb20f9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A1993_1.S0.c67, "1", some 0⟩
    words := "/sb/2018/327/2019-01-01"
    evidence := .compilerNote "target act 327/2018 Sb. repealed on 2024-01-01"
    note := "Active provision Čl. 67 odst. 1 ústavního zákona České národní rady č. 1/1993 Sb. references repealed act 327/2018 Sb. (repealed/ended 2024-01-01)" }

theorem ok0 : [f_2bc1723b6b62, f_73a804870e62, f_3cf6d4374d0e, f_48f83ea53ade, f_46db3dac2037, f_813a40b81fa0, f_726f1c925cac, f_f91ca5d192bf, f_0a0712ee3008, f_a9df07611bfa].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_c0c314910562, f_0dd5bf3ab3ef, f_2c44d54eb6d1, f_0f05db3bd4d8, f_0ef5c1ba411b, f_206c1fc0df39, f_3efb7e4894fc, f_e9c8a61ff863, f_9ce9da8252f3, f_9d01143a1fe1].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_49f99612314f, f_d25467f0f2d1, f_86d2c0128269, f_8e881be8bc01, f_272fad64ca72, f_fb769e125922, f_52284a42b4d8, f_f9f9c18f2898, f_82e3d042eddd, f_b18d0f7b1317].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_0d60ec3882b3, f_85f6e3fa2062, f_7bd8a82fc9e7, f_61150fdd6e4e, f_9fd6d8d0ec85, f_bc98e04472fd, f_10032789b1ea, f_d75a112bb307, f_7a5167693825, f_53601824df47].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_f13124c364fd, f_87d1fceaf792, f_4e3d121db8b5, f_6e7f3dc0d58e, f_c04c4d8c8cbd, f_043a25ab97dd, f_f70828fe67a6, f_68354eb7db73, f_999da0d2a375, f_a21e55cfa8a9].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_b3a3f792016e, f_126de6be5222, f_1430c5d3dc01, f_2555c41bb9e5, f_92684b13be3a, f_b22929decc64, f_c84747ed68c8, f_ab71ea8a868c, f_623dfc1dba79, f_8ea4bd2fa770].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_ce85b4dc0e9c, f_eae185b35d67, f_2f734bb09049, f_177fd78a1f5c, f_59de6e437dec, f_e44a3b9e3af3, f_e9a87ad333d7, f_983ac5301490, f_f1655eaae94d, f_c2ec54ff6153].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_c84829240c23, f_ce575f7b0780, f_39eadabf6d95, f_046be9d29380, f_6990f917ce04, f_0aa064caf950, f_7b60405d2ab9, f_15f6af896bf8, f_a7ea5d63c5d7, f_e08d1cab91f5].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_3163dee980a6, f_bd6841214b2c, f_cd5621877ef3, f_8f4cb609992f, f_7cd51665fc26, f_24697d631d0f, f_f2330c19e90b, f_27e80bda7edb, f_14a94c130ad2, f_75ea6bc21e4e].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_05fe3f847e9b, f_24b4fb719eea, f_2db8291f92ba, f_31871dca4b29, f_60120417eeec, f_69043afb8fce, f_8a239c29e889, f_8b6b70595d0a, f_8fd48068af15, f_a26126eb20f9].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_2bc1723b6b62, f_73a804870e62, f_3cf6d4374d0e, f_48f83ea53ade, f_46db3dac2037, f_813a40b81fa0, f_726f1c925cac, f_f91ca5d192bf, f_0a0712ee3008, f_a9df07611bfa, f_c0c314910562, f_0dd5bf3ab3ef, f_2c44d54eb6d1, f_0f05db3bd4d8, f_0ef5c1ba411b, f_206c1fc0df39, f_3efb7e4894fc, f_e9c8a61ff863, f_9ce9da8252f3, f_9d01143a1fe1, f_49f99612314f, f_d25467f0f2d1, f_86d2c0128269, f_8e881be8bc01, f_272fad64ca72, f_fb769e125922, f_52284a42b4d8, f_f9f9c18f2898, f_82e3d042eddd, f_b18d0f7b1317, f_0d60ec3882b3, f_85f6e3fa2062, f_7bd8a82fc9e7, f_61150fdd6e4e, f_9fd6d8d0ec85, f_bc98e04472fd, f_10032789b1ea, f_d75a112bb307, f_7a5167693825, f_53601824df47, f_f13124c364fd, f_87d1fceaf792, f_4e3d121db8b5, f_6e7f3dc0d58e, f_c04c4d8c8cbd, f_043a25ab97dd, f_f70828fe67a6, f_68354eb7db73, f_999da0d2a375, f_a21e55cfa8a9, f_b3a3f792016e, f_126de6be5222, f_1430c5d3dc01, f_2555c41bb9e5, f_92684b13be3a, f_b22929decc64, f_c84747ed68c8, f_ab71ea8a868c, f_623dfc1dba79, f_8ea4bd2fa770, f_ce85b4dc0e9c, f_eae185b35d67, f_2f734bb09049, f_177fd78a1f5c, f_59de6e437dec, f_e44a3b9e3af3, f_e9a87ad333d7, f_983ac5301490, f_f1655eaae94d, f_c2ec54ff6153, f_c84829240c23, f_ce575f7b0780, f_39eadabf6d95, f_046be9d29380, f_6990f917ce04, f_0aa064caf950, f_7b60405d2ab9, f_15f6af896bf8, f_a7ea5d63c5d7, f_e08d1cab91f5, f_3163dee980a6, f_bd6841214b2c, f_cd5621877ef3, f_8f4cb609992f, f_7cd51665fc26, f_24697d631d0f, f_f2330c19e90b, f_27e80bda7edb, f_14a94c130ad2, f_75ea6bc21e4e, f_05fe3f847e9b, f_24b4fb719eea, f_2db8291f92ba, f_31871dca4b29, f_60120417eeec, f_69043afb8fce, f_8a239c29e889, f_8b6b70595d0a, f_8fd48068af15, f_a26126eb20f9]

end CzLaw.Faults.RefToInactive.F0
