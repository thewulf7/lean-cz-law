import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2013_186.S0
import CzLaw.Acts.A2019_110.S0
import CzLaw.Acts.A2021_283.S0
import CzLaw.Acts.A2021_283.S1

namespace CzLaw.Faults.Punctuation.F11
open CzLaw

noncomputable def f_a0e091329272 : Fault :=
  { id := "f_a0e091329272"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s34, "2/b", some 3⟩
    words := "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "b) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 34 odst. 2 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_0776e81b861f : Fault :=
  { id := "f_0776e81b861f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s35, "1/a", some 1⟩
    words := "a) má na území České republiky povolen trvalý pobyt 1 ) ,"
    evidence := .parens (chars! "a) má na území České republiky povolen trvalý pobyt 1 ) ,")
    note := "Unbalanced parentheses in § 35 odst. 1 písm. a) zákona č. 186/2013 Sb." }

noncomputable def f_88df49cf34fd : Fault :=
  { id := "f_88df49cf34fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s35, "2/a", some 5⟩
    words := "a) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "a) oddací list, doklad o vzniku partnerství, případně doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 35 odst. 2 písm. a) zákona č. 186/2013 Sb." }

noncomputable def f_02ef8faabc31 : Fault :=
  { id := "f_02ef8faabc31"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s35, "3", some 7⟩
    words := "(3) Za účelem prokázání podmínky uvedené v odstavci 1 písm. c) si správní orgán příslušný k přijetí prohlášení vyžádá podle jiného právního předpisu 11 ) výpis z evidence Rejstříku"
    evidence := .compilerNote "unbalanced parentheses in § 35 odst. 3 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 35 odst. 3 zákona č. 186/2013 Sb." }

