import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2009_280.S0
import CzLaw.Acts.A2009_40.S0
import CzLaw.Acts.A2009_40.S1
import CzLaw.Acts.A2012_89.S7

namespace CzLaw.Faults.RefToInactive.F2
open CzLaw

noncomputable def f_ff6b435083bf : Fault :=
  { id := "f_ff6b435083bf"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_280.S0.s265, "7", some 6⟩
    words := "Vyhláška č. 95/2001 Sb."
    evidence := .compilerNote "target act 95/2001 Sb. repealed on 2011-01-01"
    note := "Active provision § 265 bod 7 zákona č. 280/2009 Sb. references repealed act 95/2001 Sb. (repealed/ended 2011-01-01)" }

noncomputable def f_5a2a5ba7b58e : Fault :=
  { id := "f_5a2a5ba7b58e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s105, "7", some 11⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 105 odst. 7 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_58c6fbad8bd2 : Fault :=
  { id := "f_58c6fbad8bd2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s110, "", none⟩
    words := "Trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 110 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_18b7b6c55a91 : Fault :=
  { id := "f_18b7b6c55a91"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s114, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 114 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_84ef694bd936 : Fault :=
  { id := "f_84ef694bd936"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s12, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 12 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_64da940430d0 : Fault :=
  { id := "f_64da940430d0"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s126, "", none⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 126 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_5d3e0d4e0208 : Fault :=
  { id := "f_5d3e0d4e0208"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s13, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 13 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_1db8851da1fd : Fault :=
  { id := "f_1db8851da1fd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s13, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 13 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_3c3118897dc6 : Fault :=
  { id := "f_3c3118897dc6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s14, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 14 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_a14927f7cae8 : Fault :=
  { id := "f_a14927f7cae8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s14, "3", some 2⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 14 odst. 3 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_8639e6d3b279 : Fault :=
  { id := "f_8639e6d3b279"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s17, "a", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 17 písm. a) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_cc104c7e6fde : Fault :=
  { id := "f_cc104c7e6fde"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s17, "b", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 17 písm. b) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_5ee1b44eada3 : Fault :=
  { id := "f_5ee1b44eada3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s20, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 20 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_0d22170955a2 : Fault :=
  { id := "f_0d22170955a2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s20, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 20 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_df175a97e6f2 : Fault :=
  { id := "f_df175a97e6f2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s216a, "", none⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 216a zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_77bbb77a3648 : Fault :=
  { id := "f_77bbb77a3648"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s24, "2", some 4⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 24 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_7f98e78f74d2 : Fault :=
  { id := "f_7f98e78f74d2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s312e, "2/d", some 7⟩
    words := "odškodnění"
    evidence := .compilerNote "target act 440/2001 Sb. repealed on 2014-01-01"
    note := "Active provision § 312e odst. 2 písm. d) zákona č. 40/2009 Sb. references repealed act 440/2001 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_828e75f9a4bd : Fault :=
  { id := "f_828e75f9a4bd"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S0.s34, "4/b", some 18⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 34 odst. 4 písm. b) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_4fbd9f3cec0c : Fault :=
  { id := "f_4fbd9f3cec0c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s365, "2/b", some 3⟩
    words := "odškodnění"
    evidence := .compilerNote "target act 440/2001 Sb. repealed on 2014-01-01"
    note := "Active provision § 365 odst. 2 písm. b) zákona č. 40/2009 Sb. references repealed act 440/2001 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_12905a5319ef : Fault :=
  { id := "f_12905a5319ef"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s366, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 366 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_cf7ff6e2b67e : Fault :=
  { id := "f_cf7ff6e2b67e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s39, "6/a", some 6⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 39 odst. 6 písm. a) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_b69fe33e5f18 : Fault :=
  { id := "f_b69fe33e5f18"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s39, "6/b", some 7⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 39 odst. 6 písm. b) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_a7933bb785d1 : Fault :=
  { id := "f_a7933bb785d1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "1", some 0⟩
    words := "Zákon č. 140/1961 Sb., trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_3d9db1993d13 : Fault :=
  { id := "f_3d9db1993d13"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "10", some 9⟩
    words := "zákon č. 140/1961 Sb., trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 10 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_8981a4097911 : Fault :=
  { id := "f_8981a4097911"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "10", some 9⟩
    words := "Zákon č. 92/1998 Sb."
    evidence := .compilerNote "target act 92/1998 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 10 zákona č. 40/2009 Sb. references repealed act 92/1998 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_ee6756fa8138 : Fault :=
  { id := "f_ee6756fa8138"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "11", some 10⟩
    words := "Zákon č. 96/1999 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 96/1999 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 11 zákona č. 40/2009 Sb. references repealed act 96/1999 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_40e455cfb725 : Fault :=
  { id := "f_40e455cfb725"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "12", some 11⟩
    words := "Zákon č. 327/1999 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 327/1999 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 12 zákona č. 40/2009 Sb. references repealed act 327/1999 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_4f3f99ae2494 : Fault :=
  { id := "f_4f3f99ae2494"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "13", some 12⟩
    words := "Zákon č. 405/2000 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 405/2000 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 13 zákona č. 40/2009 Sb. references repealed act 405/2000 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_c4250e516a95 : Fault :=
  { id := "f_c4250e516a95"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "14", some 13⟩
    words := "Zákon č. 139/2001 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 139/2001 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 14 zákona č. 40/2009 Sb. references repealed act 139/2001 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_d118237f5526 : Fault :=
  { id := "f_d118237f5526"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "15", some 14⟩
    words := "Zákon č. 134/2002 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 134/2002 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 15 zákona č. 40/2009 Sb. references repealed act 134/2002 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_d8c9c9f385a5 : Fault :=
  { id := "f_d8c9c9f385a5"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "16", some 15⟩
    words := "Zákon č. 91/2004 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 91/2004 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 16 zákona č. 40/2009 Sb. references repealed act 91/2004 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_c79da6443eac : Fault :=
  { id := "f_c79da6443eac"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "17", some 16⟩
    words := "Zákon č. 692/2004 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 692/2004 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 17 zákona č. 40/2009 Sb. references repealed act 692/2004 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_40a2655f2258 : Fault :=
  { id := "f_40a2655f2258"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "18", some 17⟩
    words := "Zákon č. 320/2006 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 320/2006 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 18 zákona č. 40/2009 Sb. references repealed act 320/2006 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_1a83c406732c : Fault :=
  { id := "f_1a83c406732c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "19", some 18⟩
    words := "Zákon č. 343/2006 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 343/2006 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 19 zákona č. 40/2009 Sb. references repealed act 343/2006 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_392c235b9615 : Fault :=
  { id := "f_392c235b9615"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "2", some 1⟩
    words := "Zákon č. 53/1963 Sb."
    evidence := .compilerNote "target act 53/1963 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 2 zákona č. 40/2009 Sb. references repealed act 53/1963 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_b7e1f25ffeed : Fault :=
  { id := "f_b7e1f25ffeed"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "2", some 1⟩
    words := "trestního zákona"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_c2e02575133a : Fault :=
  { id := "f_c2e02575133a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "2", some 1⟩
    words := "§ 203"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_0ba82ff3a248 : Fault :=
  { id := "f_0ba82ff3a248"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "20", some 19⟩
    words := "Zákon č. 271/2007 Sb., kterým se mění zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 271/2007 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 20 zákona č. 40/2009 Sb. references repealed act 271/2007 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_b4f5ec2117e9 : Fault :=
  { id := "f_b4f5ec2117e9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "23", some 22⟩
    words := "Zákon č. 482/2002 Sb., o posílení ochrany vzdušného prostoru České republiky v době konání summitu Organizace severoatlantické smlouvy v Praze a o změně trestního zákona"
    evidence := .compilerNote "target act 482/2002 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 23 zákona č. 40/2009 Sb. references repealed act 482/2002 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_c9c0862763b6 : Fault :=
  { id := "f_c9c0862763b6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "24", some 23⟩
    words := "Nařízení vlády č. 72/1997 Sb., kterým se stanoví, co se považuje za anabolika a jiné prostředky s anabolickým účinkem ve smyslu trestního zákona"
    evidence := .compilerNote "target act 72/1997 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 24 zákona č. 40/2009 Sb. references repealed act 72/1997 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_4a1e3953fcf9 : Fault :=
  { id := "f_4a1e3953fcf9"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "25", some 24⟩
    words := "nařízení vlády č. 114/1999 Sb."
    evidence := .compilerNote "target act 114/1999 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 25 zákona č. 40/2009 Sb. references repealed act 114/1999 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_ce0bee5c64de : Fault :=
  { id := "f_ce0bee5c64de"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "25", some 24⟩
    words := "Nařízení vlády č. 10/1999 Sb., kterým se zrušuje nařízení vlády č. 192/1988 Sb., o jedech a některých jiných látkách škodlivých zdraví, ve znění pozdějších předpisů, a kterým se pro účely trestního zákona stanoví, co se považuje za jedy"
    evidence := .compilerNote "target act 10/1999 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 25 zákona č. 40/2009 Sb. references repealed act 10/1999 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_e8d71e85454e : Fault :=
  { id := "f_e8d71e85454e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "26", some 25⟩
    words := "Nařízení vlády č. 114/1999 Sb., kterým se pro účely trestního zákona stanoví, co se považuje za jedy, nakažlivé choroby a škůdce"
    evidence := .compilerNote "target act 114/1999 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 26 zákona č. 40/2009 Sb. references repealed act 114/1999 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_3de368862550 : Fault :=
  { id := "f_3de368862550"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "3", some 2⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 3 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_92b04fe7f173 : Fault :=
  { id := "f_92b04fe7f173"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "3", some 2⟩
    words := "Zákon č. 56/1965 Sb."
    evidence := .compilerNote "target act 56/1965 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 3 zákona č. 40/2009 Sb. references repealed act 56/1965 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_898e9a8026da : Fault :=
  { id := "f_898e9a8026da"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "7", some 6⟩
    words := "Zákon č. 545/1990 Sb., kterým se mění a doplňuje trestní zákon"
    evidence := .compilerNote "target act 545/1990 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 7 zákona č. 40/2009 Sb. references repealed act 545/1990 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_17c21c3a2a93 : Fault :=
  { id := "f_17c21c3a2a93"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "8", some 7⟩
    words := "Zákon č. 557/1991 Sb., kterým se mění a doplňuje trestní zákon"
    evidence := .compilerNote "target act 557/1991 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 8 zákona č. 40/2009 Sb. references repealed act 557/1991 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_24acfb9f23f4 : Fault :=
  { id := "f_24acfb9f23f4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s420, "9", some 8⟩
    words := "Zákon č. 253/1997 Sb., kterým se mění a doplňuje zákon č. 140/1961 Sb., trestní zákon, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 253/1997 Sb. repealed on 2010-01-01"
    note := "Active provision § 420 bod 9 zákona č. 40/2009 Sb. references repealed act 253/1997 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_a46a5ab89ba6 : Fault :=
  { id := "f_a46a5ab89ba6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s43, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 43 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_f4dccf66ad6e : Fault :=
  { id := "f_f4dccf66ad6e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s52, "2", some 16⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 52 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_d220a2ca1ad6 : Fault :=
  { id := "f_d220a2ca1ad6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s54, "1", some 0⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 54 odst. 1 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_00667a50052e : Fault :=
  { id := "f_00667a50052e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s66, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 66 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_f863731fb7ff : Fault :=
  { id := "f_f863731fb7ff"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s72, "", none⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 72 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_d1af541dabd3 : Fault :=
  { id := "f_d1af541dabd3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s73, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 73 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_d5623e246812 : Fault :=
  { id := "f_d5623e246812"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s75, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 75 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_2b7b21911425 : Fault :=
  { id := "f_2b7b21911425"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s93, "2", some 1⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 93 odst. 2 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_f2f6a8275199 : Fault :=
  { id := "f_f2f6a8275199"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s94, "4/b", some 9⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 94 odst. 4 písm. b) zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_26fc872d160d : Fault :=
  { id := "f_26fc872d160d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2009_40.S1.s97, "3", some 2⟩
    words := "trestní zákon"
    evidence := .compilerNote "target act 140/1961 Sb. repealed on 2010-01-01"
    note := "Active provision § 97 odst. 3 zákona č. 40/2009 Sb. references repealed act 140/1961 Sb. (repealed/ended 2010-01-01)" }

noncomputable def f_31bc311f68cb : Fault :=
  { id := "f_31bc311f68cb"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3045, "1", some 0⟩
    words := "zákona č. 83/1990 Sb., o sdružování občanů"
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3045 odst. 1 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_5505d22761d4 : Fault :=
  { id := "f_5505d22761d4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3045, "2", some 1⟩
    words := "zákona č. 83/1990 Sb., o sdružování občanů"
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3045 odst. 2 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_5b55246d01f8 : Fault :=
  { id := "f_5b55246d01f8"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3046, "", none⟩
    words := "zákona č. 83/1990 Sb., o sdružování občanů"
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3046 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_ee9dddba7da1 : Fault :=
  { id := "f_ee9dddba7da1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3048, "", none⟩
    words := "zákona č. 83/1990 Sb., o sdružování občanů"
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3048 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_2f42d7864d4a : Fault :=
  { id := "f_2f42d7864d4a"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3052, "", none⟩
    words := "zákona č. 42/1980 Sb., o hospodářských stycích se zahraničím"
    evidence := .compilerNote "target act 42/1980 Sb. repealed on 2014-01-01"
    note := "Active provision § 3052 zákona č. 89/2012 Sb. references repealed act 42/1980 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_c042d9ae9131 : Fault :=
  { id := "f_c042d9ae9131"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3052, "", none⟩
    words := "zákona č. 101/1963 Sb., o právních vztazích v mezinárodním obchodním styku"
    evidence := .compilerNote "target act 101/1963 Sb. repealed on 1992-01-01"
    note := "Active provision § 3052 zákona č. 89/2012 Sb. references repealed act 101/1963 Sb. (repealed/ended 1992-01-01)" }

noncomputable def f_c791c1e3073b : Fault :=
  { id := "f_c791c1e3073b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3052, "", none⟩
    words := "§ 636"
    evidence := .compilerNote "target act 101/1963 Sb. repealed on 1992-01-01"
    note := "Active provision § 3052 zákona č. 89/2012 Sb. references repealed act 101/1963 Sb. (repealed/ended 1992-01-01)" }

noncomputable def f_779379f17734 : Fault :=
  { id := "f_779379f17734"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3053, "", none⟩
    words := "§ 767 odst. 2"
    evidence := .compilerNote "target act 513/1991 Sb. repealed on 2014-01-01"
    note := "Active provision § 3053 zákona č. 89/2012 Sb. references repealed act 513/1991 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_80c76a5a32e1 : Fault :=
  { id := "f_80c76a5a32e1"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3053, "", none⟩
    words := "zákona č. 513/1991 Sb., obchodní zákoník"
    evidence := .compilerNote "target act 513/1991 Sb. repealed on 2014-01-01"
    note := "Active provision § 3053 zákona č. 89/2012 Sb. references repealed act 513/1991 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_b9e508e67b51 : Fault :=
  { id := "f_b9e508e67b51"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3062, "", none⟩
    words := "§ 140"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3062 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_d963f4905f7b : Fault :=
  { id := "f_d963f4905f7b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3062, "", none⟩
    words := "zákona č. 40/1964 Sb., občanský zákoník"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3062 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_af0df1cf0808 : Fault :=
  { id := "f_af0df1cf0808"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "1", some 0⟩
    words := "Zákon č. 40/1964 Sb., občanský zákoník"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 1 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_4b56eedbd359 : Fault :=
  { id := "f_4b56eedbd359"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "11", some 10⟩
    words := "č. 40/1964 Sb."
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 11 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_c763d4912b0e : Fault :=
  { id := "f_c763d4912b0e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "11", some 10⟩
    words := "zákon České národní rady č. 344/1992 Sb., o katastru nemovitostí České republiky"
    evidence := .compilerNote "target act 344/1992 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 11 zákona č. 89/2012 Sb. references repealed act 344/1992 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_7190405ccd38 : Fault :=
  { id := "f_7190405ccd38"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "116", some 115⟩
    words := "Část první"
    evidence := .compilerNote "target act 344/2007 Sb. repealed on 2017-07-01"
    note := "Active provision § 3080 bod 116 zákona č. 89/2012 Sb. references repealed act 344/2007 Sb. (repealed/ended 2017-07-01)" }

noncomputable def f_faa01cbd4507 : Fault :=
  { id := "f_faa01cbd4507"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "116", some 115⟩
    words := "zákona č. 344/2007 Sb., kterým se mění zákon č. 513/1991 Sb., obchodní zákoník, ve znění pozdějších předpisů, a zákon č. 200/1990 Sb., o přestupcích, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 344/2007 Sb. repealed on 2017-07-01"
    note := "Active provision § 3080 bod 116 zákona č. 89/2012 Sb. references repealed act 344/2007 Sb. (repealed/ended 2017-07-01)" }

noncomputable def f_d9964e307727 : Fault :=
  { id := "f_d9964e307727"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "12", some 11⟩
    words := "č. 40/1964 Sb."
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 12 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_e4f3ed58e95e : Fault :=
  { id := "f_e4f3ed58e95e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "12", some 11⟩
    words := "zákon č. 513/1991 Sb., obchodní zákoník"
    evidence := .compilerNote "target act 513/1991 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 12 zákona č. 89/2012 Sb. references repealed act 513/1991 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_f9e6e4c7c76b : Fault :=
  { id := "f_f9e6e4c7c76b"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "12", some 11⟩
    words := "zákon č. 328/1991 Sb."
    evidence := .compilerNote "target act 328/1991 Sb. repealed on 2008-01-01"
    note := "Active provision § 3080 bod 12 zákona č. 89/2012 Sb. references repealed act 328/1991 Sb. (repealed/ended 2008-01-01)" }

noncomputable def f_a199ec6ea508 : Fault :=
  { id := "f_a199ec6ea508"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "128", some 127⟩
    words := "Zákon č. 152/2010 Sb., kterým se mění zákon č. 513/1991 Sb., obchodní zákoník, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 152/2010 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 128 zákona č. 89/2012 Sb. references repealed act 152/2010 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_b65e8a2229ef : Fault :=
  { id := "f_b65e8a2229ef"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "132", some 131⟩
    words := "o rodině"
    evidence := .compilerNote "target act 94/1963 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 132 zákona č. 89/2012 Sb. references repealed act 94/1963 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_b8014bd0a6da : Fault :=
  { id := "f_b8014bd0a6da"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "132", some 131⟩
    words := "Zákon č. 94/1963 Sb."
    evidence := .compilerNote "target act 94/1963 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 132 zákona č. 89/2012 Sb. references repealed act 94/1963 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_df6c1623b2e6 : Fault :=
  { id := "f_df6c1623b2e6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "133", some 132⟩
    words := "Zákon č. 132/1982 Sb., kterým se mění a doplňuje zákon o rodině"
    evidence := .compilerNote "target act 132/1982 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 133 zákona č. 89/2012 Sb. references repealed act 132/1982 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_e81b9790e2f7 : Fault :=
  { id := "f_e81b9790e2f7"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "140", some 139⟩
    words := "Zákon č. 321/2002 Sb., kterým se mění zákon č. 94/1963 Sb., o rodině, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 321/2002 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 140 zákona č. 89/2012 Sb. references repealed act 321/2002 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_254a7a478bae : Fault :=
  { id := "f_254a7a478bae"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "141", some 140⟩
    words := "zákon č. 94/1963 Sb."
    evidence := .compilerNote "target act 94/1963 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 141 zákona č. 89/2012 Sb. references repealed act 94/1963 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_ae8e3e04bdae : Fault :=
  { id := "f_ae8e3e04bdae"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "149", some 148⟩
    words := "Zákon č. 42/1980 Sb., o hospodářských stycích se zahraničím"
    evidence := .compilerNote "target act 42/1980 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 149 zákona č. 89/2012 Sb. references repealed act 42/1980 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_d91aecd7a694 : Fault :=
  { id := "f_d91aecd7a694"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "150", some 149⟩
    words := "Zákon č. 102/1988 Sb., kterým se mění a doplňuje zákon č. 42/1980 Sb., o hospodářských stycích se zahraničím"
    evidence := .compilerNote "target act 102/1988 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 150 zákona č. 89/2012 Sb. references repealed act 102/1988 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_7de6cd4ced29 : Fault :=
  { id := "f_7de6cd4ced29"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "154", some 153⟩
    words := "o sdružování občanů"
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 154 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_9bb1c468de4f : Fault :=
  { id := "f_9bb1c468de4f"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "154", some 153⟩
    words := "Zákon č. 83/1990 Sb."
    evidence := .compilerNote "target act 83/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 154 zákona č. 89/2012 Sb. references repealed act 83/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_c54dd4431a65 : Fault :=
  { id := "f_c54dd4431a65"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "155", some 154⟩
    words := "Zákon č. 300/1990 Sb., kterým se mění a doplňuje zákon č. 83/1990 Sb., o sdružování občanů"
    evidence := .compilerNote "target act 300/1990 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 155 zákona č. 89/2012 Sb. references repealed act 300/1990 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_5c6967828ace : Fault :=
  { id := "f_5c6967828ace"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "16", some 15⟩
    words := "zákona č. 40/1964 Sb., občanský zákoník"
    evidence := .compilerNote "target act 40/1964 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 16 zákona č. 89/2012 Sb. references repealed act 40/1964 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_93a5272aa3d3 : Fault :=
  { id := "f_93a5272aa3d3"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "160", some 159⟩
    words := "Zákon č. 33/2008 Sb., kterým se mění zákon č. 83/1990 Sb., o sdružování občanů, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 33/2008 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 160 zákona č. 89/2012 Sb. references repealed act 33/2008 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_98f098603ecb : Fault :=
  { id := "f_98f098603ecb"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "163", some 162⟩
    words := "Zákon č. 248/1995 Sb., o obecně prospěšných společnostech a o změně a doplnění některých zákonů"
    evidence := .compilerNote "target act 248/1995 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 163 zákona č. 89/2012 Sb. references repealed act 248/1995 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_c0f2ba2edb0e : Fault :=
  { id := "f_c0f2ba2edb0e"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "164", some 163⟩
    words := "Zákon č. 208/2002 Sb., kterým se mění zákon č. 248/1995 Sb., o obecně prospěšných společnostech a o změně a doplnění některých zákonů"
    evidence := .compilerNote "target act 208/2002 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 164 zákona č. 89/2012 Sb. references repealed act 208/2002 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_4ec6fc29c0e6 : Fault :=
  { id := "f_4ec6fc29c0e6"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "170", some 169⟩
    words := "Zákon č. 231/2010 Sb., kterým se mění zákon č. 248/1995 Sb., o obecně prospěšných společnostech a o změně a doplnění některých zákonů, ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 231/2010 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 170 zákona č. 89/2012 Sb. references repealed act 231/2010 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_da22679289a4 : Fault :=
  { id := "f_da22679289a4"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "171", some 170⟩
    words := "Zákon č. 59/1998 Sb., o odpovědnosti za škodu způsobenou vadou výrobku"
    evidence := .compilerNote "target act 59/1998 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 171 zákona č. 89/2012 Sb. references repealed act 59/1998 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_d32045693f50 : Fault :=
  { id := "f_d32045693f50"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "172", some 171⟩
    words := "Zákon č. 209/2000 Sb., kterým se mění zákon č. 59/1998 Sb., o odpovědnosti za škodu způsobenou vadou výrobku"
    evidence := .compilerNote "target act 209/2000 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 172 zákona č. 89/2012 Sb. references repealed act 209/2000 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_6f5e1de2be64 : Fault :=
  { id := "f_6f5e1de2be64"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "179", some 178⟩
    words := "Zákon č. 158/2010 Sb., kterým se mění zákon č. 227/1997 Sb., o nadacích a nadačních fondech a o změně a doplnění některých souvisejících zákonů (zákon o nadacích a nadačních fondech), ve znění pozdějších předpisů"
    evidence := .compilerNote "target act 158/2010 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 179 zákona č. 89/2012 Sb. references repealed act 158/2010 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_346ae860b0d2 : Fault :=
  { id := "f_346ae860b0d2"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "182", some 181⟩
    words := "Zákon č. 102/1992 Sb."
    evidence := .compilerNote "target act 102/1992 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 182 zákona č. 89/2012 Sb. references repealed act 102/1992 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_82396dbeec5c : Fault :=
  { id := "f_82396dbeec5c"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "182", some 181⟩
    words := "zákona č. 509/1991 Sb., kterým se mění, doplňuje a upravuje občanský zákoník"
    evidence := .compilerNote "target act 509/1991 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 182 zákona č. 89/2012 Sb. references repealed act 509/1991 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_a3ebdcdf324d : Fault :=
  { id := "f_a3ebdcdf324d"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "187", some 186⟩
    words := "o cenných papírech"
    evidence := .compilerNote "target act 591/1992 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 187 zákona č. 89/2012 Sb. references repealed act 591/1992 Sb. (repealed/ended 2014-01-01)" }

noncomputable def f_cf4005be29cf : Fault :=
  { id := "f_cf4005be29cf"
    kind := .refToInactive
    site := ⟨CzLaw.Acts.A2012_89.S7.s3080, "187", some 186⟩
    words := "Zákon č. 591/1992 Sb."
    evidence := .compilerNote "target act 591/1992 Sb. repealed on 2014-01-01"
    note := "Active provision § 3080 bod 187 zákona č. 89/2012 Sb. references repealed act 591/1992 Sb. (repealed/ended 2014-01-01)" }

theorem ok0 : [f_ff6b435083bf, f_5a2a5ba7b58e, f_58c6fbad8bd2, f_18b7b6c55a91, f_84ef694bd936, f_64da940430d0, f_5d3e0d4e0208, f_1db8851da1fd, f_3c3118897dc6, f_a14927f7cae8].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_8639e6d3b279, f_cc104c7e6fde, f_5ee1b44eada3, f_0d22170955a2, f_df175a97e6f2, f_77bbb77a3648, f_7f98e78f74d2, f_828e75f9a4bd, f_4fbd9f3cec0c, f_12905a5319ef].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_cf7ff6e2b67e, f_b69fe33e5f18, f_a7933bb785d1, f_3d9db1993d13, f_8981a4097911, f_ee6756fa8138, f_40e455cfb725, f_4f3f99ae2494, f_c4250e516a95, f_d118237f5526].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_d8c9c9f385a5, f_c79da6443eac, f_40a2655f2258, f_1a83c406732c, f_392c235b9615, f_b7e1f25ffeed, f_c2e02575133a, f_0ba82ff3a248, f_b4f5ec2117e9, f_c9c0862763b6].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_4a1e3953fcf9, f_ce0bee5c64de, f_e8d71e85454e, f_3de368862550, f_92b04fe7f173, f_898e9a8026da, f_17c21c3a2a93, f_24acfb9f23f4, f_a46a5ab89ba6, f_f4dccf66ad6e].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_d220a2ca1ad6, f_00667a50052e, f_f863731fb7ff, f_d1af541dabd3, f_d5623e246812, f_2b7b21911425, f_f2f6a8275199, f_26fc872d160d, f_31bc311f68cb, f_5505d22761d4].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_5b55246d01f8, f_ee9dddba7da1, f_2f42d7864d4a, f_c042d9ae9131, f_c791c1e3073b, f_779379f17734, f_80c76a5a32e1, f_b9e508e67b51, f_d963f4905f7b, f_af0df1cf0808].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_4b56eedbd359, f_c763d4912b0e, f_7190405ccd38, f_faa01cbd4507, f_d9964e307727, f_e4f3ed58e95e, f_f9e6e4c7c76b, f_a199ec6ea508, f_b65e8a2229ef, f_b8014bd0a6da].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_df6c1623b2e6, f_e81b9790e2f7, f_254a7a478bae, f_ae8e3e04bdae, f_d91aecd7a694, f_7de6cd4ced29, f_9bb1c468de4f, f_c54dd4431a65, f_5c6967828ace, f_93a5272aa3d3].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_98f098603ecb, f_c0f2ba2edb0e, f_4ec6fc29c0e6, f_da22679289a4, f_d32045693f50, f_6f5e1de2be64, f_346ae860b0d2, f_82396dbeec5c, f_a3ebdcdf324d, f_cf4005be29cf].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_ff6b435083bf, f_5a2a5ba7b58e, f_58c6fbad8bd2, f_18b7b6c55a91, f_84ef694bd936, f_64da940430d0, f_5d3e0d4e0208, f_1db8851da1fd, f_3c3118897dc6, f_a14927f7cae8, f_8639e6d3b279, f_cc104c7e6fde, f_5ee1b44eada3, f_0d22170955a2, f_df175a97e6f2, f_77bbb77a3648, f_7f98e78f74d2, f_828e75f9a4bd, f_4fbd9f3cec0c, f_12905a5319ef, f_cf7ff6e2b67e, f_b69fe33e5f18, f_a7933bb785d1, f_3d9db1993d13, f_8981a4097911, f_ee6756fa8138, f_40e455cfb725, f_4f3f99ae2494, f_c4250e516a95, f_d118237f5526, f_d8c9c9f385a5, f_c79da6443eac, f_40a2655f2258, f_1a83c406732c, f_392c235b9615, f_b7e1f25ffeed, f_c2e02575133a, f_0ba82ff3a248, f_b4f5ec2117e9, f_c9c0862763b6, f_4a1e3953fcf9, f_ce0bee5c64de, f_e8d71e85454e, f_3de368862550, f_92b04fe7f173, f_898e9a8026da, f_17c21c3a2a93, f_24acfb9f23f4, f_a46a5ab89ba6, f_f4dccf66ad6e, f_d220a2ca1ad6, f_00667a50052e, f_f863731fb7ff, f_d1af541dabd3, f_d5623e246812, f_2b7b21911425, f_f2f6a8275199, f_26fc872d160d, f_31bc311f68cb, f_5505d22761d4, f_5b55246d01f8, f_ee9dddba7da1, f_2f42d7864d4a, f_c042d9ae9131, f_c791c1e3073b, f_779379f17734, f_80c76a5a32e1, f_b9e508e67b51, f_d963f4905f7b, f_af0df1cf0808, f_4b56eedbd359, f_c763d4912b0e, f_7190405ccd38, f_faa01cbd4507, f_d9964e307727, f_e4f3ed58e95e, f_f9e6e4c7c76b, f_a199ec6ea508, f_b65e8a2229ef, f_b8014bd0a6da, f_df6c1623b2e6, f_e81b9790e2f7, f_254a7a478bae, f_ae8e3e04bdae, f_d91aecd7a694, f_7de6cd4ced29, f_9bb1c468de4f, f_c54dd4431a65, f_5c6967828ace, f_93a5272aa3d3, f_98f098603ecb, f_c0f2ba2edb0e, f_4ec6fc29c0e6, f_da22679289a4, f_d32045693f50, f_6f5e1de2be64, f_346ae860b0d2, f_82396dbeec5c, f_a3ebdcdf324d, f_cf4005be29cf]

end CzLaw.Faults.RefToInactive.F2
