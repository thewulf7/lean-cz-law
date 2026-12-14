import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A2000_128.S0
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2004_500.S0
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_182.S1
import CzLaw.Acts.A2006_262.S0
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2009_280.S0
import CzLaw.Acts.A2009_40.S0

namespace CzLaw.Faults.DuplicateDesignation.F1
open CzLaw

noncomputable def f_e84a595d1686 : Fault :=
  { id := "f_e84a595d1686"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A1999_326.S0.s77, "2", some 10⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A1999_326.S0.s77 "2"
    note := "Duplicate subdivision '2' in § 77 zákona č. 326/1999 Sb." }

noncomputable def f_7ec1541df5bc : Fault :=
  { id := "f_7ec1541df5bc"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87d, "2", some 4⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A1999_326.S0.s87d "2"
    note := "Duplicate subdivision '2' in § 87d zákona č. 326/1999 Sb." }

noncomputable def f_6e5003ce9829 : Fault :=
  { id := "f_6e5003ce9829"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87f, "3", some 15⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A1999_326.S0.s87f "3"
    note := "Duplicate subdivision '3' in § 87f zákona č. 326/1999 Sb." }

noncomputable def f_c5b260256fe9 : Fault :=
  { id := "f_c5b260256fe9"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87l, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A1999_326.S0.s87l "1"
    note := "Duplicate subdivision '1' in § 87l zákona č. 326/1999 Sb." }

noncomputable def f_6ffd0f2e50e7 : Fault :=
  { id := "f_6ffd0f2e50e7"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2000_128.S0.s68, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2000_128.S0.s68 "1"
    note := "Duplicate subdivision '1' in § 68 zákona č. 128/2000 Sb." }

noncomputable def f_ab66f8308d8a : Fault :=
  { id := "f_ab66f8308d8a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2000_129.S0.s31, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2000_129.S0.s31 "1"
    note := "Duplicate subdivision '1' in § 31 zákona č. 129/2000 Sb." }

noncomputable def f_ebaa17125343 : Fault :=
  { id := "f_ebaa17125343"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2000_129.S0.s57, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2000_129.S0.s57 "2"
    note := "Duplicate subdivision '2' in § 57 zákona č. 129/2000 Sb." }

noncomputable def f_0dac0596858e : Fault :=
  { id := "f_0dac0596858e"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2004_500.S0.s100, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2004_500.S0.s100 "1"
    note := "Duplicate subdivision '1' in § 100 zákona č. 500/2004 Sb." }

noncomputable def f_6988a1598700 : Fault :=
  { id := "f_6988a1598700"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2004_500.S0.s64, "1/c/3", some 6⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2004_500.S0.s64 "1/c/3"
    note := "Duplicate subdivision '1/c/3' in § 64 zákona č. 500/2004 Sb." }

noncomputable def f_70df831d5a69 : Fault :=
  { id := "f_70df831d5a69"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S0.s127a, "2/e", some 6⟩
    words := "e"
    evidence := .duplicate CzLaw.Acts.A2006_182.S0.s127a "2/e"
    note := "Duplicate subdivision '2/e' in § 127a zákona č. 182/2006 Sb." }

noncomputable def f_17a102383054 : Fault :=
  { id := "f_17a102383054"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S0.s3, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_182.S0.s3 "1"
    note := "Duplicate subdivision '1' in § 3 zákona č. 182/2006 Sb." }

noncomputable def f_342e3633256b : Fault :=
  { id := "f_342e3633256b"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S0.s361, "4", some 3⟩
    words := "4"
    evidence := .duplicate CzLaw.Acts.A2006_182.S0.s361 "4"
    note := "Duplicate subdivision '4' in § 361 zákona č. 182/2006 Sb." }

noncomputable def f_d825310a5fa3 : Fault :=
  { id := "f_d825310a5fa3"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S1.s390a, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_182.S1.s390a "1"
    note := "Duplicate subdivision '1' in § 390a zákona č. 182/2006 Sb." }

noncomputable def f_32870ce02db5 : Fault :=
  { id := "f_32870ce02db5"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S1.s398a, "7", some 6⟩
    words := "7"
    evidence := .duplicate CzLaw.Acts.A2006_182.S1.s398a "7"
    note := "Duplicate subdivision '7' in § 398a zákona č. 182/2006 Sb." }

