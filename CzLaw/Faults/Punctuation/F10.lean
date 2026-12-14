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
import CzLaw.Acts.A2013_186.S0

namespace CzLaw.Faults.Punctuation.F10
open CzLaw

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

noncomputable def f_c841c2b3ecd7 : Fault :=
  { id := "f_c841c2b3ecd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "1", some 0⟩
    words := "(1) Státní občanství České republiky lze udělit, pokud má žadatel na území České republiky povolen trvalý pobyt 1 ) ke dni podání žádosti nepřetržitě"
    evidence := .parens (chars! "(1) Státní občanství České republiky lze udělit, pokud má žadatel na území České republiky povolen trvalý pobyt 1 ) ke dni podání žádosti nepřetržitě")
    note := "Unbalanced parentheses in § 14 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_3b29be770eba : Fault :=
  { id := "f_3b29be770eba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "3/b", some 8⟩
    words := "b) pokud se v České republice zdržuje po dobu kratší 10 let, ve státě, jehož je státním občanem, nejde-li o žadatele, kterému byla na území České republiky udělena mezinárodní ochr"
    evidence := .compilerNote "unbalanced parentheses in § 14 odst. 3 písm. b) zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 14 odst. 3 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_8dddb5acc62a : Fault :=
  { id := "f_8dddb5acc62a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "6", some 12⟩
    words := "(6) Státní občanství České republiky lze udělit žadateli, který v posledních 3 letech předcházejících dni podání žádosti neporušil závažným způsobem povinnosti vyplývající z jiných"
    evidence := .compilerNote "unbalanced parentheses in § 14 odst. 6 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 14 odst. 6 zákona č. 186/2013 Sb." }

noncomputable def f_f375e1c43247 : Fault :=
  { id := "f_f375e1c43247"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "7", some 13⟩
    words := "(7) Státní občanství České republiky lze udělit žadateli, který prokáže výši a zdroje svých příjmů, popřípadě splnění oznamovací povinnosti při přeshraničním převozu 5 ) nebo bezho"
    evidence := .compilerNote "unbalanced parentheses in § 14 odst. 7 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 14 odst. 7 zákona č. 186/2013 Sb." }

noncomputable def f_5a3d69c4b2c6 : Fault :=
  { id := "f_5a3d69c4b2c6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s14, "8", some 14⟩
    words := "(8) Státní občanství České republiky lze udělit žadateli, který prokáže, že jeho pobyt na území České republiky v posledních 3 letech předcházejících dni podání žádosti výrazně a b"
    evidence := .compilerNote "unbalanced parentheses in § 14 odst. 8 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 14 odst. 8 zákona č. 186/2013 Sb." }

noncomputable def f_be7799fd9aeb : Fault :=
  { id := "f_be7799fd9aeb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s15, "1/e", some 5⟩
    words := "e) jeho manžel nebo registrovaný partner 8 ) (dále jen „partner“), se kterým žije ve společné domácnosti, je státním občanem České republiky,"
    evidence := .parens (chars! "e) jeho manžel nebo registrovaný partner 8 ) (dále jen „partner“), se kterým žije ve společné domácnosti, je státním občanem České republiky,")
    note := "Unbalanced parentheses in § 15 odst. 1 písm. e) zákona č. 186/2013 Sb." }

noncomputable def f_e4a7e643100f : Fault :=
  { id := "f_e4a7e643100f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s15, "1/f", some 6⟩
    words := "f) má povolen trvalý pobyt na území České republiky z důvodů humanitárních, jiných důvodů hodných zvláštního zřetele, nebo pokud je jeho pobyt na území v zájmu České republiky 1 ) ,"
    evidence := .parens (chars! "f) má povolen trvalý pobyt na území České republiky z důvodů humanitárních, jiných důvodů hodných zvláštního zřetele, nebo pokud je jeho pobyt na území v zájmu České republiky 1 ) ,")
    note := "Unbalanced parentheses in § 15 odst. 1 písm. f) zákona č. 186/2013 Sb." }

noncomputable def f_2850013f4a64 : Fault :=
  { id := "f_2850013f4a64"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s15, "1/h", some 8⟩
    words := "h) je bezdomovcem nebo mu byla na území České republiky udělena mezinárodní ochrana formou azylu 4 ) , pokud platnost rozhodnutí o udělení této formy mezinárodní ochrany trvá."
    evidence := .parens (chars! "h) je bezdomovcem nebo mu byla na území České republiky udělena mezinárodní ochrana formou azylu 4 ) , pokud platnost rozhodnutí o udělení této formy mezinárodní ochrany trvá.")
    note := "Unbalanced parentheses in § 15 odst. 1 písm. h) zákona č. 186/2013 Sb." }

noncomputable def f_6e89c1b13d49 : Fault :=
  { id := "f_6e89c1b13d49"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s15, "2/a", some 10⟩
    words := "a) jeho manžel nebo partner 8 ) , se kterým žije ve společné domácnosti, je státním občanem České republiky, nebo"
    evidence := .parens (chars! "a) jeho manžel nebo partner 8 ) , se kterým žije ve společné domácnosti, je státním občanem České republiky, nebo")
    note := "Unbalanced parentheses in § 15 odst. 2 písm. a) zákona č. 186/2013 Sb." }

noncomputable def f_b26f643a71c8 : Fault :=
  { id := "f_b26f643a71c8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s15, "5", some 14⟩
    words := "(5) Splnění podmínky stanovené v § 14 odst. 8 může být prominuto z důvodů hodných zvláštního zřetele, jimiž je zejména skutečnost, že žadatel je bezdomovcem nebo mu byla udělena mezinárodní ochrana na území České republiky formou azylu nebo doplňkové ochrany 4 ) ."
    evidence := .parens (chars! "(5) Splnění podmínky stanovené v § 14 odst. 8 může být prominuto z důvodů hodných zvláštního zřetele, jimiž je zejména skutečnost, že žadatel je bezdomovcem nebo mu byla udělena mezinárodní ochrana na území České republiky formou azylu nebo doplňkové ochrany 4 ) .")
    note := "Unbalanced parentheses in § 15 odst. 5 zákona č. 186/2013 Sb." }

noncomputable def f_e831eb1945eb : Fault :=
  { id := "f_e831eb1945eb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s16, "1", some 0⟩
    words := "(1) Ministerstvo může udělit státní občanství České republiky žadateli, který má na území České republiky povolen trvalý pobyt 1 ) a udělení státního občanství České republiky by b"
    evidence := .compilerNote "unbalanced parentheses in § 16 odst. 1 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 16 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_8aa597dbe1a8 : Fault :=
  { id := "f_8aa597dbe1a8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s16, "2", some 1⟩
    words := "(2) Žadatel předloží doklad, který mu byl vystaven některým z ministerstev či jiným ústředním správním úřadem 9 ) , Kanceláří prezidenta republiky, veřejnou nebo státní vysokou ško"
    evidence := .compilerNote "unbalanced parentheses in § 16 odst. 2 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 16 odst. 2 zákona č. 186/2013 Sb." }

noncomputable def f_660aaaf79c97 : Fault :=
  { id := "f_660aaaf79c97"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s19, "b", some 1⟩
    words := "b) oddací list nebo doklad o vzniku registrovaného partnerství 8 ) (dále jen „partnerství“), pokud uzavřel manželství nebo vstoupil do partnerství,"
    evidence := .parens (chars! "b) oddací list nebo doklad o vzniku registrovaného partnerství 8 ) (dále jen „partnerství“), pokud uzavřel manželství nebo vstoupil do partnerství,")
    note := "Unbalanced parentheses in § 19 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_7f955b29d266 : Fault :=
  { id := "f_7f955b29d266"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s19, "d", some 3⟩
    words := "d) úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "d) úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 19 písm. d) zákona č. 186/2013 Sb." }

noncomputable def f_488554b3f060 : Fault :=
  { id := "f_488554b3f060"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s20, "2/b", some 5⟩
    words := "b) doklady, které prokazují příjmy manžela nebo partnera 8 ) , pokud je na jeho příjmy žadatel odkázán,"
    evidence := .parens (chars! "b) doklady, které prokazují příjmy manžela nebo partnera 8 ) , pokud je na jeho příjmy žadatel odkázán,")
    note := "Unbalanced parentheses in § 20 odst. 2 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_efd9de82c802 : Fault :=
  { id := "f_efd9de82c802"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s22, "2", some 1⟩
    words := "(2) Za účelem prokázání podmínky uvedené v § 14 odst. 3 písm. a) si ministerstvo vyžádá podle jiného právního předpisu 11 ) výpis z evidence Rejstříku trestů, jde-li o žadatele sta"
    evidence := .compilerNote "unbalanced parentheses in § 22 odst. 2 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 22 odst. 2 zákona č. 186/2013 Sb." }

noncomputable def f_80429c4e7d96 : Fault :=
  { id := "f_80429c4e7d96"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s28, "7", some 9⟩
    words := "(7) Po dobu řízení a za předpokladu, že otcovství státního občana České republiky bylo určeno, se považuje pobyt dítěte na území České republiky za trvalý pobyt 1 ) ."
    evidence := .parens (chars! "(7) Po dobu řízení a za předpokladu, že otcovství státního občana České republiky bylo určeno, se považuje pobyt dítěte na území České republiky za trvalý pobyt 1 ) .")
    note := "Unbalanced parentheses in § 28 odst. 7 zákona č. 186/2013 Sb." }

noncomputable def f_4ca29c01d391 : Fault :=
  { id := "f_4ca29c01d391"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s29, "1", some 0⟩
    words := "(1) Ministerstvo udělí státní občanství České republiky dítěti, které se narodí na území České republiky a nenabude narozením státní občanství ani jednoho z rodičů a alespoň jeden z rodičů má na území České republiky ke dni narození dítěte povolen pobyt 1 ) na dobu delší než 90 dnů."
    evidence := .parens (chars! "(1) Ministerstvo udělí státní občanství České republiky dítěti, které se narodí na území České republiky a nenabude narozením státní občanství ani jednoho z rodičů a alespoň jeden z rodičů má na území České republiky ke dni narození dítěte povolen pobyt 1 ) na dobu delší než 90 dnů.")
    note := "Unbalanced parentheses in § 29 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_c57ee682d8b2 : Fault :=
  { id := "f_c57ee682d8b2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s29, "4", some 3⟩
    words := "(4) Státní občanství České republiky podle odstavce 1 ministerstvo neudělí dítěti, které by se stalo bezdomovcem pouze v důsledku toho, že jeho rodič neučiní ve vztahu k příslušným"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 4 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 29 odst. 4 zákona č. 186/2013 Sb." }

noncomputable def f_e22d7b7ba959 : Fault :=
  { id := "f_e22d7b7ba959"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s31, "1", some 0⟩
    words := "(1) Prohlášením o nabytí státního občanství České republiky (dále jen „prohlášení“) může nabýt státní občanství České republiky fyzická osoba, která pozbyla české nebo českoslovens"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 1 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 31 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_7f664cded329 : Fault :=
  { id := "f_7f664cded329"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s31, "4/b", some 5⟩
    words := "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 31 odst. 4 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_c37959f67e86 : Fault :=
  { id := "f_c37959f67e86"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s32, "4/b", some 5⟩
    words := "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 32 odst. 4 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_2782d9e256fc : Fault :=
  { id := "f_2782d9e256fc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s33, "2/b", some 3⟩
    words := "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 33 odst. 2 písm. b) zákona č. 186/2013 Sb." }

theorem ok0 : [f_aae1adf0a038, f_ad2021a207e2, f_cc5b648c1f35, f_59cf751aed27, f_3e41688e55c5, f_f58e43def7b0, f_7966f9730057, f_876b8bd3aeda, f_09ce45ff9074, f_fba7ae78ee94].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_eaa998f2f720, f_7a9c6082cd6f, f_8eb3c8f73082, f_768eb12db00f, f_12197f9259ed, f_50c509c386e8, f_5f8ad29bc3b0, f_d2a4a099a9f1, f_f2232e905641, f_88007f99c209].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_cdc5b73b3345, f_5e242ba0c15c, f_cd1f25c20130, f_433450f1885d, f_712a740bba8d, f_28c835d7fe00, f_a3c2097691ab, f_c0917e1d12b7, f_9b4ffd197472, f_65f2b331140b].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_a2627bfa58a3, f_1c43a5e361f8, f_f571f000de5d, f_80f8551fa98a, f_f5db3615a34e, f_a205f506e93b, f_b6a3e68bd5ca, f_d26b3247236d, f_398d2a11c6c6, f_1aea33d611df].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_5f5650fae769, f_090908ebc814, f_245220db5c13, f_d5ff68a72a3a, f_06c86a8b6209, f_e057e8dfa6cf, f_b67b1343f6c8, f_bb4222887d96, f_fb97903734e2, f_36c801e1e0bc].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_ed7b5ebd99ee, f_e6417c5b6a4b, f_be2cde1f74c5, f_3fa52531e114, f_856ae0ce4014, f_a3f45228e434, f_cd18fabb778c, f_894382bc89d1, f_47dbb101f58c, f_1b1606a97242].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_1a12d3f3fe48, f_99a5b927177a, f_b6bec2369ef8, f_fea9411d1bcc, f_c77fc5b3f722, f_090c7144241c, f_c91a7a68a1bf, f_5c6b14a5770e, f_002a72d1d4df, f_c39598cd3dd7].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_3fbcc180337f, f_e2ae20fdbe8b, f_c3baa437fab0, f_8d10c8ef9f50, f_86a589b36b31, f_5730579b070e, f_7cfe612df51d, f_c841c2b3ecd7, f_3b29be770eba, f_8dddb5acc62a].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_f375e1c43247, f_5a3d69c4b2c6, f_be7799fd9aeb, f_e4a7e643100f, f_2850013f4a64, f_6e89c1b13d49, f_b26f643a71c8, f_e831eb1945eb, f_8aa597dbe1a8, f_660aaaf79c97].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_7f955b29d266, f_488554b3f060, f_efd9de82c802, f_80429c4e7d96, f_4ca29c01d391, f_c57ee682d8b2, f_e22d7b7ba959, f_7f664cded329, f_c37959f67e86, f_2782d9e256fc].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_aae1adf0a038, f_ad2021a207e2, f_cc5b648c1f35, f_59cf751aed27, f_3e41688e55c5, f_f58e43def7b0, f_7966f9730057, f_876b8bd3aeda, f_09ce45ff9074, f_fba7ae78ee94, f_eaa998f2f720, f_7a9c6082cd6f, f_8eb3c8f73082, f_768eb12db00f, f_12197f9259ed, f_50c509c386e8, f_5f8ad29bc3b0, f_d2a4a099a9f1, f_f2232e905641, f_88007f99c209, f_cdc5b73b3345, f_5e242ba0c15c, f_cd1f25c20130, f_433450f1885d, f_712a740bba8d, f_28c835d7fe00, f_a3c2097691ab, f_c0917e1d12b7, f_9b4ffd197472, f_65f2b331140b, f_a2627bfa58a3, f_1c43a5e361f8, f_f571f000de5d, f_80f8551fa98a, f_f5db3615a34e, f_a205f506e93b, f_b6a3e68bd5ca, f_d26b3247236d, f_398d2a11c6c6, f_1aea33d611df, f_5f5650fae769, f_090908ebc814, f_245220db5c13, f_d5ff68a72a3a, f_06c86a8b6209, f_e057e8dfa6cf, f_b67b1343f6c8, f_bb4222887d96, f_fb97903734e2, f_36c801e1e0bc, f_ed7b5ebd99ee, f_e6417c5b6a4b, f_be2cde1f74c5, f_3fa52531e114, f_856ae0ce4014, f_a3f45228e434, f_cd18fabb778c, f_894382bc89d1, f_47dbb101f58c, f_1b1606a97242, f_1a12d3f3fe48, f_99a5b927177a, f_b6bec2369ef8, f_fea9411d1bcc, f_c77fc5b3f722, f_090c7144241c, f_c91a7a68a1bf, f_5c6b14a5770e, f_002a72d1d4df, f_c39598cd3dd7, f_3fbcc180337f, f_e2ae20fdbe8b, f_c3baa437fab0, f_8d10c8ef9f50, f_86a589b36b31, f_5730579b070e, f_7cfe612df51d, f_c841c2b3ecd7, f_3b29be770eba, f_8dddb5acc62a, f_f375e1c43247, f_5a3d69c4b2c6, f_be7799fd9aeb, f_e4a7e643100f, f_2850013f4a64, f_6e89c1b13d49, f_b26f643a71c8, f_e831eb1945eb, f_8aa597dbe1a8, f_660aaaf79c97, f_7f955b29d266, f_488554b3f060, f_efd9de82c802, f_80429c4e7d96, f_4ca29c01d391, f_c57ee682d8b2, f_e22d7b7ba959, f_7f664cded329, f_c37959f67e86, f_2782d9e256fc]

end CzLaw.Faults.Punctuation.F10