noncomputable def f_c475d17804dd : Fault :=
  { id := "f_c475d17804dd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s36, "1", some 0⟩
    words := "(1) Prohlášením může nabýt státní občanství České republiky dítě, které se na území České republiky zdržuje v souladu s jinými právními předpisy 1 ) , pokud bylo svěřeno do náhradní péče."
    evidence := .parens (chars! "(1) Prohlášením může nabýt státní občanství České republiky dítě, které se na území České republiky zdržuje v souladu s jinými právními předpisy 1 ) , pokud bylo svěřeno do náhradní péče.")
    note := "Unbalanced parentheses in § 36 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_5edf30ba278b : Fault :=
  { id := "f_5edf30ba278b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s38, "1", some 0⟩
    words := "(1) Státní občanství České republiky nabývá rovněž dítě, které se narodí na jejím území a na tomto území se zdržuje v souladu s jinými právními předpisy 1 ) a které v den svého narození bylo a nadále je bezdomovcem, pokud bylo svěřeno do náhradní péče."
    evidence := .parens (chars! "(1) Státní občanství České republiky nabývá rovněž dítě, které se narodí na jejím území a na tomto území se zdržuje v souladu s jinými právními předpisy 1 ) a které v den svého narození bylo a nadále je bezdomovcem, pokud bylo svěřeno do náhradní péče.")
    note := "Unbalanced parentheses in § 38 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_b38850e5712e : Fault :=
  { id := "f_b38850e5712e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s41, "b", some 1⟩
    words := "b) cestovním dokladem České republiky 13 ) ,"
    evidence := .parens (chars! "b) cestovním dokladem České republiky 13 ) ,")
    note := "Unbalanced parentheses in § 41 písm. b) zákona č. 186/2013 Sb." }

noncomputable def f_9ab98618deb8 : Fault :=
  { id := "f_9ab98618deb8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s45, "1/a", some 1⟩
    words := "a) rodný list, oddací list, pokud uzavřela manželství, doklad o vzniku partnerství, pokud vstoupila do partnerství, popřípadě doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,"
    evidence := .parens (chars! "a) rodný list, oddací list, pokud uzavřela manželství, doklad o vzniku partnerství, pokud vstoupila do partnerství, popřípadě doklad o rozvodu manželství, doklad o zrušení partnerství, úmrtní list zemřelého manžela nebo partnera 8 ) ,")
    note := "Unbalanced parentheses in § 45 odst. 1 písm. a) zákona č. 186/2013 Sb." }

noncomputable def f_d551579cd256 : Fault :=
  { id := "f_d551579cd256"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s5, "", none⟩
    words := "§ 5 Státní občanství České republiky nabývá narozením i dítě, které se narodí na jejím území a které by se jinak stalo osobou bez státního občanství (dále jen „bezdomovec“), pokud "
    evidence := .compilerNote "unbalanced parentheses in § 5 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 5 zákona č. 186/2013 Sb." }

noncomputable def f_748ca3fabebf : Fault :=
  { id := "f_748ca3fabebf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s52, "1/h", some 8⟩
    words := "Údaje se vedou podle stavu ke dni pozbytí nebo nabytí státního občanství, s výjimkou údaje o okresu, který se v případě změny na základě jiného právního předpisu 14 ) aktualizuje."
    evidence := .parens (chars! "Údaje se vedou podle stavu ke dni pozbytí nebo nabytí státního občanství, s výjimkou údaje o okresu, který se v případě změny na základě jiného právního předpisu 14 ) aktualizuje.")
    note := "Unbalanced parentheses in § 52 odst. 1 písm. h) zákona č. 186/2013 Sb." }

noncomputable def f_92869170f5a8 : Fault :=
  { id := "f_92869170f5a8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s54, "3", some 2⟩
    words := "a subjekt, kterému byly tyto údaje poskytnuty, písemně prohlásí, že zpřístupnění záznamu o poskytnutí údajů by mohlo ohrozit zajištění některého účelu uvedeného v písmenech a) až f"
    evidence := .compilerNote "unbalanced parentheses in § 54 odst. 3 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 54 odst. 3 zákona č. 186/2013 Sb." }

noncomputable def f_7fa74ae590fa : Fault :=
  { id := "f_7fa74ae590fa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s66, "1", some 0⟩
    words := "(1) Doklady vystavené orgány cizího státu, jejichž předložení stanovuje tento zákon, se předkládají s potřebnými ověřeními 16 ) , nestanoví-li jinak mezinárodní smlouva, která je s"
    evidence := .compilerNote "unbalanced parentheses in § 66 odst. 1 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 66 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_86e20e87e8e3 : Fault :=
  { id := "f_86e20e87e8e3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s66, "2", some 1⟩
    words := "(2) Příslušný správní orgán promine ověření dokladu 16 ) , pokud by jeho obstarání bylo spojeno s těžko překonatelnou překážkou."
    evidence := .parens (chars! "(2) Příslušný správní orgán promine ověření dokladu 16 ) , pokud by jeho obstarání bylo spojeno s těžko překonatelnou překážkou.")
    note := "Unbalanced parentheses in § 66 odst. 2 zákona č. 186/2013 Sb." }

noncomputable def f_850f646998f9 : Fault :=
  { id := "f_850f646998f9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s7, "1", some 0⟩
    words := "(1) Dítě, jehož matka není státní občankou České republiky, avšak je občankou jiného členského státu Evropské unie, Švýcarské konfederace nebo státu, který je smluvní stranou Dohod"
    evidence := .compilerNote "unbalanced parentheses in § 7 odst. 1 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 7 odst. 1 zákona č. 186/2013 Sb." }

noncomputable def f_6472a7d8e1fd : Fault :=
  { id := "f_6472a7d8e1fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s7, "2", some 1⟩
    words := "(2) Dítě, jehož matka není státní občankou České republiky, státu Evropské unie ani nemá trvalý pobyt 1 ) na území České republiky, ani není bezdomovkyní, nabývá státní občanství Č"
    evidence := .compilerNote "unbalanced parentheses in § 7 odst. 2 zákona č. 186/2013 Sb."
    note := "Unbalanced parentheses in § 7 odst. 2 zákona č. 186/2013 Sb." }

noncomputable def f_31df6e0c0d7b : Fault :=
  { id := "f_31df6e0c0d7b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "4", some 5⟩
    words := "„ k) Udělení státního občanství České republiky nezletilé fyzické osobě Kč 500"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 83 bod 4 zákona č. 186/2013 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_aee70b88ad35 : Fault :=
  { id := "f_aee70b88ad35"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "4", some 5⟩
    words := "m) Přijetí prohlášení o nabytí státního občanství České republiky podle § 31, 32, 35 a 36 zákona o státním občanství České republiky Kč 500“."
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 83 bod 4 zákona č. 186/2013 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_a64498b4e69d : Fault :=
  { id := "f_a64498b4e69d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "5", some 10⟩
    words := "Správní úřad může z důvodů hodných zvláštního zřetele snížit poplatek podle písmene j) této položky až na částku 500 Kč, poplatek podle písmene k) této položky až na částku 100 Kč "
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 83 bod 5 zákona č. 186/2013 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_c46e62fc6e63 : Fault :=
  { id := "f_c46e62fc6e63"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "5", some 10⟩
    words := "„Zmocnění"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 83 bod 5 zákona č. 186/2013 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_52fdeb810c65 : Fault :=
  { id := "f_52fdeb810c65"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "6", some 14⟩
    words := "a) Vydání osvědčení o státním občanství České republiky Kč 300 b) Přijetí prohlášení o nabytí státního občanství České republiky podle § 31, 32, 35 a 36 zákona o státním občanství "
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 83 bod 6 zákona č. 186/2013 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_99cc9b66f659 : Fault :=
  { id := "f_99cc9b66f659"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s83, "6", some 14⟩
    words := "„ Položka 159"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 83 bod 6 zákona č. 186/2013 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_b93c9e197866 : Fault :=
  { id := "f_b93c9e197866"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2013_186.S0.s9, "", none⟩
    words := "§ 9 Dítě, které bylo osvojeno rozhodnutím orgánu cizího státu a alespoň jedním z osvojitelů je státní občan České republiky, nabývá státní občanství České republiky dnem nabytí právní moci rozhodnutí o uznání osvojení, pokud bylo osvojení v České republice podle zákona o mezinárodním právu soukromém uznáno 3 ) ."
    evidence := .parens (chars! "§ 9 Dítě, které bylo osvojeno rozhodnutím orgánu cizího státu a alespoň jedním z osvojitelů je státní občan České republiky, nabývá státní občanství České republiky dnem nabytí právní moci rozhodnutí o uznání osvojení, pokud bylo osvojení v České republice podle zákona o mezinárodním právu soukromém uznáno 3 ) .")
    note := "Unbalanced parentheses in § 9 zákona č. 186/2013 Sb." }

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

noncomputable def f_170f1b5cb20b : Fault :=
  { id := "f_170f1b5cb20b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "3/k", some 41⟩
    words := "k) poruší povinnost informovat o nesprávném předání nebo o předání nepřesných osobních údajů podle § 32 odst. 5 nebo podle jiného právního předpisu 5 ) ,"
    evidence := .parens (chars! "k) poruší povinnost informovat o nesprávném předání nebo o předání nepřesných osobních údajů podle § 32 odst. 5 nebo podle jiného právního předpisu 5 ) ,")
    note := "Unbalanced parentheses in § 63 odst. 3 písm. k) zákona č. 110/2019 Sb." }

noncomputable def f_3bc44a1c4c49 : Fault :=
  { id := "f_3bc44a1c4c49"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "3/l", some 42⟩
    words := "l) poruší některou z podmínek podle jiného právního předpisu 5 ) pro předání osobních údajů do mezinárodní organizace nebo státu, který neuplatňuje právní předpisy k provedení směrnice Evropského parlamentu a Rady (EU) 2016/680 , nebo"
    evidence := .parens (chars! "l) poruší některou z podmínek podle jiného právního předpisu 5 ) pro předání osobních údajů do mezinárodní organizace nebo státu, který neuplatňuje právní předpisy k provedení směrnice Evropského parlamentu a Rady (EU) 2016/680 , nebo")
    note := "Unbalanced parentheses in § 63 odst. 3 písm. l) zákona č. 110/2019 Sb." }

noncomputable def f_35b7aedb1e1f : Fault :=
  { id := "f_35b7aedb1e1f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2019_110.S0.s63, "3/m", some 43⟩
    words := "m) poruší povinnost prověřovat potřebnost dalšího zpracování nebo vymazat osobní údaje podle jiného právního předpisu 5 ) ."
    evidence := .parens (chars! "m) poruší povinnost prověřovat potřebnost dalšího zpracování nebo vymazat osobní údaje podle jiného právního předpisu 5 ) .")
    note := "Unbalanced parentheses in § 63 odst. 3 písm. m) zákona č. 110/2019 Sb." }

noncomputable def f_1d03742f2584 : Fault :=
  { id := "f_1d03742f2584"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s10, "1/e", some 5⟩
    words := "e) veřejná prostranství 1 ) ."
    evidence := .parens (chars! "e) veřejná prostranství 1 ) .")
    note := "Unbalanced parentheses in § 10 odst. 1 písm. e) zákona č. 283/2021 Sb." }

noncomputable def f_58d396f33635 : Fault :=
  { id := "f_58d396f33635"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s11, "2", some 1⟩
    words := "(2) Veřejně prospěšným opatřením se v tomto zákoně rozumí opatření nestavební povahy sloužící ke snižování nebezpečí v území, vytváření prvků územního systému ekologické stability 2 ) a k rozvoji anebo k ochraně přírodního, kulturního a archeologického dědictví, vymezené v územně plánovací dokumentaci ."
    evidence := .parens (chars! "(2) Veřejně prospěšným opatřením se v tomto zákoně rozumí opatření nestavební povahy sloužící ke snižování nebezpečí v území, vytváření prvků územního systému ekologické stability 2 ) a k rozvoji anebo k ochraně přírodního, kulturního a archeologického dědictví, vymezené v územně plánovací dokumentaci .")
    note := "Unbalanced parentheses in § 11 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_d96d8b7682fc : Fault :=
  { id := "f_d96d8b7682fc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s117, "2/a", some 2⟩
    words := "a) pozemek veřejné zeleně a parku tvořící veřejné prostranství 1 ) ,"
    evidence := .parens (chars! "a) pozemek veřejné zeleně a parku tvořící veřejné prostranství 1 ) ,")
    note := "Unbalanced parentheses in § 117 odst. 2 písm. a) zákona č. 283/2021 Sb." }

noncomputable def f_ab804a390be6 : Fault :=
  { id := "f_ab804a390be6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s140, "2", some 1⟩
    words := "(2) Stavební pozemek se vždy vymezuje tak, aby svými vlastnostmi, zejména velikostí, polohou, plošným a prostorovým uspořádáním, umožňoval umístění, realizaci a užívání stavby pro navrhovaný účel a aby byl dopravně napojen na kapacitně vyhovující veřejně přístupnou pozemní komunikaci 23 ) ."
    evidence := .parens (chars! "(2) Stavební pozemek se vždy vymezuje tak, aby svými vlastnostmi, zejména velikostí, polohou, plošným a prostorovým uspořádáním, umožňoval umístění, realizaci a užívání stavby pro navrhovaný účel a aby byl dopravně napojen na kapacitně vyhovující veřejně přístupnou pozemní komunikaci 23 ) .")
    note := "Unbalanced parentheses in § 140 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_1fe4675c92fa : Fault :=
  { id := "f_1fe4675c92fa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s140, "3/b", some 4⟩
    words := "b) nakládání s odpady a zneškodňování odpadních vod podle jiných právních předpisů 24 ) , které na pozemku vznikají jeho užíváním nebo užíváním staveb na něm umístěných,"
    evidence := .parens (chars! "b) nakládání s odpady a zneškodňování odpadních vod podle jiných právních předpisů 24 ) , které na pozemku vznikají jeho užíváním nebo užíváním staveb na něm umístěných,")
    note := "Unbalanced parentheses in § 140 odst. 3 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_e80262c059e8 : Fault :=
  { id := "f_e80262c059e8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s143, "2", some 1⟩
    words := "(2) Stavby se podle druhu a potřeby umisťují tak, aby bylo umožněno jejich napojení na sítě technické infrastruktury a pozemní komunikace a aby jejich umístění na pozemku umožňoval"
    evidence := .compilerNote "unbalanced parentheses in § 143 odst. 2 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 143 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_156f5385ac45 : Fault :=
  { id := "f_156f5385ac45"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "1/b", some 2⟩
    words := "b) požární bezpečnost 26 ) ,"
    evidence := .parens (chars! "b) požární bezpečnost 26 ) ,")
    note := "Unbalanced parentheses in § 145 odst. 1 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_b68515ec6d64 : Fault :=
  { id := "f_b68515ec6d64"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "1/c", some 3⟩
    words := "c) ochrana zdraví 27 ) ,"
    evidence := .parens (chars! "c) ochrana zdraví 27 ) ,")
    note := "Unbalanced parentheses in § 145 odst. 1 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_63c77e796522 : Fault :=
  { id := "f_63c77e796522"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "1/d", some 4⟩
    words := "d) ochrana životního prostředí 28 ) ,"
    evidence := .parens (chars! "d) ochrana životního prostředí 28 ) ,")
    note := "Unbalanced parentheses in § 145 odst. 1 písm. d) zákona č. 283/2021 Sb." }

noncomputable def f_d884666d1064 : Fault :=
  { id := "f_d884666d1064"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "1/f", some 6⟩
    words := "f) úspora energie 29 ) ,"
    evidence := .parens (chars! "f) úspora energie 29 ) ,")
    note := "Unbalanced parentheses in § 145 odst. 1 písm. f) zákona č. 283/2021 Sb." }

noncomputable def f_f6664f14684e : Fault :=
  { id := "f_f6664f14684e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "1/g", some 7⟩
    words := "g) udržitelné využívání přírodních zdrojů 30 ) ."
    evidence := .parens (chars! "g) udržitelné využívání přírodních zdrojů 30 ) .")
    note := "Unbalanced parentheses in § 145 odst. 1 písm. g) zákona č. 283/2021 Sb." }

noncomputable def f_16c251e22cb2 : Fault :=
  { id := "f_16c251e22cb2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s145, "2", some 8⟩
    words := "(2) Při projektové činnosti, při povolování, provádění a užívání staveb v působnosti jiných stavebních úřadů nebo u staveb jaderného zařízení a staveb v areálu jaderného zařízení, "
    evidence := .compilerNote "unbalanced parentheses in § 145 odst. 2 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 145 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_e6747269fe36 : Fault :=
  { id := "f_e6747269fe36"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s149, "b/1", some 2⟩
    words := "1. staveb pozemních komunikací a veřejných prostranství 32 ) ,"
    evidence := .parens (chars! "1. staveb pozemních komunikací a veřejných prostranství 32 ) ,")
    note := "Unbalanced parentheses in § 149 písm. b) bod 1 zákona č. 283/2021 Sb." }

noncomputable def f_583f843d8612 : Fault :=
  { id := "f_583f843d8612"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s153, "1", some 0⟩
    words := "(1) Pro stavby mohou být navrženy a použity jen takové výrobky, materiály a konstrukce, jejichž vlastnosti z hlediska způsobilosti stavby pro navržený účel zaručují, že stavba při správném provedení a běžné údržbě po dobu předpokládané existence splní základní požadavky na stavby 33 ) ."
    evidence := .parens (chars! "(1) Pro stavby mohou být navrženy a použity jen takové výrobky, materiály a konstrukce, jejichž vlastnosti z hlediska způsobilosti stavby pro navržený účel zaručují, že stavba při správném provedení a běžné údržbě po dobu předpokládané existence splní základní požadavky na stavby 33 ) .")
    note := "Unbalanced parentheses in § 153 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_1f3212b2da9a : Fault :=
  { id := "f_1f3212b2da9a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s153, "2", some 1⟩
    words := "(2) Výrobky pro stavby , které mají rozhodující význam pro výslednou kvalitu stavby a které by mohly ve zvýšené míře ohrozit život nebo zdraví osob nebo zvířat, bezpečnost anebo životní prostředí, popřípadě jiný veřejný zájem, jsou stanoveny a posuzovány podle jiných právních předpisů 34 ) ."
    evidence := .parens (chars! "(2) Výrobky pro stavby , které mají rozhodující význam pro výslednou kvalitu stavby a které by mohly ve zvýšené míře ohrozit život nebo zdraví osob nebo zvířat, bezpečnost anebo životní prostředí, popřípadě jiný veřejný zájem, jsou stanoveny a posuzovány podle jiných právních předpisů 34 ) .")
    note := "Unbalanced parentheses in § 153 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_f8b0712722f9 : Fault :=
  { id := "f_f8b0712722f9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s155, "", none⟩
    words := "§ 155 Vybrané činnosti Vybrané činnosti, jejichž výsledek ovlivňuje ochranu veřejných zájmů ve výstavbě, může vykonávat pouze fyzická osoba, která získala oprávnění k jejich výkonu podle jiného právního předpisu 35 ) . Vybranými činnostmi jsou"
    evidence := .parens (chars! "§ 155 Vybrané činnosti Vybrané činnosti, jejichž výsledek ovlivňuje ochranu veřejných zájmů ve výstavbě, může vykonávat pouze fyzická osoba, která získala oprávnění k jejich výkonu podle jiného právního předpisu 35 ) . Vybranými činnostmi jsou")
    note := "Unbalanced parentheses in § 155 zákona č. 283/2021 Sb." }

noncomputable def f_11a333f0b4ed : Fault :=
  { id := "f_11a333f0b4ed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s155, "c", some 2⟩
    words := "c) ověřování výsledků zeměměřických činností ve výstavbě 36 ) ,"
    evidence := .parens (chars! "c) ověřování výsledků zeměměřických činností ve výstavbě 36 ) ,")
    note := "Unbalanced parentheses in § 155 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_784d9d82f4d1 : Fault :=
  { id := "f_784d9d82f4d1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s158, "3", some 2⟩
    words := "(3) Pasport stavby obsahuje průvodní list, souhrnnou technickou zprávu, situační výkresy a zjednodušenou výkresovou dokumentaci. V případě výrobku, který plní funkci stavby , lze p"
    evidence := .compilerNote "unbalanced parentheses in § 158 odst. 3 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 158 odst. 3 zákona č. 283/2021 Sb." }

noncomputable def f_1466852e77dc : Fault :=
  { id := "f_1466852e77dc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s160, "2/b", some 3⟩
    words := "b) před zahájením stavby opatřit souhlas orgánu státního požárního dozoru k dokumentaci pro provádění stavby , je-li vyžadován jiným právním předpisem 26 ) ,"
    evidence := .parens (chars! "b) před zahájením stavby opatřit souhlas orgánu státního požárního dozoru k dokumentaci pro provádění stavby , je-li vyžadován jiným právním předpisem 26 ) ,")
    note := "Unbalanced parentheses in § 160 odst. 2 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_dee4ae9fb621 : Fault :=
  { id := "f_dee4ae9fb621"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s160, "2/h", some 9⟩
    words := "h) při výstavbě, nejpozději k žádosti o vydání kolaudačního rozhodnutí, pokud jiný právní předpis 37 ) nestanoví jinak, opatřit průkaz energetické náročnosti budovy, je-li vyžadován jiným právním předpisem 37 ) ."
    evidence := .parens (chars! "h) při výstavbě, nejpozději k žádosti o vydání kolaudačního rozhodnutí, pokud jiný právní předpis 37 ) nestanoví jinak, opatřit průkaz energetické náročnosti budovy, je-li vyžadován jiným právním předpisem 37 ) .")
    note := "Unbalanced parentheses in § 160 odst. 2 písm. h) zákona č. 283/2021 Sb." }

noncomputable def f_882f87654428 : Fault :=
  { id := "f_882f87654428"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s162, "6", some 7⟩
    words := "(6) Projektant je povinen zajistit zpracování příslušných částí územně plánovací dokumentace nebo územní studie a podkladů pro zpracování projektové dokumentace prostřednictvím oso"
    evidence := .compilerNote "unbalanced parentheses in § 162 odst. 6 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 162 odst. 6 zákona č. 283/2021 Sb." }

noncomputable def f_1cef4fa6e83e : Fault :=
  { id := "f_1cef4fa6e83e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s163, "2/c", some 10⟩
    words := "c) zajistit, aby práce na stavbě , jejím odstranění nebo terénní úpravě , k jejichž provádění je předepsáno zvláštní oprávnění 39 ) , vykonávaly pouze osoby, které jsou držiteli takového oprávnění,"
    evidence := .parens (chars! "c) zajistit, aby práce na stavbě , jejím odstranění nebo terénní úpravě , k jejichž provádění je předepsáno zvláštní oprávnění 39 ) , vykonávaly pouze osoby, které jsou držiteli takového oprávnění,")
    note := "Unbalanced parentheses in § 163 odst. 2 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_641a4dd65ca4 : Fault :=
  { id := "f_641a4dd65ca4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s164, "2", some 7⟩
    words := "(2) Stavbyvedoucí je dále povinen působit k odstranění závad vzniklých při provádění nebo odstraňování stavby nebo terénní úpravy a neprodleně oznámit stavebnímu úřadu závady, kter"
    evidence := .compilerNote "unbalanced parentheses in § 164 odst. 2 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 164 odst. 2 zákona č. 283/2021 Sb." }

noncomputable def f_d2ca01b76ca8 : Fault :=
  { id := "f_d2ca01b76ca8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s167, "g", some 6⟩
    words := "g) pokud je to technicky proveditelné, zajistit do 1. ledna 2025 instalaci automatizačního a řídícího systému budovy , za podmínek stanovených jiným právním předpisem 67 ) , pokud je vlastníkem jiné než obytné budovy se systémem"
    evidence := .parens (chars! "g) pokud je to technicky proveditelné, zajistit do 1. ledna 2025 instalaci automatizačního a řídícího systému budovy , za podmínek stanovených jiným právním předpisem 67 ) , pokud je vlastníkem jiné než obytné budovy se systémem")
    note := "Unbalanced parentheses in § 167 písm. g) zákona č. 283/2021 Sb." }

noncomputable def f_b9ea631af6be : Fault :=
  { id := "f_b9ea631af6be"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s167, "h", some 9⟩
    words := "h) pokud je to technicky proveditelné, zajistit do 1. ledna 2030 instalaci automatizačního a řídícího systému budovy , za podmínek stanovených jiným právním předpisem 67 ) , pokud je vlastníkem jiné než obytné budovy , v níž se používá energie k úpravě vnitřního prostředí za účelem vytápění nebo chlazení, se systémem"
    evidence := .parens (chars! "h) pokud je to technicky proveditelné, zajistit do 1. ledna 2030 instalaci automatizačního a řídícího systému budovy , za podmínek stanovených jiným právním předpisem 67 ) , pokud je vlastníkem jiné než obytné budovy , v níž se používá energie k úpravě vnitřního prostředí za účelem vytápění nebo chlazení, se systémem")
    note := "Unbalanced parentheses in § 167 písm. h) zákona č. 283/2021 Sb." }

noncomputable def f_9f87cdbe9369 : Fault :=
  { id := "f_9f87cdbe9369"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s183, "", none⟩
    words := "§ 183 Společenství vlastníků jednotek Jsou-li účastníkem řízení vlastníci jednotek, je společenství vlastníků jednotek 41 ) jejich zástupcem. Oznámí-li zastoupený vlastník jednotky"
    evidence := .compilerNote "unbalanced parentheses in § 183 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 183 zákona č. 283/2021 Sb." }

noncomputable def f_d242b5779416 : Fault :=
  { id := "f_d242b5779416"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s186, "1", some 0⟩
    words := "(1) V případě záměru , pro který byl vydán závěr zjišťovacího řízení podle jiného právního předpisu 42 ) , že záměr nepodléhá posouzení vlivů na životní prostředí, stavební úřad ov"
    evidence := .compilerNote "unbalanced parentheses in § 186 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 186 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_ab05c115954a : Fault :=
  { id := "f_ab05c115954a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s187, "1", some 0⟩
    words := "(1) Je-li stavebník vlastníkem pozemku nebo stavby, na nichž má být záměr uskutečněn, nebo je-li oprávněn k realizaci záměru z práva stavby nebo ze služebnosti, ověří stavební úřad"
    evidence := .compilerNote "unbalanced parentheses in § 187 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 187 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_ef53abb673a1 : Fault :=
  { id := "f_ef53abb673a1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s187, "5", some 4⟩
    words := "(5) Souhlas není potřeba, je-li pro získání potřebných práv k pozemku nebo stavbě pro záměr stanoven zákonem účel vyvlastnění. Souhlas není potřeba i v případech, kdy vzniká zákonné věcné břemeno podle jiného právního předpisu 80 ) na základě pravomocného rozhodnutí o povolení záměru."
    evidence := .parens (chars! "(5) Souhlas není potřeba, je-li pro získání potřebných práv k pozemku nebo stavbě pro záměr stanoven zákonem účel vyvlastnění. Souhlas není potřeba i v případech, kdy vzniká zákonné věcné břemeno podle jiného právního předpisu 80 ) na základě pravomocného rozhodnutí o povolení záměru.")
    note := "Unbalanced parentheses in § 187 odst. 5 zákona č. 283/2021 Sb." }

noncomputable def f_3b6c0374531f : Fault :=
  { id := "f_3b6c0374531f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s213, "e", some 4⟩
    words := "e) změna druhu pozemku 48 ) , nebo způsobu využití pozemku 49 ) , pokud podmínky nejsou stanoveny schválenými pozemkovými úpravami,"
    evidence := .parens (chars! "e) změna druhu pozemku 48 ) , nebo způsobu využití pozemku 49 ) , pokud podmínky nejsou stanoveny schválenými pozemkovými úpravami,")
    note := "Unbalanced parentheses in § 213 písm. e) zákona č. 283/2021 Sb." }

noncomputable def f_df7b8c05e23f : Fault :=
  { id := "f_df7b8c05e23f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s230, "3/b", some 4⟩
    words := "b) identifikátor záznamu, ve kterém byly zapsány změny týkající se obsahu digitální technické mapy kraje nebo předány podklady pro jejich zápis, pokud jsou údaje o stavbě obsahem digitální technické mapy kraje 50 ) ."
    evidence := .parens (chars! "b) identifikátor záznamu, ve kterém byly zapsány změny týkající se obsahu digitální technické mapy kraje nebo předány podklady pro jejich zápis, pokud jsou údaje o stavbě obsahem digitální technické mapy kraje 50 ) .")
    note := "Unbalanced parentheses in § 230 odst. 3 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_1644be3afb3a : Fault :=
  { id := "f_1644be3afb3a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s230, "6", some 7⟩
    words := "(6) Pokud byly splněny podmínky pro vznik věcného břemene podle jiného právního předpisu 80 ) , vydá o tom po dokončení stavby stavební úřad nebo autorizovaný inspektor vlastníku s"
    evidence := .compilerNote "unbalanced parentheses in § 230 odst. 6 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 230 odst. 6 zákona č. 283/2021 Sb." }

noncomputable def f_2a0c4ebe9a52 : Fault :=
  { id := "f_2a0c4ebe9a52"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s232, "2/b", some 3⟩
    words := "b) údaj o poloze definičního bodu stavby , a jde-li o budovu 51 ) , údaj o adresním místě 17 ) ,"
    evidence := .parens (chars! "b) údaj o poloze definičního bodu stavby , a jde-li o budovu 51 ) , údaj o adresním místě 17 ) ,")
    note := "Unbalanced parentheses in § 232 odst. 2 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_6d5205bd1a75 : Fault :=
  { id := "f_6d5205bd1a75"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s232, "2/h", some 9⟩
    words := "h) průkaz energetické náročnosti budovy , je-li vyžadován jiným právním předpisem 29 ) ."
    evidence := .parens (chars! "h) průkaz energetické náročnosti budovy , je-li vyžadován jiným právním předpisem 29 ) .")
    note := "Unbalanced parentheses in § 232 odst. 2 písm. h) zákona č. 283/2021 Sb." }

noncomputable def f_8c53579bf3d6 : Fault :=
  { id := "f_8c53579bf3d6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s234, "1", some 0⟩
    words := "(1) Stavební úřad nebo autorizovaný inspektor provede závěrečnou kontrolní prohlídku dokončené stavby, je-li to nezbytné pro ověření skutečného provedení stavby. Závěrečná kontroln"
    evidence := .compilerNote "unbalanced parentheses in § 234 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 234 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_c47fa3389ec4 : Fault :=
  { id := "f_c47fa3389ec4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s267, "1", some 0⟩
    words := "(1) Ministerstvo je správcem informačních systémů veřejné správy 55 ) , které umožňují dálkový přístup a slouží k poskytování digitálních služeb 56 ) podle tohoto zákona."
    evidence := .parens (chars! "(1) Ministerstvo je správcem informačních systémů veřejné správy 55 ) , které umožňují dálkový přístup a slouží k poskytování digitálních služeb 56 ) podle tohoto zákona.")
    note := "Unbalanced parentheses in § 267 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_4980d4f47363 : Fault :=
  { id := "f_4980d4f47363"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s268, "1/c", some 3⟩
    words := "c) vkládat údaje a dokumenty do národního geoportálu územního plánování, do evidence stavebních postupů, do evidence elektronických dokumentací a do digitální mapy veřejné správy 57 ) , poskytovat je a odkazovat na ně."
    evidence := .parens (chars! "c) vkládat údaje a dokumenty do národního geoportálu územního plánování, do evidence stavebních postupů, do evidence elektronických dokumentací a do digitální mapy veřejné správy 57 ) , poskytovat je a odkazovat na ně.")
    note := "Unbalanced parentheses in § 268 odst. 1 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_4f0dc187ad1b : Fault :=
  { id := "f_4f0dc187ad1b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s30, "1/g", some 7⟩
    words := "g) jiné stavební úřady 3 ) ."
    evidence := .parens (chars! "g) jiné stavební úřady 3 ) .")
    note := "Unbalanced parentheses in § 30 odst. 1 písm. g) zákona č. 283/2021 Sb." }

noncomputable def f_47fb13ccd037 : Fault :=
  { id := "f_47fb13ccd037"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s30a, "1", some 0⟩
    words := "(1) Krajské stavební úřady a obecní stavební úřady vykonávají činnost na úseku stavebního řádu prostřednictvím úředníků 6 ) splňujících kvalifikační požadavky pro výkon činnosti na úseku stavebního řádu."
    evidence := .parens (chars! "(1) Krajské stavební úřady a obecní stavební úřady vykonávají činnost na úseku stavebního řádu prostřednictvím úředníků 6 ) splňujících kvalifikační požadavky pro výkon činnosti na úseku stavebního řádu.")
    note := "Unbalanced parentheses in § 30a odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_5171e8dbf3d3 : Fault :=
  { id := "f_5171e8dbf3d3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s30a, "2/a", some 2⟩
    words := "a) má osvědčení zvláštní odborné způsobilosti pro správní činnost stavební řád a vyvlastnění podle jiného právního předpisu 7 ) , nebo osvědčení o úspěšném vykonání úřednické zkoušky pro obor státní služby, jehož součástí je stavební řád a"
    evidence := .parens (chars! "a) má osvědčení zvláštní odborné způsobilosti pro správní činnost stavební řád a vyvlastnění podle jiného právního předpisu 7 ) , nebo osvědčení o úspěšném vykonání úřednické zkoušky pro obor státní služby, jehož součástí je stavební řád a")
    note := "Unbalanced parentheses in § 30a odst. 2 písm. a) zákona č. 283/2021 Sb." }

noncomputable def f_6efd02cc3c93 : Fault :=
  { id := "f_6efd02cc3c93"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s30a, "3", some 4⟩
    words := "(3) Ustanovení jiného právního předpisu o vydávání osvědčení o uznání rovnocennosti vzdělání 8 ) se pro podmínky podle odstavce 2 nepoužije."
    evidence := .parens (chars! "(3) Ustanovení jiného právního předpisu o vydávání osvědčení o uznání rovnocennosti vzdělání 8 ) se pro podmínky podle odstavce 2 nepoužije.")
    note := "Unbalanced parentheses in § 30a odst. 3 zákona č. 283/2021 Sb." }

noncomputable def f_ea18fc5a6d92 : Fault :=
  { id := "f_ea18fc5a6d92"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s35, "1", some 0⟩
    words := "(1) Ministerstvo obrany vykonává působnost stavebního úřadu pro území vojenských újezdů a u záměrů, které slouží nebo mají sloužit k zajišťování obrany státu 5 ) , realizovaných Mi"
    evidence := .compilerNote "unbalanced parentheses in § 35 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 35 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_8456574e52f5 : Fault :=
  { id := "f_8456574e52f5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s39, "f", some 5⟩
    words := "f) s ohledem na charakter území a kvalitu vystavěného prostředí vyhodnocovat a, je-li to účelné, vymezovat vhodné plochy pro výrobu; plochy pro výrobu elektřiny, plynu a tepla včetně ploch pro jejich výrobu z obnovitelných zdrojů vymezovat rovněž s ohledem na cíle energetické koncepce 67 ) a klimatické cíle státu,"
    evidence := .parens (chars! "f) s ohledem na charakter území a kvalitu vystavěného prostředí vyhodnocovat a, je-li to účelné, vymezovat vhodné plochy pro výrobu; plochy pro výrobu elektřiny, plynu a tepla včetně ploch pro jejich výrobu z obnovitelných zdrojů vymezovat rovněž s ohledem na cíle energetické koncepce 67 ) a klimatické cíle státu,")
    note := "Unbalanced parentheses in § 39 písm. f) zákona č. 283/2021 Sb." }

noncomputable def f_98bc3ef56cf8 : Fault :=
  { id := "f_98bc3ef56cf8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s44, "1", some 0⟩
    words := "(1) Úřady územního plánování vykonávají územně plánovací činnost podle § 23 a 25 prostřednictvím úředníků 6 ) splňujících kvalifikační požadavky pro výkon územně plánovací činnosti."
    evidence := .parens (chars! "(1) Úřady územního plánování vykonávají územně plánovací činnost podle § 23 a 25 prostřednictvím úředníků 6 ) splňujících kvalifikační požadavky pro výkon územně plánovací činnosti.")
    note := "Unbalanced parentheses in § 44 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_cdf3ad15bd8d : Fault :=
  { id := "f_cdf3ad15bd8d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s44, "2/a", some 2⟩
    words := "a) má osvědčení zvláštní odborné způsobilosti pro správní činnost územní plánování podle jiného právního předpisu 7 ) , nebo osvědčení o úspěšném vykonání úřednické zkoušky pro obor státní služby, jehož součástí je územní plánování,"
    evidence := .parens (chars! "a) má osvědčení zvláštní odborné způsobilosti pro správní činnost územní plánování podle jiného právního předpisu 7 ) , nebo osvědčení o úspěšném vykonání úřednické zkoušky pro obor státní služby, jehož součástí je územní plánování,")
    note := "Unbalanced parentheses in § 44 odst. 2 písm. a) zákona č. 283/2021 Sb." }

noncomputable def f_7e329a922efb : Fault :=
  { id := "f_7e329a922efb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s44, "3", some 5⟩
    words := "(3) Ustanovení jiného právního předpisu o vydávání osvědčení o uznání rovnocennosti vzdělání 8 ) se pro podmínky podle odstavce 2 nepoužije."
    evidence := .parens (chars! "(3) Ustanovení jiného právního předpisu o vydávání osvědčení o uznání rovnocennosti vzdělání 8 ) se pro podmínky podle odstavce 2 nepoužije.")
    note := "Unbalanced parentheses in § 44 odst. 3 zákona č. 283/2021 Sb." }

noncomputable def f_601bcea5823a : Fault :=
  { id := "f_601bcea5823a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s45, "1", some 0⟩
    words := "(1) Výjimku z kvalifikačního požadavku vzdělání ministerstvo udělí na základě žádosti úředníka územního samosprávného celku, který vykonává územně plánovací činnost v souladu s právními předpisy, splňuje kvalifikační požadavky praxe a má osvědčení zvláštní odborné způsobilosti podle jiného právního předpisu 7 ) ."
    evidence := .parens (chars! "(1) Výjimku z kvalifikačního požadavku vzdělání ministerstvo udělí na základě žádosti úředníka územního samosprávného celku, který vykonává územně plánovací činnost v souladu s právními předpisy, splňuje kvalifikační požadavky praxe a má osvědčení zvláštní odborné způsobilosti podle jiného právního předpisu 7 ) .")
    note := "Unbalanced parentheses in § 45 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_89641d28e53b : Fault :=
  { id := "f_89641d28e53b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s45, "3/c", some 5⟩
    words := "c) posudek o pracovní činnosti 9 ) nebo jiný doklad prokazující kvalitu práce žadatele,"
    evidence := .parens (chars! "c) posudek o pracovní činnosti 9 ) nebo jiný doklad prokazující kvalitu práce žadatele,")
    note := "Unbalanced parentheses in § 45 odst. 3 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_9f02e6d317b7 : Fault :=
  { id := "f_9f02e6d317b7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s59, "1", some 0⟩
    words := "(1) Územně plánovací dokumentace , její změna a úplné znění, územní studie, vymezení zastavěného území , jeho změna a úplné znění a územní opatření se vyhotovují v elektronické verzi ve strojově čitelném formátu 10 ) , včetně prostorových dat 11 ) , rovněž ve vektorové formě."
    evidence := .parens (chars! "(1) Územně plánovací dokumentace , její změna a úplné znění, územní studie, vymezení zastavěného území , jeho změna a úplné znění a územní opatření se vyhotovují v elektronické verzi ve strojově čitelném formátu 10 ) , včetně prostorových dat 11 ) , rovněž ve vektorové formě.")
    note := "Unbalanced parentheses in § 59 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_5d6374625e8a : Fault :=
  { id := "f_5d6374625e8a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s60, "4", some 3⟩
    words := "(4) Při územně plánovací činnosti se jako další podklad používají digitální technická mapa kraje, digitální technická mapa obce , je-li k dispozici, a digitální mapa veřejné správy podle jiného právního předpisu 14 ) ."
    evidence := .parens (chars! "(4) Při územně plánovací činnosti se jako další podklad používají digitální technická mapa kraje, digitální technická mapa obce , je-li k dispozici, a digitální mapa veřejné správy podle jiného právního předpisu 14 ) .")
    note := "Unbalanced parentheses in § 60 odst. 4 zákona č. 283/2021 Sb." }

noncomputable def f_3e462cb3842f : Fault :=
  { id := "f_3e462cb3842f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s63, "2/c", some 4⟩
    words := "c) provozovatel staveb a zařízení , z jejichž provozu vznikají omezení v území podle jiného právního předpisu 15 ) ."
    evidence := .parens (chars! "c) provozovatel staveb a zařízení , z jejichž provozu vznikají omezení v území podle jiného právního předpisu 15 ) .")
    note := "Unbalanced parentheses in § 63 odst. 2 písm. c) zákona č. 283/2021 Sb." }

noncomputable def f_7a9649fe629d : Fault :=
  { id := "f_7a9649fe629d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S0.s64, "1", some 0⟩
    words := "(1) Poskytovatel údajů o území poskytuje údaje v digitální formě bezodkladně po jejich vzniku nebo po jejich zjištění, přitom odpovídá za jejich správnost, úplnost a aktuálnost, a "
    evidence := .compilerNote "unbalanced parentheses in § 64 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 64 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_fc398eb4ee11 : Fault :=
  { id := "f_fc398eb4ee11"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s77, "2/g", some 8⟩
    words := "g) vymezují krajiny a stanoví jejich cílové kvality podle Evropské úmluvy o krajině 18 ) , včetně územních podmínek pro jejich zachování nebo dosažení,"
    evidence := .parens (chars! "g) vymezují krajiny a stanoví jejich cílové kvality podle Evropské úmluvy o krajině 18 ) , včetně územních podmínek pro jejich zachování nebo dosažení,")
    note := "Unbalanced parentheses in § 77 odst. 2 písm. g) zákona č. 283/2021 Sb." }

noncomputable def f_935a9df8e62a : Fault :=
  { id := "f_935a9df8e62a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s83, "2", some 1⟩
    words := "(2) Územní plán může vymezit architektonicky nebo urbanisticky významné stavby 19 ) ."
    evidence := .parens (chars! "(2) Územní plán může vymezit architektonicky nebo urbanisticky významné stavby 19 ) .")
    note := "Unbalanced parentheses in § 83 odst. 2 zákona č. 283/2021 Sb." }

theorem ok0 : [f_a0e091329272, f_0776e81b861f, f_88df49cf34fd, f_02ef8faabc31, f_c475d17804dd, f_5edf30ba278b, f_b38850e5712e, f_9ab98618deb8, f_d551579cd256, f_748ca3fabebf].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_92869170f5a8, f_7fa74ae590fa, f_86e20e87e8e3, f_850f646998f9, f_6472a7d8e1fd, f_31df6e0c0d7b, f_aee70b88ad35, f_a64498b4e69d, f_c46e62fc6e63, f_52fdeb810c65].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_99cc9b66f659, f_b93c9e197866, f_d55265185d02, f_973146a33728, f_20193daa4e15, f_fbe501b0851c, f_5dc82fc60a84, f_9791f129e8e7, f_ee69117a18fe, f_145f7e8eaeb3].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_f2a0dc4b17ee, f_e683bb511398, f_09fbeecc00c2, f_26ec547a4e35, f_bd32734666ab, f_631e8cd465e6, f_0e8f68b17d10, f_1b7933096efe, f_b20850b38895, f_944ffa92b432].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_f705f27d8106, f_7ac09e3ce0fb, f_7c397bb4ff8c, f_170f1b5cb20b, f_3bc44a1c4c49, f_35b7aedb1e1f, f_1d03742f2584, f_58d396f33635, f_d96d8b7682fc, f_ab804a390be6].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_1fe4675c92fa, f_e80262c059e8, f_156f5385ac45, f_b68515ec6d64, f_63c77e796522, f_d884666d1064, f_f6664f14684e, f_16c251e22cb2, f_e6747269fe36, f_583f843d8612].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_1f3212b2da9a, f_f8b0712722f9, f_11a333f0b4ed, f_784d9d82f4d1, f_1466852e77dc, f_dee4ae9fb621, f_882f87654428, f_1cef4fa6e83e, f_641a4dd65ca4, f_d2ca01b76ca8].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_b9ea631af6be, f_9f87cdbe9369, f_d242b5779416, f_ab05c115954a, f_ef53abb673a1, f_3b6c0374531f, f_df7b8c05e23f, f_1644be3afb3a, f_2a0c4ebe9a52, f_6d5205bd1a75].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8c53579bf3d6, f_c47fa3389ec4, f_4980d4f47363, f_4f0dc187ad1b, f_47fb13ccd037, f_5171e8dbf3d3, f_6efd02cc3c93, f_ea18fc5a6d92, f_8456574e52f5, f_98bc3ef56cf8].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_cdf3ad15bd8d, f_7e329a922efb, f_601bcea5823a, f_89641d28e53b, f_9f02e6d317b7, f_5d6374625e8a, f_3e462cb3842f, f_7a9649fe629d, f_fc398eb4ee11, f_935a9df8e62a].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_a0e091329272, f_0776e81b861f, f_88df49cf34fd, f_02ef8faabc31, f_c475d17804dd, f_5edf30ba278b, f_b38850e5712e, f_9ab98618deb8, f_d551579cd256, f_748ca3fabebf, f_92869170f5a8, f_7fa74ae590fa, f_86e20e87e8e3, f_850f646998f9, f_6472a7d8e1fd, f_31df6e0c0d7b, f_aee70b88ad35, f_a64498b4e69d, f_c46e62fc6e63, f_52fdeb810c65, f_99cc9b66f659, f_b93c9e197866, f_d55265185d02, f_973146a33728, f_20193daa4e15, f_fbe501b0851c, f_5dc82fc60a84, f_9791f129e8e7, f_ee69117a18fe, f_145f7e8eaeb3, f_f2a0dc4b17ee, f_e683bb511398, f_09fbeecc00c2, f_26ec547a4e35, f_bd32734666ab, f_631e8cd465e6, f_0e8f68b17d10, f_1b7933096efe, f_b20850b38895, f_944ffa92b432, f_f705f27d8106, f_7ac09e3ce0fb, f_7c397bb4ff8c, f_170f1b5cb20b, f_3bc44a1c4c49, f_35b7aedb1e1f, f_1d03742f2584, f_58d396f33635, f_d96d8b7682fc, f_ab804a390be6, f_1fe4675c92fa, f_e80262c059e8, f_156f5385ac45, f_b68515ec6d64, f_63c77e796522, f_d884666d1064, f_f6664f14684e, f_16c251e22cb2, f_e6747269fe36, f_583f843d8612, f_1f3212b2da9a, f_f8b0712722f9, f_11a333f0b4ed, f_784d9d82f4d1, f_1466852e77dc, f_dee4ae9fb621, f_882f87654428, f_1cef4fa6e83e, f_641a4dd65ca4, f_d2ca01b76ca8, f_b9ea631af6be, f_9f87cdbe9369, f_d242b5779416, f_ab05c115954a, f_ef53abb673a1, f_3b6c0374531f, f_df7b8c05e23f, f_1644be3afb3a, f_2a0c4ebe9a52, f_6d5205bd1a75, f_8c53579bf3d6, f_c47fa3389ec4, f_4980d4f47363, f_4f0dc187ad1b, f_47fb13ccd037, f_5171e8dbf3d3, f_6efd02cc3c93, f_ea18fc5a6d92, f_8456574e52f5, f_98bc3ef56cf8, f_cdf3ad15bd8d, f_7e329a922efb, f_601bcea5823a, f_89641d28e53b, f_9f02e6d317b7, f_5d6374625e8a, f_3e462cb3842f, f_7a9649fe629d, f_fc398eb4ee11, f_935a9df8e62a]

end CzLaw.Faults.Punctuation.F11