noncomputable def f_ae003596a42a : Fault :=
  { id := "f_ae003596a42a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_182.S1.s418h, "3", some 9⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2006_182.S1.s418h "3"
    note := "Duplicate subdivision '3' in § 418h zákona č. 182/2006 Sb." }

noncomputable def f_4c2924e494a6 : Fault :=
  { id := "f_4c2924e494a6"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s100, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s100 "1"
    note := "Duplicate subdivision '1' in § 100 zákona č. 262/2006 Sb." }

noncomputable def f_4a2c752fbbcb : Fault :=
  { id := "f_4a2c752fbbcb"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s103, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s103 "1"
    note := "Duplicate subdivision '1' in § 103 zákona č. 262/2006 Sb." }

noncomputable def f_5639d5030223 : Fault :=
  { id := "f_5639d5030223"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s105, "3", some 2⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s105 "3"
    note := "Duplicate subdivision '3' in § 105 zákona č. 262/2006 Sb." }

noncomputable def f_3bd89a98b1fd : Fault :=
  { id := "f_3bd89a98b1fd"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3", some 2⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s109 "3"
    note := "Duplicate subdivision '3' in § 109 zákona č. 262/2006 Sb." }

noncomputable def f_b9ec09534afa : Fault :=
  { id := "f_b9ec09534afa"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s123, "6/f", some 11⟩
    words := "f"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s123 "6/f"
    note := "Duplicate subdivision '6/f' in § 123 zákona č. 262/2006 Sb." }

noncomputable def f_5ceefa96eb4f : Fault :=
  { id := "f_5ceefa96eb4f"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s124, "3", some 4⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s124 "3"
    note := "Duplicate subdivision '3' in § 124 zákona č. 262/2006 Sb." }

noncomputable def f_3b444108bd7b : Fault :=
  { id := "f_3b444108bd7b"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s139, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s139 "1"
    note := "Duplicate subdivision '1' in § 139 zákona č. 262/2006 Sb." }

noncomputable def f_a07559820f10 : Fault :=
  { id := "f_a07559820f10"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s143, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s143 "1"
    note := "Duplicate subdivision '1' in § 143 zákona č. 262/2006 Sb." }

noncomputable def f_1bd1a921a69a : Fault :=
  { id := "f_1bd1a921a69a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s157, "4", some 3⟩
    words := "4"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s157 "4"
    note := "Duplicate subdivision '4' in § 157 zákona č. 262/2006 Sb." }

noncomputable def f_4018573dbdae : Fault :=
  { id := "f_4018573dbdae"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s163, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s163 "1"
    note := "Duplicate subdivision '1' in § 163 zákona č. 262/2006 Sb." }

noncomputable def f_7d05432cd1e5 : Fault :=
  { id := "f_7d05432cd1e5"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s170, "5", some 4⟩
    words := "5"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s170 "5"
    note := "Duplicate subdivision '5' in § 170 zákona č. 262/2006 Sb." }

noncomputable def f_29094caeaf9b : Fault :=
  { id := "f_29094caeaf9b"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s176, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s176 "1"
    note := "Duplicate subdivision '1' in § 176 zákona č. 262/2006 Sb." }

noncomputable def f_7b771650f14f : Fault :=
  { id := "f_7b771650f14f"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s189, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s189 "1"
    note := "Duplicate subdivision '1' in § 189 zákona č. 262/2006 Sb." }

noncomputable def f_098f769b3cd7 : Fault :=
  { id := "f_098f769b3cd7"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s190a, "1/b", some 2⟩
    words := "b"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s190a "1/b"
    note := "Duplicate subdivision '1/b' in § 190a zákona č. 262/2006 Sb." }

noncomputable def f_21f20367d0c6 : Fault :=
  { id := "f_21f20367d0c6"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s190a, "4/b", some 8⟩
    words := "b"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s190a "4/b"
    note := "Duplicate subdivision '4/b' in § 190a zákona č. 262/2006 Sb." }

noncomputable def f_01bd1fc14333 : Fault :=
  { id := "f_01bd1fc14333"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203a, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s203a "1"
    note := "Duplicate subdivision '1' in § 203a zákona č. 262/2006 Sb." }

noncomputable def f_8e6adf3ee7a3 : Fault :=
  { id := "f_8e6adf3ee7a3"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203a, "3", some 8⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s203a "3"
    note := "Duplicate subdivision '3' in § 203a zákona č. 262/2006 Sb." }

