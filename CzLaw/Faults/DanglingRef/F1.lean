import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2009_280.Index
import CzLaw.Acts.A2009_280.S0
import CzLaw.Acts.A2009_280.S1
import CzLaw.Acts.A2009_40.Index
import CzLaw.Acts.A2009_40.S0
import CzLaw.Acts.A2009_40.S1
import CzLaw.Acts.A2012_89.Index
import CzLaw.Acts.A2012_89.S0
import CzLaw.Acts.A2012_89.S1
import CzLaw.Acts.A2012_89.S10
import CzLaw.Acts.A2012_89.S2
import CzLaw.Acts.A2012_89.S3
import CzLaw.Acts.A2012_89.S4
import CzLaw.Acts.A2012_89.S5
import CzLaw.Acts.A2012_89.S6
import CzLaw.Acts.A2012_89.S7
import CzLaw.Acts.A2012_89.S8
import CzLaw.Acts.A2012_89.S9
import CzLaw.Acts.A2012_90.Index
import CzLaw.Acts.A2012_90.S0

namespace CzLaw.Faults.DanglingRef.F1
open CzLaw

noncomputable def f_f8e80f42abfe : Fault :=
  { id := "f_f8e80f42abfe"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s175, "1/b", some 2⟩
    words := "§ 2 odst. 2 písm. a) až d)"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s2 "2/a$pism_d"
    note := "Reference '§ 2 odst. 2 písm. a) až d)' points to non-existent subdivision '2/a$pism_d' of § 2 zákona č. 280/2009 Sb." }

noncomputable def f_42b67b8fae50 : Fault :=
  { id := "f_42b67b8fae50"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s180, "3/h", some 10⟩
    words := "písmeny a) až g)"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s180 "3/a$pism_g"
    note := "Reference 'písmeny a) až g)' points to non-existent subdivision '3/a$pism_g' of § 180 zákona č. 280/2009 Sb." }

noncomputable def f_79c8b79e4a90 : Fault :=
  { id := "f_79c8b79e4a90"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s192, "1", some 0⟩
    words := "§ 178 odst. 5 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s178 "5/a$pism_c"
    note := "Reference '§ 178 odst. 5 písm. a) až c)' points to non-existent subdivision '5/a$pism_c' of § 178 zákona č. 280/2009 Sb." }

noncomputable def f_2f0d8deb85f3 : Fault :=
  { id := "f_2f0d8deb85f3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s213, "1", some 0⟩
    words := "písmen a) až c)"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s213 "1/a$pism_c"
    note := "Reference 'písmen a) až c)' points to non-existent subdivision '1/a$pism_c' of § 213 zákona č. 280/2009 Sb." }

