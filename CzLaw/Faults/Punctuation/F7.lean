import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2006_262.S0
import CzLaw.Acts.A2006_262.S1
import CzLaw.Acts.A2009_280.S0
import CzLaw.Acts.A2009_280.S1
import CzLaw.Acts.A2009_40.S1
import CzLaw.Acts.A2012_89.S5
import CzLaw.Acts.A2012_89.S7
import CzLaw.Acts.A2012_90.S2
import CzLaw.Acts.A2019_110.S0

namespace CzLaw.Faults.Punctuation.F7
open CzLaw

noncomputable def f_7ac4d42e20ba : Fault :=
  { id := "f_7ac4d42e20ba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3", some 2⟩
    words := "(3) Jmenováním na vedoucí pracovní místo se zakládá pracovní poměr v případech stanovených zvláštním právním předpisem 16a ) ; nestanoví-li to zvláštní právní předpis, zakládá se pracovní poměr jmenováním pouze u vedoucího"
    evidence := .parens (chars! "(3) Jmenováním na vedoucí pracovní místo se zakládá pracovní poměr v případech stanovených zvláštním právním předpisem 16a ) ; nestanoví-li to zvláštní právní předpis, zakládá se pracovní poměr jmenováním pouze u vedoucího")
    note := "Unbalanced parentheses in § 33 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_ad1e0bd0a51f : Fault :=
  { id := "f_ad1e0bd0a51f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3/a", some 3⟩
    words := "a) organizační složky státu 7 ) ,"
    evidence := .parens (chars! "a) organizační složky státu 7 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 3 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_aae1adf0a038 : Fault :=
  { id := "f_aae1adf0a038"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3/c", some 5⟩
    words := "c) organizačního útvaru státního podniku 13 ) ,"
    evidence := .parens (chars! "c) organizačního útvaru státního podniku 13 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 3 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_ad2021a207e2 : Fault :=
  { id := "f_ad2021a207e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3/d", some 6⟩
    words := "d) organizačního útvaru státního fondu 14 ) ,"
    evidence := .parens (chars! "d) organizačního útvaru státního fondu 14 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 3 písm. d) zákona č. 262/2006 Sb." }

noncomputable def f_cc5b648c1f35 : Fault :=
  { id := "f_cc5b648c1f35"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3/e", some 7⟩
    words := "e) příspěvkové organizace 15 ) ,"
    evidence := .parens (chars! "e) příspěvkové organizace 15 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 3 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_59cf751aed27 : Fault :=
  { id := "f_59cf751aed27"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "3/g", some 9⟩
    words := "g) organizačního útvaru v Policii České republiky 16 ) ."
    evidence := .parens (chars! "g) organizačního útvaru v Policii České republiky 16 ) .")
    note := "Unbalanced parentheses in § 33 odst. 3 písm. g) zákona č. 262/2006 Sb." }

noncomputable def f_3e41688e55c5 : Fault :=
  { id := "f_3e41688e55c5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4", some 10⟩
    words := "(4) Jmenování podle odstavce 3 provede ten, kdo je k tomu příslušný podle zvláštního právního předpisu 16b ) ; nevyplývá-li příslušnost ke jmenování ze zvláštního právního předpisu, provede je u vedoucího"
    evidence := .parens (chars! "(4) Jmenování podle odstavce 3 provede ten, kdo je k tomu příslušný podle zvláštního právního předpisu 16b ) ; nevyplývá-li příslušnost ke jmenování ze zvláštního právního předpisu, provede je u vedoucího")
    note := "Unbalanced parentheses in § 33 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_f58e43def7b0 : Fault :=
  { id := "f_f58e43def7b0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/a", some 11⟩
    words := "a) organizační složky státu 7 ) vedoucí nadřízené organizační složky státu,"
    evidence := .parens (chars! "a) organizační složky státu 7 ) vedoucí nadřízené organizační složky státu,")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_7966f9730057 : Fault :=
  { id := "f_7966f9730057"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/b", some 12⟩
    words := "b) organizačního útvaru organizační složky státu vedoucí této organizační složky státu 7 ) ,"
    evidence := .parens (chars! "b) organizačního útvaru organizační složky státu vedoucí této organizační složky státu 7 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_876b8bd3aeda : Fault :=
  { id := "f_876b8bd3aeda"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/c", some 13⟩
    words := "c) organizačního útvaru státního podniku ředitel státního podniku 13 ) ,"
    evidence := .parens (chars! "c) organizačního útvaru státního podniku ředitel státního podniku 13 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_09ce45ff9074 : Fault :=
  { id := "f_09ce45ff9074"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/d", some 14⟩
    words := "d) organizačního útvaru státního fondu, v jehož čele stojí individuální statutární orgán, vedoucí tohoto fondu 14 ) ,"
    evidence := .parens (chars! "d) organizačního útvaru státního fondu, v jehož čele stojí individuální statutární orgán, vedoucí tohoto fondu 14 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. d) zákona č. 262/2006 Sb." }

noncomputable def f_fba7ae78ee94 : Fault :=
  { id := "f_fba7ae78ee94"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/f", some 16⟩
    words := "f) organizačního útvaru příspěvkové organizace 15 ) vedoucí této příspěvkové organizace,"
    evidence := .parens (chars! "f) organizačního útvaru příspěvkové organizace 15 ) vedoucí této příspěvkové organizace,")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. f) zákona č. 262/2006 Sb." }

noncomputable def f_eaa998f2f720 : Fault :=
  { id := "f_eaa998f2f720"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s33, "4/g", some 17⟩
    words := "g) organizačního útvaru v Policii České republiky 16 ) policejní prezident."
    evidence := .parens (chars! "g) organizačního útvaru v Policii České republiky 16 ) policejní prezident.")
    note := "Unbalanced parentheses in § 33 odst. 4 písm. g) zákona č. 262/2006 Sb." }

noncomputable def f_7a9c6082cd6f : Fault :=
  { id := "f_7a9c6082cd6f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s334a, "3", some 7⟩
    words := "(3) Je-li písemnost doručována prostřednictvím provozovatele poštovních služeb, vybere zaměstnavatel takovou poštovní službu, aby z uzavřené poštovní smlouvy 94 ) vyplývala povinnost doručit poštovní zásilku obsahující písemnost za podmínek stanovených tímto zákonem."
    evidence := .parens (chars! "(3) Je-li písemnost doručována prostřednictvím provozovatele poštovních služeb, vybere zaměstnavatel takovou poštovní službu, aby z uzavřené poštovní smlouvy 94 ) vyplývala povinnost doručit poštovní zásilku obsahující písemnost za podmínek stanovených tímto zákonem.")
    note := "Unbalanced parentheses in § 334a odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_8eb3c8f73082 : Fault :=
  { id := "f_8eb3c8f73082"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s335, "4", some 3⟩
    words := "(4) Písemnost doručovaná prostřednictvím sítě nebo služby elektronických komunikací musí být podepsána uznávaným elektronickým podpisem 95 ) ."
    evidence := .parens (chars! "(4) Písemnost doručovaná prostřednictvím sítě nebo služby elektronických komunikací musí být podepsána uznávaným elektronickým podpisem 95 ) .")
    note := "Unbalanced parentheses in § 335 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_768eb12db00f : Fault :=
  { id := "f_768eb12db00f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s336, "1", some 0⟩
    words := "(1) Písemnost, kterou doručuje zaměstnavatel prostřednictvím provozovatele poštovních služeb, zasílá zaměstnavatel na poslední adresu zaměstnance , kterou zaměstnanec zaměstnavatel"
    evidence := .compilerNote "unbalanced parentheses in § 336 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 336 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_12197f9259ed : Fault :=
  { id := "f_12197f9259ed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s338, "3", some 2⟩
    words := "(3) Nejde-li o převod činnosti zaměstnavatele podle jiného zákona 117 ) , přecházejí práva a povinnosti z pracovněprávních vztahů na přejímajícího zaměstnavatele při převodu činnosti zaměstnavatele pouze v případě, že"
    evidence := .parens (chars! "(3) Nejde-li o převod činnosti zaměstnavatele podle jiného zákona 117 ) , přecházejí práva a povinnosti z pracovněprávních vztahů na přejímajícího zaměstnavatele při převodu činnosti zaměstnavatele pouze v případě, že")
    note := "Unbalanced parentheses in § 338 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_50c509c386e8 : Fault :=
  { id := "f_50c509c386e8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s338, "5", some 9⟩
    words := "(5) Práva a povinnosti dosavadního zaměstnavatele vůči zaměstnancům , jejichž pracovněprávní vztahy přede dnem nabytí účinnosti přechodu práv a povinností z pracovněprávních vztahů zanikly, zůstávají nedotčeny, pokud jiný zákon nestanoví jinak 21a ) ."
    evidence := .parens (chars! "(5) Práva a povinnosti dosavadního zaměstnavatele vůči zaměstnancům , jejichž pracovněprávní vztahy přede dnem nabytí účinnosti přechodu práv a povinností z pracovněprávních vztahů zanikly, zůstávají nedotčeny, pokud jiný zákon nestanoví jinak 21a ) .")
    note := "Unbalanced parentheses in § 338 odst. 5 zákona č. 262/2006 Sb." }

noncomputable def f_5f8ad29bc3b0 : Fault :=
  { id := "f_5f8ad29bc3b0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s341, "2", some 1⟩
    words := "(2) Zrušuje-li se zaměstnavatel , určí orgán, který zaměstnavatele zrušuje, který zaměstnavatel je povinen uspokojit nároky zaměstnanců zrušeného zaměstnavatele , popřípadě uplatňovat jeho nároky. Provádí-li se při zrušení zaměstnavatele jeho likvidace, postupuje se podle zvláštního právního předpisu 97 ) ."
    evidence := .parens (chars! "(2) Zrušuje-li se zaměstnavatel , určí orgán, který zaměstnavatele zrušuje, který zaměstnavatel je povinen uspokojit nároky zaměstnanců zrušeného zaměstnavatele , popřípadě uplatňovat jeho nároky. Provádí-li se při zrušení zaměstnavatele jeho likvidace, postupuje se podle zvláštního právního předpisu 97 ) .")
    note := "Unbalanced parentheses in § 341 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_d2a4a099a9f1 : Fault :=
  { id := "f_d2a4a099a9f1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s343, "1", some 0⟩
    words := "(1) Stanoví-li zvláštní právní předpis, že organizační složka státu 7 ) zaniká sloučením nebo splynutím s jinou organizační složkou státu, přechází výkon práv a povinností z pracovněprávních vztahů v plném rozsahu na přejímající organizační složku státu."
    evidence := .parens (chars! "(1) Stanoví-li zvláštní právní předpis, že organizační složka státu 7 ) zaniká sloučením nebo splynutím s jinou organizační složkou státu, přechází výkon práv a povinností z pracovněprávních vztahů v plném rozsahu na přejímající organizační složku státu.")
    note := "Unbalanced parentheses in § 343 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_f2232e905641 : Fault :=
  { id := "f_f2232e905641"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s344, "1", some 0⟩
    words := "(1) Stanoví-li zvláštní právní předpis, že se část organizační složky státu 7 ) převádí do jiné organizační složky státu, přechází výkon práv a povinností z pracovněprávních vztahů"
    evidence := .compilerNote "unbalanced parentheses in § 344 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 344 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_88007f99c209 : Fault :=
  { id := "f_88007f99c209"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s345, "1", some 0⟩
    words := "(1) Stanoví-li zvláštní právní předpis, že organizační složka státu 7 ) se ruší, stanoví tento předpis též, na kterou organizační složku státu přechází výkon práv a povinností z pr"
    evidence := .compilerNote "unbalanced parentheses in § 345 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 345 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_cdc5b73b3345 : Fault :=
  { id := "f_cdc5b73b3345"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s345, "2", some 1⟩
    words := "(2) Ruší-li se podle rozhodnutí zřizovatele organizační složka státu 7 ) , přechází výkon práv a povinností z pracovněprávních vztahů ze zrušené organizační složky státu 7 ) na zřizovatele, pokud zřizovatel nerozhodl, že tato práva a povinnosti bude vykonávat jiná organizační složka státu 7 ) jím zřízená."
    evidence := .parens (chars! "(2) Ruší-li se podle rozhodnutí zřizovatele organizační složka státu 7 ) , přechází výkon práv a povinností z pracovněprávních vztahů ze zrušené organizační složky státu 7 ) na zřizovatele, pokud zřizovatel nerozhodl, že tato práva a povinnosti bude vykonávat jiná organizační složka státu 7 ) jím zřízená.")
    note := "Unbalanced parentheses in § 345 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_5e242ba0c15c : Fault :=
  { id := "f_5e242ba0c15c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s347, "1", some 0⟩
    words := "(1) Ohrožením nemocí z povolání se rozumí takové změny zdravotního stavu, jež vznikly při výkonu práce nepříznivým působením podmínek, za nichž vznikají nemoci z povolání 98 ) , av"
    evidence := .compilerNote "unbalanced parentheses in § 347 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 347 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_cd1f25c20130 : Fault :=
  { id := "f_cd1f25c20130"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s347, "4", some 3⟩
    words := "(4) Pro účely tohoto zákona se karanténou rozumějí též izolace 99b ) a mimořádná opatření při epidemii a nebezpečí jejího vzniku podle zákona o ochraně veřejného zdraví a o změně n"
    evidence := .compilerNote "unbalanced parentheses in § 347 odst. 4 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 347 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_433450f1885d : Fault :=
  { id := "f_433450f1885d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s356, "3", some 2⟩
    words := "(3) Má-li být uplatněn průměrný měsíční čistý výdělek, zjistí se tento výdělek z průměrného měsíčního hrubého výdělku odečtením pojistného na sociální zabezpečení a příspěvku na st"
    evidence := .compilerNote "unbalanced parentheses in § 356 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 356 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_712a740bba8d : Fault :=
  { id := "f_712a740bba8d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s359, "", none⟩
    words := "§ 359 V případech, kdy se podle právních předpisů používá v souvislosti s náhradou škody průměrný výdělek u žáků nebo studentů nebo u fyzických osob se zdravotním postižením 103 ) "
    evidence := .compilerNote "unbalanced parentheses in § 359 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 359 zákona č. 262/2006 Sb." }

noncomputable def f_28c835d7fe00 : Fault :=
  { id := "f_28c835d7fe00"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/a", some 3⟩
    words := "a) vedoucího organizační složky státu 7 ) ,"
    evidence := .parens (chars! "a) vedoucího organizační složky státu 7 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_a3c2097691ab : Fault :=
  { id := "f_a3c2097691ab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/b", some 4⟩
    words := "b) vedoucího úředníka a vedoucího úřadu 104 ) ,"
    evidence := .parens (chars! "b) vedoucího úředníka a vedoucího úřadu 104 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_c0917e1d12b7 : Fault :=
  { id := "f_c0917e1d12b7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/c", some 5⟩
    words := "c) vedoucího organizační jednotky organizační složky státu 7 ) ,"
    evidence := .parens (chars! "c) vedoucího organizační jednotky organizační složky státu 7 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_9b4ffd197472 : Fault :=
  { id := "f_9b4ffd197472"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/d", some 6⟩
    words := "d) ředitele státního podniku 13 ) ,"
    evidence := .parens (chars! "d) ředitele státního podniku 13 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. d) zákona č. 262/2006 Sb." }

noncomputable def f_65f2b331140b : Fault :=
  { id := "f_65f2b331140b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/e", some 7⟩
    words := "e) vedoucího organizační jednotky státního podniku 13 ) ,"
    evidence := .parens (chars! "e) vedoucího organizační jednotky státního podniku 13 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_a2627bfa58a3 : Fault :=
  { id := "f_a2627bfa58a3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/f", some 8⟩
    words := "f) vedoucího státního fondu, jestliže je v jeho čele individuální orgán 14 ) ,"
    evidence := .parens (chars! "f) vedoucího státního fondu, jestliže je v jeho čele individuální orgán 14 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. f) zákona č. 262/2006 Sb." }

noncomputable def f_1c43a5e361f8 : Fault :=
  { id := "f_1c43a5e361f8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/g", some 9⟩
    words := "g) vedoucího příspěvkové organizace 15 ) ,"
    evidence := .parens (chars! "g) vedoucího příspěvkové organizace 15 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. g) zákona č. 262/2006 Sb." }

noncomputable def f_f571f000de5d : Fault :=
  { id := "f_f571f000de5d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/h", some 10⟩
    words := "h) vedoucího organizační jednotky příspěvkové organizace 15 ) ,"
    evidence := .parens (chars! "h) vedoucího organizační jednotky příspěvkové organizace 15 ) ,")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. h) zákona č. 262/2006 Sb." }

noncomputable def f_80f8551fa98a : Fault :=
  { id := "f_80f8551fa98a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s364, "3/i", some 11⟩
    words := "i) ředitele školské právnické osoby 16 ) a"
    evidence := .parens (chars! "i) ředitele školské právnické osoby 16 ) a")
    note := "Unbalanced parentheses in § 364 odst. 3 písm. i) zákona č. 262/2006 Sb." }

noncomputable def f_f5db3615a34e : Fault :=
  { id := "f_f5db3615a34e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s37a, "2", some 6⟩
    words := "(2) Je-li zaměstnanec vyslán do jiného členského státu Evropské unie k výkonu práce v rámci nadnárodního poskytování služeb 91 ) , je zaměstnavatel dále povinen předem písemně informovat zaměstnance o"
    evidence := .parens (chars! "(2) Je-li zaměstnanec vyslán do jiného členského státu Evropské unie k výkonu práce v rámci nadnárodního poskytování služeb 91 ) , je zaměstnavatel dále povinen předem písemně informovat zaměstnance o")
    note := "Unbalanced parentheses in § 37a odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_a205f506e93b : Fault :=
  { id := "f_a205f506e93b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s37a, "2/c", some 9⟩
    words := "c) odkazu na oficiální celostátní internetovou adresu zřízenou hostitelským členským státem 118 ) ."
    evidence := .parens (chars! "c) odkazu na oficiální celostátní internetovou adresu zřízenou hostitelským členským státem 118 ) .")
    note := "Unbalanced parentheses in § 37a odst. 2 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_b6a3e68bd5ca : Fault :=
  { id := "f_b6a3e68bd5ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s39, "3", some 2⟩
    words := "(3) Ustanovením odstavce 2 není dotčen postup podle zvláštních právních předpisů, kdy se předpokládá, že pracovní poměr může trvat jen po určitou dobu 17 ) ."
    evidence := .parens (chars! "(3) Ustanovením odstavce 2 není dotčen postup podle zvláštních právních předpisů, kdy se předpokládá, že pracovní poměr může trvat jen po určitou dobu 17 ) .")
    note := "Unbalanced parentheses in § 39 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_d26b3247236d : Fault :=
  { id := "f_d26b3247236d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s39, "6", some 10⟩
    words := "(6) Ustanovení odstavce 2 se nevztahují na pracovní smlouvu zakládající pracovní poměr na dobu určitou sjednanou mezi agenturou práce 18 ) a zaměstnancem za účelem výkonu práce u jiného zaměstnavatele ( § 307a , 308 a 309 )."
    evidence := .parens (chars! "(6) Ustanovení odstavce 2 se nevztahují na pracovní smlouvu zakládající pracovní poměr na dobu určitou sjednanou mezi agenturou práce 18 ) a zaměstnancem za účelem výkonu práce u jiného zaměstnavatele ( § 307a , 308 a 309 ).")
    note := "Unbalanced parentheses in § 39 odst. 6 zákona č. 262/2006 Sb." }

noncomputable def f_398d2a11c6c6 : Fault :=
  { id := "f_398d2a11c6c6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s41, "1/a", some 1⟩
    words := "a) pozbyl-li zaměstnanec vzhledem ke svému zdravotnímu stavu podle lékařského posudku vydaného poskytovatelem pracovnělékařských služeb nebo rozhodnutí příslušného správního orgánu"
    evidence := .compilerNote "unbalanced parentheses in § 41 odst. 1 písm. a) zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 41 odst. 1 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_1aea33d611df : Fault :=
  { id := "f_1aea33d611df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s43a, "9", some 8⟩
    words := "(9) Úprava dočasného přidělení se nepoužije v případech prohlubování nebo zvyšování kvalifikace 110 ) ."
    evidence := .parens (chars! "(9) Úprava dočasného přidělení se nepoužije v případech prohlubování nebo zvyšování kvalifikace 110 ) .")
    note := "Unbalanced parentheses in § 43a odst. 9 zákona č. 262/2006 Sb." }

noncomputable def f_5f5650fae769 : Fault :=
  { id := "f_5f5650fae769"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s48, "3/c", some 9⟩
    words := "c) uplynutím doby, na kterou bylo vydáno povolení k zaměstnání 20 ) , zaměstnanecká karta nebo povolení k dlouhodobému pobytu za účelem výkonu zaměstnání vyžadujícího vysokou kvalifikaci."
    evidence := .parens (chars! "c) uplynutím doby, na kterou bylo vydáno povolení k zaměstnání 20 ) , zaměstnanecká karta nebo povolení k dlouhodobému pobytu za účelem výkonu zaměstnání vyžadujícího vysokou kvalifikaci.")
    note := "Unbalanced parentheses in § 48 odst. 3 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_090908ebc814 : Fault :=
  { id := "f_090908ebc814"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s62, "5", some 14⟩
    words := "(5) Zaměstnavatel je povinen prokazatelně doručit krajské pobočce Úřadu práce příslušné podle místa činnosti zaměstnavatele písemnou zprávu o svém rozhodnutí o hromadném propouštěn"
    evidence := .compilerNote "unbalanced parentheses in § 62 odst. 5 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 62 odst. 5 zákona č. 262/2006 Sb." }

noncomputable def f_245220db5c13 : Fault :=
  { id := "f_245220db5c13"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s63, "", none⟩
    words := "§ 63 Pracovní poměr hromadně propouštěného zaměstnance skončí výpovědí nejdříve po uplynutí doby 30 dnů po sobě jdoucích od doručení písemné zprávy zaměstnavatele podle § 62 odst. "
    evidence := .compilerNote "unbalanced parentheses in § 63 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 63 zákona č. 262/2006 Sb." }

noncomputable def f_d5ff68a72a3a : Fault :=
  { id := "f_d5ff68a72a3a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s77b, "2", some 6⟩
    words := "(2) Je-li zaměstnanec pracující na základě dohody o provedení práce nebo dohody o pracovní činnosti vyslán do jiného členského státu Evropské unie k výkonu práce v rámci nadnárodního poskytování služeb 91 ) , je zaměstnavatel dále povinen jej předem písemně informovat o"
    evidence := .parens (chars! "(2) Je-li zaměstnanec pracující na základě dohody o provedení práce nebo dohody o pracovní činnosti vyslán do jiného členského státu Evropské unie k výkonu práce v rámci nadnárodního poskytování služeb 91 ) , je zaměstnavatel dále povinen jej předem písemně informovat o")
    note := "Unbalanced parentheses in § 77b odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_06c86a8b6209 : Fault :=
  { id := "f_06c86a8b6209"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s77b, "2/c", some 9⟩
    words := "c) odkazu na oficiální celostátní internetovou adresu zřízenou hostitelským členským státem 118 ) ."
    evidence := .parens (chars! "c) odkazu na oficiální celostátní internetovou adresu zřízenou hostitelským členským státem 118 ) .")
    note := "Unbalanced parentheses in § 77b odst. 2 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_e057e8dfa6cf : Fault :=
  { id := "f_e057e8dfa6cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s83a, "1", some 0⟩
    words := "(1) Jen bylo-li to sjednáno v kolektivní smlouvě nebo stanoveno ve vnitřním předpisu u zaměstnavatele, u kterého nepůsobí odborová organizace, může délka pracovní doby zaměstnance "
    evidence := .compilerNote "unbalanced parentheses in § 83a odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 83a odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_b67b1343f6c8 : Fault :=
  { id := "f_b67b1343f6c8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s9, "", none⟩
    words := "§ 9 Za Českou republiku (dále jen „stát“) 6 ) v pracovněprávních vztazích jedná a práva a povinnosti z pracovněprávních vztahů vykonává organizační složka státu 7 ) , která jménem státu v základním pracovněprávním vztahu ( § 3 ) zaměstnance zaměstnává."
    evidence := .parens (chars! "§ 9 Za Českou republiku (dále jen „stát“) 6 ) v pracovněprávních vztazích jedná a práva a povinnosti z pracovněprávních vztahů vykonává organizační složka státu 7 ) , která jménem státu v základním pracovněprávním vztahu ( § 3 ) zaměstnance zaměstnává.")
    note := "Unbalanced parentheses in § 9 zákona č. 262/2006 Sb." }

noncomputable def f_bb4222887d96 : Fault :=
  { id := "f_bb4222887d96"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s90, "2/c/5", some 9⟩
    words := "5. v zařízeních sociálních služeb 22a ) ."
    evidence := .parens (chars! "5. v zařízeních sociálních služeb 22a ) .")
    note := "Unbalanced parentheses in § 90 odst. 2 písm. c) bod 5 zákona č. 262/2006 Sb." }

noncomputable def f_fb97903734e2 : Fault :=
  { id := "f_fb97903734e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S1.s91, "1", some 0⟩
    words := "(1) Dny pracovního klidu jsou dny, na které připadá nepřetržitý odpočinek zaměstnance v týdnu, a svátky 23 ) ."
    evidence := .parens (chars! "(1) Dny pracovního klidu jsou dny, na které připadá nepřetržitý odpočinek zaměstnance v týdnu, a svátky 23 ) .")
    note := "Unbalanced parentheses in § 91 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_36c801e1e0bc : Fault :=
  { id := "f_36c801e1e0bc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s171, "1", some 0⟩
    words := "(1) Nedoplatek je povinen uhradit také ručitel, pokud mu zákon 16 ) povinnost ručení ukládá a pokud mu správce daně ve výzvě sdělí stanovenou daň, za kterou ručí, a současně jej vyzve k úhradě nedoplatku ve stanovené lhůtě; kopie rozhodnutí o stanovení daně je přílohou této výzvy."
    evidence := .parens (chars! "(1) Nedoplatek je povinen uhradit také ručitel, pokud mu zákon 16 ) povinnost ručení ukládá a pokud mu správce daně ve výzvě sdělí stanovenou daň, za kterou ručí, a současně jej vyzve k úhradě nedoplatku ve stanovené lhůtě; kopie rozhodnutí o stanovení daně je přílohou této výzvy.")
    note := "Unbalanced parentheses in § 171 odst. 1 zákona č. 280/2009 Sb." }

noncomputable def f_ed7b5ebd99ee : Fault :=
  { id := "f_ed7b5ebd99ee"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s196, "1/e", some 5⟩
    words := "e) tomu, kdo přistoupil do daňové exekuce jako oprávněný z exekuce přerušené podle jiného právního předpisu 17 ) ."
    evidence := .parens (chars! "e) tomu, kdo přistoupil do daňové exekuce jako oprávněný z exekuce přerušené podle jiného právního předpisu 17 ) .")
    note := "Unbalanced parentheses in § 196 odst. 1 písm. e) zákona č. 280/2009 Sb." }

noncomputable def f_e6417c5b6a4b : Fault :=
  { id := "f_e6417c5b6a4b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s201, "a", some 0⟩
    words := "a) daňový exekutor, licitátor a další úřední osoby správce daně, který dražbu nařídil, dlužník a manžel dlužníka nebo jejich zástupci a dále ti, jimž jiný právní předpis 18 ) brání v nabytí věci, která je předmětem dražby,"
    evidence := .parens (chars! "a) daňový exekutor, licitátor a další úřední osoby správce daně, který dražbu nařídil, dlužník a manžel dlužníka nebo jejich zástupci a dále ti, jimž jiný právní předpis 18 ) brání v nabytí věci, která je předmětem dražby,")
    note := "Unbalanced parentheses in § 201 písm. a) zákona č. 280/2009 Sb." }

noncomputable def f_be2cde1f74c5 : Fault :=
  { id := "f_be2cde1f74c5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s205, "1", some 0⟩
    words := "(1) Pokud správce daně zjistí, že jsou pro dlužníka zaknihované a imobilizované cenné papíry evidovány u osoby oprávněné k evidenci investičních nástrojů 19 ) , určí tyto cenné papíry v exekučním příkazu , který se doručí dlužníkovi a osobě oprávněné k evidenci investičních nástrojů."
    evidence := .parens (chars! "(1) Pokud správce daně zjistí, že jsou pro dlužníka zaknihované a imobilizované cenné papíry evidovány u osoby oprávněné k evidenci investičních nástrojů 19 ) , určí tyto cenné papíry v exekučním příkazu , který se doručí dlužníkovi a osobě oprávněné k evidenci investičních nástrojů.")
    note := "Unbalanced parentheses in § 205 odst. 1 zákona č. 280/2009 Sb." }

noncomputable def f_3fa52531e114 : Fault :=
  { id := "f_3fa52531e114"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s209, "2", some 1⟩
    words := "(2) Ke zjištění ceny kulturních památek a národních kulturních památek 20 ) , sbírek muzejní povahy a sbírkových předmětů, které jsou jejich součástmi 21 ) , a předmětů kulturní hodnoty 22 ) , ustanoví správce daně vždy znalce."
    evidence := .parens (chars! "(2) Ke zjištění ceny kulturních památek a národních kulturních památek 20 ) , sbírek muzejní povahy a sbírkových předmětů, které jsou jejich součástmi 21 ) , a předmětů kulturní hodnoty 22 ) , ustanoví správce daně vždy znalce.")
    note := "Unbalanced parentheses in § 209 odst. 2 zákona č. 280/2009 Sb." }

noncomputable def f_856ae0ce4014 : Fault :=
  { id := "f_856ae0ce4014"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s23, "2", some 1⟩
    words := "(2) Neprokáže-li osoba zúčastněná na správě daní na vyzvání úřední osoby svoji totožnost, může správce daně požádat o zjištění její totožnosti příslušný bezpečnostní sbor 2 ) a k dalšímu úkonu při správě daní ji nepřipustit do doby zjištění její totožnosti."
    evidence := .parens (chars! "(2) Neprokáže-li osoba zúčastněná na správě daní na vyzvání úřední osoby svoji totožnost, může správce daně požádat o zjištění její totožnosti příslušný bezpečnostní sbor 2 ) a k dalšímu úkonu při správě daní ji nepřipustit do doby zjištění její totožnosti.")
    note := "Unbalanced parentheses in § 23 odst. 2 zákona č. 280/2009 Sb." }

noncomputable def f_a3f45228e434 : Fault :=
  { id := "f_a3f45228e434"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s24, "2", some 1⟩
    words := "(2) Jménem právnické osoby je oprávněn při správě daní jednat její statutární orgán, nebo ten, kdo prokáže, že je oprávněn jejím jménem podle jiného právního předpisu jednat 3 ) ."
    evidence := .parens (chars! "(2) Jménem právnické osoby je oprávněn při správě daní jednat její statutární orgán, nebo ten, kdo prokáže, že je oprávněn jejím jménem podle jiného právního předpisu jednat 3 ) .")
    note := "Unbalanced parentheses in § 24 odst. 2 zákona č. 280/2009 Sb." }

noncomputable def f_cd18fabb778c : Fault :=
  { id := "f_cd18fabb778c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s255, "4", some 3⟩
    words := "(4) V případě uvedeném v odstavci 3 lze souhlas zástupce příslušné komory nahradit na návrh správce daně rozhodnutím soudu podle jiného právního předpisu 28 ) ."
    evidence := .parens (chars! "(4) V případě uvedeném v odstavci 3 lze souhlas zástupce příslušné komory nahradit na návrh správce daně rozhodnutím soudu podle jiného právního předpisu 28 ) .")
    note := "Unbalanced parentheses in § 255 odst. 4 zákona č. 280/2009 Sb." }

noncomputable def f_894382bc89d1 : Fault :=
  { id := "f_894382bc89d1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s257, "1", some 0⟩
    words := "(1) Pokud správce daně spravuje daně, jejichž výnos náleží do jiného veřejného rozpočtu, než náleží účty, které spravuje, převede jejich výnos v souladu s rozpočtovým určením a ve lhůtách stanovených zákonem 29 ) ."
    evidence := .parens (chars! "(1) Pokud správce daně spravuje daně, jejichž výnos náleží do jiného veřejného rozpočtu, než náleží účty, které spravuje, převede jejich výnos v souladu s rozpočtovým určením a ve lhůtách stanovených zákonem 29 ) .")
    note := "Unbalanced parentheses in § 257 odst. 1 zákona č. 280/2009 Sb." }

noncomputable def f_47dbb101f58c : Fault :=
  { id := "f_47dbb101f58c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s35, "1/d", some 4⟩
    words := "d) podána datová zpráva do datové schránky 5 ) věcně a místně příslušného správce daně."
    evidence := .parens (chars! "d) podána datová zpráva do datové schránky 5 ) věcně a místně příslušného správce daně.")
    note := "Unbalanced parentheses in § 35 odst. 1 písm. d) zákona č. 280/2009 Sb." }

noncomputable def f_1b1606a97242 : Fault :=
  { id := "f_1b1606a97242"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s39, "3", some 7⟩
    words := "(3) Prostřednictvím provozovatele poštovních služeb lze písemnost doručovat, jen jestliže podle uzavřené poštovní smlouvy 6 ) vznikne provozovateli poštovních služeb povinnost doda"
    evidence := .compilerNote "unbalanced parentheses in § 39 odst. 3 zákona č. 280/2009 Sb."
    note := "Unbalanced parentheses in § 39 odst. 3 zákona č. 280/2009 Sb." }

noncomputable def f_1a12d3f3fe48 : Fault :=
  { id := "f_1a12d3f3fe48"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s42, "", none⟩
    words := "§ 42 Doručování prostřednictvím datové schránky Osobě, která má zpřístupněnu datovou schránku, se doručuje elektronicky podle jiného právního předpisu 5 ) ."
    evidence := .parens (chars! "§ 42 Doručování prostřednictvím datové schránky Osobě, která má zpřístupněnu datovou schránku, se doručuje elektronicky podle jiného právního předpisu 5 ) .")
    note := "Unbalanced parentheses in § 42 zákona č. 280/2009 Sb." }

noncomputable def f_99a5b927177a : Fault :=
  { id := "f_99a5b927177a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s53, "3", some 24⟩
    words := "(3) Správce daně má oznamovací povinnost podle zákona 7 ) , pokud při své činnosti zjistí skutečnosti nasvědčující tomu, že byl spáchán některý z trestných činů uvedených v odstavci 2."
    evidence := .parens (chars! "(3) Správce daně má oznamovací povinnost podle zákona 7 ) , pokud při své činnosti zjistí skutečnosti nasvědčující tomu, že byl spáchán některý z trestných činů uvedených v odstavci 2.")
    note := "Unbalanced parentheses in § 53 odst. 3 zákona č. 280/2009 Sb." }

noncomputable def f_b6bec2369ef8 : Fault :=
  { id := "f_b6bec2369ef8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s57a, "1", some 0⟩
    words := "(1) Povinná osoba podle zákona o některých opatřeních proti legalizaci výnosů z trestné činnosti a financování terorismu , a to i v případě, že se jedná o osobu podle § 57 , je povinna na vyžádání správce daně poskytnout tyto údaje nebo dokumenty 30 ) :"
    evidence := .parens (chars! "(1) Povinná osoba podle zákona o některých opatřeních proti legalizaci výnosů z trestné činnosti a financování terorismu , a to i v případě, že se jedná o osobu podle § 57 , je povinna na vyžádání správce daně poskytnout tyto údaje nebo dokumenty 30 ) :")
    note := "Unbalanced parentheses in § 57a odst. 1 zákona č. 280/2009 Sb." }

noncomputable def f_fea9411d1bcc : Fault :=
  { id := "f_fea9411d1bcc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s59, "1", some 0⟩
    words := "(1) Nejvyšší kontrolní úřad a další kontrolní orgány 9 ) předávají i bez vyžádání příslušným správcům daně údaje uvedené v kontrolních protokolech, které mají vztah ke správě daní."
    evidence := .parens (chars! "(1) Nejvyšší kontrolní úřad a další kontrolní orgány 9 ) předávají i bez vyžádání příslušným správcům daně údaje uvedené v kontrolních protokolech, které mají vztah ke správě daní.")
    note := "Unbalanced parentheses in § 59 odst. 1 zákona č. 280/2009 Sb." }

noncomputable def f_c77fc5b3f722 : Fault :=
  { id := "f_c77fc5b3f722"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s72, "6", some 17⟩
    words := "(6) Má-li daňový subjekt nebo jeho zástupce zpřístupněnu datovou schránku, která se zřizuje ze zákona, nebo zákonem uloženou povinnost mít účetní závěrku ověřenou auditorem, je pov"
    evidence := .compilerNote "unbalanced parentheses in § 72 odst. 6 zákona č. 280/2009 Sb."
    note := "Unbalanced parentheses in § 72 odst. 6 zákona č. 280/2009 Sb." }

noncomputable def f_090c7144241c : Fault :=
  { id := "f_090c7144241c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s76, "3", some 2⟩
    words := "(3) Každý, kdo neovládá jazyk, jímž se vede jednání, má právo na tlumočníka 10 ) zapsaného v seznamu tlumočníků, kterého si obstará na své náklady."
    evidence := .parens (chars! "(3) Každý, kdo neovládá jazyk, jímž se vede jednání, má právo na tlumočníka 10 ) zapsaného v seznamu tlumočníků, kterého si obstará na své náklady.")
    note := "Unbalanced parentheses in § 76 odst. 3 zákona č. 280/2009 Sb." }

noncomputable def f_c91a7a68a1bf : Fault :=
  { id := "f_c91a7a68a1bf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s76, "4", some 3⟩
    words := "(4) Občan České republiky příslušející k národnostní menšině, která tradičně a dlouhodobě žije na území České republiky 11 ) , má před správcem daně právo činit podání a jednat v j"
    evidence := .compilerNote "unbalanced parentheses in § 76 odst. 4 zákona č. 280/2009 Sb."
    note := "Unbalanced parentheses in § 76 odst. 4 zákona č. 280/2009 Sb." }

noncomputable def f_5c6b14a5770e : Fault :=
  { id := "f_5c6b14a5770e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S0.s76, "5", some 4⟩
    words := "(5) Osobě neslyšící ustanoví správce daně na své náklady tlumočníka znakové řeči podle jiného právního předpisu 12 ) . Osobě neslyšící, která neovládá znakovou řeč, ustanoví správc"
    evidence := .compilerNote "unbalanced parentheses in § 76 odst. 5 zákona č. 280/2009 Sb."
    note := "Unbalanced parentheses in § 76 odst. 5 zákona č. 280/2009 Sb." }

noncomputable def f_002a72d1d4df : Fault :=
  { id := "f_002a72d1d4df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_280.S1.s96, "3", some 2⟩
    words := "(3) Jako svědek nesmí být vyslechnut ten, kdo by porušil povinnosti spojené s utajováním informací podle jiného právního předpisu 13 ) , nebo zákonem uloženou nebo uznanou povinnost mlčenlivosti 14 ) , ledaže by byl této povinnosti zproštěn příslušným orgánem nebo tím, v jehož zájmu tuto povinnost má."
    evidence := .parens (chars! "(3) Jako svědek nesmí být vyslechnut ten, kdo by porušil povinnosti spojené s utajováním informací podle jiného právního předpisu 13 ) , nebo zákonem uloženou nebo uznanou povinnost mlčenlivosti 14 ) , ledaže by byl této povinnosti zproštěn příslušným orgánem nebo tím, v jehož zájmu tuto povinnost má.")
    note := "Unbalanced parentheses in § 96 odst. 3 zákona č. 280/2009 Sb." }

noncomputable def f_c39598cd3dd7 : Fault :=
  { id := "f_c39598cd3dd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2009_40.S1.s419a, "", none⟩
    words := "§ 419a Implementace práva Evropské unie Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) ."
    evidence := .parens (chars! "§ 419a Implementace práva Evropské unie Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) .")
    note := "Unbalanced parentheses in § 419a zákona č. 40/2009 Sb." }

noncomputable def f_3fbcc180337f : Fault :=
  { id := "f_3fbcc180337f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_89.S5.s2544a, "", none⟩
    words := "§ 2544a Právem zákazníka na náhradu škody a na poskytnutí slevy nejsou dotčena jeho práva jako cestujícího podle přímo použitelných předpisů Evropské unie 2 ) a podle mezinárodních"
    evidence := .compilerNote "unbalanced parentheses in § 2544a zákona č. 89/2012 Sb."
    note := "Unbalanced parentheses in § 2544a zákona č. 89/2012 Sb." }

noncomputable def f_e2ae20fdbe8b : Fault :=
  { id := "f_e2ae20fdbe8b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_89.S7.s3015, "", none⟩
    words := "§ 3015 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) ."
    evidence := .parens (chars! "§ 3015 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) .")
    note := "Unbalanced parentheses in § 3015 zákona č. 89/2012 Sb." }

noncomputable def f_c3baa437fab0 : Fault :=
  { id := "f_c3baa437fab0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_90.S2.s70b, "3", some 11⟩
    words := "(3) Údaje podle odstavce 1 písm. c) až i ) o zaniklé překážce výkonu funkce jsou v evidenci vyloučených osob uchovávány 10 let ode dne zapsaného jako den zániku překážky výkonu funkce."
    evidence := .parens (chars! "(3) Údaje podle odstavce 1 písm. c) až i ) o zaniklé překážce výkonu funkce jsou v evidenci vyloučených osob uchovávány 10 let ode dne zapsaného jako den zániku překážky výkonu funkce.")
    note := "Unbalanced parentheses in § 70b odst. 3 zákona č. 90/2012 Sb." }

noncomputable def f_8d10c8ef9f50 : Fault :=
  { id := "f_8d10c8ef9f50"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_90.S2.s70d, "3", some 8⟩
    words := "(3) Údaj o tom, zda je u osoby zapsána trvající překážka výkonu funkce, Ministerstvo spravedlnosti zpřístupní také orgánu jiného členského státu Evropské unie nebo Evropského hospo"
    evidence := .compilerNote "unbalanced parentheses in § 70d odst. 3 zákona č. 90/2012 Sb."
    note := "Unbalanced parentheses in § 70d odst. 3 zákona č. 90/2012 Sb." }

noncomputable def f_86a589b36b31 : Fault :=
  { id := "f_86a589b36b31"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_90.S2.s70e, "2", some 3⟩
    words := "(2) Žádost podle odstavce 1 lze podat pouze v elektronické podobě na formuláři, který Ministerstvo spravedlnosti uveřejní na svých internetových stránkách. Žádost musí být podepsána způsobem, se kterým jiný právní předpis spojuje účinky vlastnoručního podpisu 4 ) ."
    evidence := .parens (chars! "(2) Žádost podle odstavce 1 lze podat pouze v elektronické podobě na formuláři, který Ministerstvo spravedlnosti uveřejní na svých internetových stránkách. Žádost musí být podepsána způsobem, se kterým jiný právní předpis spojuje účinky vlastnoručního podpisu 4 ) .")
    note := "Unbalanced parentheses in § 70e odst. 2 zákona č. 90/2012 Sb." }

noncomputable def f_5730579b070e : Fault :=
  { id := "f_5730579b070e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_90.S2.s774, "", none⟩
    words := "§ 774 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) ."
    evidence := .parens (chars! "§ 774 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) .")
    note := "Unbalanced parentheses in § 774 zákona č. 90/2012 Sb." }

noncomputable def f_7cfe612df51d : Fault :=
  { id := "f_7cfe612df51d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2012_90.S2.s82, "5", some 9⟩
    words := "(5) Ve zprávě o vztazích se neuvádí informace, které podléhají ochraně nebo utajení podle jiného právního předpisu 2 ) . V takovém případě musí zpráva obsahovat sdělení, že je neúplná a z jakého důvodu se jinak vyžadované informace neuvádějí."
    evidence := .parens (chars! "(5) Ve zprávě o vztazích se neuvádí informace, které podléhají ochraně nebo utajení podle jiného právního předpisu 2 ) . V takovém případě musí zpráva obsahovat sdělení, že je neúplná a z jakého důvodu se jinak vyžadované informace neuvádějí.")
    note := "Unbalanced parentheses in § 82 odst. 5 zákona č. 90/2012 Sb." }

noncomputable def f_d55265185d02 : Fault :=
  { id := "f_d55265185d02"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s1, "", none⟩
    words := "§ 1 Předmět úpravy Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) , zároveň navazuje na přímo použitelný předpis Evropské unie 2 ) a k naplnění práva každého na ochranu soukromí upravuje práva a povinnosti při zpracování osobních údajů."
    evidence := .parens (chars! "§ 1 Předmět úpravy Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) , zároveň navazuje na přímo použitelný předpis Evropské unie 2 ) a k naplnění práva každého na ochranu soukromí upravuje práva a povinnosti při zpracování osobních údajů.")
    note := "Unbalanced parentheses in § 1 zákona č. 110/2019 Sb." }

noncomputable def f_973146a33728 : Fault :=
  { id := "f_973146a33728"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s15, "", none⟩
    words := "§ 15 Akreditace subjektů pro vydávání osvědčení Osoby oprávněné k vydávání osvědčení o ochraně osobních údajů jsou akreditovány osobou pověřenou k výkonu působnosti akreditačního orgánu podle zákona upravujícího akreditaci subjektů posuzování shody 3 ) ."
    evidence := .parens (chars! "§ 15 Akreditace subjektů pro vydávání osvědčení Osoby oprávněné k vydávání osvědčení o ochraně osobních údajů jsou akreditovány osobou pověřenou k výkonu působnosti akreditačního orgánu podle zákona upravujícího akreditaci subjektů posuzování shody 3 ) .")
    note := "Unbalanced parentheses in § 15 zákona č. 110/2019 Sb." }

noncomputable def f_20193daa4e15 : Fault :=
  { id := "f_20193daa4e15"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s2, "a", some 0⟩
    words := "a) zpracování osobních údajů podle nařízení Evropského parlamentu a Rady (EU) 2016/679 2 ) ,"
    evidence := .parens (chars! "a) zpracování osobních údajů podle nařízení Evropského parlamentu a Rady (EU) 2016/679 2 ) ,")
    note := "Unbalanced parentheses in § 2 písm. a) zákona č. 110/2019 Sb." }

noncomputable def f_fbe501b0851c : Fault :=
  { id := "f_fbe501b0851c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s20, "1", some 0⟩
    words := "(1) V případě uplatnění práv na výmaz nebo na opravu osobních údajů, které jsou zpracovávány pro účely uvedené v § 17 odst. 1 , se postupuje podle jiných právních předpisů 4 ) ."
    evidence := .parens (chars! "(1) V případě uplatnění práv na výmaz nebo na opravu osobních údajů, které jsou zpracovávány pro účely uvedené v § 17 odst. 1 , se postupuje podle jiných právních předpisů 4 ) .")
    note := "Unbalanced parentheses in § 20 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_5dc82fc60a84 : Fault :=
  { id := "f_5dc82fc60a84"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s24, "1", some 0⟩
    words := "(1) Nestanoví-li zákon jinak, ustanovení této hlavy se použijí při zpracování osobních údajů, které je nezbytné pro plnění úkolu a výkon veřejné moci spravujícího orgánu stanovenýc"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 1 zákona č. 110/2019 Sb."
    note := "Unbalanced parentheses in § 24 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_9791f129e8e7 : Fault :=
  { id := "f_9791f129e8e7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s29, "2", some 1⟩
    words := "(2) Spravující orgán na žádost subjektu údajů provede výmaz osobních údajů vztahujících se k jeho osobě, pokud spravující orgán porušil zásady zpracování osobních údajů podle § 25 "
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 2 zákona č. 110/2019 Sb."
    note := "Unbalanced parentheses in § 29 odst. 2 zákona č. 110/2019 Sb." }

noncomputable def f_ee69117a18fe : Fault :=
  { id := "f_ee69117a18fe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s39b, "1/a", some 1⟩
    words := "a) u kterých jsou v okamžiku zařazení do referenční databáze splněny všechny podmínky pro omezení osobní svobody podle právních předpisů upravujících trestní řízení 11 ) , pokud jsou"
    evidence := .parens (chars! "a) u kterých jsou v okamžiku zařazení do referenční databáze splněny všechny podmínky pro omezení osobní svobody podle právních předpisů upravujících trestní řízení 11 ) , pokud jsou")
    note := "Unbalanced parentheses in § 39b odst. 1 písm. a) zákona č. 110/2019 Sb." }

noncomputable def f_145f7e8eaeb3 : Fault :=
  { id := "f_145f7e8eaeb3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s43, "1", some 0⟩
    words := "(1) Ustanovení této hlavy se použijí při zpracování osobních údajů k zajišťování obranných a bezpečnostních zájmů České republiky, pokud jiný právní předpis 6 ) nestanoví jinak."
    evidence := .parens (chars! "(1) Ustanovení této hlavy se použijí při zpracování osobních údajů k zajišťování obranných a bezpečnostních zájmů České republiky, pokud jiný právní předpis 6 ) nestanoví jinak.")
    note := "Unbalanced parentheses in § 43 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_f2a0dc4b17ee : Fault :=
  { id := "f_f2a0dc4b17ee"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s45, "", none⟩
    words := "§ 45 Jestliže zpracovatel zjistí, že správce porušuje povinnosti stanovené tímto zákonem nebo jiným právním předpisem 6 ) , je povinen jej na to neprodleně upozornit a ukončit zpracování osobních údajů. Pokud tak neučiní, odpovídá za škodu společně a nerozdílně se správcem."
    evidence := .parens (chars! "§ 45 Jestliže zpracovatel zjistí, že správce porušuje povinnosti stanovené tímto zákonem nebo jiným právním předpisem 6 ) , je povinen jej na to neprodleně upozornit a ukončit zpracování osobních údajů. Pokud tak neučiní, odpovídá za škodu společně a nerozdílně se správcem.")
    note := "Unbalanced parentheses in § 45 zákona č. 110/2019 Sb." }

noncomputable def f_e683bb511398 : Fault :=
  { id := "f_e683bb511398"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s50, "1", some 0⟩
    words := "(1) Úřad je ústředním správním úřadem pro oblast ochrany osobních údajů v rozsahu stanoveném tímto zákonem, jinými právními předpisy 5 ) , mezinárodními smlouvami, které jsou součástí právního řádu, a přímo použitelnými předpisy Evropské unie."
    evidence := .parens (chars! "(1) Úřad je ústředním správním úřadem pro oblast ochrany osobních údajů v rozsahu stanoveném tímto zákonem, jinými právními předpisy 5 ) , mezinárodními smlouvami, které jsou součástí právního řádu, a přímo použitelnými předpisy Evropské unie.")
    note := "Unbalanced parentheses in § 50 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_09fbeecc00c2 : Fault :=
  { id := "f_09fbeecc00c2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s52, "3/c", some 5⟩
    words := "c) je bezúhonný, splňuje podmínky stanovené jiným právním předpisem 7 ) a jeho znalosti, zkušenosti a morální vlastnosti jsou předpokladem, že bude svoji funkci řádně zastávat, a"
    evidence := .parens (chars! "c) je bezúhonný, splňuje podmínky stanovené jiným právním předpisem 7 ) a jeho znalosti, zkušenosti a morální vlastnosti jsou předpokladem, že bude svoji funkci řádně zastávat, a")
    note := "Unbalanced parentheses in § 52 odst. 3 písm. c) zákona č. 110/2019 Sb." }

noncomputable def f_26ec547a4e35 : Fault :=
  { id := "f_26ec547a4e35"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s54, "4", some 22⟩
    words := "(4) Dozor nad zpracováním osobních údajů, které provádějí soudy nebo státní zastupitelství podle hlavy III tohoto zákona nebo zpravodajské služby, stanoví jiný právní předpis 8 ) ."
    evidence := .parens (chars! "(4) Dozor nad zpracováním osobních údajů, které provádějí soudy nebo státní zastupitelství podle hlavy III tohoto zákona nebo zpravodajské služby, stanoví jiný právní předpis 8 ) .")
    note := "Unbalanced parentheses in § 54 odst. 4 zákona č. 110/2019 Sb." }

noncomputable def f_bd32734666ab : Fault :=
  { id := "f_bd32734666ab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s58, "1", some 0⟩
    words := "(1) Úřad je oprávněn seznamovat se se všemi informacemi nezbytnými pro plnění konkrétního úkolu. To platí i pro informace chráněné povinností mlčenlivosti podle jiného právního předpisu, nestanoví-li jiný právní předpis 9 ) pro přístup Úřadu k takovým údajům jiné podmínky."
    evidence := .parens (chars! "(1) Úřad je oprávněn seznamovat se se všemi informacemi nezbytnými pro plnění konkrétního úkolu. To platí i pro informace chráněné povinností mlčenlivosti podle jiného právního předpisu, nestanoví-li jiný právní předpis 9 ) pro přístup Úřadu k takovým údajům jiné podmínky.")
    note := "Unbalanced parentheses in § 58 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_631e8cd465e6 : Fault :=
  { id := "f_631e8cd465e6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s61, "1", some 0⟩
    words := "(1) Fyzická osoba, právnická osoba nebo podnikající fyzická osoba se dopustí přestupku tím, že poruší zákaz zveřejnění osobních údajů stanovený jiným právním předpisem 10 ) ."
    evidence := .parens (chars! "(1) Fyzická osoba, právnická osoba nebo podnikající fyzická osoba se dopustí přestupku tím, že poruší zákaz zveřejnění osobních údajů stanovený jiným právním předpisem 10 ) .")
    note := "Unbalanced parentheses in § 61 odst. 1 zákona č. 110/2019 Sb." }

noncomputable def f_0e8f68b17d10 : Fault :=
  { id := "f_0e8f68b17d10"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "1/s", some 19⟩
    words := "s) poruší omezení zpracování zvláštních kategorií osobních údajů podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "s) poruší omezení zpracování zvláštních kategorií osobních údajů podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 1 písm. s) zákona č. 110/2019 Sb." }

noncomputable def f_1b7933096efe : Fault :=
  { id := "f_1b7933096efe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "1/t", some 20⟩
    words := "t) poruší povinnost jmenovat pověřence podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "t) poruší povinnost jmenovat pověřence podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 1 písm. t) zákona č. 110/2019 Sb." }

noncomputable def f_b20850b38895 : Fault :=
  { id := "f_b20850b38895"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "1/u", some 21⟩
    words := "u) poruší povinnost informovat o nesprávném předání nebo o předání nepřesných osobních údajů podle § 32 odst. 5 nebo podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "u) poruší povinnost informovat o nesprávném předání nebo o předání nepřesných osobních údajů podle § 32 odst. 5 nebo podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 1 písm. u) zákona č. 110/2019 Sb." }

noncomputable def f_944ffa92b432 : Fault :=
  { id := "f_944ffa92b432"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "1/v", some 22⟩
    words := "v) poruší některou z podmínek podle jiného právního předpisu 5 ) pro předání osobních údajů do mezinárodní organizace nebo státu, který neuplatňuje právní předpisy k provedení směrnice Evropského parlamentu a Rady (EU) 2016/680 , nebo"
    evidence := .parens (chars! "v) poruší některou z podmínek podle jiného právního předpisu 5 ) pro předání osobních údajů do mezinárodní organizace nebo státu, který neuplatňuje právní předpisy k provedení směrnice Evropského parlamentu a Rady (EU) 2016/680 , nebo")
    note := "Unbalanced parentheses in § 63 odst. 1 písm. v) zákona č. 110/2019 Sb." }

noncomputable def f_f705f27d8106 : Fault :=
  { id := "f_f705f27d8106"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "1/w", some 23⟩
    words := "w) poruší povinnost prověřovat potřebnost dalšího zpracování nebo vymazat osobní údaje podle jiného právního předpisu 5 ) ."
    evidence := .parens (chars! "w) poruší povinnost prověřovat potřebnost dalšího zpracování nebo vymazat osobní údaje podle jiného právního předpisu 5 ) .")
    note := "Unbalanced parentheses in § 63 odst. 1 písm. w) zákona č. 110/2019 Sb." }

noncomputable def f_7ac09e3ce0fb : Fault :=
  { id := "f_7ac09e3ce0fb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "3/i", some 39⟩
    words := "i) poruší omezení zpracování zvláštních kategorií osobních údajů podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "i) poruší omezení zpracování zvláštních kategorií osobních údajů podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 3 písm. i) zákona č. 110/2019 Sb." }

noncomputable def f_7c397bb4ff8c : Fault :=
  { id := "f_7c397bb4ff8c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "3/j", some 40⟩
    words := "j) poruší povinnost jmenovat pověřence podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "j) poruší povinnost jmenovat pověřence podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 3 písm. j) zákona č. 110/2019 Sb." }

theorem ok0 : [f_7ac4d42e20ba, f_ad1e0bd0a51f, f_aae1adf0a038, f_ad2021a207e2, f_cc5b648c1f35, f_59cf751aed27, f_3e41688e55c5, f_f58e43def7b0, f_7966f9730057, f_876b8bd3aeda].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_09ce45ff9074, f_fba7ae78ee94, f_eaa998f2f720, f_7a9c6082cd6f, f_8eb3c8f73082, f_768eb12db00f, f_12197f9259ed, f_50c509c386e8, f_5f8ad29bc3b0, f_d2a4a099a9f1].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_f2232e905641, f_88007f99c209, f_cdc5b73b3345, f_5e242ba0c15c, f_cd1f25c20130, f_433450f1885d, f_712a740bba8d, f_28c835d7fe00, f_a3c2097691ab, f_c0917e1d12b7].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_9b4ffd197472, f_65f2b331140b, f_a2627bfa58a3, f_1c43a5e361f8, f_f571f000de5d, f_80f8551fa98a, f_f5db3615a34e, f_a205f506e93b, f_b6a3e68bd5ca, f_d26b3247236d].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_398d2a11c6c6, f_1aea33d611df, f_5f5650fae769, f_090908ebc814, f_245220db5c13, f_d5ff68a72a3a, f_06c86a8b6209, f_e057e8dfa6cf, f_b67b1343f6c8, f_bb4222887d96].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_fb97903734e2, f_36c801e1e0bc, f_ed7b5ebd99ee, f_e6417c5b6a4b, f_be2cde1f74c5, f_3fa52531e114, f_856ae0ce4014, f_a3f45228e434, f_cd18fabb778c, f_894382bc89d1].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_47dbb101f58c, f_1b1606a97242, f_1a12d3f3fe48, f_99a5b927177a, f_b6bec2369ef8, f_fea9411d1bcc, f_c77fc5b3f722, f_090c7144241c, f_c91a7a68a1bf, f_5c6b14a5770e].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_002a72d1d4df, f_c39598cd3dd7, f_3fbcc180337f, f_e2ae20fdbe8b, f_c3baa437fab0, f_8d10c8ef9f50, f_86a589b36b31, f_5730579b070e, f_7cfe612df51d, f_d55265185d02].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_973146a33728, f_20193daa4e15, f_fbe501b0851c, f_5dc82fc60a84, f_9791f129e8e7, f_ee69117a18fe, f_145f7e8eaeb3, f_f2a0dc4b17ee, f_e683bb511398, f_09fbeecc00c2].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_26ec547a4e35, f_bd32734666ab, f_631e8cd465e6, f_0e8f68b17d10, f_1b7933096efe, f_b20850b38895, f_944ffa92b432, f_f705f27d8106, f_7ac09e3ce0fb, f_7c397bb4ff8c].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_7ac4d42e20ba, f_ad1e0bd0a51f, f_aae1adf0a038, f_ad2021a207e2, f_cc5b648c1f35, f_59cf751aed27, f_3e41688e55c5, f_f58e43def7b0, f_7966f9730057, f_876b8bd3aeda, f_09ce45ff9074, f_fba7ae78ee94, f_eaa998f2f720, f_7a9c6082cd6f, f_8eb3c8f73082, f_768eb12db00f, f_12197f9259ed, f_50c509c386e8, f_5f8ad29bc3b0, f_d2a4a099a9f1, f_f2232e905641, f_88007f99c209, f_cdc5b73b3345, f_5e242ba0c15c, f_cd1f25c20130, f_433450f1885d, f_712a740bba8d, f_28c835d7fe00, f_a3c2097691ab, f_c0917e1d12b7, f_9b4ffd197472, f_65f2b331140b, f_a2627bfa58a3, f_1c43a5e361f8, f_f571f000de5d, f_80f8551fa98a, f_f5db3615a34e, f_a205f506e93b, f_b6a3e68bd5ca, f_d26b3247236d, f_398d2a11c6c6, f_1aea33d611df, f_5f5650fae769, f_090908ebc814, f_245220db5c13, f_d5ff68a72a3a, f_06c86a8b6209, f_e057e8dfa6cf, f_b67b1343f6c8, f_bb4222887d96, f_fb97903734e2, f_36c801e1e0bc, f_ed7b5ebd99ee, f_e6417c5b6a4b, f_be2cde1f74c5, f_3fa52531e114, f_856ae0ce4014, f_a3f45228e434, f_cd18fabb778c, f_894382bc89d1, f_47dbb101f58c, f_1b1606a97242, f_1a12d3f3fe48, f_99a5b927177a, f_b6bec2369ef8, f_fea9411d1bcc, f_c77fc5b3f722, f_090c7144241c, f_c91a7a68a1bf, f_5c6b14a5770e, f_002a72d1d4df, f_c39598cd3dd7, f_3fbcc180337f, f_e2ae20fdbe8b, f_c3baa437fab0, f_8d10c8ef9f50, f_86a589b36b31, f_5730579b070e, f_7cfe612df51d, f_d55265185d02, f_973146a33728, f_20193daa4e15, f_fbe501b0851c, f_5dc82fc60a84, f_9791f129e8e7, f_ee69117a18fe, f_145f7e8eaeb3, f_f2a0dc4b17ee, f_e683bb511398, f_09fbeecc00c2, f_26ec547a4e35, f_bd32734666ab, f_631e8cd465e6, f_0e8f68b17d10, f_1b7933096efe, f_b20850b38895, f_944ffa92b432, f_f705f27d8106, f_7ac09e3ce0fb, f_7c397bb4ff8c]

end CzLaw.Faults.Punctuation.F7