noncomputable def f_71982c40c1da : Fault :=
  { id := "f_71982c40c1da"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s241, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s241 "2"
    note := "Duplicate subdivision '2' in § 241 zákona č. 262/2006 Sb." }

noncomputable def f_5b8f0045dc32 : Fault :=
  { id := "f_5b8f0045dc32"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s270, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s270 "1"
    note := "Duplicate subdivision '1' in § 270 zákona č. 262/2006 Sb." }

noncomputable def f_c4f7668198b0 : Fault :=
  { id := "f_c4f7668198b0"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s289, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s289 "1"
    note := "Duplicate subdivision '1' in § 289 zákona č. 262/2006 Sb." }

noncomputable def f_07b3bc709bce : Fault :=
  { id := "f_07b3bc709bce"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s297, "5", some 4⟩
    words := "5"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s297 "5"
    note := "Duplicate subdivision '5' in § 297 zákona č. 262/2006 Sb." }

noncomputable def f_7c7fcb0b51bc : Fault :=
  { id := "f_7c7fcb0b51bc"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s303 "1"
    note := "Duplicate subdivision '1' in § 303 zákona č. 262/2006 Sb." }

noncomputable def f_926b6a17d008 : Fault :=
  { id := "f_926b6a17d008"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "1/e", some 27⟩
    words := "e"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s303 "1/e"
    note := "Duplicate subdivision '1/e' in § 303 zákona č. 262/2006 Sb." }

noncomputable def f_4db25b21911e : Fault :=
  { id := "f_4db25b21911e"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s316, "4", some 3⟩
    words := "4"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s316 "4"
    note := "Duplicate subdivision '4' in § 316 zákona č. 262/2006 Sb." }

noncomputable def f_741c0b26e272 : Fault :=
  { id := "f_741c0b26e272"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s319, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s319 "1"
    note := "Duplicate subdivision '1' in § 319 zákona č. 262/2006 Sb." }

noncomputable def f_75e18d04334c : Fault :=
  { id := "f_75e18d04334c"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S0.s324a, "5", some 4⟩
    words := "5"
    evidence := .duplicate CzLaw.Acts.A2006_262.S0.s324a "5"
    note := "Duplicate subdivision '5' in § 324a zákona č. 262/2006 Sb." }

noncomputable def f_c0ec6cda4ab3 : Fault :=
  { id := "f_c0ec6cda4ab3"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s37, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s37 "1"
    note := "Duplicate subdivision '1' in § 37 zákona č. 262/2006 Sb." }

noncomputable def f_7256cb59235a : Fault :=
  { id := "f_7256cb59235a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s39, "4", some 3⟩
    words := "4"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s39 "4"
    note := "Duplicate subdivision '4' in § 39 zákona č. 262/2006 Sb." }

noncomputable def f_5dc3162bca0f : Fault :=
  { id := "f_5dc3162bca0f"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s62, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s62 "1"
    note := "Duplicate subdivision '1' in § 62 zákona č. 262/2006 Sb." }

noncomputable def f_1a88661a3502 : Fault :=
  { id := "f_1a88661a3502"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s73, "3/b", some 6⟩
    words := "b"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s73 "3/b"
    note := "Duplicate subdivision '3/b' in § 73 zákona č. 262/2006 Sb." }

noncomputable def f_fb1649b257bd : Fault :=
  { id := "f_fb1649b257bd"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s77, "7", some 15⟩
    words := "7"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s77 "7"
    note := "Duplicate subdivision '7' in § 77 zákona č. 262/2006 Sb." }

noncomputable def f_759b041714ff : Fault :=
  { id := "f_759b041714ff"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2006_262.S1.s77a, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2006_262.S1.s77a "1"
    note := "Duplicate subdivision '1' in § 77a zákona č. 262/2006 Sb." }

noncomputable def f_de72c4df43ba : Fault :=
  { id := "f_de72c4df43ba"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_280.S0.s213, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_280.S0.s213 "1"
    note := "Duplicate subdivision '1' in § 213 zákona č. 280/2009 Sb." }

noncomputable def f_e4e6d2ccabb3 : Fault :=
  { id := "f_e4e6d2ccabb3"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_280.S0.s26, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_280.S0.s26 "1"
    note := "Duplicate subdivision '1' in § 26 zákona č. 280/2009 Sb." }

