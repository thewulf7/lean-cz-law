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
import CzLaw.Acts.A2000_128.Index
import CzLaw.Acts.A2000_128.S0
import CzLaw.Acts.A2000_129.Index
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2004_500.Index
import CzLaw.Acts.A2004_500.S0
import CzLaw.Acts.A2006_182.Index
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_182.S1
import CzLaw.Acts.A2006_262.Index
import CzLaw.Acts.A2009_280.Index
import CzLaw.Acts.A2009_280.S0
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

noncomputable def f_14b151d8daca : Fault :=
  { id := "f_14b151d8daca"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s124, "6", some 5⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s124 "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 124 zákona č. 128/2000 Sb." }

noncomputable def f_46c8ee8af6cd : Fault :=
  { id := "f_46c8ee8af6cd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s127, "5", some 4⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s127 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 127 zákona č. 128/2000 Sb." }

noncomputable def f_6313215973c9 : Fault :=
  { id := "f_6313215973c9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s129a, "6", some 5⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s129a "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 129a zákona č. 128/2000 Sb." }

noncomputable def f_73da3decde0b : Fault :=
  { id := "f_73da3decde0b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s147, "1/a", some 1⟩
    words := "59"
    evidence := .notAmong "s59" "128/2000 Sb." CzLaw.Acts.A2000_128.index 0 1
    note := "Reference '59' points to non-existent section s59 in 128/2000 Sb." }

noncomputable def f_b12e6124e214 : Fault :=
  { id := "f_b12e6124e214"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s147, "1/a", some 1⟩
    words := "§ 58"
    evidence := .notAmong "s58" "128/2000 Sb." CzLaw.Acts.A2000_128.index 0 1
    note := "Reference '§ 58' points to non-existent section s58 in 128/2000 Sb." }

noncomputable def f_06240f0b0f8f : Fault :=
  { id := "f_06240f0b0f8f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s152, "4", some 3⟩
    words := "§ 113"
    evidence := .notAmong "s113" "128/2000 Sb." CzLaw.Acts.A2000_128.index 0 1
    note := "Reference '§ 113' points to non-existent section s113 in 128/2000 Sb." }

noncomputable def f_3abe8cd95324 : Fault :=
  { id := "f_3abe8cd95324"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s16, "3", some 11⟩
    words := "odstavci 2 písm. c) až g)"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s16 "2/c$pism_g"
    note := "Reference 'odstavci 2 písm. c) až g)' points to non-existent subdivision '2/c$pism_g' of § 16 zákona č. 128/2000 Sb." }

noncomputable def f_d11bf3e692fd : Fault :=
  { id := "f_d11bf3e692fd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s53f, "", none⟩
    words := "§ 53b odst. 1 až 3"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s53b "1$odst_3"
    note := "Reference '§ 53b odst. 1 až 3' points to non-existent subdivision '1$odst_3' of § 53b zákona č. 128/2000 Sb." }

noncomputable def f_5b92de16f361 : Fault :=
  { id := "f_5b92de16f361"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s66d, "5", some 12⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s66d "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 66d zákona č. 128/2000 Sb." }

noncomputable def f_3c4988ffe5bf : Fault :=
  { id := "f_3c4988ffe5bf"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s81, "4", some 3⟩
    words := "odstavci 1 až 3."
    evidence := .missing CzLaw.Acts.A2000_128.S0.s81 "1$odst_3"
    note := "Reference 'odstavci 1 až 3.' points to non-existent subdivision '1$odst_3' of § 81 zákona č. 128/2000 Sb." }

noncomputable def f_205909c2506d : Fault :=
  { id := "f_205909c2506d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s81a, "8", some 7⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s81a "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 81a zákona č. 128/2000 Sb." }

noncomputable def f_036272749aa7 : Fault :=
  { id := "f_036272749aa7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s84, "5", some 28⟩
    words := "§ 105 odst. 1"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s105 "1"
    note := "Reference '§ 105 odst. 1' points to non-existent subdivision '1' of § 105 zákona č. 128/2000 Sb." }

noncomputable def f_199f137d5822 : Fault :=
  { id := "f_199f137d5822"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_128.S0.s90, "", none⟩
    words := "m) až p)"
    evidence := .missing CzLaw.Acts.A2000_128.S0.s84 "2/m$pism_p"
    note := "Reference 'm) až p)' points to non-existent subdivision '2/m$pism_p' of § 84 zákona č. 128/2000 Sb." }

noncomputable def f_50f6c2f46080 : Fault :=
  { id := "f_50f6c2f46080"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2000_129.S0.s14, "2", some 1⟩
    words := "§ 11"
    evidence := .notAmong "s11" "129/2000 Sb." CzLaw.Acts.A2000_129.index 0 1
    note := "Reference '§ 11' points to non-existent section s11 in 129/2000 Sb." }

noncomputable def f_e0ed3769ead8 : Fault :=
  { id := "f_e0ed3769ead8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s102, "8", some 7⟩
    words := "odstavcích 1 až 7"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s102 "1$odst_7"
    note := "Reference 'odstavcích 1 až 7' points to non-existent subdivision '1$odst_7' of § 102 zákona č. 500/2004 Sb." }

noncomputable def f_76b5b85604cc : Fault :=
  { id := "f_76b5b85604cc"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s133, "5", some 4⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s133 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 133 zákona č. 500/2004 Sb." }

noncomputable def f_d8305b42ae52 : Fault :=
  { id := "f_d8305b42ae52"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s133, "6", some 5⟩
    words := "odstavců 2 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s133 "2$odst_4"
    note := "Reference 'odstavců 2 až 4' points to non-existent subdivision '2$odst_4' of § 133 zákona č. 500/2004 Sb." }

noncomputable def f_dde783ebc317 : Fault :=
  { id := "f_dde783ebc317"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s14, "8", some 7⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s14 "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 14 zákona č. 500/2004 Sb." }

noncomputable def f_622138db198a : Fault :=
  { id := "f_622138db198a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s143, "4", some 7⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s143 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 143 zákona č. 500/2004 Sb." }

noncomputable def f_0036e1cc3126 : Fault :=
  { id := "f_0036e1cc3126"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s154, "", none⟩
    words := "§ 10 až § 16"
    evidence := .notAmong "s10$par_16" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 10 až § 16' points to non-existent section s10$par_16 in 500/2004 Sb." }

noncomputable def f_0bde24f231e3 : Fault :=
  { id := "f_0bde24f231e3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s154, "", none⟩
    words := "§ 19 až § 26"
    evidence := .notAmong "s19$par_26" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 19 až § 26' points to non-existent section s19$par_26 in 500/2004 Sb." }

noncomputable def f_54ff9f1b46db : Fault :=
  { id := "f_54ff9f1b46db"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s154, "", none⟩
    words := "§ 33 až § 35"
    evidence := .notAmong "s33$par_35" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 33 až § 35' points to non-existent section s33$par_35 in 500/2004 Sb." }

noncomputable def f_ada1989405c5 : Fault :=
  { id := "f_ada1989405c5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s154, "", none⟩
    words := "§ 29 až § 31"
    evidence := .notAmong "s29$par_31" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 29 až § 31' points to non-existent section s29$par_31 in 500/2004 Sb." }

noncomputable def f_def7bf20f089 : Fault :=
  { id := "f_def7bf20f089"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s165, "6", some 5⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s165 "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 165 zákona č. 500/2004 Sb." }

noncomputable def f_a2f062d28ad0 : Fault :=
  { id := "f_a2f062d28ad0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s165, "7", some 6⟩
    words := "odstavcích 1 až 6"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s165 "1$odst_6"
    note := "Reference 'odstavcích 1 až 6' points to non-existent subdivision '1$odst_6' of § 165 zákona č. 500/2004 Sb." }

noncomputable def f_dbbc97b92146 : Fault :=
  { id := "f_dbbc97b92146"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s177, "1", some 0⟩
    words := "§ 2 až 8"
    evidence := .notAmong "s2$par_8" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 2 až 8' points to non-existent section s2$par_8 in 500/2004 Sb." }

noncomputable def f_a37157a8d658 : Fault :=
  { id := "f_a37157a8d658"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s21, "6", some 5⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s21 "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 21 zákona č. 500/2004 Sb." }

noncomputable def f_a41c9a527ee9 : Fault :=
  { id := "f_a41c9a527ee9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s41, "8", some 7⟩
    words := "odstavců 2 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s41 "2$odst_4"
    note := "Reference 'odstavců 2 až 4' points to non-existent subdivision '2$odst_4' of § 41 zákona č. 500/2004 Sb." }

noncomputable def f_33a5bd98174c : Fault :=
  { id := "f_33a5bd98174c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s53, "2", some 1⟩
    words := "§ 55 odst. 2 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s55 "2$odst_4"
    note := "Reference '§ 55 odst. 2 až 4' points to non-existent subdivision '2$odst_4' of § 55 zákona č. 500/2004 Sb." }

noncomputable def f_c78c8763b86f : Fault :=
  { id := "f_c78c8763b86f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s54, "2", some 1⟩
    words := "§ 55 odst. 2 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s55 "2$odst_4"
    note := "Reference '§ 55 odst. 2 až 4' points to non-existent subdivision '2$odst_4' of § 55 zákona č. 500/2004 Sb." }

noncomputable def f_a82ecb4e8409 : Fault :=
  { id := "f_a82ecb4e8409"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s58, "", none⟩
    words := "§ 59 až 63"
    evidence := .notAmong "s59$par_63" "500/2004 Sb." CzLaw.Acts.A2004_500.index 0 1
    note := "Reference '§ 59 až 63' points to non-existent section s59$par_63 in 500/2004 Sb." }

noncomputable def f_befb375fe710 : Fault :=
  { id := "f_befb375fe710"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s80, "6", some 9⟩
    words := "odstavci 4 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s80 "4/b$pism_d"
    note := "Reference 'odstavci 4 písm. b) až d)' points to non-existent subdivision '4/b$pism_d' of § 80 zákona č. 500/2004 Sb." }

noncomputable def f_09834d0d824f : Fault :=
  { id := "f_09834d0d824f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2004_500.S0.s90, "5", some 7⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2004_500.S0.s90 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 90 zákona č. 500/2004 Sb." }

noncomputable def f_82b6eeb44aa9 : Fault :=
  { id := "f_82b6eeb44aa9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s125, "", none⟩
    words := "§ 115 až 124"
    evidence := .notAmong "s115$par_124" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 115 až 124' points to non-existent section s115$par_124 in 182/2006 Sb." }

noncomputable def f_0d2b79792d3d : Fault :=
  { id := "f_0d2b79792d3d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s126, "3", some 2⟩
    words := "§ 102"
    evidence := .notAmong "s102" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 102' points to non-existent section s102 in 182/2006 Sb." }

noncomputable def f_f158ebf7d253 : Fault :=
  { id := "f_f158ebf7d253"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s127a, "1", some 0⟩
    words := "§ 117 až 124"
    evidence := .notAmong "s117$par_124" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 117 až 124' points to non-existent section s117$par_124 in 182/2006 Sb." }

noncomputable def f_7e413651c3ac : Fault :=
  { id := "f_7e413651c3ac"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s130, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s130 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 130 zákona č. 182/2006 Sb." }

noncomputable def f_e22d333c98d6 : Fault :=
  { id := "f_e22d333c98d6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s147, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s147 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 147 zákona č. 182/2006 Sb." }

noncomputable def f_26dba9e63302 : Fault :=
  { id := "f_26dba9e63302"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s156, "", none⟩
    words := "§ 153 až 155"
    evidence := .notAmong "s153$par_155" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 153 až 155' points to non-existent section s153$par_155 in 182/2006 Sb." }

noncomputable def f_84fb5fe71abd : Fault :=
  { id := "f_84fb5fe71abd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s159, "4", some 11⟩
    words := "odstavce 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s159 "1/a$pism_c"
    note := "Reference 'odstavce 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 159 zákona č. 182/2006 Sb." }

noncomputable def f_b805a1317103 : Fault :=
  { id := "f_b805a1317103"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s159, "4", some 11⟩
    words := "e) až g)"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s159 "1/e$pism_g"
    note := "Reference 'e) až g)' points to non-existent subdivision '1/e$pism_g' of § 159 zákona č. 182/2006 Sb." }

noncomputable def f_dbfbf677a9d5 : Fault :=
  { id := "f_dbfbf677a9d5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s159, "5", some 12⟩
    words := "odstavce 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s159 "1/a$pism_c"
    note := "Reference 'odstavce 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 159 zákona č. 182/2006 Sb." }

noncomputable def f_79cc14c589bd : Fault :=
  { id := "f_79cc14c589bd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s187, "", none⟩
    words := "§ 184 až 186"
    evidence := .notAmong "s184$par_186" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 184 až 186' points to non-existent section s184$par_186 in 182/2006 Sb." }

noncomputable def f_e71415fc4279 : Fault :=
  { id := "f_e71415fc4279"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s19, "2", some 1⟩
    words := "§ 177 odst. 2 až 6"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s177 "2$odst_6"
    note := "Reference '§ 177 odst. 2 až 6' points to non-existent subdivision '2$odst_6' of § 177 zákona č. 182/2006 Sb." }

noncomputable def f_9da1a07add85 : Fault :=
  { id := "f_9da1a07add85"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s219, "5", some 4⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s219 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 219 zákona č. 182/2006 Sb." }

noncomputable def f_de2323764559 : Fault :=
  { id := "f_de2323764559"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s25, "1", some 0⟩
    words := "§ 21 až 24"
    evidence := .notAmong "s21$par_24" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 21 až 24' points to non-existent section s21$par_24 in 182/2006 Sb." }

noncomputable def f_65bf08a3f1e7 : Fault :=
  { id := "f_65bf08a3f1e7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s259, "", none⟩
    words := "§ 256 až 258"
    evidence := .notAmong "s256$par_258" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 256 až 258' points to non-existent section s256$par_258 in 182/2006 Sb." }

noncomputable def f_07ed7761e95d : Fault :=
  { id := "f_07ed7761e95d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s266, "4", some 12⟩
    words := "§ 140a až § 140e"
    evidence := .notAmong "s140a$par_140e" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 140a až § 140e' points to non-existent section s140a$par_140e in 182/2006 Sb." }

noncomputable def f_ceb8b9553359 : Fault :=
  { id := "f_ceb8b9553359"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s266, "4", some 12⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s266 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 266 zákona č. 182/2006 Sb." }

noncomputable def f_55cf2d8ab4a8 : Fault :=
  { id := "f_55cf2d8ab4a8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s28, "", none⟩
    words := "§ 21 až 24"
    evidence := .notAmong "s21$par_24" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 21 až 24' points to non-existent section s21$par_24 in 182/2006 Sb." }

noncomputable def f_9a22bebfcc6f : Fault :=
  { id := "f_9a22bebfcc6f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s29, "2", some 1⟩
    words := "§ 21 až 24"
    evidence := .notAmong "s21$par_24" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 21 až 24' points to non-existent section s21$par_24 in 182/2006 Sb." }

noncomputable def f_3df528c7a800 : Fault :=
  { id := "f_3df528c7a800"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s293, "2", some 1⟩
    words := "§ 230 odst. 3 až 5"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s230 "3$odst_5"
    note := "Reference '§ 230 odst. 3 až 5' points to non-existent subdivision '3$odst_5' of § 230 zákona č. 182/2006 Sb." }

noncomputable def f_170d890272a5 : Fault :=
  { id := "f_170d890272a5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s295, "3", some 9⟩
    words := "odstavci 2 písm. a) až e)"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s295 "2/a$pism_e"
    note := "Reference 'odstavci 2 písm. a) až e)' points to non-existent subdivision '2/a$pism_e' of § 295 zákona č. 182/2006 Sb." }

noncomputable def f_8a5b376c8f05 : Fault :=
  { id := "f_8a5b376c8f05"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s31, "2", some 1⟩
    words := "§ 29 odst. 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s29 "1$odst_3"
    note := "Reference '§ 29 odst. 1 až 3' points to non-existent subdivision '1$odst_3' of § 29 zákona č. 182/2006 Sb." }

noncomputable def f_0d71343833f1 : Fault :=
  { id := "f_0d71343833f1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s325, "", none⟩
    words := "§ 148 až 152"
    evidence := .notAmong "s148$par_152" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 148 až 152' points to non-existent section s148$par_152 in 182/2006 Sb." }

noncomputable def f_06a0c7a628e7 : Fault :=
  { id := "f_06a0c7a628e7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s33, "", none⟩
    words := "§ 29 až 31"
    evidence := .notAmong "s29$par_31" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 29 až 31' points to non-existent section s29$par_31 in 182/2006 Sb." }

noncomputable def f_05a075a619af : Fault :=
  { id := "f_05a075a619af"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s330a, "1", some 0⟩
    words := "§ 253 až 260"
    evidence := .notAmong "s253$par_260" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 253 až 260' points to non-existent section s253$par_260 in 182/2006 Sb." }

noncomputable def f_d9c297de608d : Fault :=
  { id := "f_d9c297de608d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S0.s336, "1", some 0⟩
    words := "§ 190 až 202"
    evidence := .notAmong "s190$par_202" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 190 až 202' points to non-existent section s190$par_202 in 182/2006 Sb." }

noncomputable def f_9fb827b9a5a4 : Fault :=
  { id := "f_9fb827b9a5a4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s363, "2", some 8⟩
    words := "odstavci 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s363 "1/a$pism_c"
    note := "Reference 'odstavci 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 363 zákona č. 182/2006 Sb." }

noncomputable def f_799d67e24189 : Fault :=
  { id := "f_799d67e24189"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s363, "3", some 9⟩
    words := "odstavce 1 písm. d) až g)"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s363 "1/d$pism_g"
    note := "Reference 'odstavce 1 písm. d) až g)' points to non-existent subdivision '1/d$pism_g' of § 363 zákona č. 182/2006 Sb." }

noncomputable def f_8806ad8a33e4 : Fault :=
  { id := "f_8806ad8a33e4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s368e, "1", some 0⟩
    words := "§ 101 odst. 1 písm. a) až f)"
    evidence := .missing CzLaw.Acts.A2006_182.S0.s101 "1/a$pism_f"
    note := "Reference '§ 101 odst. 1 písm. a) až f)' points to non-existent subdivision '1/a$pism_f' of § 101 zákona č. 182/2006 Sb." }

noncomputable def f_b6be5acccc24 : Fault :=
  { id := "f_b6be5acccc24"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s370, "4", some 9⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s370 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 370 zákona č. 182/2006 Sb." }

noncomputable def f_7114193f03d0 : Fault :=
  { id := "f_7114193f03d0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s395, "6", some 7⟩
    words := "odstavců 3 až 5"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s395 "3$odst_5"
    note := "Reference 'odstavců 3 až 5' points to non-existent subdivision '3$odst_5' of § 395 zákona č. 182/2006 Sb." }

noncomputable def f_7b2979974046 : Fault :=
  { id := "f_7b2979974046"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s397a, "", none⟩
    words := "§ 253 až 260"
    evidence := .notAmong "s253$par_260" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 253 až 260' points to non-existent section s253$par_260 in 182/2006 Sb." }

noncomputable def f_692ba518d047 : Fault :=
  { id := "f_692ba518d047"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s398a, "7", some 6⟩
    words := "odstavců 1 až 6"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s398a "1$odst_6"
    note := "Reference 'odstavců 1 až 6' points to non-existent subdivision '1$odst_6' of § 398a zákona č. 182/2006 Sb." }

noncomputable def f_e3b3e376b723 : Fault :=
  { id := "f_e3b3e376b723"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s399, "1", some 0⟩
    words := "§ 49 až 53"
    evidence := .notAmong "s49$par_53" "182/2006 Sb." CzLaw.Acts.A2006_182.index 1 1
    note := "Reference '§ 49 až 53' points to non-existent section s49$par_53 in 182/2006 Sb." }

noncomputable def f_6fcf871b5dc0 : Fault :=
  { id := "f_6fcf871b5dc0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s401, "4", some 5⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s401 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 401 zákona č. 182/2006 Sb." }

noncomputable def f_93b75984dbcf : Fault :=
  { id := "f_93b75984dbcf"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s402, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s402 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 402 zákona č. 182/2006 Sb." }

noncomputable def f_4f244b98e66a : Fault :=
  { id := "f_4f244b98e66a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s410, "1", some 0⟩
    words := "§ 190 až 202"
    evidence := .notAmong "s190$par_202" "182/2006 Sb." CzLaw.Acts.A2006_182.index 0 1
    note := "Reference '§ 190 až 202' points to non-existent section s190$par_202 in 182/2006 Sb." }

noncomputable def f_4ae2e6e1303e : Fault :=
  { id := "f_4ae2e6e1303e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s418, "8", some 14⟩
    words := "odstavce 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s418 "1/a$pism_b"
    note := "Reference 'odstavce 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_b' of § 418 zákona č. 182/2006 Sb." }

noncomputable def f_34cd08a6d87f : Fault :=
  { id := "f_34cd08a6d87f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s420, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s420 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 420 zákona č. 182/2006 Sb." }

noncomputable def f_8f55680468d1 : Fault :=
  { id := "f_8f55680468d1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s53, "4", some 7⟩
    words := "odstavců 1 až 3."
    evidence := .missing CzLaw.Acts.A2006_182.S1.s53 "1$odst_3"
    note := "Reference 'odstavců 1 až 3.' points to non-existent subdivision '1$odst_3' of § 53 zákona č. 182/2006 Sb." }

noncomputable def f_32fe8857babe : Fault :=
  { id := "f_32fe8857babe"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s53, "5", some 8⟩
    words := "odstavcích 1 až 3."
    evidence := .missing CzLaw.Acts.A2006_182.S1.s53 "1$odst_3"
    note := "Reference 'odstavcích 1 až 3.' points to non-existent subdivision '1$odst_3' of § 53 zákona č. 182/2006 Sb." }

noncomputable def f_4a1da305466b : Fault :=
  { id := "f_4a1da305466b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s53, "7", some 10⟩
    words := "Odstavce 1 až 6"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s53 "1$odst_6"
    note := "Reference 'Odstavce 1 až 6' points to non-existent subdivision '1$odst_6' of § 53 zákona č. 182/2006 Sb." }

noncomputable def f_a6b3260e759b : Fault :=
  { id := "f_a6b3260e759b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s58, "3", some 11⟩
    words := "§ 53 odst. 1 až 6"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s53 "1$odst_6"
    note := "Reference '§ 53 odst. 1 až 6' points to non-existent subdivision '1$odst_6' of § 53 zákona č. 182/2006 Sb." }

noncomputable def f_ef7ab1358bb8 : Fault :=
  { id := "f_ef7ab1358bb8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s70, "4", some 3⟩
    words := "odstavce 1 až 3"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s70 "1$odst_3"
    note := "Reference 'odstavce 1 až 3' points to non-existent subdivision '1$odst_3' of § 70 zákona č. 182/2006 Sb." }

noncomputable def f_093aa978c414 : Fault :=
  { id := "f_093aa978c414"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2006_182.S1.s7b, "4", some 3⟩
    words := "§ 7a písm. b) až e)"
    evidence := .missing CzLaw.Acts.A2006_182.S1.s7a "b$pism_e"
    note := "Reference '§ 7a písm. b) až e)' points to non-existent subdivision 'b$pism_e' of § 7a zákona č. 182/2006 Sb." }

noncomputable def f_26143f268ea9 : Fault :=
  { id := "f_26143f268ea9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s123, "4", some 3⟩
    words := "§ 167 až 169"
    evidence := .notAmong "s167$par_169" "280/2009 Sb." CzLaw.Acts.A2009_280.index 0 1
    note := "Reference '§ 167 až 169' points to non-existent section s167$par_169 in 280/2009 Sb." }

noncomputable def f_9c875830939f : Fault :=
  { id := "f_9c875830939f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s152, "4", some 11⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s152 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 152 zákona č. 280/2009 Sb." }

noncomputable def f_ef547ec6645e : Fault :=
  { id := "f_ef547ec6645e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s162, "6", some 5⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s162 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 162 zákona č. 280/2009 Sb." }

theorem ok0 : [f_8f2a0cc765fd, f_560f0bcee103, f_342618370059, f_41811f640be0, f_86b007b7546b, f_c7f0d88bab03, f_8001e5f12c20, f_c51489446830, f_ec4fe235e4aa, f_0895a065e0a3].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_aecd659e40ec, f_9e765342e5ee, f_fd4586b8231e, f_026b897cd804, f_7c4bf75cdef4, f_a7d0733056ba, f_de736768246c, f_8ae0d80f7cf3, f_a8dc10f8d8ce, f_9f2028311428].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_14b151d8daca, f_46c8ee8af6cd, f_6313215973c9, f_73da3decde0b, f_b12e6124e214, f_06240f0b0f8f, f_3abe8cd95324, f_d11bf3e692fd, f_5b92de16f361, f_3c4988ffe5bf].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_205909c2506d, f_036272749aa7, f_199f137d5822, f_50f6c2f46080, f_e0ed3769ead8, f_76b5b85604cc, f_d8305b42ae52, f_dde783ebc317, f_622138db198a, f_0036e1cc3126].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_0bde24f231e3, f_54ff9f1b46db, f_ada1989405c5, f_def7bf20f089, f_a2f062d28ad0, f_dbbc97b92146, f_a37157a8d658, f_a41c9a527ee9, f_33a5bd98174c, f_c78c8763b86f].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_a82ecb4e8409, f_befb375fe710, f_09834d0d824f, f_82b6eeb44aa9, f_0d2b79792d3d, f_f158ebf7d253, f_7e413651c3ac, f_e22d333c98d6, f_26dba9e63302, f_84fb5fe71abd].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_b805a1317103, f_dbfbf677a9d5, f_79cc14c589bd, f_e71415fc4279, f_9da1a07add85, f_de2323764559, f_65bf08a3f1e7, f_07ed7761e95d, f_ceb8b9553359, f_55cf2d8ab4a8].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_9a22bebfcc6f, f_3df528c7a800, f_170d890272a5, f_8a5b376c8f05, f_0d71343833f1, f_06a0c7a628e7, f_05a075a619af, f_d9c297de608d, f_9fb827b9a5a4, f_799d67e24189].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8806ad8a33e4, f_b6be5acccc24, f_7114193f03d0, f_7b2979974046, f_692ba518d047, f_e3b3e376b723, f_6fcf871b5dc0, f_93b75984dbcf, f_4f244b98e66a, f_4ae2e6e1303e].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_34cd08a6d87f, f_8f55680468d1, f_32fe8857babe, f_4a1da305466b, f_a6b3260e759b, f_ef7ab1358bb8, f_093aa978c414, f_26143f268ea9, f_9c875830939f, f_ef547ec6645e].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8f2a0cc765fd, f_560f0bcee103, f_342618370059, f_41811f640be0, f_86b007b7546b, f_c7f0d88bab03, f_8001e5f12c20, f_c51489446830, f_ec4fe235e4aa, f_0895a065e0a3, f_aecd659e40ec, f_9e765342e5ee, f_fd4586b8231e, f_026b897cd804, f_7c4bf75cdef4, f_a7d0733056ba, f_de736768246c, f_8ae0d80f7cf3, f_a8dc10f8d8ce, f_9f2028311428, f_14b151d8daca, f_46c8ee8af6cd, f_6313215973c9, f_73da3decde0b, f_b12e6124e214, f_06240f0b0f8f, f_3abe8cd95324, f_d11bf3e692fd, f_5b92de16f361, f_3c4988ffe5bf, f_205909c2506d, f_036272749aa7, f_199f137d5822, f_50f6c2f46080, f_e0ed3769ead8, f_76b5b85604cc, f_d8305b42ae52, f_dde783ebc317, f_622138db198a, f_0036e1cc3126, f_0bde24f231e3, f_54ff9f1b46db, f_ada1989405c5, f_def7bf20f089, f_a2f062d28ad0, f_dbbc97b92146, f_a37157a8d658, f_a41c9a527ee9, f_33a5bd98174c, f_c78c8763b86f, f_a82ecb4e8409, f_befb375fe710, f_09834d0d824f, f_82b6eeb44aa9, f_0d2b79792d3d, f_f158ebf7d253, f_7e413651c3ac, f_e22d333c98d6, f_26dba9e63302, f_84fb5fe71abd, f_b805a1317103, f_dbfbf677a9d5, f_79cc14c589bd, f_e71415fc4279, f_9da1a07add85, f_de2323764559, f_65bf08a3f1e7, f_07ed7761e95d, f_ceb8b9553359, f_55cf2d8ab4a8, f_9a22bebfcc6f, f_3df528c7a800, f_170d890272a5, f_8a5b376c8f05, f_0d71343833f1, f_06a0c7a628e7, f_05a075a619af, f_d9c297de608d, f_9fb827b9a5a4, f_799d67e24189, f_8806ad8a33e4, f_b6be5acccc24, f_7114193f03d0, f_7b2979974046, f_692ba518d047, f_e3b3e376b723, f_6fcf871b5dc0, f_93b75984dbcf, f_4f244b98e66a, f_4ae2e6e1303e, f_34cd08a6d87f, f_8f55680468d1, f_32fe8857babe, f_4a1da305466b, f_a6b3260e759b, f_ef7ab1358bb8, f_093aa978c414, f_26143f268ea9, f_9c875830939f, f_ef547ec6645e]

end CzLaw.Faults.DanglingRef.F0
