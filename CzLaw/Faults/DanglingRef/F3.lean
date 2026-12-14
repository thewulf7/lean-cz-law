import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A2012_90.Index
import CzLaw.Acts.A2012_90.S0
import CzLaw.Acts.A2012_90.S1
import CzLaw.Acts.A2012_90.S2
import CzLaw.Acts.A2013_186.Index
import CzLaw.Acts.A2013_186.S0
import CzLaw.Acts.A2021_283.Index
import CzLaw.Acts.A2021_283.S0
import CzLaw.Acts.A2022_65.Index
import CzLaw.Acts.A2022_65.S0

namespace CzLaw.Faults.DanglingRef.F3
open CzLaw

noncomputable def f_567417861301 : Fault :=
  { id := "f_567417861301"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S0.s341, "", none⟩
    words := "§ 333 až 340"
    evidence := .notAmong "s333$par_340" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 333 až 340' points to non-existent section s333$par_340 in 90/2012 Sb." }

noncomputable def f_d71cc0fdfe47 : Fault :=
  { id := "f_d71cc0fdfe47"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s427, "1", some 0⟩
    words := "§ 426 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s426 "b$pism_d"
    note := "Reference '§ 426 písm. b) až d)' points to non-existent subdivision 'b$pism_d' of § 426 zákona č. 90/2012 Sb." }

noncomputable def f_cdc9a6a2d955 : Fault :=
  { id := "f_cdc9a6a2d955"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s427, "2", some 1⟩
    words := "§ 426 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s426 "b$pism_d"
    note := "Reference '§ 426 písm. b) až d)' points to non-existent subdivision 'b$pism_d' of § 426 zákona č. 90/2012 Sb." }

noncomputable def f_317d4c0dd6a1 : Fault :=
  { id := "f_317d4c0dd6a1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s434, "4", some 3⟩
    words := "§ 338 až 341"
    evidence := .notAmong "s338$par_341" "90/2012 Sb." CzLaw.Acts.A2012_90.index 0 1
    note := "Reference '§ 338 až 341' points to non-existent section s338$par_341 in 90/2012 Sb." }

noncomputable def f_8c6d3b988460 : Fault :=
  { id := "f_8c6d3b988460"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s438a, "1", some 0⟩
    words := "§ 448b odst. 2 až 6"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s448b "2$odst_6"
    note := "Reference '§ 448b odst. 2 až 6' points to non-existent subdivision '2$odst_6' of § 448b zákona č. 90/2012 Sb." }

noncomputable def f_b06c5e85d9a4 : Fault :=
  { id := "f_b06c5e85d9a4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s441, "4", some 3⟩
    words := "odstavců 1 až 3."
    evidence := .missing CzLaw.Acts.A2012_90.S1.s441 "1$odst_3"
    note := "Reference 'odstavců 1 až 3.' points to non-existent subdivision '1$odst_3' of § 441 zákona č. 90/2012 Sb." }

noncomputable def f_ce64efb0f6de : Fault :=
  { id := "f_ce64efb0f6de"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s448a, "2", some 1⟩
    words := "odstavců 4 až 7."
    evidence := .missing CzLaw.Acts.A2012_90.S1.s448a "4$odst_7"
    note := "Reference 'odstavců 4 až 7.' points to non-existent subdivision '4$odst_7' of § 448a zákona č. 90/2012 Sb." }

noncomputable def f_9364d62ef6c5 : Fault :=
  { id := "f_9364d62ef6c5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s451, "4", some 3⟩
    words := "odstavců 1 až 3."
    evidence := .missing CzLaw.Acts.A2012_90.S1.s451 "1$odst_3"
    note := "Reference 'odstavců 1 až 3.' points to non-existent subdivision '1$odst_3' of § 451 zákona č. 90/2012 Sb." }

noncomputable def f_5d1163c0e8d3 : Fault :=
  { id := "f_5d1163c0e8d3"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s458, "2", some 1⟩
    words := "§ 54 až 57"
    evidence := .notAmong "s54$par_57" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 54 až 57' points to non-existent section s54$par_57 in 90/2012 Sb." }

noncomputable def f_27450a7e4ed8 : Fault :=
  { id := "f_27450a7e4ed8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s459, "4", some 3⟩
    words := "odstavců 1 až 3."
    evidence := .missing CzLaw.Acts.A2012_90.S1.s459 "1$odst_3"
    note := "Reference 'odstavců 1 až 3.' points to non-existent subdivision '1$odst_3' of § 459 zákona č. 90/2012 Sb." }

noncomputable def f_263d45bfb7e8 : Fault :=
  { id := "f_263d45bfb7e8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s46, "1/c/4", some 7⟩
    words := "bodů 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s46 "1/c/1$bod_3"
    note := "Reference 'bodů 1 až 3' points to non-existent subdivision '1/c/1$bod_3' of § 46 zákona č. 90/2012 Sb." }

noncomputable def f_00303fd883ca : Fault :=
  { id := "f_00303fd883ca"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s466, "3", some 2⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_4e80a0b08f64 : Fault :=
  { id := "f_4e80a0b08f64"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s467, "6", some 12⟩
    words := "odstavce 5 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s467 "5/a$pism_c"
    note := "Reference 'odstavce 5 písm. a) až c)' points to non-existent subdivision '5/a$pism_c' of § 467 zákona č. 90/2012 Sb." }

noncomputable def f_5453d7110cc5 : Fault :=
  { id := "f_5453d7110cc5"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s467, "6", some 12⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_dc4c371ed96b : Fault :=
  { id := "f_dc4c371ed96b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s475, "j", some 9⟩
    words := "§ 474 odst. 2 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s474 "2/b$pism_d"
    note := "Reference '§ 474 odst. 2 písm. b) až d)' points to non-existent subdivision '2/b$pism_d' of § 474 zákona č. 90/2012 Sb." }

noncomputable def f_1c19a3d721f4 : Fault :=
  { id := "f_1c19a3d721f4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s479, "d", some 3⟩
    words := "§ 474 odst. 2 písm. b) až e)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s474 "2/b$pism_e"
    note := "Reference '§ 474 odst. 2 písm. b) až e)' points to non-existent subdivision '2/b$pism_e' of § 474 zákona č. 90/2012 Sb." }

noncomputable def f_2fc34f98ba34 : Fault :=
  { id := "f_2fc34f98ba34"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s489, "2", some 1⟩
    words := "§ 484 až 486"
    evidence := .notAmong "s484$par_486" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 484 až 486' points to non-existent section s484$par_486 in 90/2012 Sb." }

noncomputable def f_3efd6753e4f2 : Fault :=
  { id := "f_3efd6753e4f2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s491, "2/d", some 5⟩
    words := "§ 474 odst. 2 písm. b) až e)"
    evidence := .missing CzLaw.Acts.A2012_90.S1.s474 "2/b$pism_e"
    note := "Reference '§ 474 odst. 2 písm. b) až e)' points to non-existent subdivision '2/b$pism_e' of § 474 zákona č. 90/2012 Sb." }

noncomputable def f_f1ad92484850 : Fault :=
  { id := "f_f1ad92484850"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s500, "3", some 2⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_361b10391cde : Fault :=
  { id := "f_361b10391cde"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s505, "2", some 1⟩
    words := "§ 487 až 489"
    evidence := .notAmong "s487$par_489" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 487 až 489' points to non-existent section s487$par_489 in 90/2012 Sb." }

noncomputable def f_5038b4575bdb : Fault :=
  { id := "f_5038b4575bdb"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s510, "2", some 1⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_eb0064de016f : Fault :=
  { id := "f_eb0064de016f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s514, "", none⟩
    words := "§ 511 až 513"
    evidence := .notAmong "s511$par_513" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 511 až 513' points to non-existent section s511$par_513 in 90/2012 Sb." }

noncomputable def f_c0272a8daba7 : Fault :=
  { id := "f_c0272a8daba7"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s526, "", none⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_fb0a838d1c2f : Fault :=
  { id := "f_fb0a838d1c2f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s529, "3", some 2⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_223ff8141d85 : Fault :=
  { id := "f_223ff8141d85"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s533, "3", some 2⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_348c7c0126eb : Fault :=
  { id := "f_348c7c0126eb"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s536, "4", some 3⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_0939bce3d40c : Fault :=
  { id := "f_0939bce3d40c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S1.s542, "", none⟩
    words := "§ 537 až 541"
    evidence := .notAmong "s537$par_541" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 537 až 541' points to non-existent section s537$par_541 in 90/2012 Sb." }

noncomputable def f_2fc8b27392e9 : Fault :=
  { id := "f_2fc8b27392e9"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s644, "2", some 1⟩
    words := "§ 660 až 662"
    evidence := .notAmong "s660$par_662" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 660 až 662' points to non-existent section s660$par_662 in 90/2012 Sb." }

noncomputable def f_2a5f507bb8c4 : Fault :=
  { id := "f_2a5f507bb8c4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s655, "1", some 0⟩
    words := "§ 652 až 654"
    evidence := .notAmong "s652$par_654" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 652 až 654' points to non-existent section s652$par_654 in 90/2012 Sb." }

noncomputable def f_ab4ea482266f : Fault :=
  { id := "f_ab4ea482266f"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s661, "1", some 0⟩
    words := "§ 660 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S2.s660 "b$pism_d"
    note := "Reference '§ 660 písm. b) až d)' points to non-existent subdivision 'b$pism_d' of § 660 zákona č. 90/2012 Sb." }

noncomputable def f_a315f85f99f1 : Fault :=
  { id := "f_a315f85f99f1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s661, "2", some 1⟩
    words := "§ 660 písm. b) až d)"
    evidence := .missing CzLaw.Acts.A2012_90.S2.s660 "b$pism_d"
    note := "Reference '§ 660 písm. b) až d)' points to non-existent subdivision 'b$pism_d' of § 660 zákona č. 90/2012 Sb." }

noncomputable def f_971e116d935c : Fault :=
  { id := "f_971e116d935c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s663, "1", some 0⟩
    words := "§ 652 až 655"
    evidence := .notAmong "s652$par_655" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 652 až 655' points to non-existent section s652$par_655 in 90/2012 Sb." }

noncomputable def f_1066636299b4 : Fault :=
  { id := "f_1066636299b4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s673, "2", some 1⟩
    words := "§ 631 až 634"
    evidence := .notAmong "s631$par_634" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 631 až 634' points to non-existent section s631$par_634 in 90/2012 Sb." }

noncomputable def f_f65c919aabe2 : Fault :=
  { id := "f_f65c919aabe2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s69, "1", some 0⟩
    words := "§ 63 až 66"
    evidence := .notAmong "s63$par_66" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 63 až 66' points to non-existent section s63$par_66 in 90/2012 Sb." }

noncomputable def f_54a92b08ccd1 : Fault :=
  { id := "f_54a92b08ccd1"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s69, "2", some 1⟩
    words := "§ 63 až 66"
    evidence := .notAmong "s63$par_66" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 63 až 66' points to non-existent section s63$par_66 in 90/2012 Sb." }

noncomputable def f_8b66739719df : Fault :=
  { id := "f_8b66739719df"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s7, "4", some 3⟩
    words := "Odstavce 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_90.S2.s7 "1$odst_3"
    note := "Reference 'Odstavce 1 až 3' points to non-existent subdivision '1$odst_3' of § 7 zákona č. 90/2012 Sb." }

noncomputable def f_a52cc593ce14 : Fault :=
  { id := "f_a52cc593ce14"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s704, "", none⟩
    words := "§ 637 až 639"
    evidence := .notAmong "s637$par_639" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 637 až 639' points to non-existent section s637$par_639 in 90/2012 Sb." }

noncomputable def f_3262cc408d7e : Fault :=
  { id := "f_3262cc408d7e"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s70a, "a", some 0⟩
    words := "§ 63 až 65"
    evidence := .notAmong "s63$par_65" "90/2012 Sb." CzLaw.Acts.A2012_90.index 1 1
    note := "Reference '§ 63 až 65' points to non-existent section s63$par_65 in 90/2012 Sb." }

noncomputable def f_e629ff6b92a2 : Fault :=
  { id := "f_e629ff6b92a2"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s710, "4", some 3⟩
    words := "odstavců 1 až 3."
    evidence := .missing CzLaw.Acts.A2012_90.S2.s710 "1$odst_3"
    note := "Reference 'odstavců 1 až 3.' points to non-existent subdivision '1$odst_3' of § 710 zákona č. 90/2012 Sb." }

noncomputable def f_293264d38fba : Fault :=
  { id := "f_293264d38fba"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s72, "1", some 0⟩
    words := "§ 71 odst. 1 až 3"
    evidence := .missing CzLaw.Acts.A2012_90.S2.s71 "1$odst_3"
    note := "Reference '§ 71 odst. 1 až 3' points to non-existent subdivision '1$odst_3' of § 71 zákona č. 90/2012 Sb." }

noncomputable def f_8280dc1024f0 : Fault :=
  { id := "f_8280dc1024f0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s726, "1", some 0⟩
    words := "§ 705 až 714"
    evidence := .notAmong "s705$par_714" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 705 až 714' points to non-existent section s705$par_714 in 90/2012 Sb." }

noncomputable def f_a8371e4de258 : Fault :=
  { id := "f_a8371e4de258"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2012_90.S2.s88, "4", some 3⟩
    words := "§ 85 až 87"
    evidence := .notAmong "s85$par_87" "90/2012 Sb." CzLaw.Acts.A2012_90.index 2 1
    note := "Reference '§ 85 až 87' points to non-existent section s85$par_87 in 90/2012 Sb." }

noncomputable def f_328f2963e7f0 : Fault :=
  { id := "f_328f2963e7f0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "2", some 5⟩
    words := "odstavci 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2013_186.S0.s14 "1/a$pism_c"
    note := "Reference 'odstavci 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 14 zákona č. 186/2013 Sb." }

noncomputable def f_10c98ead6a59 : Fault :=
  { id := "f_10c98ead6a59"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2013_186.S0.s54, "3", some 2⟩
    words := "písmenech a) až f)"
    evidence := .missing CzLaw.Acts.A2013_186.S0.s54 "3/a$pism_f"
    note := "Reference 'písmenech a) až f)' points to non-existent subdivision '3/a$pism_f' of § 54 zákona č. 186/2013 Sb." }

noncomputable def f_9020e9396c30 : Fault :=
  { id := "f_9020e9396c30"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2013_186.S0.s63, "1/b", some 2⟩
    words := "§ 31 až 36"
    evidence := .notAmong "s31$par_36" "186/2013 Sb." CzLaw.Acts.A2013_186.index 0 1
    note := "Reference '§ 31 až 36' points to non-existent section s31$par_36 in 186/2013 Sb." }

noncomputable def f_e5536ca6b8db : Fault :=
  { id := "f_e5536ca6b8db"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2013_186.S0.s73, "", none⟩
    words := "§ 35 odst. 1 písm. a) až c)"
    evidence := .missing CzLaw.Acts.A2013_186.S0.s35 "1/a$pism_c"
    note := "Reference '§ 35 odst. 1 písm. a) až c)' points to non-existent subdivision '1/a$pism_c' of § 35 zákona č. 186/2013 Sb." }

noncomputable def f_05d20ce990fd : Fault :=
  { id := "f_05d20ce990fd"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s193, "5", some 10⟩
    words := "§ 190 až 191"
    evidence := .notAmong "s190$par_191" "283/2021 Sb." CzLaw.Acts.A2021_283.index 0 1
    note := "Reference '§ 190 až 191' points to non-existent section s190$par_191 in 283/2021 Sb." }

noncomputable def f_2e24ba82c725 : Fault :=
  { id := "f_2e24ba82c725"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s242, "2", some 1⟩
    words := "§ 230 až 235"
    evidence := .notAmong "s230$par_235" "283/2021 Sb." CzLaw.Acts.A2021_283.index 0 1
    note := "Reference '§ 230 až 235' points to non-existent section s230$par_235 in 283/2021 Sb." }

noncomputable def f_89e32111923b : Fault :=
  { id := "f_89e32111923b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s264, "6", some 5⟩
    words := "odstavců 1 až 5"
    evidence := .missing CzLaw.Acts.A2021_283.S0.s264 "1$odst_5"
    note := "Reference 'odstavců 1 až 5' points to non-existent subdivision '1$odst_5' of § 264 zákona č. 283/2021 Sb." }

noncomputable def f_a4a44183856c : Fault :=
  { id := "f_a4a44183856c"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s264, "8", some 7⟩
    words := "§ 111a"
    evidence := .notAmong "s111a" "283/2021 Sb." CzLaw.Acts.A2021_283.index 0 1
    note := "Reference '§ 111a' points to non-existent section s111a in 283/2021 Sb." }

noncomputable def f_3f3b6ee876f4 : Fault :=
  { id := "f_3f3b6ee876f4"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s301, "1/h", some 8⟩
    words := "§ 244"
    evidence := .notAmong "s244" "283/2021 Sb." CzLaw.Acts.A2021_283.index 0 1
    note := "Reference '§ 244' points to non-existent section s244 in 283/2021 Sb." }

noncomputable def f_9710649a752d : Fault :=
  { id := "f_9710649a752d"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2021_283.S0.s309, "6", some 5⟩
    words := "Odstavce 1 až 5"
    evidence := .missing CzLaw.Acts.A2021_283.S0.s309 "1$odst_5"
    note := "Reference 'Odstavce 1 až 5' points to non-existent subdivision '1$odst_5' of § 309 zákona č. 283/2021 Sb." }

noncomputable def f_babe7e82cba6 : Fault :=
  { id := "f_babe7e82cba6"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s4, "2/a", some 2⟩
    words := "§ 24"
    evidence := .notAmong "s24" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 24' points to non-existent section s24 in 65/2022 Sb." }

noncomputable def f_d90ea05c5f78 : Fault :=
  { id := "f_d90ea05c5f78"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s4, "2/a", some 2⟩
    words := "§ 41"
    evidence := .notAmong "s41" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 41' points to non-existent section s41 in 65/2022 Sb." }

noncomputable def f_e2e83d2dd093 : Fault :=
  { id := "f_e2e83d2dd093"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s4, "2/a", some 2⟩
    words := "§ 13"
    evidence := .notAmong "s13" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 13' points to non-existent section s13 in 65/2022 Sb." }

noncomputable def f_f0f1de6efe5b : Fault :=
  { id := "f_f0f1de6efe5b"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s4, "2/a", some 2⟩
    words := "§ 49 odst. 2"
    evidence := .notAmong "s49" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 49 odst. 2' points to non-existent section s49 in 65/2022 Sb." }

noncomputable def f_15edcb8be9e8 : Fault :=
  { id := "f_15edcb8be9e8"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s4, "2/b", some 3⟩
    words := "§ 62 odst. 4"
    evidence := .notAmong "s62" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 62 odst. 4' points to non-existent section s62 in 65/2022 Sb." }

noncomputable def f_2fa105b8c8b0 : Fault :=
  { id := "f_2fa105b8c8b0"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s6, "1", some 0⟩
    words := "§ 31 odst. 5"
    evidence := .missing CzLaw.Acts.A1999_326.S0.s31 "7"
    note := "Reference '§ 31 odst. 5' points to non-existent subdivision '7' of § 31 zákona č. 326/1999 Sb." }

noncomputable def f_ab4333e1ad95 : Fault :=
  { id := "f_ab4333e1ad95"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s6a, "5", some 10⟩
    words := "odstavců 1 až 3"
    evidence := .missing CzLaw.Acts.A2022_65.S0.s6 "1$odst_4"
    note := "Reference 'odstavců 1 až 3' points to non-existent subdivision '1$odst_4' of § 6 zákona č. 65/2022 Sb." }

noncomputable def f_323dca09cf24 : Fault :=
  { id := "f_323dca09cf24"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s6f, "2", some 1⟩
    words := "§ 6b až 6e"
    evidence := .notAmong "s6b$par_6e" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 6b až 6e' points to non-existent section s6b$par_6e in 65/2022 Sb." }

noncomputable def f_6faf5b8f9bdf : Fault :=
  { id := "f_6faf5b8f9bdf"
    kind := .danglingRef
    site := ⟨CzLaw.Acts.A2022_65.S0.s7aa, "", none⟩
    words := "§ 7a"
    evidence := .notAmong "s7a" "65/2022 Sb." CzLaw.Acts.A2022_65.index 0 1
    note := "Reference '§ 7a' points to non-existent section s7a in 65/2022 Sb." }

theorem ok0 : [f_567417861301, f_d71cc0fdfe47, f_cdc9a6a2d955, f_317d4c0dd6a1, f_8c6d3b988460, f_b06c5e85d9a4, f_ce64efb0f6de, f_9364d62ef6c5, f_5d1163c0e8d3, f_27450a7e4ed8].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_263d45bfb7e8, f_00303fd883ca, f_4e80a0b08f64, f_5453d7110cc5, f_dc4c371ed96b, f_1c19a3d721f4, f_2fc34f98ba34, f_3efd6753e4f2, f_f1ad92484850, f_361b10391cde].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_5038b4575bdb, f_eb0064de016f, f_c0272a8daba7, f_fb0a838d1c2f, f_223ff8141d85, f_348c7c0126eb, f_0939bce3d40c, f_2fc8b27392e9, f_2a5f507bb8c4, f_ab4ea482266f].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_a315f85f99f1, f_971e116d935c, f_1066636299b4, f_f65c919aabe2, f_54a92b08ccd1, f_8b66739719df, f_a52cc593ce14, f_3262cc408d7e, f_e629ff6b92a2, f_293264d38fba].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_8280dc1024f0, f_a8371e4de258, f_328f2963e7f0, f_10c98ead6a59, f_9020e9396c30, f_e5536ca6b8db, f_05d20ce990fd, f_2e24ba82c725, f_89e32111923b, f_a4a44183856c].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_3f3b6ee876f4, f_9710649a752d, f_babe7e82cba6, f_d90ea05c5f78, f_e2e83d2dd093, f_f0f1de6efe5b, f_15edcb8be9e8, f_2fa105b8c8b0, f_ab4333e1ad95, f_323dca09cf24].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_6faf5b8f9bdf].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_567417861301, f_d71cc0fdfe47, f_cdc9a6a2d955, f_317d4c0dd6a1, f_8c6d3b988460, f_b06c5e85d9a4, f_ce64efb0f6de, f_9364d62ef6c5, f_5d1163c0e8d3, f_27450a7e4ed8, f_263d45bfb7e8, f_00303fd883ca, f_4e80a0b08f64, f_5453d7110cc5, f_dc4c371ed96b, f_1c19a3d721f4, f_2fc34f98ba34, f_3efd6753e4f2, f_f1ad92484850, f_361b10391cde, f_5038b4575bdb, f_eb0064de016f, f_c0272a8daba7, f_fb0a838d1c2f, f_223ff8141d85, f_348c7c0126eb, f_0939bce3d40c, f_2fc8b27392e9, f_2a5f507bb8c4, f_ab4ea482266f, f_a315f85f99f1, f_971e116d935c, f_1066636299b4, f_f65c919aabe2, f_54a92b08ccd1, f_8b66739719df, f_a52cc593ce14, f_3262cc408d7e, f_e629ff6b92a2, f_293264d38fba, f_8280dc1024f0, f_a8371e4de258, f_328f2963e7f0, f_10c98ead6a59, f_9020e9396c30, f_e5536ca6b8db, f_05d20ce990fd, f_2e24ba82c725, f_89e32111923b, f_a4a44183856c, f_3f3b6ee876f4, f_9710649a752d, f_babe7e82cba6, f_d90ea05c5f78, f_e2e83d2dd093, f_f0f1de6efe5b, f_15edcb8be9e8, f_2fa105b8c8b0, f_ab4333e1ad95, f_323dca09cf24, f_6faf5b8f9bdf]

end CzLaw.Faults.DanglingRef.F3