noncomputable def f_73648f0c489d : Fault :=
  { id := "f_73648f0c489d"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_280.S0.s26, "5", some 10⟩
    words := "5"
    evidence := .duplicate CzLaw.Acts.A2009_280.S0.s26 "5"
    note := "Duplicate subdivision '5' in § 26 zákona č. 280/2009 Sb." }

noncomputable def f_658d029ee4c5 : Fault :=
  { id := "f_658d029ee4c5"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_280.S0.s35, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_280.S0.s35 "1"
    note := "Duplicate subdivision '1' in § 35 zákona č. 280/2009 Sb." }

noncomputable def f_25e6b05bbf89 : Fault :=
  { id := "f_25e6b05bbf89"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s101, "4", some 12⟩
    words := "4"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s101 "4"
    note := "Duplicate subdivision '4' in § 101 zákona č. 40/2009 Sb." }

noncomputable def f_56b12a5b3d94 : Fault :=
  { id := "f_56b12a5b3d94"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s127, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s127 "1"
    note := "Duplicate subdivision '1' in § 127 zákona č. 40/2009 Sb." }

noncomputable def f_d73744eb0e11 : Fault :=
  { id := "f_d73744eb0e11"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s161, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s161 "1"
    note := "Duplicate subdivision '1' in § 161 zákona č. 40/2009 Sb." }

noncomputable def f_624d1d77f34c : Fault :=
  { id := "f_624d1d77f34c"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s162, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s162 "1"
    note := "Duplicate subdivision '1' in § 162 zákona č. 40/2009 Sb." }

noncomputable def f_a77bcff41f48 : Fault :=
  { id := "f_a77bcff41f48"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s167, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s167 "1"
    note := "Duplicate subdivision '1' in § 167 zákona č. 40/2009 Sb." }

noncomputable def f_664d3060212c : Fault :=
  { id := "f_664d3060212c"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s168, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s168 "1"
    note := "Duplicate subdivision '1' in § 168 zákona č. 40/2009 Sb." }

noncomputable def f_48aa43a856cb : Fault :=
  { id := "f_48aa43a856cb"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s168, "2", some 8⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s168 "2"
    note := "Duplicate subdivision '2' in § 168 zákona č. 40/2009 Sb." }

noncomputable def f_9ea3c1a7a72a : Fault :=
  { id := "f_9ea3c1a7a72a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s176, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s176 "1"
    note := "Duplicate subdivision '1' in § 176 zákona č. 40/2009 Sb." }

noncomputable def f_cbd8cc1f4c15 : Fault :=
  { id := "f_cbd8cc1f4c15"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s181, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s181 "1"
    note := "Duplicate subdivision '1' in § 181 zákona č. 40/2009 Sb." }

noncomputable def f_e8e0134ee6f5 : Fault :=
  { id := "f_e8e0134ee6f5"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s182, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s182 "1"
    note := "Duplicate subdivision '1' in § 182 zákona č. 40/2009 Sb." }

noncomputable def f_f812c189ffa6 : Fault :=
  { id := "f_f812c189ffa6"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s182, "5", some 17⟩
    words := "5"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s182 "5"
    note := "Duplicate subdivision '5' in § 182 zákona č. 40/2009 Sb." }

noncomputable def f_fa77a782dd29 : Fault :=
  { id := "f_fa77a782dd29"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s185, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s185 "1"
    note := "Duplicate subdivision '1' in § 185 zákona č. 40/2009 Sb." }

noncomputable def f_c0e5c132b8b9 : Fault :=
  { id := "f_c0e5c132b8b9"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s189, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s189 "1"
    note := "Duplicate subdivision '1' in § 189 zákona č. 40/2009 Sb." }

noncomputable def f_bee7cc4142a6 : Fault :=
  { id := "f_bee7cc4142a6"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s191, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s191 "2"
    note := "Duplicate subdivision '2' in § 191 zákona č. 40/2009 Sb." }

noncomputable def f_983f8e285cd9 : Fault :=
  { id := "f_983f8e285cd9"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s192, "3", some 2⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s192 "3"
    note := "Duplicate subdivision '3' in § 192 zákona č. 40/2009 Sb." }

noncomputable def f_52ec8bba48d6 : Fault :=
  { id := "f_52ec8bba48d6"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s201, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s201 "1"
    note := "Duplicate subdivision '1' in § 201 zákona č. 40/2009 Sb." }

noncomputable def f_bf3cdf7e01bd : Fault :=
  { id := "f_bf3cdf7e01bd"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s205, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s205 "1"
    note := "Duplicate subdivision '1' in § 205 zákona č. 40/2009 Sb." }

