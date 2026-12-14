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
import CzLaw.Acts.A1993_2.Index
import CzLaw.Acts.A1993_2.S0
import CzLaw.Acts.A1999_106.Index
import CzLaw.Acts.A1999_106.S0
import CzLaw.Acts.A1999_326.Index
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A2006_262.Index
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2009_40.Index
import CzLaw.Acts.A2009_40.S0

namespace CzLaw.Faults.DanglingRef.F0
open CzLaw

noncomputable def f_8f2a0cc765fd : Fault :=
  { id := "f_8f2a0cc765fd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S0.s158e, "1", some 0⟩
    words := "odst. 2 až 4"
    evidence := .missing CzLaw.Acts.A2009_40.S0.s248 "2$odst_4"
    note := "Reference 'odst. 2 až 4' points to non-existent subdivision '2$odst_4' of § 248 zákona č. 40/2009 Sb." }

noncomputable def f_560f0bcee103 : Fault :=
  { id := "f_560f0bcee103"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S0.s159c, "2", some 1⟩
    words := "§ 334 odst. 2 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2009_40.S0.s334 "2/a$pism_c"
    note := "Reference '§ 334 odst. 2 písm. a) až c)' points to non-existent subdivision '2/a$pism_c' of § 334 zákona č. 40/2009 Sb." }