noncomputable def f_54bece5185fc : Fault :=
  { id := "f_54bece5185fc"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s227, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s227 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 227 zákona č. 280/2009 Sb." }

noncomputable def f_f84c17888820 : Fault :=
  { id := "f_f84c17888820"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s254, "5", some 15⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s254 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 254 zákona č. 280/2009 Sb." }

noncomputable def f_68eac3610324 : Fault :=
  { id := "f_68eac3610324"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s261, "6", some 5⟩
    words := "odstavců 3 až 5."
    evidence := .missing CzLaw.Acts.A2009_280.S0.s261 "3$odst_5"
    note := "Reference 'odstavců 3 až 5.' points to non-existent subdivision '3$odst_5' of § 261 zákona č. 280/2009 Sb." }

noncomputable def f_ec5230f2bf66 : Fault :=
  { id := "f_ec5230f2bf66"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s264, "7", some 6⟩
    words := "§ 232"
    evidence := .notAmong "s232" "280/2009 Sb." CzLaw.Acts.A2009_280.index 0 1
    note := "Reference '§ 232' points to non-existent section s232 in 280/2009 Sb." }

noncomputable def f_3ab46446f3c7 : Fault :=
  { id := "f_3ab46446f3c7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s30, "3", some 2⟩
    words := "§ 27 až 29"
    evidence := .notAmong "s27$par_29" "280/2009 Sb." CzLaw.Acts.A2009_280.index 0 1
    note := "Reference '§ 27 až 29' points to non-existent section s27$par_29 in 280/2009 Sb." }

noncomputable def f_01ce2f783a4e : Fault :=
  { id := "f_01ce2f783a4e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s45, "5", some 4⟩
    words := "odstavců 1 až 4."
    evidence := .missing CzLaw.Acts.A2009_280.S0.s45 "1$odst_4"
    note := "Reference 'odstavců 1 až 4.' points to non-existent subdivision '1$odst_4' of § 45 zákona č. 280/2009 Sb." }

noncomputable def f_67b4666145b5 : Fault :=
  { id := "f_67b4666145b5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s77, "8", some 10⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2009_280.S0.s77 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 77 zákona č. 280/2009 Sb." }

noncomputable def f_01f74c56ee76 : Fault :=
  { id := "f_01f74c56ee76"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s79, "2", some 1⟩
    words := "§ 96 odst. 2 až 4."
    evidence := .missing CzLaw.Acts.A2009_280.S1.s96 "2$odst_4"
    note := "Reference '§ 96 odst. 2 až 4.' points to non-existent subdivision '2$odst_4' of § 96 zákona č. 280/2009 Sb." }

noncomputable def f_83db9d8b609a : Fault :=
  { id := "f_83db9d8b609a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s86, "4", some 11⟩
    words := "§ 80 až 84"
    evidence := .notAmong "s80$par_84" "280/2009 Sb." CzLaw.Acts.A2009_280.index 0 1
    note := "Reference '§ 80 až 84' points to non-existent section s80$par_84 in 280/2009 Sb." }

noncomputable def f_433601a0964f : Fault :=
  { id := "f_433601a0964f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_280.S0.s88, "5", some 6⟩
    words := "odstavců 1 až 4."
    evidence := .missing CzLaw.Acts.A2009_280.S0.s88 "1$odst_4"
    note := "Reference 'odstavců 1 až 4.' points to non-existent subdivision '1$odst_4' of § 88 zákona č. 280/2009 Sb." }

noncomputable def f_3d7fa29e4ec5 : Fault :=
  { id := "f_3d7fa29e4ec5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S0.s238, "", none⟩
    words := "§ 233 až 237"
    evidence := .notAmong "s233$par_237" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 233 až 237' points to non-existent section s233$par_237 in 40/2009 Sb." }

noncomputable def f_b17da3b8ce10 : Fault :=
  { id := "f_b17da3b8ce10"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S0.s312a, "4", some 7⟩
    words := "odstavcích 1 až 3"
    evidence := .missing CzLaw.Acts.A2009_40.S0.s312a "1$odst_3"
    note := "Reference 'odstavcích 1 až 3' points to non-existent subdivision '1$odst_3' of § 312a zákona č. 40/2009 Sb." }

noncomputable def f_80c4b1dba9c5 : Fault :=
  { id := "f_80c4b1dba9c5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S0.s327, "1", some 0⟩
    words := "§ 323 až 326"
    evidence := .notAmong "s323$par_326" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 323 až 326' points to non-existent section s323$par_326 in 40/2009 Sb." }

noncomputable def f_92946d0a8a58 : Fault :=
  { id := "f_92946d0a8a58"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S0.s327, "2", some 1⟩
    words := "§ 323 až 326"
    evidence := .notAmong "s323$par_326" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 323 až 326' points to non-existent section s323$par_326 in 40/2009 Sb." }

noncomputable def f_f614fbbcc659 : Fault :=
  { id := "f_f614fbbcc659"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S0.s334, "2", some 1⟩
    words := "§ 331 až 333"
    evidence := .notAmong "s331$par_333" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 331 až 333' points to non-existent section s331$par_333 in 40/2009 Sb." }

noncomputable def f_8982f4722db3 : Fault :=
  { id := "f_8982f4722db3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s341a, "", none⟩
    words := "§ 339 až 341"
    evidence := .notAmong "s339$par_341" "40/2009 Sb." CzLaw.Acts.A2009_40.index 0 1
    note := "Reference '§ 339 až 341' points to non-existent section s339$par_341 in 40/2009 Sb." }

noncomputable def f_871c9cf2cb91 : Fault :=
  { id := "f_871c9cf2cb91"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s48, "2", some 1⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_097a3542728d : Fault :=
  { id := "f_097a3542728d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s60, "5", some 6⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_ff428ef3541b : Fault :=
  { id := "f_ff428ef3541b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s61, "4", some 7⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_f635309c9a8a : Fault :=
  { id := "f_f635309c9a8a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s65, "4", some 5⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_244d658c92f4 : Fault :=
  { id := "f_244d658c92f4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s80, "1/e", some 5⟩
    words := "§ 341 odst. 2 až 4."
    evidence := .missing CzLaw.Acts.A2009_40.S0.s341 "2$odst_4"
    note := "Reference '§ 341 odst. 2 až 4.' points to non-existent subdivision '2$odst_4' of § 341 zákona č. 40/2009 Sb." }

noncomputable def f_0accfa878721 : Fault :=
  { id := "f_0accfa878721"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s83, "2", some 7⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_95b7b30b704c : Fault :=
  { id := "f_95b7b30b704c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s84, "", none⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_cd53a588eeae : Fault :=
  { id := "f_cd53a588eeae"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s9, "2", some 1⟩
    words := "§ 4 až 8"
    evidence := .notAmong "s4$par_8" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 4 až 8' points to non-existent section s4$par_8 in 40/2009 Sb." }

noncomputable def f_ae1fa7c51459 : Fault :=
  { id := "f_ae1fa7c51459"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s91, "2", some 5⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_14c7c2dc5a3d : Fault :=
  { id := "f_14c7c2dc5a3d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2009_40.S1.s99, "6", some 7⟩
    words := "§ 49 až 51"
    evidence := .notAmong "s49$par_51" "40/2009 Sb." CzLaw.Acts.A2009_40.index 1 1
    note := "Reference '§ 49 až 51' points to non-existent section s49$par_51 in 40/2009 Sb." }

noncomputable def f_13638a0ca632 : Fault :=
  { id := "f_13638a0ca632"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S0.s1002, "", none⟩
    words := "§ 996 až 1001"
    evidence := .notAmong "s996$par_1001" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 996 až 1001' points to non-existent section s996$par_1001 in 89/2012 Sb." }

noncomputable def f_c05f253b2495 : Fault :=
  { id := "f_c05f253b2495"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S0.s1113, "", none⟩
    words := "§ 1110 až 1112"
    evidence := .notAmong "s1110$par_1112" "89/2012 Sb." CzLaw.Acts.A2012_89.index 0 1
    note := "Reference '§ 1110 až 1112' points to non-existent section s1110$par_1112 in 89/2012 Sb." }

noncomputable def f_f66e678d9008 : Fault :=
  { id := "f_f66e678d9008"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S0.s1157, "", none⟩
    words := "§ 1154 až 1156"
    evidence := .notAmong "s1154$par_1156" "89/2012 Sb." CzLaw.Acts.A2012_89.index 0 1
    note := "Reference '§ 1154 až 1156' points to non-existent section s1154$par_1156 in 89/2012 Sb." }

noncomputable def f_34df0aa8454b : Fault :=
  { id := "f_34df0aa8454b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S0.s1259, "", none⟩
    words := "§ 1040 až 1043"
    evidence := .notAmong "s1040$par_1043" "89/2012 Sb." CzLaw.Acts.A2012_89.index 0 1
    note := "Reference '§ 1040 až 1043' points to non-existent section s1040$par_1043 in 89/2012 Sb." }

noncomputable def f_2f64c289bc7a : Fault :=
  { id := "f_2f64c289bc7a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S1.s1278, "", none⟩
    words := "§ 1279 až 1282"
    evidence := .notAmong "s1279$par_1282" "89/2012 Sb." CzLaw.Acts.A2012_89.index 1 1
    note := "Reference '§ 1279 až 1282' points to non-existent section s1279$par_1282 in 89/2012 Sb." }

noncomputable def f_b5515d8e0347 : Fault :=
  { id := "f_b5515d8e0347"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S1.s143, "", none⟩
    words := "§ 138 až 142"
    evidence := .notAmong "s138$par_142" "89/2012 Sb." CzLaw.Acts.A2012_89.index 1 1
    note := "Reference '§ 138 až 142' points to non-existent section s138$par_142 in 89/2012 Sb." }

noncomputable def f_5f3429c78281 : Fault :=
  { id := "f_5f3429c78281"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S1.s1490, "1", some 0⟩
    words := "§ 1714 až 1720"
    evidence := .notAmong "s1714$par_1720" "89/2012 Sb." CzLaw.Acts.A2012_89.index 2 1
    note := "Reference '§ 1714 až 1720' points to non-existent section s1714$par_1720 in 89/2012 Sb." }

noncomputable def f_ddc463a27a6e : Fault :=
  { id := "f_ddc463a27a6e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S1.s1525, "", none⟩
    words := "§ 1526 až 1528"
    evidence := .notAmong "s1526$par_1528" "89/2012 Sb." CzLaw.Acts.A2012_89.index 1 1
    note := "Reference '§ 1526 až 1528' points to non-existent section s1526$par_1528 in 89/2012 Sb." }

noncomputable def f_44b542deea4a : Fault :=
  { id := "f_44b542deea4a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S2.s1567, "1", some 0⟩
    words := "§ 1520 až 1524"
    evidence := .notAmong "s1520$par_1524" "89/2012 Sb." CzLaw.Acts.A2012_89.index 1 1
    note := "Reference '§ 1520 až 1524' points to non-existent section s1520$par_1524 in 89/2012 Sb." }

noncomputable def f_50788e20a35f : Fault :=
  { id := "f_50788e20a35f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S2.s1601, "", none⟩
    words := "§ 1507 až 1524"
    evidence := .notAmong "s1507$par_1524" "89/2012 Sb." CzLaw.Acts.A2012_89.index 1 1
    note := "Reference '§ 1507 až 1524' points to non-existent section s1507$par_1524 in 89/2012 Sb." }

noncomputable def f_3416568b6c45 : Fault :=
  { id := "f_3416568b6c45"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S2.s1619, "", none⟩
    words := "§ 1594 až 1618"
    evidence := .notAmong "s1594$par_1618" "89/2012 Sb." CzLaw.Acts.A2012_89.index 2 1
    note := "Reference '§ 1594 až 1618' points to non-existent section s1594$par_1618 in 89/2012 Sb." }

noncomputable def f_8aa807b155c7 : Fault :=
  { id := "f_8aa807b155c7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s1820, "2", some 20⟩
    words := "odstavce 1 písm. i) až k)"
    evidence := .missing CzLaw.Acts.A2012_89.S3.s1820 "1/i$pism_k"
    note := "Reference 'odstavce 1 písm. i) až k)' points to non-existent subdivision '1/i$pism_k' of § 1820 zákona č. 89/2012 Sb." }

noncomputable def f_81fa76c5ad24 : Fault :=
  { id := "f_81fa76c5ad24"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s1820, "3", some 21⟩
    words := "odstavce 1 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_89.S3.s1820 "1/b$pism_d"
    note := "Reference 'odstavce 1 písm. b) až d)' points to non-existent subdivision '1/b$pism_d' of § 1820 zákona č. 89/2012 Sb." }

noncomputable def f_fa0bf71e692e : Fault :=
  { id := "f_fa0bf71e692e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s1846, "1", some 0⟩
    words := "§ 1843 až 1845"
    evidence := .notAmong "s1843$par_1845" "89/2012 Sb." CzLaw.Acts.A2012_89.index 3 1
    note := "Reference '§ 1843 až 1845' points to non-existent section s1843$par_1845 in 89/2012 Sb." }

noncomputable def f_d88a958a8498 : Fault :=
  { id := "f_d88a958a8498"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s1885, "3", some 2⟩
    words := "§ 1914 až 1925"
    evidence := .notAmong "s1914$par_1925" "89/2012 Sb." CzLaw.Acts.A2012_89.index 3 1
    note := "Reference '§ 1914 až 1925' points to non-existent section s1914$par_1925 in 89/2012 Sb." }

noncomputable def f_5c36de4e15be : Fault :=
  { id := "f_5c36de4e15be"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s204, "2", some 1⟩
    words := "§ 201 až 203"
    evidence := .notAmong "s201$par_203" "89/2012 Sb." CzLaw.Acts.A2012_89.index 3 1
    note := "Reference '§ 201 až 203' points to non-existent section s201$par_203 in 89/2012 Sb." }

noncomputable def f_7f287a30e2a1 : Fault :=
  { id := "f_7f287a30e2a1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S3.s208, "", none⟩
    words := "§ 205 až 207"
    evidence := .notAmong "s205$par_207" "89/2012 Sb." CzLaw.Acts.A2012_89.index 3 1
    note := "Reference '§ 205 až 207' points to non-existent section s205$par_207 in 89/2012 Sb." }

noncomputable def f_de1ad264f0a6 : Fault :=
  { id := "f_de1ad264f0a6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S4.s2174b, "4", some 3⟩
    words := "Odstavce 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S4.s2174b "1$odst_3"
    note := "Reference 'Odstavce 1 až 3' points to non-existent subdivision '1$odst_3' of § 2174b zákona č. 89/2012 Sb." }

noncomputable def f_b600c3b67855 : Fault :=
  { id := "f_b600c3b67855"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S4.s2249, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S4.s2249 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 2249 zákona č. 89/2012 Sb." }

noncomputable def f_9d9ee9ea0b9a : Fault :=
  { id := "f_9d9ee9ea0b9a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2374a, "4", some 3⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S5.s2374a "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 2374a zákona č. 89/2012 Sb." }

noncomputable def f_928f21b1fff9 : Fault :=
  { id := "f_928f21b1fff9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2387, "", none⟩
    words := "§ 2371 až 2383"
    evidence := .notAmong "s2371$par_2383" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2371 až 2383' points to non-existent section s2371$par_2383 in 89/2012 Sb." }

noncomputable def f_f7f1a9cd967c : Fault :=
  { id := "f_f7f1a9cd967c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2388, "", none⟩
    words := "§ 2371 až 2376"
    evidence := .notAmong "s2371$par_2376" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2371 až 2376' points to non-existent section s2371$par_2376 in 89/2012 Sb." }

noncomputable def f_915d6e1a68ed : Fault :=
  { id := "f_915d6e1a68ed"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2389, "", none⟩
    words := "§ 2371 až 2376"
    evidence := .notAmong "s2371$par_2376" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2371 až 2376' points to non-existent section s2371$par_2376 in 89/2012 Sb." }

noncomputable def f_c10dfc058678 : Fault :=
  { id := "f_c10dfc058678"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2389f, "1", some 0⟩
    words := "odstavce 2 až 4"
    evidence := .missing CzLaw.Acts.A2012_89.S5.s2389f "2$odst_4"
    note := "Reference 'odstavce 2 až 4' points to non-existent subdivision '2$odst_4' of § 2389f zákona č. 89/2012 Sb." }

noncomputable def f_a9c07e11c4ff : Fault :=
  { id := "f_a9c07e11c4ff"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2389h, "2", some 1⟩
    words := "§ 2389n až 2389p"
    evidence := .notAmong "s2389n$par_2389p" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2389n až 2389p' points to non-existent section s2389n$par_2389p in 89/2012 Sb." }

noncomputable def f_e4926f6e71f3 : Fault :=
  { id := "f_e4926f6e71f3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2389q, "3", some 5⟩
    words := "§ 2389n až 2389p"
    evidence := .notAmong "s2389n$par_2389p" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2389n až 2389p' points to non-existent section s2389n$par_2389p in 89/2012 Sb." }

noncomputable def f_6f3eb9e1f2c6 : Fault :=
  { id := "f_6f3eb9e1f2c6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2389q, "5", some 7⟩
    words := "Odstavce 1 až 4"
    evidence := .missing CzLaw.Acts.A2012_89.S5.s2389q "1$odst_4"
    note := "Reference 'Odstavce 1 až 4' points to non-existent subdivision '1$odst_4' of § 2389q zákona č. 89/2012 Sb." }

noncomputable def f_951e13836624 : Fault :=
  { id := "f_951e13836624"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s247, "3", some 2⟩
    words := "§ 248 až 257"
    evidence := .notAmong "s248$par_257" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 248 až 257' points to non-existent section s248$par_257 in 89/2012 Sb." }

noncomputable def f_b94f3aa2ddb3 : Fault :=
  { id := "f_b94f3aa2ddb3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2524, "2", some 1⟩
    words := "§ 2528 odst. 1 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_89.S5.s2528 "1/b$pism_d"
    note := "Reference '§ 2528 odst. 1 písm. b) až d)' points to non-existent subdivision '1/b$pism_d' of § 2528 zákona č. 89/2012 Sb." }

noncomputable def f_b63bd9f82cbd : Fault :=
  { id := "f_b63bd9f82cbd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2534, "", none⟩
    words := "§ 2542 až 2544a"
    evidence := .notAmong "s2542$par_2544a" "89/2012 Sb." CzLaw.Acts.A2012_89.index 5 1
    note := "Reference '§ 2542 až 2544a' points to non-existent section s2542$par_2544a in 89/2012 Sb." }

noncomputable def f_c26d4996b540 : Fault :=
  { id := "f_c26d4996b540"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S5.s2566, "4", some 5⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S5.s2566 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 2566 zákona č. 89/2012 Sb." }

noncomputable def f_618b49f698dd : Fault :=
  { id := "f_618b49f698dd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S6.s2757, "", none⟩
    words := "§ 1793 až 1795"
    evidence := .notAmong "s1793$par_1795" "89/2012 Sb." CzLaw.Acts.A2012_89.index 2 1
    note := "Reference '§ 1793 až 1795' points to non-existent section s1793$par_1795 in 89/2012 Sb." }

noncomputable def f_f11422f0218e : Fault :=
  { id := "f_f11422f0218e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S6.s2757, "", none⟩
    words := "§ 1764 až 1766"
    evidence := .notAmong "s1764$par_1766" "89/2012 Sb." CzLaw.Acts.A2012_89.index 2 1
    note := "Reference '§ 1764 až 1766' points to non-existent section s1764$par_1766 in 89/2012 Sb." }

noncomputable def f_2b932aa5bdf8 : Fault :=
  { id := "f_2b932aa5bdf8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S6.s2817, "5", some 4⟩
    words := "odstavců 1 až 4"
    evidence := .missing CzLaw.Acts.A2012_89.S6.s2817 "1$odst_4"
    note := "Reference 'odstavců 1 až 4' points to non-existent subdivision '1$odst_4' of § 2817 zákona č. 89/2012 Sb." }

noncomputable def f_5c8949e1b8d9 : Fault :=
  { id := "f_5c8949e1b8d9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S6.s2855, "", none⟩
    words := "§ 2849 až 2854"
    evidence := .notAmong "s2849$par_2854" "89/2012 Sb." CzLaw.Acts.A2012_89.index 6 1
    note := "Reference '§ 2849 až 2854' points to non-existent section s2849$par_2854 in 89/2012 Sb." }

noncomputable def f_fb46f7551b2a : Fault :=
  { id := "f_fb46f7551b2a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S6.s2860, "", none⟩
    words := "§ 2857 až 2859"
    evidence := .notAmong "s2857$par_2859" "89/2012 Sb." CzLaw.Acts.A2012_89.index 6 1
    note := "Reference '§ 2857 až 2859' points to non-existent section s2857$par_2859 in 89/2012 Sb." }

noncomputable def f_c7429f429933 : Fault :=
  { id := "f_c7429f429933"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s2942, "5", some 9⟩
    words := "odstavcům 1 až 4"
    evidence := .missing CzLaw.Acts.A2012_89.S7.s2942 "1$odst_4"
    note := "Reference 'odstavcům 1 až 4' points to non-existent subdivision '1$odst_4' of § 2942 zákona č. 89/2012 Sb." }

noncomputable def f_f43285fa2805 : Fault :=
  { id := "f_f43285fa2805"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s2943, "", none⟩
    words := "§ 2939 až 2942"
    evidence := .notAmong "s2939$par_2942" "89/2012 Sb." CzLaw.Acts.A2012_89.index 7 1
    note := "Reference '§ 2939 až 2942' points to non-existent section s2939$par_2942 in 89/2012 Sb." }

noncomputable def f_7b0978ca770e : Fault :=
  { id := "f_7b0978ca770e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s2989, "1", some 0⟩
    words := "§ 2982 až 2985"
    evidence := .notAmong "s2982$par_2985" "89/2012 Sb." CzLaw.Acts.A2012_89.index 7 1
    note := "Reference '§ 2982 až 2985' points to non-existent section s2982$par_2985 in 89/2012 Sb." }

noncomputable def f_da3c2a5e6a1b : Fault :=
  { id := "f_da3c2a5e6a1b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s2989, "2", some 1⟩
    words := "§ 2976 až 2981"
    evidence := .notAmong "s2976$par_2981" "89/2012 Sb." CzLaw.Acts.A2012_89.index 7 1
    note := "Reference '§ 2976 až 2981' points to non-existent section s2976$par_2981 in 89/2012 Sb." }

noncomputable def f_7b2b88b7392e : Fault :=
  { id := "f_7b2b88b7392e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s3059, "", none⟩
    words := "§ 3056 až 3058"
    evidence := .notAmong "s3056$par_3058" "89/2012 Sb." CzLaw.Acts.A2012_89.index 7 1
    note := "Reference '§ 3056 až 3058' points to non-existent section s3056$par_3058 in 89/2012 Sb." }

noncomputable def f_1656bd295644 : Fault :=
  { id := "f_1656bd295644"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s3064, "", none⟩
    words := "§ 980 až 986"
    evidence := .notAmong "s980$par_986" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 980 až 986' points to non-existent section s980$par_986 in 89/2012 Sb." }

noncomputable def f_2d9ad8fc3e85 : Fault :=
  { id := "f_2d9ad8fc3e85"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S7.s358, "3/e", some 7⟩
    words := "§ 353 až 356"
    evidence := .notAmong "s353$par_356" "89/2012 Sb." CzLaw.Acts.A2012_89.index 7 1
    note := "Reference '§ 353 až 356' points to non-existent section s353$par_356 in 89/2012 Sb." }

noncomputable def f_78d3297ddf87 : Fault :=
  { id := "f_78d3297ddf87"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S8.s483, "4", some 12⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S8.s483 "1$odst_3"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_3' of § 483 zákona č. 89/2012 Sb." }

noncomputable def f_0a7ca1ca7b07 : Fault :=
  { id := "f_0a7ca1ca7b07"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S8.s535, "", none⟩
    words := "531 až 533"
    evidence := .notAmong "s531$par_533" "89/2012 Sb." CzLaw.Acts.A2012_89.index 8 1
    note := "Reference '531 až 533' points to non-existent section s531$par_533 in 89/2012 Sb." }

noncomputable def f_64d9a837fb10 : Fault :=
  { id := "f_64d9a837fb10"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S8.s544, "", none⟩
    words := "§ 536 až 543"
    evidence := .notAmong "s536$par_543" "89/2012 Sb." CzLaw.Acts.A2012_89.index 8 1
    note := "Reference '§ 536 až 543' points to non-existent section s536$par_543 in 89/2012 Sb." }

noncomputable def f_c56c4e50bbd2 : Fault :=
  { id := "f_c56c4e50bbd2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s652, "", none⟩
    words := "§ 646 až 651"
    evidence := .notAmong "s646$par_651" "89/2012 Sb." CzLaw.Acts.A2012_89.index 9 1
    note := "Reference '§ 646 až 651' points to non-existent section s646$par_651 in 89/2012 Sb." }

noncomputable def f_3778752aa683 : Fault :=
  { id := "f_3778752aa683"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s671, "", none⟩
    words := "§ 672 až 676"
    evidence := .notAmong "s672$par_676" "89/2012 Sb." CzLaw.Acts.A2012_89.index 9 1
    note := "Reference '§ 672 až 676' points to non-existent section s672$par_676 in 89/2012 Sb." }

noncomputable def f_624a09a8322b : Fault :=
  { id := "f_624a09a8322b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s707, "", none⟩
    words := "§ 700 až 706"
    evidence := .notAmong "s700$par_706" "89/2012 Sb." CzLaw.Acts.A2012_89.index 9 1
    note := "Reference '§ 700 až 706' points to non-existent section s700$par_706 in 89/2012 Sb." }

noncomputable def f_879abe7249e2 : Fault :=
  { id := "f_879abe7249e2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s777, "4", some 3⟩
    words := "odstavce 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_89.S9.s777 "1$odst_3"
    note := "Reference 'odstavce 1 až 3' points to non-existent subdivision '1$odst_3' of § 777 zákona č. 89/2012 Sb." }

noncomputable def f_c99720bf6107 : Fault :=
  { id := "f_c99720bf6107"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s829, "1", some 0⟩
    words := "§ 953 až 957"
    evidence := .notAmong "s953$par_957" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 953 až 957' points to non-existent section s953$par_957 in 89/2012 Sb." }

noncomputable def f_24ea845deeef : Fault :=
  { id := "f_24ea845deeef"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S9.s872, "2", some 1⟩
    words := "§ 868 až 871"
    evidence := .notAmong "s868$par_871" "89/2012 Sb." CzLaw.Acts.A2012_89.index 9 1
    note := "Reference '§ 868 až 871' points to non-existent section s868$par_871 in 89/2012 Sb." }

noncomputable def f_03bfb832476b : Fault :=
  { id := "f_03bfb832476b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S10.s919, "1", some 0⟩
    words := "§ 915 až 918"
    evidence := .notAmong "s917$par_918" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 915 až 918' points to non-existent section s917$par_918 in 89/2012 Sb." }

noncomputable def f_5bc029acd4da : Fault :=
  { id := "f_5bc029acd4da"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S10.s919, "3", some 2⟩
    words := "§ 915 až 918"
    evidence := .notAmong "s917$par_918" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 915 až 918' points to non-existent section s917$par_918 in 89/2012 Sb." }

noncomputable def f_7a5c4eb388f7 : Fault :=
  { id := "f_7a5c4eb388f7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_89.S10.s957, "", none⟩
    words := "§ 953 až 956"
    evidence := .notAmong "s953$par_956" "89/2012 Sb." CzLaw.Acts.A2012_89.index 10 1
    note := "Reference '§ 953 až 956' points to non-existent section s953$par_956 in 89/2012 Sb." }

noncomputable def f_9a6d02657df8 : Fault :=
  { id := "f_9a6d02657df8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s112, "5", some 4⟩
    words := "Odstavce 2 a 3"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s112 "1$odst_3"
    note := "Reference 'Odstavce 2 a 3' points to non-existent subdivision '1$odst_3' of § 112 zákona č. 90/2012 Sb." }

noncomputable def f_2b761fbb066e : Fault :=
  { id := "f_2b761fbb066e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s114, "3", some 2⟩
    words := "§ 113 odst. 1 písm. e) a g)"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s113 "1/e$pism_g"
    note := "Reference '§ 113 odst. 1 písm. e) a g)' points to non-existent subdivision '1/e$pism_g' of § 113 zákona č. 90/2012 Sb." }

noncomputable def f_9b14ee2b2037 : Fault :=
  { id := "f_9b14ee2b2037"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s143, "4", some 3⟩
    words := "§ 468 až 473"
    evidence := .notAmong "s468$par_473" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 468 až 473' points to non-existent section s468$par_473 in 90/2012 Sb." }

noncomputable def f_95ce052251b2 : Fault :=
  { id := "f_95ce052251b2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s164, "5", some 4⟩
    words := "Odstavce 1 až 4"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s164 "1$odst_4"
    note := "Reference 'Odstavce 1 až 4' points to non-existent subdivision '1$odst_4' of § 164 zákona č. 90/2012 Sb." }

noncomputable def f_34b02d62ffee : Fault :=
  { id := "f_34b02d62ffee"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s173, "2", some 6⟩
    words := "odstavce 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s173 "1/a$pism_c"
    note := "Reference 'odstavce 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 173 zákona č. 90/2012 Sb." }

noncomputable def f_84cb8c429698 : Fault :=
  { id := "f_84cb8c429698"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s173, "3", some 7⟩
    words := "odstavce 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s173 "1/a$pism_c"
    note := "Reference 'odstavce 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 173 zákona č. 90/2012 Sb." }

noncomputable def f_b466bf0ae86c : Fault :=
  { id := "f_b466bf0ae86c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s187, "2", some 1⟩
    words := "§ 184 až 186"
    evidence := .notAmong "s184$par_186" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 184 až 186' points to non-existent section s184$par_186 in 90/2012 Sb." }

noncomputable def f_9c942c27713a : Fault :=
  { id := "f_9c942c27713a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s206, "2", some 1⟩
    words := "§ 213 až 215"
    evidence := .notAmong "s213$par_215" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 213 až 215' points to non-existent section s213$par_215 in 90/2012 Sb." }

noncomputable def f_3f0a6b3f2725 : Fault :=
  { id := "f_3f0a6b3f2725"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s223, "d", some 3⟩
    words := "§ 219 odst. 2 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s219 "2/b$pism_d"
    note := "Reference '§ 219 odst. 2 písm. b) až d)' points to non-existent subdivision '2/b$pism_d' of § 219 zákona č. 90/2012 Sb." }

noncomputable def f_9eaa686f4a2e : Fault :=
  { id := "f_9eaa686f4a2e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s224, "1/b", some 2⟩
    words := "§ 219 odst. 2 písm. b) až e)"
    evidence := .missing CzLaw.Acts.A2012_90.S0.s219 "2/b$pism_e"
    note := "Reference '§ 219 odst. 2 písm. b) až e)' points to non-existent subdivision '2/b$pism_e' of § 219 zákona č. 90/2012 Sb." }

noncomputable def f_80d6d24332cb : Fault :=
  { id := "f_80d6d24332cb"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s226, "1", some 0⟩
    words := "§ 152 až 154"
    evidence := .notAmong "s152$par_154" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 152 až 154' points to non-existent section s152$par_154 in 90/2012 Sb." }

noncomputable def f_fa775faabadb : Fault :=
  { id := "f_fa775faabadb"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s226, "2", some 1⟩
    words := "§ 152 až 154"
    evidence := .notAmong "s152$par_154" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 152 až 154' points to non-existent section s152$par_154 in 90/2012 Sb." }

noncomputable def f_e5f4ddd7a18a : Fault :=
  { id := "f_e5f4ddd7a18a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s230, "1", some 0⟩
    words := "§ 152 až 154"
    evidence := .notAmong "s152$par_154" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 152 až 154' points to non-existent section s152$par_154 in 90/2012 Sb." }

noncomputable def f_a064df08b1d7 : Fault :=
  { id := "f_a064df08b1d7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s230, "2", some 1⟩
    words := "§ 152 až 154"
    evidence := .notAmong "s152$par_154" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 152 až 154' points to non-existent section s152$par_154 in 90/2012 Sb." }

noncomputable def f_a30ca812e60a : Fault :=
  { id := "f_a30ca812e60a"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s235, "2", some 1⟩
    words := "§ 152 až 154"
    evidence := .notAmong "s152$par_154" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 152 až 154' points to non-existent section s152$par_154 in 90/2012 Sb." }

theorem ok0 : [f_f8e80f42abfe, f_42b67b8fae50, f_79c8b79e4a90, f_2f0d8deb85f3, f_54bece5185fc, f_f84c17888820, f_68eac3610324, f_ec5230f2bf66, f_3ab46446f3c7, f_01ce2f783a4e].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_67b4666145b5, f_01f74c56ee76, f_83db9d8b609a, f_433601a0964f, f_3d7fa29e4ec5, f_b17da3b8ce10, f_80c4b1dba9c5, f_92946d0a8a58, f_f614fbbcc659, f_8982f4722db3].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_871c9cf2cb91, f_097a3542728d, f_ff428ef3541b, f_f635309c9a8a, f_244d658c92f4, f_0accfa878721, f_95b7b30b704c, f_cd53a588eeae, f_ae1fa7c51459, f_14c7c2dc5a3d].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_13638a0ca632, f_c05f253b2495, f_f66e678d9008, f_34df0aa8454b, f_2f64c289bc7a, f_b5515d8e0347, f_5f3429c78281, f_ddc463a27a6e, f_44b542deea4a, f_50788e20a35f].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_3416568b6c45, f_8aa807b155c7, f_81fa76c5ad24, f_fa0bf71e692e, f_d88a958a8498, f_5c36de4e15be, f_7f287a30e2a1, f_de1ad264f0a6, f_b600c3b67855, f_9d9ee9ea0b9a].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_928f21b1fff9, f_f7f1a9cd967c, f_915d6e1a68ed, f_c10dfc058678, f_a9c07e11c4ff, f_e4926f6e71f3, f_6f3eb9e1f2c6, f_951e13836624, f_b94f3aa2ddb3, f_b63bd9f82cbd].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_c26d4996b540, f_618b49f698dd, f_f11422f0218e, f_2b932aa5bdf8, f_5c8949e1b8d9, f_fb46f7551b2a, f_c7429f429933, f_f43285fa2805, f_7b0978ca770e, f_da3c2a5e6a1b].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_7b2b88b7392e, f_1656bd295644, f_2d9ad8fc3e85, f_78d3297ddf87, f_0a7ca1ca7b07, f_64d9a837fb10, f_c56c4e50bbd2, f_3778752aa683, f_624a09a8322b, f_879abe7249e2].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_c99720bf6107, f_24ea845deeef, f_03bfb832476b, f_5bc029acd4da, f_7a5c4eb388f7, f_9a6d02657df8, f_2b761fbb066e, f_9b14ee2b2037, f_95ce052251b2, f_34b02d62ffee].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_84cb8c429698, f_b466bf0ae86c, f_9c942c27713a, f_3f0a6b3f2725, f_9eaa686f4a2e, f_80d6d24332cb, f_fa775faabadb, f_e5f4ddd7a18a, f_a064df08b1d7, f_a30ca812e60a].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_f8e80f42abfe, f_42b67b8fae50, f_79c8b79e4a90, f_2f0d8deb85f3, f_54bece5185fc, f_f84c17888820, f_68eac3610324, f_ec5230f2bf66, f_3ab46446f3c7, f_01ce2f783a4e, f_67b4666145b5, f_01f74c56ee76, f_83db9d8b609a, f_433601a0964f, f_3d7fa29e4ec5, f_b17da3b8ce10, f_80c4b1dba9c5, f_92946d0a8a58, f_f614fbbcc659, f_8982f4722db3, f_871c9cf2cb91, f_097a3542728d, f_ff428ef3541b, f_f635309c9a8a, f_244d658c92f4, f_0accfa878721, f_95b7b30b704c, f_cd53a588eeae, f_ae1fa7c51459, f_14c7c2dc5a3d, f_13638a0ca632, f_c05f253b2495, f_f66e678d9008, f_34df0aa8454b, f_2f64c289bc7a, f_b5515d8e0347, f_5f3429c78281, f_ddc463a27a6e, f_44b542deea4a, f_50788e20a35f, f_3416568b6c45, f_8aa807b155c7, f_81fa76c5ad24, f_fa0bf71e692e, f_d88a958a8498, f_5c36de4e15be, f_7f287a30e2a1, f_de1ad264f0a6, f_b600c3b67855, f_9d9ee9ea0b9a, f_928f21b1fff9, f_f7f1a9cd967c, f_915d6e1a68ed, f_c10dfc058678, f_a9c07e11c4ff, f_e4926f6e71f3, f_6f3eb9e1f2c6, f_951e13836624, f_b94f3aa2ddb3, f_b63bd9f82cbd, f_c26d4996b540, f_618b49f698dd, f_f11422f0218e, f_2b932aa5bdf8, f_5c8949e1b8d9, f_fb46f7551b2a, f_c7429f429933, f_f43285fa2805, f_7b0978ca770e, f_da3c2a5e6a1b, f_7b2b88b7392e, f_1656bd295644, f_2d9ad8fc3e85, f_78d3297ddf87, f_0a7ca1ca7b07, f_64d9a837fb10, f_c56c4e50bbd2, f_3778752aa683, f_624a09a8322b, f_879abe7249e2, f_c99720bf6107, f_24ea845deeef, f_03bfb832476b, f_5bc029acd4da, f_7a5c4eb388f7, f_9a6d02657df8, f_2b761fbb066e, f_9b14ee2b2037, f_95ce052251b2, f_34b02d62ffee, f_84cb8c429698, f_b466bf0ae86c, f_9c942c27713a, f_3f0a6b3f2725, f_9eaa686f4a2e, f_80d6d24332cb, f_fa775faabadb, f_e5f4ddd7a18a, f_a064df08b1d7, f_a30ca812e60a]

end CzLaw.Faults.DanglingRef.F1