noncomputable def f_72064b873b65 : Fault :=
  { id := "f_72064b873b65"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s207, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s207 "1"
    note := "Duplicate subdivision '1' in § 207 zákona č. 40/2009 Sb." }

noncomputable def f_b7e32a37e750 : Fault :=
  { id := "f_b7e32a37e750"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s210, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s210 "1"
    note := "Duplicate subdivision '1' in § 210 zákona č. 40/2009 Sb." }

noncomputable def f_fe27b15d976a : Fault :=
  { id := "f_fe27b15d976a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s216, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s216 "1"
    note := "Duplicate subdivision '1' in § 216 zákona č. 40/2009 Sb." }

noncomputable def f_7e8d90982b30 : Fault :=
  { id := "f_7e8d90982b30"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s216, "2", some 4⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s216 "2"
    note := "Duplicate subdivision '2' in § 216 zákona č. 40/2009 Sb." }

noncomputable def f_bec190496966 : Fault :=
  { id := "f_bec190496966"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s218, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s218 "1"
    note := "Duplicate subdivision '1' in § 218 zákona č. 40/2009 Sb." }

noncomputable def f_f926e69f7482 : Fault :=
  { id := "f_f926e69f7482"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s222, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s222 "1"
    note := "Duplicate subdivision '1' in § 222 zákona č. 40/2009 Sb." }

noncomputable def f_08648930fa99 : Fault :=
  { id := "f_08648930fa99"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s222, "2", some 9⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s222 "2"
    note := "Duplicate subdivision '2' in § 222 zákona č. 40/2009 Sb." }

noncomputable def f_b4314c7a6cc8 : Fault :=
  { id := "f_b4314c7a6cc8"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s224, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s224 "1"
    note := "Duplicate subdivision '1' in § 224 zákona č. 40/2009 Sb." }

noncomputable def f_63b0bed203aa : Fault :=
  { id := "f_63b0bed203aa"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s230, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s230 "2"
    note := "Duplicate subdivision '2' in § 230 zákona č. 40/2009 Sb." }

noncomputable def f_66e4c73e6320 : Fault :=
  { id := "f_66e4c73e6320"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s231, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s231 "1"
    note := "Duplicate subdivision '1' in § 231 zákona č. 40/2009 Sb." }

noncomputable def f_8641c92f1aa4 : Fault :=
  { id := "f_8641c92f1aa4"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s232, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s232 "1"
    note := "Duplicate subdivision '1' in § 232 zákona č. 40/2009 Sb." }

noncomputable def f_7838913a510d : Fault :=
  { id := "f_7838913a510d"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s233, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s233 "2"
    note := "Duplicate subdivision '2' in § 233 zákona č. 40/2009 Sb." }

noncomputable def f_b1b4644c164a : Fault :=
  { id := "f_b1b4644c164a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s234, "3", some 2⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s234 "3"
    note := "Duplicate subdivision '3' in § 234 zákona č. 40/2009 Sb." }

noncomputable def f_60e4db535efb : Fault :=
  { id := "f_60e4db535efb"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s237, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s237 "1"
    note := "Duplicate subdivision '1' in § 237 zákona č. 40/2009 Sb." }

noncomputable def f_5ebacf360538 : Fault :=
  { id := "f_5ebacf360538"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s239, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s239 "1"
    note := "Duplicate subdivision '1' in § 239 zákona č. 40/2009 Sb." }

noncomputable def f_d77aa4bc1b3a : Fault :=
  { id := "f_d77aa4bc1b3a"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s244, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s244 "1"
    note := "Duplicate subdivision '1' in § 244 zákona č. 40/2009 Sb." }

noncomputable def f_b60ce503aa7f : Fault :=
  { id := "f_b60ce503aa7f"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s245, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s245 "1"
    note := "Duplicate subdivision '1' in § 245 zákona č. 40/2009 Sb." }

noncomputable def f_5c20c77ce1e0 : Fault :=
  { id := "f_5c20c77ce1e0"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s246, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s246 "1"
    note := "Duplicate subdivision '1' in § 246 zákona č. 40/2009 Sb." }

noncomputable def f_41597b370400 : Fault :=
  { id := "f_41597b370400"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s248, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s248 "1"
    note := "Duplicate subdivision '1' in § 248 zákona č. 40/2009 Sb." }