noncomputable def f_342618370059 : Fault :=
  { id := "f_342618370059"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S0.s179g, "7", some 14⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_41811f640be0 : Fault :=
  { id := "f_41811f640be0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S0.s307, "8", some 14⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_86b007b7546b : Fault :=
  { id := "f_86b007b7546b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S1.s334g, "3", some 2⟩
    words := "§ 18 odst. 1 písm. c)"
    evidence := .missing CzLaw.Acts.A1961_141.S0.s18 "1/c"
    note := "Reference '§ 18 odst. 1 písm. c)' points to non-existent subdivision '1/c' of § 18 zákona č. 141/1961 Sb." }

noncomputable def f_c7f0d88bab03 : Fault :=
  { id := "f_c7f0d88bab03"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S1.s88, "1", some 0⟩
    words := "odst. 2 až 4"
    evidence := .missing CzLaw.Acts.A2009_40.S0.s248 "2$odst_4"
    note := "Reference 'odst. 2 až 4' points to non-existent subdivision '2$odst_4' of § 248 zákona č. 40/2009 Sb." }

noncomputable def f_8001e5f12c20 : Fault :=
  { id := "f_8001e5f12c20"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S1.s8b, "2", some 1⟩
    words := "§ 159 až 162"
    evidence := .notAmong "s159$par_162" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 159 až 162' points to non-existent section s159$par_162 in 40/2009 Sb." }

noncomputable def f_c51489446830 : Fault :=
  { id := "f_c51489446830"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1961_141.S1.s8b, "2", some 1⟩
    words := "§ 185 až 193"
    evidence := .notAmong "s185$par_193" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 185 až 193' points to non-existent section s185$par_193 in 40/2009 Sb." }

noncomputable def f_ec4fe235e4aa : Fault :=
  { id := "f_ec4fe235e4aa"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1963_99.S0.s133a, "3/a/4", some 11⟩
    words := "§ 227 až 230"
    evidence := .notAmong "s227$par_230" "262/2006 Sb." CzLaw.Acts.A2006_262.index 0 1
    note := "Reference '§ 227 až 230' points to non-existent section s227$par_230 in 262/2006 Sb." }

noncomputable def f_0895a065e0a3 : Fault :=
  { id := "f_0895a065e0a3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1963_99.S0.s293, "3", some 2⟩
    words := "§ 294 odst. 5"
    evidence := .missing CzLaw.Acts.A1963_99.S1.s294 "5"
    note := "Reference '§ 294 odst. 5' points to non-existent subdivision '5' of § 294 zákona č. 99/1963 Sb." }

noncomputable def f_aecd659e40ec : Fault :=
  { id := "f_aecd659e40ec"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1992_586.S0.s23a, "5/c", some 7⟩
    words := "5"
    evidence := .missing CzLaw.Acts.A1992_586.S0.s34 "5"
    note := "Reference '5' points to non-existent subdivision '5' of § 34 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_9e765342e5ee : Fault :=
  { id := "f_9e765342e5ee"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1992_586.S0.s23c, "8/c", some 17⟩
    words := "5"
    evidence := .missing CzLaw.Acts.A1992_586.S0.s34 "5"
    note := "Reference '5' points to non-existent subdivision '5' of § 34 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fd4586b8231e : Fault :=
  { id := "f_fd4586b8231e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "24", some 26⟩
    words := "§ 36 odst. 2 písm. a) bodu 8"
    evidence := .missing CzLaw.Acts.A1992_586.S0.s36 "2/a/8"
    note := "Reference '§ 36 odst. 2 písm. a) bodu 8' points to non-existent subdivision '2/a/8' of § 36 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_026b897cd804 : Fault :=
  { id := "f_026b897cd804"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "4", some 3⟩
    words := "§ 36 odst. 2 písm. a) bod 8"
    evidence := .missing CzLaw.Acts.A1992_586.S0.s36 "2/a/8"
    note := "Reference '§ 36 odst. 2 písm. a) bod 8' points to non-existent subdivision '2/a/8' of § 36 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_7c4bf75cdef4 : Fault :=
  { id := "f_7c4bf75cdef4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩
    words := "čl. 62 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A1993_1.S0.c62 "a$pism_e"
    note := "Reference 'čl. 62 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of Čl. 62 ústavního zákona České národní rady č. 1/1993 Sb." }

noncomputable def f_a7d0733056ba : Fault :=
  { id := "f_a7d0733056ba"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩
    words := "h) až k)"
    evidence := .missing CzLaw.Acts.A1993_1.S0.c63 "1/h$pism_k"
    note := "Reference 'h) až k)' points to non-existent subdivision '1/h$pism_k' of Čl. 63 ústavního zákona České národní rady č. 1/1993 Sb." }

noncomputable def f_de736768246c : Fault :=
  { id := "f_de736768246c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩
    words := "čl. 63 odst. 1 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A1993_1.S0.c63 "1/a$pism_e"
    note := "Reference 'čl. 63 odst. 1 písm. a) až e)' points to non-existent subdivision '1/a$pism_e' of Čl. 63 ústavního zákona České národní rady č. 1/1993 Sb." }

noncomputable def f_8ae0d80f7cf3 : Fault :=
  { id := "f_8ae0d80f7cf3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩
    words := "čl. 28 až 31"
    evidence := .notAmong "c28$cl_31" "2/1993 Sb." CzLaw.Acts.A1993_2.index 0 1
    note := "Reference 'čl. 28 až 31' points to non-existent section c28$cl_31 in 2/1993 Sb." }

noncomputable def f_a8dc10f8d8ce : Fault :=
  { id := "f_a8dc10f8d8ce"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1993_2.S0.c44, "", none⟩
    words := "čl. 27 odst. 1 až 3"
    evidence := .missing CzLaw.Acts.A1993_2.S0.c27 "1$odst_3"
    note := "Reference 'čl. 27 odst. 1 až 3' points to non-existent subdivision '1$odst_3' of Příloha  Čl. 27 usnesení Předsednictva České národní rady č. 2/1993 Sb." }

noncomputable def f_9f2028311428 : Fault :=
  { id := "f_9f2028311428"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_106.S0.s13, "3", some 2⟩
    words := "§ 14 až 16a"
    evidence := .notAmong "s14$par_16a" "106/1999 Sb." CzLaw.Acts.A1999_106.index 0 1
    note := "Reference '§ 14 až 16a' points to non-existent section s14$par_16a in 106/1999 Sb." }

noncomputable def f_a603284e7ed0 : Fault :=
  { id := "f_a603284e7ed0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s104, "6", some 11⟩
    words := "3 až 5"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s104 "3$odst_5"
    note := "Reference '3 až 5' points to non-existent subdivision '3$odst_5' of § 104 zákona č. 326/1999 Sb." }

noncomputable def f_99248ac337bd : Fault :=
  { id := "f_99248ac337bd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s106, "1/b", some 2⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_bd067e3f89e6 : Fault :=
  { id := "f_bd067e3f89e6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s107, "8", some 7⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_eda3484e150a : Fault :=
  { id := "f_eda3484e150a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s117c, "1", some 0⟩
    words := "§ 44 odst. 4 až 7"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s44 "4$odst_7"
    note := "Reference '§ 44 odst. 4 až 7' points to non-existent subdivision '4$odst_7' of § 44 zákona č. 326/1999 Sb." }

noncomputable def f_3cebd95ce258 : Fault :=
  { id := "f_3cebd95ce258"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s117e, "4", some 3⟩
    words := "odstavcích 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s117e "1$odst_3"
    note := "Reference 'odstavcích 1 až 3' points to non-existent subdivision '1$odst_3' of § 117e zákona č. 326/1999 Sb." }

noncomputable def f_d8d94a7f7946 : Fault :=
  { id := "f_d8d94a7f7946"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s120a, "5", some 9⟩
    words := "odstavce 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s120a "1$odst_3"
    note := "Reference 'odstavce 1 až 3' points to non-existent subdivision '1$odst_3' of § 120a zákona č. 326/1999 Sb." }

noncomputable def f_f357be8298f9 : Fault :=
  { id := "f_f357be8298f9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s122, "8", some 12⟩
    words := "odstavců 5 až 7"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s122 "5$odst_7"
    note := "Reference 'odstavců 5 až 7' points to non-existent subdivision '5$odst_7' of § 122 zákona č. 326/1999 Sb." }

noncomputable def f_289c3b7f301a : Fault :=
  { id := "f_289c3b7f301a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "4/c", some 8⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_b124eb394786 : Fault :=
  { id := "f_b124eb394786"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "4/d", some 9⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_eb9ed5cac489 : Fault :=
  { id := "f_eb9ed5cac489"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "5", some 11⟩
    words := "odstavců 2 až 4"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s123 "2$odst_4"
    note := "Reference 'odstavců 2 až 4' points to non-existent subdivision '2$odst_4' of § 123 zákona č. 326/1999 Sb." }

noncomputable def f_f5e71022cacf : Fault :=
  { id := "f_f5e71022cacf"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "6", some 12⟩
    words := "odstavců 2 až 4"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s123 "2$odst_4"
    note := "Reference 'odstavců 2 až 4' points to non-existent subdivision '2$odst_4' of § 123 zákona č. 326/1999 Sb." }

noncomputable def f_622589bace64 : Fault :=
  { id := "f_622589bace64"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s125, "2", some 1⟩
    words := "§ 124 až 124b"
    evidence := .notAmong "s124$par_124b" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 124 až 124b' points to non-existent section s124$par_124b in 326/1999 Sb." }

noncomputable def f_94ef8ce99967 : Fault :=
  { id := "f_94ef8ce99967"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s140, "3", some 2⟩
    words := "§ 144 odst. 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s144 "1$odst_3"
    note := "Reference '§ 144 odst. 1 až 3' points to non-existent subdivision '1$odst_3' of § 144 zákona č. 326/1999 Sb." }

noncomputable def f_9b7a1b70b5ce : Fault :=
  { id := "f_9b7a1b70b5ce"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s140, "3", some 2⟩
    words := "§ 136 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s136 "1/a$pism_c"
    note := "Reference '§ 136 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 136 zákona č. 326/1999 Sb." }

noncomputable def f_c8bc363ece50 : Fault :=
  { id := "f_c8bc363ece50"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s140, "3", some 2⟩
    words := "§ 136 odst. 3 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s136 "3/a$pism_c"
    note := "Reference '§ 136 odst. 3 písm. a) až c)' points to non-existent subdivision '3/a$pism_c' of § 136 zákona č. 326/1999 Sb." }

noncomputable def f_af9e942cae7a : Fault :=
  { id := "f_af9e942cae7a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s156, "5/b", some 32⟩
    words := "o) až q)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s156 "1/o$pism_q"
    note := "Reference 'o) až q)' points to non-existent subdivision '1/o$pism_q' of § 156 zákona č. 326/1999 Sb." }

noncomputable def f_a1144f20680e : Fault :=
  { id := "f_a1144f20680e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s158, "12", some 103⟩
    words := "písmen a) až f)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s158 "12/a$pism_f"
    note := "Reference 'písmen a) až f)' points to non-existent subdivision '12/a$pism_f' of § 158 zákona č. 326/1999 Sb." }

noncomputable def f_42efdd42ba13 : Fault :=
  { id := "f_42efdd42ba13"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s158a, "1/e", some 5⟩
    words := "písmen a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s158a "1/a$pism_d"
    note := "Reference 'písmen a) až d)' points to non-existent subdivision '1/a$pism_d' of § 158a zákona č. 326/1999 Sb." }

noncomputable def f_830a56ba1195 : Fault :=
  { id := "f_830a56ba1195"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s158a, "2/g", some 13⟩
    words := "písmen a) až f)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s158a "2/a$pism_f"
    note := "Reference 'písmen a) až f)' points to non-existent subdivision '2/a$pism_f' of § 158a zákona č. 326/1999 Sb." }

noncomputable def f_b7c89fd7d11a : Fault :=
  { id := "f_b7c89fd7d11a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s158b, "3", some 22⟩
    words := "i) až k)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s158b "2/i$pism_k"
    note := "Reference 'i) až k)' points to non-existent subdivision '2/i$pism_k' of § 158b zákona č. 326/1999 Sb." }

noncomputable def f_1074b96a4236 : Fault :=
  { id := "f_1074b96a4236"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s15a, "2", some 5⟩
    words := "odstavci 1 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s15a "1/a$pism_d"
    note := "Reference 'odstavci 1 písm. a) až d)' points to non-existent subdivision '1/a$pism_d' of § 15a zákona č. 326/1999 Sb." }

noncomputable def f_c3f3d5ae742b : Fault :=
  { id := "f_c3f3d5ae742b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s160, "5", some 9⟩
    words := "odstavcích 2 až 4"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s160 "2$odst_4"
    note := "Reference 'odstavcích 2 až 4' points to non-existent subdivision '2$odst_4' of § 160 zákona č. 326/1999 Sb." }

noncomputable def f_ddbc4ac621af : Fault :=
  { id := "f_ddbc4ac621af"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "3", some 43⟩
    words := "x) až z)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s163 "1/x$pism_z"
    note := "Reference 'x) až z)' points to non-existent subdivision '1/x$pism_z' of § 163 zákona č. 326/1999 Sb." }

noncomputable def f_fc1cfc1a6de2 : Fault :=
  { id := "f_fc1cfc1a6de2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "3", some 43⟩
    words := "k) až s)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s163 "1/k$pism_s"
    note := "Reference 'k) až s)' points to non-existent subdivision '1/k$pism_s' of § 163 zákona č. 326/1999 Sb." }

noncomputable def f_95b556ab901a : Fault :=
  { id := "f_95b556ab901a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s168, "1", some 0⟩
    words := "§ 42g odst. 7 až 11"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42g "7$odst_11"
    note := "Reference '§ 42g odst. 7 až 11' points to non-existent subdivision '7$odst_11' of § 42g zákona č. 326/1999 Sb." }

noncomputable def f_be4534c588d4 : Fault :=
  { id := "f_be4534c588d4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s169k, "3", some 2⟩
    words := "§ 169j odst. 2 až 6"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s169j "2$odst_6"
    note := "Reference '§ 169j odst. 2 až 6' points to non-existent subdivision '2$odst_6' of § 169j zákona č. 326/1999 Sb." }

noncomputable def f_766405e4cd7f : Fault :=
  { id := "f_766405e4cd7f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s169l, "7", some 6⟩
    words := "odstavce 2 až 6"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s169l "2$odst_6"
    note := "Reference 'odstavce 2 až 6' points to non-existent subdivision '2$odst_6' of § 169l zákona č. 326/1999 Sb." }

noncomputable def f_94a5d3e16a99 : Fault :=
  { id := "f_94a5d3e16a99"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s170d, "2", some 1⟩
    words := "§ 169 až 170c"
    evidence := .notAmong "s169$par_170c" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 169 až 170c' points to non-existent section s169$par_170c in 326/1999 Sb." }

noncomputable def f_658083180fed : Fault :=
  { id := "f_658083180fed"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s172a, "6", some 11⟩
    words := "odstavce 2 až 5"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s172a "2$odst_5"
    note := "Reference 'odstavce 2 až 5' points to non-existent subdivision '2$odst_5' of § 172a zákona č. 326/1999 Sb." }

noncomputable def f_03163f171460 : Fault :=
  { id := "f_03163f171460"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200t"
    evidence := .notAmong "s200t" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200t' points to non-existent section s200t in 326/1999 Sb." }

noncomputable def f_042360c1ab39 : Fault :=
  { id := "f_042360c1ab39"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200q"
    evidence := .notAmong "s200q" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200q' points to non-existent section s200q in 326/1999 Sb." }

noncomputable def f_18b44c97dae9 : Fault :=
  { id := "f_18b44c97dae9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200p"
    evidence := .notAmong "s200p" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200p' points to non-existent section s200p in 326/1999 Sb." }

noncomputable def f_2b2d6fb74554 : Fault :=
  { id := "f_2b2d6fb74554"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200n"
    evidence := .notAmong "s200n" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200n' points to non-existent section s200n in 326/1999 Sb." }

noncomputable def f_3e96676cd1e9 : Fault :=
  { id := "f_3e96676cd1e9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200r"
    evidence := .notAmong "s200r" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200r' points to non-existent section s200r in 326/1999 Sb." }

noncomputable def f_3ebbef7959a8 : Fault :=
  { id := "f_3ebbef7959a8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200o odst. 2"
    evidence := .notAmong "s200o" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200o odst. 2' points to non-existent section s200o in 326/1999 Sb." }

noncomputable def f_4c7eb8638319 : Fault :=
  { id := "f_4c7eb8638319"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200s"
    evidence := .notAmong "s200s" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200s' points to non-existent section s200s in 326/1999 Sb." }

noncomputable def f_bf188d781130 : Fault :=
  { id := "f_bf188d781130"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200u"
    evidence := .notAmong "s200u" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200u' points to non-existent section s200u in 326/1999 Sb." }

noncomputable def f_cea9d3777fa2 : Fault :=
  { id := "f_cea9d3777fa2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 79 odst. 1"
    evidence := .notAmong "s79" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 79 odst. 1' points to non-existent section s79 in 326/1999 Sb." }

noncomputable def f_ebfcfa0d742c : Fault :=
  { id := "f_ebfcfa0d742c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200o odst. 1"
    evidence := .notAmong "s200o" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200o odst. 1' points to non-existent section s200o in 326/1999 Sb." }

noncomputable def f_fd621370ffc8 : Fault :=
  { id := "f_fd621370ffc8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "§ 200o"
    evidence := .notAmong "s200o" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 200o' points to non-existent section s200o in 326/1999 Sb." }

noncomputable def f_c9297070a8d0 : Fault :=
  { id := "f_c9297070a8d0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s31, "2", some 8⟩
    words := "c) až e)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s31 "1/c$pism_e"
    note := "Reference 'c) až e)' points to non-existent subdivision '1/c$pism_e' of § 31 zákona č. 326/1999 Sb." }

noncomputable def f_cf22ea13f6d6 : Fault :=
  { id := "f_cf22ea13f6d6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s35, "2", some 1⟩
    words := "§ 31 odst. 1 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s31 "1/a$pism_d"
    note := "Reference '§ 31 odst. 1 písm. a) až d)' points to non-existent subdivision '1/a$pism_d' of § 31 zákona č. 326/1999 Sb." }

noncomputable def f_93f80d549874 : Fault :=
  { id := "f_93f80d549874"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s37, "2/a", some 6⟩
    words := "j) až l)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/j$pism_l"
    note := "Reference 'j) až l)' points to non-existent subdivision '1/j$pism_l' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_3d87868d1ee6 : Fault :=
  { id := "f_3d87868d1ee6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42, "2", some 1⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_a650d79fd23e : Fault :=
  { id := "f_a650d79fd23e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42, "5", some 4⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 42 zákona č. 326/1999 Sb." }

noncomputable def f_60e0674c5f01 : Fault :=
  { id := "f_60e0674c5f01"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42d, "1", some 0⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_5993ebba340c : Fault :=
  { id := "f_5993ebba340c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42d, "2", some 1⟩
    words := "§ 64 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s64 "a$pism_d"
    note := "Reference '§ 64 písm. a) až d)' points to non-existent subdivision 'a$pism_d' of § 64 zákona č. 326/1999 Sb." }

noncomputable def f_380b795ad9f4 : Fault :=
  { id := "f_380b795ad9f4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42f, "2", some 1⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_32e284950d2d : Fault :=
  { id := "f_32e284950d2d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "1", some 0⟩
    words := "odstavcích 7 až 10"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42g "7$odst_10"
    note := "Reference 'odstavcích 7 až 10' points to non-existent subdivision '7$odst_10' of § 42g zákona č. 326/1999 Sb." }

noncomputable def f_67007b6884d8 : Fault :=
  { id := "f_67007b6884d8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "10", some 18⟩
    words := "Odstavce 7 až 9"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42g "7$odst_9"
    note := "Reference 'Odstavce 7 až 9' points to non-existent subdivision '7$odst_9' of § 42g zákona č. 326/1999 Sb." }

noncomputable def f_3b0340fca28e : Fault :=
  { id := "f_3b0340fca28e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "11", some 19⟩
    words := "Odstavce 7 až 10"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42g "7$odst_10"
    note := "Reference 'Odstavce 7 až 10' points to non-existent subdivision '7$odst_10' of § 42g zákona č. 326/1999 Sb." }

noncomputable def f_a3f600a32d89 : Fault :=
  { id := "f_a3f600a32d89"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "5", some 10⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_891567feff38 : Fault :=
  { id := "f_891567feff38"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "7", some 15⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_664c52194792 : Fault :=
  { id := "f_664c52194792"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42i, "3", some 6⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_c219dec3a38d : Fault :=
  { id := "f_c219dec3a38d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42j, "3/b", some 9⟩
    words := "odstavce 1 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42j "1/a$pism_d"
    note := "Reference 'odstavce 1 písm. a) až d)' points to non-existent subdivision '1/a$pism_d' of § 42j zákona č. 326/1999 Sb." }

noncomputable def f_9848b5f2d9f7 : Fault :=
  { id := "f_9848b5f2d9f7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "6/e", some 12⟩
    words := "§ 64 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s64 "a$pism_d"
    note := "Reference '§ 64 písm. a) až d)' points to non-existent subdivision 'a$pism_d' of § 64 zákona č. 326/1999 Sb." }

noncomputable def f_46f4f6bc8c72 : Fault :=
  { id := "f_46f4f6bc8c72"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "9/a", some 20⟩
    words := "§ 56 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/a$pism_c"
    note := "Reference '§ 56 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_e97d34d68ea4 : Fault :=
  { id := "f_e97d34d68ea4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "9/a", some 20⟩
    words := "g) až i)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/g$pism_i"
    note := "Reference 'g) až i)' points to non-existent subdivision '1/g$pism_i' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_5859681cb4c0 : Fault :=
  { id := "f_5859681cb4c0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42l, "2", some 15⟩
    words := "odstavci 1 písm. c) až h)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42l "1/c$pism_h"
    note := "Reference 'odstavci 1 písm. c) až h)' points to non-existent subdivision '1/c$pism_h' of § 42l zákona č. 326/1999 Sb." }

noncomputable def f_d41defc06b20 : Fault :=
  { id := "f_d41defc06b20"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42m, "3", some 10⟩
    words := "odstavci 2 písm. d) až h)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42m "2/d$pism_h"
    note := "Reference 'odstavci 2 písm. d) až h)' points to non-existent subdivision '2/d$pism_h' of § 42m zákona č. 326/1999 Sb." }

noncomputable def f_5c40d5292209 : Fault :=
  { id := "f_5c40d5292209"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42m, "6/a", some 17⟩
    words := "§ 56 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/a$pism_c"
    note := "Reference '§ 56 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_846884bc8eed : Fault :=
  { id := "f_846884bc8eed"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42m, "6/a", some 17⟩
    words := "g) až i)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/g$pism_i"
    note := "Reference 'g) až i)' points to non-existent subdivision '1/g$pism_i' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_2fbc3ba467d2 : Fault :=
  { id := "f_2fbc3ba467d2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s42n, "7", some 16⟩
    words := "§ 33 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s33 "1/a$pism_c"
    note := "Reference '§ 33 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 33 zákona č. 326/1999 Sb." }

noncomputable def f_c1d80cda8150 : Fault :=
  { id := "f_c1d80cda8150"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s44a, "11", some 32⟩
    words := "c) až f)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s178f "1/c$pism_f"
    note := "Reference 'c) až f)' points to non-existent subdivision '1/c$pism_f' of § 178f zákona č. 326/1999 Sb." }

noncomputable def f_b65c3e5703f2 : Fault :=
  { id := "f_b65c3e5703f2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s44a, "12", some 33⟩
    words := "§ 42j odst. 1 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s42j "1/a$pism_d"
    note := "Reference '§ 42j odst. 1 písm. a) až d)' points to non-existent subdivision '1/a$pism_d' of § 42j zákona č. 326/1999 Sb." }

noncomputable def f_ab4100662624 : Fault :=
  { id := "f_ab4100662624"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s44b, "4", some 14⟩
    words := "odstavci 3 písm. d) až h)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s44b "3/d$pism_h"
    note := "Reference 'odstavci 3 písm. d) až h)' points to non-existent subdivision '3/d$pism_h' of § 44b zákona č. 326/1999 Sb." }

noncomputable def f_90f8b5495189 : Fault :=
  { id := "f_90f8b5495189"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s45, "7", some 14⟩
    words := "§ 46c odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s46c "1/a$pism_c"
    note := "Reference '§ 46c odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 46c zákona č. 326/1999 Sb." }

noncomputable def f_b79afc346284 : Fault :=
  { id := "f_b79afc346284"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "1", some 0⟩
    words := "§ 31 odst. 1 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s31 "1/a$pism_e"
    note := "Reference '§ 31 odst. 1 písm. a) až e)' points to non-existent subdivision '1/a$pism_e' of § 31 zákona č. 326/1999 Sb." }

noncomputable def f_e20ceed7e1c0 : Fault :=
  { id := "f_e20ceed7e1c0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "2", some 1⟩
    words := "§ 31 odst. 1 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s31 "1/a$pism_e"
    note := "Reference '§ 31 odst. 1 písm. a) až e)' points to non-existent subdivision '1/a$pism_e' of § 31 zákona č. 326/1999 Sb." }

noncomputable def f_2b0997a7f7fb : Fault :=
  { id := "f_2b0997a7f7fb"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "3", some 2⟩
    words := "§ 56 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/a$pism_c"
    note := "Reference '§ 56 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_9f5c766de25c : Fault :=
  { id := "f_9f5c766de25c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "5", some 4⟩
    words := "§ 56 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/a$pism_c"
    note := "Reference '§ 56 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_35ee40b14f29 : Fault :=
  { id := "f_35ee40b14f29"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s46f, "1/f", some 6⟩
    words := "§ 52 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_262.S1.s52 "a$pism_e"
    note := "Reference '§ 52 písm. a) až e)' points to non-existent subdivision 'a$pism_e' of § 52 zákona č. 262/2006 Sb." }

noncomputable def f_20f4b62d925c : Fault :=
  { id := "f_20f4b62d925c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s47, "12", some 17⟩
    words := "odstavcích 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s47 "1$odst_3"
    note := "Reference 'odstavcích 1 až 3' points to non-existent subdivision '1$odst_3' of § 47 zákona č. 326/1999 Sb." }

noncomputable def f_7ee5709c3344 : Fault :=
  { id := "f_7ee5709c3344"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s47, "4", some 3⟩
    words := "odstavcích 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s47 "1$odst_3"
    note := "Reference 'odstavcích 1 až 3' points to non-existent subdivision '1$odst_3' of § 47 zákona č. 326/1999 Sb." }

noncomputable def f_ede0bcaf6122 : Fault :=
  { id := "f_ede0bcaf6122"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s55, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s55 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 55 zákona č. 326/1999 Sb." }

noncomputable def f_30732142aaa2 : Fault :=
  { id := "f_30732142aaa2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s56, "3", some 20⟩
    words := "odstavci 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/a$pism_c"
    note := "Reference 'odstavci 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_b83db6a1d16f : Fault :=
  { id := "f_b83db6a1d16f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s56, "3", some 20⟩
    words := "g) až i)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s56 "1/g$pism_i"
    note := "Reference 'g) až i)' points to non-existent subdivision '1/g$pism_i' of § 56 zákona č. 326/1999 Sb." }

noncomputable def f_995bd2ed27d2 : Fault :=
  { id := "f_995bd2ed27d2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s65, "2", some 3⟩
    words := "§ 83 až 85"
    evidence := .notAmong "s83$par_85" "326/1999 Sb." CzLaw.Acts.A1999_326.index 0 1
    note := "Reference '§ 83 až 85' points to non-existent section s83$par_85 in 326/1999 Sb." }

noncomputable def f_e36a95c4e7b9 : Fault :=
  { id := "f_e36a95c4e7b9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s68, "2/e", some 10⟩
    words := "písmen a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s68 "2/a$pism_d"
    note := "Reference 'písmen a) až d)' points to non-existent subdivision '2/a$pism_d' of § 68 zákona č. 326/1999 Sb." }

noncomputable def f_53c8455eb227 : Fault :=
  { id := "f_53c8455eb227"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A1999_326.S0.s68, "2/f", some 11⟩
    words := "písmen a) až d)"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s68 "2/a$pism_d"
    note := "Reference 'písmen a) až d)' points to non-existent subdivision '2/a$pism_d' of § 68 zákona č. 326/1999 Sb." }

theorem ok0 : [f_8f2a0cc765fd, f_560f0bcee103, f_342618370059, f_41811f640be0, f_86b007b7546b, f_c7f0d88bab03, f_8001e5f12c20, f_c51489446830, f_ec4fe235e4aa, f_0895a065e0a3].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_aecd659e40ec, f_9e765342e5ee, f_fd4586b8231e, f_026b897cd804, f_7c4bf75cdef4, f_a7d0733056ba, f_de736768246c, f_8ae0d80f7cf3, f_a8dc10f8d8ce, f_9f2028311428].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_a603284e7ed0, f_99248ac337bd, f_bd067e3f89e6, f_eda3484e150a, f_3cebd95ce258, f_d8d94a7f7946, f_f357be8298f9, f_289c3b7f301a, f_b124eb394786, f_eb9ed5cac489].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_f5e71022cacf, f_622589bace64, f_94ef8ce99967, f_9b7a1b70b5ce, f_c8bc363ece50, f_af9e942cae7a, f_a1144f20680e, f_42efdd42ba13, f_830a56ba1195, f_b7c89fd7d11a].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_1074b96a4236, f_c3f3d5ae742b, f_ddbc4ac621af, f_fc1cfc1a6de2, f_95b556ab901a, f_be4534c588d4, f_766405e4cd7f, f_94a5d3e16a99, f_658083180fed, f_03163f171460].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_042360c1ab39, f_18b44c97dae9, f_2b2d6fb74554, f_3e96676cd1e9, f_3ebbef7959a8, f_4c7eb8638319, f_bf188d781130, f_cea9d3777fa2, f_ebfcfa0d742c, f_fd621370ffc8].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_c9297070a8d0, f_cf22ea13f6d6, f_93f80d549874, f_3d87868d1ee6, f_a650d79fd23e, f_60e0674c5f01, f_5993ebba340c, f_380b795ad9f4, f_32e284950d2d, f_67007b6884d8].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_3b0340fca28e, f_a3f600a32d89, f_891567feff38, f_664c52194792, f_c219dec3a38d, f_9848b5f2d9f7, f_46f4f6bc8c72, f_e97d34d68ea4, f_5859681cb4c0, f_d41defc06b20].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_5c40d5292209, f_846884bc8eed, f_2fbc3ba467d2, f_c1d80cda8150, f_b65c3e5703f2, f_ab4100662624, f_90f8b5495189, f_b79afc346284, f_e20ceed7e1c0, f_2b0997a7f7fb].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_9f5c766de25c, f_35ee40b14f29, f_20f4b62d925c, f_7ee5709c3344, f_ede0bcaf6122, f_30732142aaa2, f_b83db6a1d16f, f_995bd2ed27d2, f_e36a95c4e7b9, f_53c8455eb227].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8f2a0cc765fd, f_560f0bcee103, f_342618370059, f_41811f640be0, f_86b007b7546b, f_c7f0d88bab03, f_8001e5f12c20, f_c51489446830, f_ec4fe235e4aa, f_0895a065e0a3, f_aecd659e40ec, f_9e765342e5ee, f_fd4586b8231e, f_026b897cd804, f_7c4bf75cdef4, f_a7d0733056ba, f_de736768246c, f_8ae0d80f7cf3, f_a8dc10f8d8ce, f_9f2028311428, f_a603284e7ed0, f_99248ac337bd, f_bd067e3f89e6, f_eda3484e150a, f_3cebd95ce258, f_d8d94a7f7946, f_f357be8298f9, f_289c3b7f301a, f_b124eb394786, f_eb9ed5cac489, f_f5e71022cacf, f_622589bace64, f_94ef8ce99967, f_9b7a1b70b5ce, f_c8bc363ece50, f_af9e942cae7a, f_a1144f20680e, f_42efdd42ba13, f_830a56ba1195, f_b7c89fd7d11a, f_1074b96a4236, f_c3f3d5ae742b, f_ddbc4ac621af, f_fc1cfc1a6de2, f_95b556ab901a, f_be4534c588d4, f_766405e4cd7f, f_94a5d3e16a99, f_658083180fed, f_03163f171460, f_042360c1ab39, f_18b44c97dae9, f_2b2d6fb74554, f_3e96676cd1e9, f_3ebbef7959a8, f_4c7eb8638319, f_bf188d781130, f_cea9d3777fa2, f_ebfcfa0d742c, f_fd621370ffc8, f_c9297070a8d0, f_cf22ea13f6d6, f_93f80d549874, f_3d87868d1ee6, f_a650d79fd23e, f_60e0674c5f01, f_5993ebba340c, f_380b795ad9f4, f_32e284950d2d, f_67007b6884d8, f_3b0340fca28e, f_a3f600a32d89, f_891567feff38, f_664c52194792, f_c219dec3a38d, f_9848b5f2d9f7, f_46f4f6bc8c72, f_e97d34d68ea4, f_5859681cb4c0, f_d41defc06b20, f_5c40d5292209, f_846884bc8eed, f_2fbc3ba467d2, f_c1d80cda8150, f_b65c3e5703f2, f_ab4100662624, f_90f8b5495189, f_b79afc346284, f_e20ceed7e1c0, f_2b0997a7f7fb, f_9f5c766de25c, f_35ee40b14f29, f_20f4b62d925c, f_7ee5709c3344, f_ede0bcaf6122, f_30732142aaa2, f_b83db6a1d16f, f_995bd2ed27d2, f_e36a95c4e7b9, f_53c8455eb227]

end CzLaw.Faults.DanglingRef.F0