noncomputable def f_989002d278d4 : Fault :=
  { id := "f_989002d278d4"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s248, "2", some 11⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s248 "2"
    note := "Duplicate subdivision '2' in § 248 zákona č. 40/2009 Sb." }

noncomputable def f_9043e52e3db0 : Fault :=
  { id := "f_9043e52e3db0"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s250, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s250 "1"
    note := "Duplicate subdivision '1' in § 250 zákona č. 40/2009 Sb." }

noncomputable def f_408ced940a66 : Fault :=
  { id := "f_408ced940a66"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s253, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s253 "1"
    note := "Duplicate subdivision '1' in § 253 zákona č. 40/2009 Sb." }

noncomputable def f_308fc441bf71 : Fault :=
  { id := "f_308fc441bf71"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s254, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s254 "1"
    note := "Duplicate subdivision '1' in § 254 zákona č. 40/2009 Sb." }

noncomputable def f_f90c35b136ed : Fault :=
  { id := "f_f90c35b136ed"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s254, "2", some 4⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s254 "2"
    note := "Duplicate subdivision '2' in § 254 zákona č. 40/2009 Sb." }

noncomputable def f_4412fe9b9793 : Fault :=
  { id := "f_4412fe9b9793"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s257, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s257 "1"
    note := "Duplicate subdivision '1' in § 257 zákona č. 40/2009 Sb." }

noncomputable def f_f4cda4d65e02 : Fault :=
  { id := "f_f4cda4d65e02"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s258, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s258 "1"
    note := "Duplicate subdivision '1' in § 258 zákona č. 40/2009 Sb." }

noncomputable def f_aecf7ffa1871 : Fault :=
  { id := "f_aecf7ffa1871"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s267, "2", some 1⟩
    words := "2"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s267 "2"
    note := "Duplicate subdivision '2' in § 267 zákona č. 40/2009 Sb." }

noncomputable def f_342e14cd0bff : Fault :=
  { id := "f_342e14cd0bff"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s272, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s272 "1"
    note := "Duplicate subdivision '1' in § 272 zákona č. 40/2009 Sb." }

noncomputable def f_b299044098de : Fault :=
  { id := "f_b299044098de"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s273, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s273 "1"
    note := "Duplicate subdivision '1' in § 273 zákona č. 40/2009 Sb." }

noncomputable def f_ca58a6b7c129 : Fault :=
  { id := "f_ca58a6b7c129"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s278, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s278 "1"
    note := "Duplicate subdivision '1' in § 278 zákona č. 40/2009 Sb." }

noncomputable def f_41dd64c1bc93 : Fault :=
  { id := "f_41dd64c1bc93"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s279, "3", some 2⟩
    words := "3"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s279 "3"
    note := "Duplicate subdivision '3' in § 279 zákona č. 40/2009 Sb." }

noncomputable def f_864431bc403c : Fault :=
  { id := "f_864431bc403c"
    kind := .duplicateDesignation
    site := ⟨CzLaw.Acts.A2009_40.S0.s290, "1", some 0⟩
    words := "1"
    evidence := .duplicate CzLaw.Acts.A2009_40.S0.s290 "1"
    note := "Duplicate subdivision '1' in § 290 zákona č. 40/2009 Sb." }

theorem ok0 : [f_e84a595d1686, f_7ec1541df5bc, f_6e5003ce9829, f_c5b260256fe9, f_6ffd0f2e50e7, f_ab66f8308d8a, f_ebaa17125343, f_0dac0596858e, f_6988a1598700, f_70df831d5a69].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_17a102383054, f_342e3633256b, f_d825310a5fa3, f_32870ce02db5, f_ae003596a42a, f_4c2924e494a6, f_4a2c752fbbcb, f_5639d5030223, f_3bd89a98b1fd, f_b9ec09534afa].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_5ceefa96eb4f, f_3b444108bd7b, f_a07559820f10, f_1bd1a921a69a, f_4018573dbdae, f_7d05432cd1e5, f_29094caeaf9b, f_7b771650f14f, f_098f769b3cd7, f_21f20367d0c6].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_01bd1fc14333, f_8e6adf3ee7a3, f_71982c40c1da, f_5b8f0045dc32, f_c4f7668198b0, f_07b3bc709bce, f_7c7fcb0b51bc, f_926b6a17d008, f_4db25b21911e, f_741c0b26e272].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_75e18d04334c, f_c0ec6cda4ab3, f_7256cb59235a, f_5dc3162bca0f, f_1a88661a3502, f_fb1649b257bd, f_759b041714ff, f_de72c4df43ba, f_e4e6d2ccabb3, f_73648f0c489d].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_658d029ee4c5, f_25e6b05bbf89, f_56b12a5b3d94, f_d73744eb0e11, f_624d1d77f34c, f_a77bcff41f48, f_664d3060212c, f_48aa43a856cb, f_9ea3c1a7a72a, f_cbd8cc1f4c15].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_e8e0134ee6f5, f_f812c189ffa6, f_fa77a782dd29, f_c0e5c132b8b9, f_bee7cc4142a6, f_983f8e285cd9, f_52ec8bba48d6, f_bf3cdf7e01bd, f_72064b873b65, f_b7e32a37e750].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_fe27b15d976a, f_7e8d90982b30, f_bec190496966, f_f926e69f7482, f_08648930fa99, f_b4314c7a6cc8, f_63b0bed203aa, f_66e4c73e6320, f_8641c92f1aa4, f_7838913a510d].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_b1b4644c164a, f_60e4db535efb, f_5ebacf360538, f_d77aa4bc1b3a, f_b60ce503aa7f, f_5c20c77ce1e0, f_41597b370400, f_989002d278d4, f_9043e52e3db0, f_408ced940a66].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_308fc441bf71, f_f90c35b136ed, f_4412fe9b9793, f_f4cda4d65e02, f_aecf7ffa1871, f_342e14cd0bff, f_b299044098de, f_ca58a6b7c129, f_41dd64c1bc93, f_864431bc403c].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_e84a595d1686, f_7ec1541df5bc, f_6e5003ce9829, f_c5b260256fe9, f_6ffd0f2e50e7, f_ab66f8308d8a, f_ebaa17125343, f_0dac0596858e, f_6988a1598700, f_70df831d5a69, f_17a102383054, f_342e3633256b, f_d825310a5fa3, f_32870ce02db5, f_ae003596a42a, f_4c2924e494a6, f_4a2c752fbbcb, f_5639d5030223, f_3bd89a98b1fd, f_b9ec09534afa, f_5ceefa96eb4f, f_3b444108bd7b, f_a07559820f10, f_1bd1a921a69a, f_4018573dbdae, f_7d05432cd1e5, f_29094caeaf9b, f_7b771650f14f, f_098f769b3cd7, f_21f20367d0c6, f_01bd1fc14333, f_8e6adf3ee7a3, f_71982c40c1da, f_5b8f0045dc32, f_c4f7668198b0, f_07b3bc709bce, f_7c7fcb0b51bc, f_926b6a17d008, f_4db25b21911e, f_741c0b26e272, f_75e18d04334c, f_c0ec6cda4ab3, f_7256cb59235a, f_5dc3162bca0f, f_1a88661a3502, f_fb1649b257bd, f_759b041714ff, f_de72c4df43ba, f_e4e6d2ccabb3, f_73648f0c489d, f_658d029ee4c5, f_25e6b05bbf89, f_56b12a5b3d94, f_d73744eb0e11, f_624d1d77f34c, f_a77bcff41f48, f_664d3060212c, f_48aa43a856cb, f_9ea3c1a7a72a, f_cbd8cc1f4c15, f_e8e0134ee6f5, f_f812c189ffa6, f_fa77a782dd29, f_c0e5c132b8b9, f_bee7cc4142a6, f_983f8e285cd9, f_52ec8bba48d6, f_bf3cdf7e01bd, f_72064b873b65, f_b7e32a37e750, f_fe27b15d976a, f_7e8d90982b30, f_bec190496966, f_f926e69f7482, f_08648930fa99, f_b4314c7a6cc8, f_63b0bed203aa, f_66e4c73e6320, f_8641c92f1aa4, f_7838913a510d, f_b1b4644c164a, f_60e4db535efb, f_5ebacf360538, f_d77aa4bc1b3a, f_b60ce503aa7f, f_5c20c77ce1e0, f_41597b370400, f_989002d278d4, f_9043e52e3db0, f_408ced940a66, f_308fc441bf71, f_f90c35b136ed, f_4412fe9b9793, f_f4cda4d65e02, f_aecf7ffa1871, f_342e14cd0bff, f_b299044098de, f_ca58a6b7c129, f_41dd64c1bc93, f_864431bc403c]

end CzLaw.Faults.DuplicateDesignation.F1
