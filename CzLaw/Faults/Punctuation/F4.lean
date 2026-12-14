import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_326.S0

namespace CzLaw.Faults.Punctuation.F4
open CzLaw

noncomputable def f_1d0212029e06 : Fault :=
  { id := "f_1d0212029e06"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s158, "1/j", some 54⟩
    words := "j) údaje stanovené přímo použitelným předpisem Evropské unie 67 ) v souvislosti s pobytem cizince na území České republiky, členského státu Evropské unie a státu, na který se takový předpis Evropské unie vztahuje."
    evidence := .parens (chars! "j) údaje stanovené přímo použitelným předpisem Evropské unie 67 ) v souvislosti s pobytem cizince na území České republiky, členského státu Evropské unie a státu, na který se takový předpis Evropské unie vztahuje.")
    note := "Unbalanced parentheses in § 158 odst. 1 písm. j) zákona č. 326/1999 Sb." }

noncomputable def f_2a7ac95872cf : Fault :=
  { id := "f_2a7ac95872cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s158, "8/w", some 96⟩
    words := "w) zákaz pobytu 46 ) , místo zákazu pobytu a doba jeho trvání, datu nabytí právní moci rozhodnutí soudu nebo správního orgánu o zákazu pobytu včetně uvedení čísla jednacího a označení soudu nebo správního orgánu, který rozhodl o zákazu pobytu,"
    evidence := .parens (chars! "w) zákaz pobytu 46 ) , místo zákazu pobytu a doba jeho trvání, datu nabytí právní moci rozhodnutí soudu nebo správního orgánu o zákazu pobytu včetně uvedení čísla jednacího a označení soudu nebo správního orgánu, který rozhodl o zákazu pobytu,")
    note := "Unbalanced parentheses in § 158 odst. 8 písm. w) zákona č. 326/1999 Sb." }

noncomputable def f_40b97d9029f5 : Fault :=
  { id := "f_40b97d9029f5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s159, "2", some 1⟩
    words := "(2) Cizinci lze na žádost podle zvláštního právního předpisu 23 ) sdělit údaje v rozsahu uvedeném v odstavci 1."
    evidence := .parens (chars! "(2) Cizinci lze na žádost podle zvláštního právního předpisu 23 ) sdělit údaje v rozsahu uvedeném v odstavci 1.")
    note := "Unbalanced parentheses in § 159 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_cee73cee35ea : Fault :=
  { id := "f_cee73cee35ea"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s159, "3", some 2⟩
    words := "(3) Údaje z informačních systémů vedených podle § 158 a § 158a odst. 1 se poskytují státním orgánům, pokud je potřebují k plnění svých úkolů, pokud tento zákon nestanoví jinak. Zpr"
    evidence := .compilerNote "unbalanced parentheses in § 159 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 159 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_d71465894a79 : Fault :=
  { id := "f_d71465894a79"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s159, "7", some 6⟩
    words := "(7) Ministerstvo předá údaje o cizinci , kterému bylo přiznáno právní postavení rezidenta na území 7c ) , příslušnému orgánu jiného členského státu Evropské unie, který dříve tomuto cizinci přiznal právní postavení rezidenta na území jiného členského státu."
    evidence := .parens (chars! "(7) Ministerstvo předá údaje o cizinci , kterému bylo přiznáno právní postavení rezidenta na území 7c ) , příslušnému orgánu jiného členského státu Evropské unie, který dříve tomuto cizinci přiznal právní postavení rezidenta na území jiného členského státu.")
    note := "Unbalanced parentheses in § 159 odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_c7897ced09a1 : Fault :=
  { id := "f_c7897ced09a1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s15b, "3/a/3", some 13⟩
    words := "3. se po dni 31. prosince 2020 stal narozením nebo osvojením potomkem rodičů, kteří jsou oba občany Spojeného království, 1 rodič je občanem Spojeného království a druhý je státním"
    evidence := .compilerNote "unbalanced parentheses in § 15b odst. 3 písm. a) bod 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 15b odst. 3 písm. a) bod 3 zákona č. 326/1999 Sb." }

noncomputable def f_657a314a8b6e : Fault :=
  { id := "f_657a314a8b6e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s160a, "", none⟩
    words := "§ 160a Přístup k informačnímu systému smluvních států V souladu s přímo použitelným předpisem Evropské unie 20a ) a mezinárodní smlouvou o odstraňování kontrol na společných hranicích 5a ) mají přístup k údajům vedeným v informačním systému smluvních států"
    evidence := .parens (chars! "§ 160a Přístup k informačnímu systému smluvních států V souladu s přímo použitelným předpisem Evropské unie 20a ) a mezinárodní smlouvou o odstraňování kontrol na společných hranicích 5a ) mají přístup k údajům vedeným v informačním systému smluvních států")
    note := "Unbalanced parentheses in § 160a zákona č. 326/1999 Sb." }

noncomputable def f_59cac40f223e : Fault :=
  { id := "f_59cac40f223e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "1/f/3", some 9⟩
    words := "3. vyžaduje závazné stanovisko 9b ) ministerstva, zda vycestování cizince je možné,"
    evidence := .parens (chars! "3. vyžaduje závazné stanovisko 9b ) ministerstva, zda vycestování cizince je možné,")
    note := "Unbalanced parentheses in § 163 odst. 1 písm. f) bod 3 zákona č. 326/1999 Sb." }

noncomputable def f_335c853cf616 : Fault :=
  { id := "f_335c853cf616"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "1/g", some 11⟩
    words := "g) podává žádost o povolení průvozu leteckou cestou u příslušného orgánu členského státu Evropské unie nebo jiného státu, který uplatňuje společný postup 20 ) , jde-li o průvoz leteckou cestou, vyřizuje žádosti o povolení průvozu leteckou cestou,"
    evidence := .parens (chars! "g) podává žádost o povolení průvozu leteckou cestou u příslušného orgánu členského státu Evropské unie nebo jiného státu, který uplatňuje společný postup 20 ) , jde-li o průvoz leteckou cestou, vyřizuje žádosti o povolení průvozu leteckou cestou,")
    note := "Unbalanced parentheses in § 163 odst. 1 písm. g) zákona č. 326/1999 Sb." }

noncomputable def f_08033472eb8e : Fault :=
  { id := "f_08033472eb8e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "1/j", some 14⟩
    words := "j) vyžaduje výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup."
    evidence := .parens (chars! "j) vyžaduje výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup.")
    note := "Unbalanced parentheses in § 163 odst. 1 písm. j) zákona č. 326/1999 Sb." }

noncomputable def f_56cd38b76ee9 : Fault :=
  { id := "f_56cd38b76ee9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "2/c", some 34⟩
    words := "c) rozhoduje o úhradě nákladů spojených se správním vyhoštěním zajištěného cizince , je-li cizinec zajištěn podle zvláštního právního předpisu 42 ) ,"
    evidence := .parens (chars! "c) rozhoduje o úhradě nákladů spojených se správním vyhoštěním zajištěného cizince , je-li cizinec zajištěn podle zvláštního právního předpisu 42 ) ,")
    note := "Unbalanced parentheses in § 163 odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_0c50bcb5557f : Fault :=
  { id := "f_0c50bcb5557f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "2/i", some 39⟩
    words := "i) zasílá zastupitelskému úřadu stanovisko, zda je žadatel považován za hrozbu pro veřejný pořádek, vnitřní bezpečnost nebo veřejné zdraví podle přímo použitelného předpisu Evropské unie 1 ) nebo pro mezinárodní vztahy jednoho nebo více členských států 27 ) ,"
    evidence := .parens (chars! "i) zasílá zastupitelskému úřadu stanovisko, zda je žadatel považován za hrozbu pro veřejný pořádek, vnitřní bezpečnost nebo veřejné zdraví podle přímo použitelného předpisu Evropské unie 1 ) nebo pro mezinárodní vztahy jednoho nebo více členských států 27 ) ,")
    note := "Unbalanced parentheses in § 163 odst. 2 písm. i) zákona č. 326/1999 Sb." }

noncomputable def f_5db710c4c692 : Fault :=
  { id := "f_5db710c4c692"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s163, "2/j", some 40⟩
    words := "j) působí jako orgán určený pro Vízový informační systém 68 ) ,"
    evidence := .parens (chars! "j) působí jako orgán určený pro Vízový informační systém 68 ) ,")
    note := "Unbalanced parentheses in § 163 odst. 2 písm. j) zákona č. 326/1999 Sb." }

noncomputable def f_421a5780d83f : Fault :=
  { id := "f_421a5780d83f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s164, "1/d", some 4⟩
    words := "d) vyžaduje výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup,"
    evidence := .parens (chars! "d) vyžaduje výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup,")
    note := "Unbalanced parentheses in § 164 odst. 1 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_45d8399d5390 : Fault :=
  { id := "f_45d8399d5390"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s164, "1/k", some 11⟩
    words := "k) rozhoduje o hrazení nákladů spojených s pobytem zajištěného cizince na území a jeho vycestováním z území, je-li cizinec zajištěn podle zvláštního právního předpisu 42 ) ,"
    evidence := .parens (chars! "k) rozhoduje o hrazení nákladů spojených s pobytem zajištěného cizince na území a jeho vycestováním z území, je-li cizinec zajištěn podle zvláštního právního předpisu 42 ) ,")
    note := "Unbalanced parentheses in § 164 odst. 1 písm. k) zákona č. 326/1999 Sb." }

noncomputable def f_da490395132f : Fault :=
  { id := "f_da490395132f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s164, "1/q", some 17⟩
    words := "q) vyžaduje závazné stanovisko 9b ) ministerstva, zda vycestování cizince je možné,"
    evidence := .parens (chars! "q) vyžaduje závazné stanovisko 9b ) ministerstva, zda vycestování cizince je možné,")
    note := "Unbalanced parentheses in § 164 odst. 1 písm. q) zákona č. 326/1999 Sb." }

noncomputable def f_eda42f69c55a : Fault :=
  { id := "f_eda42f69c55a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s164, "3", some 30⟩
    words := "(3) Odbor cizinecké policie, v době platnosti rozhodnutí o zajišťování ochrany vnitřních hranic podle zvláštního právního předpisu 3b ) , dále"
    evidence := .parens (chars! "(3) Odbor cizinecké policie, v době platnosti rozhodnutí o zajišťování ochrany vnitřních hranic podle zvláštního právního předpisu 3b ) , dále")
    note := "Unbalanced parentheses in § 164 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_db9b568e62e2 : Fault :=
  { id := "f_db9b568e62e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s165a, "1/a", some 1⟩
    words := "a) snímat daktyloskopické otisky a pořizovat obrazové záznamy na základě přímo použitelného předpisu Evropské unie 66 ) ,"
    evidence := .parens (chars! "a) snímat daktyloskopické otisky a pořizovat obrazové záznamy na základě přímo použitelného předpisu Evropské unie 66 ) ,")
    note := "Unbalanced parentheses in § 165a odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_f55b0cb200fb : Fault :=
  { id := "f_f55b0cb200fb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s165a, "2", some 13⟩
    words := "(2) Ministerstvo je dále oprávněno v řízení podle tohoto zákona požadovat vydání výpisu nebo opisu z evidence Rejstříku trestů 24a ) . V řízení o vydání povolení k dlouhodobému pob"
    evidence := .compilerNote "unbalanced parentheses in § 165a odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 165a odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_23a44273c420 : Fault :=
  { id := "f_23a44273c420"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s165a, "4", some 15⟩
    words := "(4) Žádost o výpis nebo opis z evidence Rejstříku trestů 24a ) nebo opis z evidence přestupků a výpis nebo opis z evidence Rejstříku trestů a opis z evidence přestupků se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup."
    evidence := .parens (chars! "(4) Žádost o výpis nebo opis z evidence Rejstříku trestů 24a ) nebo opis z evidence přestupků a výpis nebo opis z evidence Rejstříku trestů a opis z evidence přestupků se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup.")
    note := "Unbalanced parentheses in § 165a odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_0b9278d5f1c4 : Fault :=
  { id := "f_0b9278d5f1c4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s166, "3", some 2⟩
    words := "(3) Ministerstvo zahraničních věcí plní úkoly správce odpovědného za zpracování osobních údajů ve Vízovém informačním systému 60 ) , které do systému vkládá."
    evidence := .parens (chars! "(3) Ministerstvo zahraničních věcí plní úkoly správce odpovědného za zpracování osobních údajů ve Vízovém informačním systému 60 ) , které do systému vkládá.")
    note := "Unbalanced parentheses in § 166 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_dacf36ea3db5 : Fault :=
  { id := "f_dacf36ea3db5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167, "1/a", some 1⟩
    words := "a) vyžadovat výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup,"
    evidence := .parens (chars! "a) vyžadovat výpis nebo opis z evidence Rejstříku trestů 24a ) ; žádost a výpis nebo opis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup,")
    note := "Unbalanced parentheses in § 167 odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_9870e5591b7f : Fault :=
  { id := "f_9870e5591b7f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167, "1/i", some 11⟩
    words := "i) zadržet peněžní prostředky cizince zajištěného podle zvláštního právního předpisu 16b ) ,"
    evidence := .parens (chars! "i) zadržet peněžní prostředky cizince zajištěného podle zvláštního právního předpisu 16b ) ,")
    note := "Unbalanced parentheses in § 167 odst. 1 písm. i) zákona č. 326/1999 Sb." }

noncomputable def f_9a9c965a40d0 : Fault :=
  { id := "f_9a9c965a40d0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167, "1/l", some 14⟩
    words := "l) snímat daktyloskopické otisky a pořizovat obrazové záznamy na základě přímo použitelného předpisu Evropské unie 5a ) v souvislosti s vydáním cestovního dokladu podle zvláštního právního předpisu 2 ) ,"
    evidence := .parens (chars! "l) snímat daktyloskopické otisky a pořizovat obrazové záznamy na základě přímo použitelného předpisu Evropské unie 5a ) v souvislosti s vydáním cestovního dokladu podle zvláštního právního předpisu 2 ) ,")
    note := "Unbalanced parentheses in § 167 odst. 1 písm. l) zákona č. 326/1999 Sb." }

noncomputable def f_8277bac30bce : Fault :=
  { id := "f_8277bac30bce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167a, "1", some 0⟩
    words := "(1) Policie plní úkoly správce odpovědného za zpracování osobních údajů ve Vízovém informačním systému 60 ) , které do systému vkládá."
    evidence := .parens (chars! "(1) Policie plní úkoly správce odpovědného za zpracování osobních údajů ve Vízovém informačním systému 60 ) , které do systému vkládá.")
    note := "Unbalanced parentheses in § 167a odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_bf528407aa3f : Fault :=
  { id := "f_bf528407aa3f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167a, "2", some 1⟩
    words := "(2) Policie plní úkoly správce odpovědného za zpracování osobních údajů v Systému vstupu/výstupu 61 ) ."
    evidence := .parens (chars! "(2) Policie plní úkoly správce odpovědného za zpracování osobních údajů v Systému vstupu/výstupu 61 ) .")
    note := "Unbalanced parentheses in § 167a odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_bf7931e71a4b : Fault :=
  { id := "f_bf7931e71a4b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s167a, "3", some 2⟩
    words := "(3) Policie je správcem osobních údajů zpracovávaných orgány České republiky v rámci EUROSUR ve smyslu čl. 89 odst. 1 nařízení Evropského parlamentu a Rady (EU) 2019/1896 62 ) ."
    evidence := .parens (chars! "(3) Policie je správcem osobních údajů zpracovávaných orgány České republiky v rámci EUROSUR ve smyslu čl. 89 odst. 1 nařízení Evropského parlamentu a Rady (EU) 2019/1896 62 ) .")
    note := "Unbalanced parentheses in § 167a odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_2d43f98b09a2 : Fault :=
  { id := "f_2d43f98b09a2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s17, "b", some 1⟩
    words := "b) na základě krátkodobého víza uděleného podle přímo použitelného předpisu Evropské unie 27 ) , nebo"
    evidence := .parens (chars! "b) na základě krátkodobého víza uděleného podle přímo použitelného předpisu Evropské unie 27 ) , nebo")
    note := "Unbalanced parentheses in § 17 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_a58f80a8c51e : Fault :=
  { id := "f_a58f80a8c51e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s170a, "6/e", some 13⟩
    words := "e) podle zákona upravujícího zabezpečování státní politiky zaměstnanosti 44 ) spáchaného tím, že zprostředkoval zaměstnání bez povolení nebo umožnil výkon nelegální práce, nebo"
    evidence := .parens (chars! "e) podle zákona upravujícího zabezpečování státní politiky zaměstnanosti 44 ) spáchaného tím, že zprostředkoval zaměstnání bez povolení nebo umožnil výkon nelegální práce, nebo")
    note := "Unbalanced parentheses in § 170a odst. 6 písm. e) zákona č. 326/1999 Sb." }

noncomputable def f_261a4b777bce : Fault :=
  { id := "f_261a4b777bce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s171, "2", some 4⟩
    words := "(2) Pokud rozhodnutí o neudělení krátkodobého víza bylo vydáno na základě stanoviska policie, které obsahuje informace, že by žadatel mohl být považován za hrozbu pro veřejný pořád"
    evidence := .compilerNote "unbalanced parentheses in § 171 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 171 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_cbf404d69c4c : Fault :=
  { id := "f_cbf404d69c4c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s171, "3", some 5⟩
    words := "(3) Pokud rozhodnutí o neudělení krátkodobého víza bylo vydáno na základě záznamu pro účely odepření vstupu vloženém do informačního systému smluvních států 27 ) , jsou tyto důvody z přezkoumání soudem vyloučeny."
    evidence := .parens (chars! "(3) Pokud rozhodnutí o neudělení krátkodobého víza bylo vydáno na základě záznamu pro účely odepření vstupu vloženém do informačního systému smluvních států 27 ) , jsou tyto důvody z přezkoumání soudem vyloučeny.")
    note := "Unbalanced parentheses in § 171 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_6f1aa52a25c0 : Fault :=
  { id := "f_6f1aa52a25c0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s172, "1", some 0⟩
    words := "(1) Žaloba proti správnímu rozhodnutí 26 ) musí být podána do 30 dnů od doručení rozhodnutí správního orgánu v posledním stupni nebo ode dne sdělení jiného rozhodnutí správního orgánu, pokud není dále stanoveno jinak. Zmeškání lhůty nelze prominout."
    evidence := .parens (chars! "(1) Žaloba proti správnímu rozhodnutí 26 ) musí být podána do 30 dnů od doručení rozhodnutí správního orgánu v posledním stupni nebo ode dne sdělení jiného rozhodnutí správního orgánu, pokud není dále stanoveno jinak. Zmeškání lhůty nelze prominout.")
    note := "Unbalanced parentheses in § 172 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c086d448a58e : Fault :=
  { id := "f_c086d448a58e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s174, "2", some 3⟩
    words := "(2) Za účelem doložení trestní zachovalosti si příslušný orgán vyžádá výpis z evidence Rejstříku trestů 24a ) . Žádost a výpis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup."
    evidence := .parens (chars! "(2) Za účelem doložení trestní zachovalosti si příslušný orgán vyžádá výpis z evidence Rejstříku trestů 24a ) . Žádost a výpis z evidence Rejstříku trestů se předávají v elektronické podobě, a to způsobem umožňujícím dálkový přístup.")
    note := "Unbalanced parentheses in § 174 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_4be7a0836ff2 : Fault :=
  { id := "f_4be7a0836ff2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s176b, "1", some 0⟩
    words := "(1) Cizinec , který je v době nabytí právní moci rozhodnutí podle zvláštního právního předpisu 2 ) umístěn v přijímacím středisku na mezinárodním letišti, si hradí náklady spojené s pobytem v tomto středisku až do vycestování mimo území z vlastních prostředků."
    evidence := .parens (chars! "(1) Cizinec , který je v době nabytí právní moci rozhodnutí podle zvláštního právního předpisu 2 ) umístěn v přijímacím středisku na mezinárodním letišti, si hradí náklady spojené s pobytem v tomto středisku až do vycestování mimo území z vlastních prostředků.")
    note := "Unbalanced parentheses in § 176b odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_17469ff4e403 : Fault :=
  { id := "f_17469ff4e403"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s178b, "1", some 0⟩
    words := "(1) Zaměstnáním se pro účely tohoto zákona rozumí výkon činnosti, ke které cizinec potřebuje povolení k zaměstnání 8e ) , zaměstnaneckou kartu nebo modrou kartu. Za zaměstnání se r"
    evidence := .compilerNote "unbalanced parentheses in § 178b odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 178b odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_71f77979c90c : Fault :=
  { id := "f_71f77979c90c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s178b, "2", some 1⟩
    words := "(2) Zaměstnavatelem se pro účely tohoto zákona rozumí právnická nebo fyzická osoba, která cizince zaměstnala, a cizinec pro výkon takové činnosti potřebuje povolení k zaměstnání 8e"
    evidence := .compilerNote "unbalanced parentheses in § 178b odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 178b odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_0b19442e9918 : Fault :=
  { id := "f_0b19442e9918"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s178b, "4", some 3⟩
    words := "(4) Za zaměstnání se pro účely tohoto zákona nepovažuje, jde-li o cizince vyslaného svým zahraničním zaměstnavatelem za účelem zvyšování dovedností a kvalifikace na základě smlouvy"
    evidence := .compilerNote "unbalanced parentheses in § 178b odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 178b odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_4e61f417411b : Fault :=
  { id := "f_4e61f417411b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s178c, "", none⟩
    words := "§ 178c Právní mocí rozhodnutí o povolení k trvalému pobytu zaniká platnost dříve vydaného pobytového oprávnění. Udělením pobytového oprávnění podle zvláštního právního předpisu 2 ) , 3a ) zaniká platnost oprávnění k pobytu vydaného podle tohoto zákona."
    evidence := .parens (chars! "§ 178c Právní mocí rozhodnutí o povolení k trvalému pobytu zaniká platnost dříve vydaného pobytového oprávnění. Udělením pobytového oprávnění podle zvláštního právního předpisu 2 ) , 3a ) zaniká platnost oprávnění k pobytu vydaného podle tohoto zákona.")
    note := "Unbalanced parentheses in § 178c zákona č. 326/1999 Sb." }

noncomputable def f_d910424f91d9 : Fault :=
  { id := "f_d910424f91d9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "a", some 0⟩
    words := "a) stanoví-li tak přímo použitelný předpis Evropské unie 6a ) a není-li v souladu s tímto právním předpisem mezinárodní smlouvou nebo nařízením vlády [ § 181 písm. a) ] stanoveno jinak,"
    evidence := .parens (chars! "a) stanoví-li tak přímo použitelný předpis Evropské unie 6a ) a není-li v souladu s tímto právním předpisem mezinárodní smlouvou nebo nařízením vlády [ § 181 písm. a) ] stanoveno jinak,")
    note := "Unbalanced parentheses in § 18 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_e29f6312965a : Fault :=
  { id := "f_e29f6312965a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "b", some 1⟩
    words := "b) stanoví-li tak v souladu s přímo použitelným předpisem Evropské unie 6a ) mezinárodní smlouva nebo vláda svým nařízením [ § 181 písm. b) ],"
    evidence := .parens (chars! "b) stanoví-li tak v souladu s přímo použitelným předpisem Evropské unie 6a ) mezinárodní smlouva nebo vláda svým nařízením [ § 181 písm. b) ],")
    note := "Unbalanced parentheses in § 18 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_3bff2bb46ca9 : Fault :=
  { id := "f_3bff2bb46ca9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "c", some 2⟩
    words := "c) je-li občanem Evropské unie, 1b )"
    evidence := .parens (chars! "c) je-li občanem Evropské unie, 1b )")
    note := "Unbalanced parentheses in § 18 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_adbf1ce75775 : Fault :=
  { id := "f_adbf1ce75775"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "d/2", some 5⟩
    words := "2. umístěn v policejní cele 7 ) nebo v zařízení; tento cizinec současně může po dobu tohoto umístění pobývat na území i bez cestovního dokladu,"
    evidence := .parens (chars! "2. umístěn v policejní cele 7 ) nebo v zařízení; tento cizinec současně může po dobu tohoto umístění pobývat na území i bez cestovního dokladu,")
    note := "Unbalanced parentheses in § 18 písm. d) bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_fcdd241c24df : Fault :=
  { id := "f_fcdd241c24df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "d/4", some 7⟩
    words := "4. jako nezletilé dítě na základě předběžného opatření příslušného orgánu umístěn do zařízení pro děti vyžadující okamžitou pomoc 28 ) anebo do ústavu pro péči o děti nebo na základě předběžného opatření příslušného orgánu nebo rozhodnutí příslušného orgánu sociálně-právní ochrany dětí svěřen do péče fyzické osoby,"
    evidence := .parens (chars! "4. jako nezletilé dítě na základě předběžného opatření příslušného orgánu umístěn do zařízení pro děti vyžadující okamžitou pomoc 28 ) anebo do ústavu pro péči o děti nebo na základě předběžného opatření příslušného orgánu nebo rozhodnutí příslušného orgánu sociálně-právní ochrany dětí svěřen do péče fyzické osoby,")
    note := "Unbalanced parentheses in § 18 písm. d) bod 4 zákona č. 326/1999 Sb." }

noncomputable def f_1df706cb2892 : Fault :=
  { id := "f_1df706cb2892"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s18, "d/6", some 9⟩
    words := "6. žákem, který není státním příslušníkem členského státu Evropské unie, ale který má bydliště v jiném členském státě Evropské unie a cestuje na školní výlet v rámci Evropské unie "
    evidence := .compilerNote "unbalanced parentheses in § 18 písm. d) bod 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 18 písm. d) bod 6 zákona č. 326/1999 Sb." }

noncomputable def f_3677f837a71d : Fault :=
  { id := "f_3677f837a71d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180, "6/c", some 8⟩
    words := "c) jestliže zvoucí osoba na požádání policie neprokáže schopnost splnit závazek, který stanoví přímo použitelný předpis Evropské unie 27 ) ,"
    evidence := .parens (chars! "c) jestliže zvoucí osoba na požádání policie neprokáže schopnost splnit závazek, který stanoví přímo použitelný předpis Evropské unie 27 ) ,")
    note := "Unbalanced parentheses in § 180 odst. 6 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_677ad65d93b9 : Fault :=
  { id := "f_677ad65d93b9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180, "7/b", some 14⟩
    words := "b) disponuje prostředky ve výši 0,25 násobku částky existenčního minima 6 ) za každý den pobytu na území, pokud cizinec nebude ubytován u zvoucí osoby, nebo"
    evidence := .parens (chars! "b) disponuje prostředky ve výši 0,25 násobku částky existenčního minima 6 ) za každý den pobytu na území, pokud cizinec nebude ubytován u zvoucí osoby, nebo")
    note := "Unbalanced parentheses in § 180 odst. 7 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_679345819800 : Fault :=
  { id := "f_679345819800"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180b, "1", some 0⟩
    words := "(1) Identifikační průkaz je veřejná listina , kterou členům zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 ) akreditovaných v České republice a jejich rodinným příslušníkům vydává Ministerstvo zahraničních věcí."
    evidence := .parens (chars! "(1) Identifikační průkaz je veřejná listina , kterou členům zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 ) akreditovaných v České republice a jejich rodinným příslušníkům vydává Ministerstvo zahraničních věcí.")
    note := "Unbalanced parentheses in § 180b odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_26d3b95ff3fd : Fault :=
  { id := "f_26d3b95ff3fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180b, "3", some 5⟩
    words := "(3) Dobu platnosti identifikačního průkazu lze opakovaně prodloužit na celkovou dobu pobytu nejvýše 10 let, s výjimkou doby pobytu vedoucích diplomatických misí, konzulárních úřadů"
    evidence := .compilerNote "unbalanced parentheses in § 180b odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180b odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_668af66b263a : Fault :=
  { id := "f_668af66b263a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180d, "", none⟩
    words := "§ 180d Dodatečné potvrzení údaje o vstupu do cestovního dokladu cizince Policie cizinci , který v cestovním dokladu nemá vyznačeno datum a místo vstupu na území, na požádání a za podmínek stanovených přímo použitelným předpisem Evropské unie 1 ) tyto údaje dodatečně potvrdí."
    evidence := .parens (chars! "§ 180d Dodatečné potvrzení údaje o vstupu do cestovního dokladu cizince Policie cizinci , který v cestovním dokladu nemá vyznačeno datum a místo vstupu na území, na požádání a za podmínek stanovených přímo použitelným předpisem Evropské unie 1 ) tyto údaje dodatečně potvrdí.")
    note := "Unbalanced parentheses in § 180d zákona č. 326/1999 Sb." }

noncomputable def f_7a80094b2476 : Fault :=
  { id := "f_7a80094b2476"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180e, "1/c", some 3⟩
    words := "c) odepření vstupu na území podle přímo použitelného předpisu Evropské unie 1 ) , nebo"
    evidence := .parens (chars! "c) odepření vstupu na území podle přímo použitelného předpisu Evropské unie 1 ) , nebo")
    note := "Unbalanced parentheses in § 180e odst. 1 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_721aaeeeeb87 : Fault :=
  { id := "f_721aaeeeeb87"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180e, "7", some 10⟩
    words := "(7) Ministerstvo posuzuje soulad důvodů neudělení krátkodobého víza na hraničním přechodu s důvody stanovenými přímo použitelným předpisem Evropské unie 6a ) , a jde-li o rodinného"
    evidence := .compilerNote "unbalanced parentheses in § 180e odst. 7 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180e odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_c7a1263d4914 : Fault :=
  { id := "f_c7a1263d4914"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180e, "8", some 11⟩
    words := "(8) Ředitelství služby cizinecké policie posuzuje soulad důvodů zrušení platnosti krátkodobého víza, není-li stanovena působnost Ministerstva zahraničních věcí, s důvody stanoveným"
    evidence := .compilerNote "unbalanced parentheses in § 180e odst. 8 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180e odst. 8 zákona č. 326/1999 Sb." }

noncomputable def f_94feb0b7c056 : Fault :=
  { id := "f_94feb0b7c056"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180i, "1", some 0⟩
    words := "(1) Požadavky na cestovní zdravotní pojištění stanoví přímo použitelný předpis Evropské unie 27 ) ."
    evidence := .parens (chars! "(1) Požadavky na cestovní zdravotní pojištění stanoví přímo použitelný předpis Evropské unie 27 ) .")
    note := "Unbalanced parentheses in § 180i odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_980a9de23023 : Fault :=
  { id := "f_980a9de23023"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180i, "2", some 1⟩
    words := "(2) Doklad o cestovním zdravotním pojištění podle odstavce 1 se od cizince nevyžaduje, pokud je zdravotně pojištěn podle zvláštního právního předpisu 33 ) , pokud jsou náklady spoj"
    evidence := .compilerNote "unbalanced parentheses in § 180i odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180i odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_ce96eab464fb : Fault :=
  { id := "f_ce96eab464fb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180j, "2/a", some 2⟩
    words := "a) u pojišťovny oprávněné provozovat toto pojištění na území 45 ) ,"
    evidence := .parens (chars! "a) u pojišťovny oprávněné provozovat toto pojištění na území 45 ) ,")
    note := "Unbalanced parentheses in § 180j odst. 2 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_f923412d6a41 : Fault :=
  { id := "f_f923412d6a41"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180j, "2/b", some 3⟩
    words := "b) u pojišťovny, která je oprávněna takové pojištění provozovat v ostatních členských státech Evropské unie anebo ve státě, který je vázán Smlouvou o Evropském hospodářském prostoru 1d ) , nebo ve státě, jehož cestovní doklad cizinec vlastní, popřípadě v jiném státě, ve kterém má cizinec povolen pobyt."
    evidence := .parens (chars! "b) u pojišťovny, která je oprávněna takové pojištění provozovat v ostatních členských státech Evropské unie anebo ve státě, který je vázán Smlouvou o Evropském hospodářském prostoru 1d ) , nebo ve státě, jehož cestovní doklad cizinec vlastní, popřípadě v jiném státě, ve kterém má cizinec povolen pobyt.")
    note := "Unbalanced parentheses in § 180j odst. 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_13a443ef24df : Fault :=
  { id := "f_13a443ef24df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180j, "4", some 7⟩
    words := "(4) Doklad o cestovním zdravotním pojištění podle odstavce 1 se od cizince nevyžaduje, je-li zdravotně pojištěn podle zvláštního právního předpisu 33 ) , jsou-li náklady spojené s "
    evidence := .compilerNote "unbalanced parentheses in § 180j odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180j odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_81b0992cf52d : Fault :=
  { id := "f_81b0992cf52d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180j, "5", some 8⟩
    words := "(5) Vstupuje-li cizinec na území České republiky s dokladem o cestovním zdravotním pojištění podle odstavce 1 , je povinen nejpozději do 90 dnů ode dne vstupu na území České republ"
    evidence := .compilerNote "unbalanced parentheses in § 180j odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 180j odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_c51c5a254afe : Fault :=
  { id := "f_c51c5a254afe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s180j, "6", some 9⟩
    words := "(6) Cestovní zdravotní pojištění v případě žádosti o vízum k pobytu nad 90 dnů, je-li o něj žádáno na území, nebo o prodloužení doby pobytu na území, může být sjednáno pouze u pojišťovny oprávněné provozovat toto pojištění na území 45 ) a musí být sjednáno v rozsahu komplexní zdravotní péče ve smyslu odstavce 8 ."
    evidence := .parens (chars! "(6) Cestovní zdravotní pojištění v případě žádosti o vízum k pobytu nad 90 dnů, je-li o něj žádáno na území, nebo o prodloužení doby pobytu na území, může být sjednáno pouze u pojišťovny oprávněné provozovat toto pojištění na území 45 ) a musí být sjednáno v rozsahu komplexní zdravotní péče ve smyslu odstavce 8 .")
    note := "Unbalanced parentheses in § 180j odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_e66533c5f038 : Fault :=
  { id := "f_e66533c5f038"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s181, "", none⟩
    words := "§ 181 Vláda České republiky může v rozsahu stanoveném přímo použitelným předpisem Evropské unie 6a ) nařízením stanovit, že"
    evidence := .parens (chars! "§ 181 Vláda České republiky může v rozsahu stanoveném přímo použitelným předpisem Evropské unie 6a ) nařízením stanovit, že")
    note := "Unbalanced parentheses in § 181 zákona č. 326/1999 Sb." }

noncomputable def f_05236ed0c2af : Fault :=
  { id := "f_05236ed0c2af"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s182, "1/b", some 2⟩
    words := "b) po projednání s Ministerstvem zahraničních věcí v návaznosti na přímo použitelný předpis Evropské unie 27 ) , kteří cizinci mohou pobývat v tranzitním prostoru mezinárodního letiště na území pouze na základě uděleného letištního průjezdního víza,"
    evidence := .parens (chars! "b) po projednání s Ministerstvem zahraničních věcí v návaznosti na přímo použitelný předpis Evropské unie 27 ) , kteří cizinci mohou pobývat v tranzitním prostoru mezinárodního letiště na území pouze na základě uděleného letištního průjezdního víza,")
    note := "Unbalanced parentheses in § 182 odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_4d08e5cef841 : Fault :=
  { id := "f_4d08e5cef841"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s184a, "", none⟩
    words := "§ 184a Česká republika na základě závazků, které převzala ratifikací Úmluvy o právech dítěte 53 ) , jakožto mezinárodní smlouvy o lidských právech a základních svobodách podle čl. "
    evidence := .compilerNote "unbalanced parentheses in § 184a zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 184a zákona č. 326/1999 Sb." }

noncomputable def f_67995879fced : Fault :=
  { id := "f_67995879fced"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "2", some 1⟩
    words := "Od poplatku je osvobozeno vydání cestovní přílohy dětem do 15 let.“."
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 2 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_792c9a538673 : Fault :=
  { id := "f_792c9a538673"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "2", some 1⟩
    words := "„Osvobození:"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 186 bod 2 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_390933d33045 : Fault :=
  { id := "f_390933d33045"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "3", some 5⟩
    words := "Správní orgán nevybere poplatek za vydání cestovního dokladu z moci úřední.“."
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 3 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_6b8eb0b2e964 : Fault :=
  { id := "f_6b8eb0b2e964"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "4", some 8⟩
    words := "„Položka 100"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 186 bod 4 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_7cfb671fb390 : Fault :=
  { id := "f_7cfb671fb390"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "4", some 8⟩
    words := "Správní orgán nevybere poplatek za vydání průkazu povolení k pobytu náhradou za rozhodnutí o povolení k pobytu a za vydání tohoto průkazu náhradou za potvrzení o oprávnění k trvalé"
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 4 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_0920e9a2bf70 : Fault :=
  { id := "f_0920e9a2bf70"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "5", some 13⟩
    words := "„Položka 101"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 186 bod 5 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_2e1af9be9e7c : Fault :=
  { id := "f_2e1af9be9e7c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "5", some 13⟩
    words := "Správní orgán nevybere poplatek, pokud provádí zpoplatňovaný úkon podle této položky z moci úřední.“."
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 5 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_9b5e30af991c : Fault :=
  { id := "f_9b5e30af991c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "6", some 27⟩
    words := "„ 1. Udělení"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 186 bod 6 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_c03191fcb99e : Fault :=
  { id := "f_c03191fcb99e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "6", some 27⟩
    words := "a) Víza k pobytu do 90 dnů jednorázového, průjezdního víza jednosměrného, letištního víza jednosměrného Kč 800,- b) Víza k pobytu do 90 dnů vícenásobného Kč 3000,- c) Víza k pobytu"
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 6 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_77ae5c2f0c9e : Fault :=
  { id := "f_77ae5c2f0c9e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "7", some 31⟩
    words := "„Osvobození:"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 186 bod 7 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_fa1b846cad6a : Fault :=
  { id := "f_fa1b846cad6a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s186, "7", some 31⟩
    words := "- udělení víza za účelem studia, je-li zachována vzájemnost.“."
    evidence := .compilerNote "unbalanced Czech quotes (0 vs 1)"
    note := "Unbalanced Czech quotation marks in § 186 bod 7 zákona č. 326/1999 Sb. (opening „ = 0, closing “ = 1)" }

noncomputable def f_4d95bbfb74ca : Fault :=
  { id := "f_4d95bbfb74ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "(1) Jestliže orgán Policie České republiky (dále jen „policie“) pravomocně rozhodl podle zvláštního právního předpisu 34e ) o zajištění cizince, může se cizinec obrátit na soud s n"
    evidence := .compilerNote "unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_583879f8a4a4 : Fault :=
  { id := "f_583879f8a4a4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "(4) Návrh podle odstavce 2 musí kromě obecných náležitostí (§ 42 odst. 4, § 79 odst. 1) obsahovat označení rozhodnutí, jímž bylo pravomocně rozhodnuto o zajištění navrhovatele, mus"
    evidence := .compilerNote "unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_5b3cd6f79b83 : Fault :=
  { id := "f_5b3cd6f79b83"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "(3) Návrh podle odstavce 1 musí kromě obecných náležitostí (§ 42 odst. 4) obsahovat označení účastníků řízení, označení rozhodnutí, které napadá, uvedení důvodů, v čem navrhovatel "
    evidence := .compilerNote "unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_7ac547c6edf5 : Fault :=
  { id := "f_7ac547c6edf5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "2. Za § 200n se vkládají nové § 200o až 200u, které včetně nadpisu a poznámky pod čarou č. 34e) zní:"
    evidence := .parens (chars! "2. Za § 200n se vkládají nové § 200o až 200u, které včetně nadpisu a poznámky pod čarou č. 34e) zní:")
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_8a654af2b052 : Fault :=
  { id := "f_8a654af2b052"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "34e ) Zákon č. 326/1999 Sb., o pobytu cizinců na území České republiky a o změně některých zákonů.“."
    evidence := .parens (chars! "34e ) Zákon č. 326/1999 Sb., o pobytu cizinců na území České republiky a o změně některých zákonů.“.")
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_f1fd4d525dba : Fault :=
  { id := "f_f1fd4d525dba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "(2) Jestliže nebylo ukončeno zajištění cizince podle zvláštního právního předpisu, 34e ) může se cizinec obrátit na soud s návrhem, aby nařídil jeho propuštění na svobodu z důvodu, že nejsou splněny podmínky pro trvání jeho zajištění stanovené zvláštním právním předpisem."
    evidence := .parens (chars! "(2) Jestliže nebylo ukončeno zajištění cizince podle zvláštního právního předpisu, 34e ) může se cizinec obrátit na soud s návrhem, aby nařídil jeho propuštění na svobodu z důvodu, že nejsou splněny podmínky pro trvání jeho zajištění stanovené zvláštním právním předpisem.")
    note := "Unbalanced parentheses in § 188 bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_f906cb204e18 : Fault :=
  { id := "f_f906cb204e18"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s188, "2", some 1⟩
    words := "„Řízení o zákonnosti zajištění cizince a o jeho propuštění"
    evidence := .compilerNote "unbalanced Czech quotes (1 vs 0)"
    note := "Unbalanced Czech quotation marks in § 188 bod 2 zákona č. 326/1999 Sb. (opening „ = 1, closing “ = 0)" }

noncomputable def f_554a6acbbb02 : Fault :=
  { id := "f_554a6acbbb02"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s2, "a", some 0⟩
    words := "a) je žadatelem o udělení mezinárodní ochrany, cizincem , který je strpěn na území, azylantem nebo osobou požívající doplňkové ochrany 2 ) , nestanoví-li tento zákon nebo zvláštní právní předpis jinak,"
    evidence := .parens (chars! "a) je žadatelem o udělení mezinárodní ochrany, cizincem , který je strpěn na území, azylantem nebo osobou požívající doplňkové ochrany 2 ) , nestanoví-li tento zákon nebo zvláštní právní předpis jinak,")
    note := "Unbalanced parentheses in § 2 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_d664d2aceb29 : Fault :=
  { id := "f_d664d2aceb29"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s2, "b", some 1⟩
    words := "b) pobývá na území na základě zvláštního právního předpisu upravujícího přechodný pobyt cizích ozbrojených sil na území, 3 )"
    evidence := .parens (chars! "b) pobývá na území na základě zvláštního právního předpisu upravujícího přechodný pobyt cizích ozbrojených sil na území, 3 )")
    note := "Unbalanced parentheses in § 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_53b6598674c6 : Fault :=
  { id := "f_53b6598674c6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s2, "c", some 2⟩
    words := "c) požádal Českou republiku o udělení oprávnění k pobytu za účelem poskytnutí dočasné ochrany na území, a cizince, který pobývá na území na základě uděleného oprávnění k pobytu za účelem dočasné ochrany, pokud tento zákon nebo zvláštní právní předpis 3a ) nestanoví jinak."
    evidence := .parens (chars! "c) požádal Českou republiku o udělení oprávnění k pobytu za účelem poskytnutí dočasné ochrany na území, a cizince, který pobývá na území na základě uděleného oprávnění k pobytu za účelem dočasné ochrany, pokud tento zákon nebo zvláštní právní předpis 3a ) nestanoví jinak.")
    note := "Unbalanced parentheses in § 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_2c0d7b9f4854 : Fault :=
  { id := "f_2c0d7b9f4854"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s20, "1", some 0⟩
    words := "(1) Podmínky udělování krátkodobého víza, důvody jeho neudělení, podmínky prodloužení doby pobytu na krátkodobé vízum a důvody zrušení jeho platnosti stanoví přímo použitelný předp"
    evidence := .compilerNote "unbalanced parentheses in § 20 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 20 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_836e0ee09fb0 : Fault :=
  { id := "f_836e0ee09fb0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s20, "4", some 3⟩
    words := "(4) Rodinný příslušník občana Evropské unie podle § 15a odst. 1 nebo 2 1b ) , který sám není občanem Evropské unie a hodlá doprovázet občana Evropské unie na území nebo následovat občana Evropské unie, který na území pobývá, je oprávněn podat žádost o udělení krátkodobého víza také na hraničním přechodu."
    evidence := .parens (chars! "(4) Rodinný příslušník občana Evropské unie podle § 15a odst. 1 nebo 2 1b ) , který sám není občanem Evropské unie a hodlá doprovázet občana Evropské unie na území nebo následovat občana Evropské unie, který na území pobývá, je oprávněn podat žádost o udělení krátkodobého víza také na hraničním přechodu.")
    note := "Unbalanced parentheses in § 20 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_60a00807403f : Fault :=
  { id := "f_60a00807403f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s20, "6", some 12⟩
    words := "(6) Rodinný příslušník občana Evropské unie uvedený v § 15a odst. 3 je k žádosti o udělení krátkodobého víza na zastupitelském úřadu povinen předložit veškeré náležitosti a podpůrn"
    evidence := .compilerNote "unbalanced parentheses in § 20 odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 20 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_82661da7e636 : Fault :=
  { id := "f_82661da7e636"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s21, "1", some 0⟩
    words := "(1) Pro krátkodobé vízum 27 ) za účelem sezónního zaměstnání 54 ) se použije obdobně § 32 odst. 2 písm. c) , d) a e) , § 32 odst. 3 a § 58 odst. 4."
    evidence := .parens (chars! "(1) Pro krátkodobé vízum 27 ) za účelem sezónního zaměstnání 54 ) se použije obdobně § 32 odst. 2 písm. c) , d) a e) , § 32 odst. 3 a § 58 odst. 4.")
    note := "Unbalanced parentheses in § 21 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c6db019c4d85 : Fault :=
  { id := "f_c6db019c4d85"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s31, "2", some 8⟩
    words := "(2) K žádosti o udělení víza k pobytu nad 90 dnů za účelem podnikání je cizinec povinen předložit náležitosti podle odstavce 1 písm. a) , c) až e) a doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ."
    evidence := .parens (chars! "(2) K žádosti o udělení víza k pobytu nad 90 dnů za účelem podnikání je cizinec povinen předložit náležitosti podle odstavce 1 písm. a) , c) až e) a doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) .")
    note := "Unbalanced parentheses in § 31 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_67a5eb226780 : Fault :=
  { id := "f_67a5eb226780"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s31, "4", some 12⟩
    words := "(4) Povinnost předložit k žádosti o udělení víza k pobytu nad 90 dnů prostředky k pobytu na území podle odstavce 1 písm. c) se nevztahuje na manžela azylanta nebo osoby požívající "
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 31 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_83e7fad41cae : Fault :=
  { id := "f_83e7fad41cae"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s31, "5", some 13⟩
    words := "(5) Dokladem o zajištění ubytování podle odstavce 1 písm. d) se rozumí doklad o vlastnictví bytu nebo domu, doklad o oprávněnosti užívání bytu anebo domu nebo písemné potvrzení oso"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 31 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_38065b99da93 : Fault :=
  { id := "f_38065b99da93"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s37, "2/e", some 12⟩
    words := "e) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění cizince ze svého území 9a ) z důvodu odsouzení cizince k trestu odn"
    evidence := .compilerNote "unbalanced parentheses in § 37 odst. 2 písm. e) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 37 odst. 2 písm. e) zákona č. 326/1999 Sb." }

noncomputable def f_dab2517e9991 : Fault :=
  { id := "f_dab2517e9991"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s37a, "2/b", some 7⟩
    words := "b) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění cizince ze svého území 9a ) z důvodu jeho odsouzení k trestu odnětí"
    evidence := .compilerNote "unbalanced parentheses in § 37a odst. 2 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 37a odst. 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_75117111113d : Fault :=
  { id := "f_75117111113d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42, "4", some 3⟩
    words := "(4) Žádost o povolení k dlouhodobému pobytu je dále oprávněn podat cizinec , který požívá příslušných výsad a imunit a který na území pobývá jako člen zastupitelského úřadu cizího "
    evidence := .compilerNote "unbalanced parentheses in § 42 odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_de10e2ac71de : Fault :=
  { id := "f_de10e2ac71de"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42a, "1", some 0⟩
    words := "(1) Žádost o povolení k dlouhodobému pobytu za účelem společného soužití rodiny na území 9c ) (dále jen „společné soužití rodiny“) je oprávněn podat cizinec , který je"
    evidence := .parens (chars! "(1) Žádost o povolení k dlouhodobému pobytu za účelem společného soužití rodiny na území 9c ) (dále jen „společné soužití rodiny“) je oprávněn podat cizinec , který je")
    note := "Unbalanced parentheses in § 42a odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_f01ece46be41 : Fault :=
  { id := "f_f01ece46be41"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42a, "2", some 10⟩
    words := "(2) Žádost o povolení k dlouhodobému pobytu za účelem společného soužití rodiny je dále oprávněn podat cizinec , který před vstupem na území pobýval na území jiného členského státu"
    evidence := .compilerNote "unbalanced parentheses in § 42a odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42a odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_1e644999597b : Fault :=
  { id := "f_1e644999597b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42a, "7/c", some 18⟩
    words := "c) jde o cizince podle odstavce 1 písm. c) až i ),"
    evidence := .parens (chars! "c) jde o cizince podle odstavce 1 písm. c) až i ),")
    note := "Unbalanced parentheses in § 42a odst. 7 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_131d0937c336 : Fault :=
  { id := "f_131d0937c336"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42b, "1/b", some 2⟩
    words := "b) doklad potvrzující příbuzenský vztah; jde-li o žádost o vydání povolení k dlouhodobému pobytu za účelem společného soužití rodiny s nositelem oprávnění ke sloučení rodiny, které"
    evidence := .compilerNote "unbalanced parentheses in § 42b odst. 1 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42b odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_33e796171a2c : Fault :=
  { id := "f_33e796171a2c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42b, "1/d/1", some 5⟩
    words := "1. částek životních minim 9d ) členů rodiny a"
    evidence := .parens (chars! "1. částek životních minim 9d ) členů rodiny a")
    note := "Unbalanced parentheses in § 42b odst. 1 písm. d) bod 1 zákona č. 326/1999 Sb." }

noncomputable def f_138e3d20518b : Fault :=
  { id := "f_138e3d20518b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42b, "2", some 8⟩
    words := "(2) K žádosti o vydání povolení k dlouhodobému pobytu za účelem společného soužití rodiny je cizinec , který pobýval na území jiného členského státu Evropské unie 32 ) jako rodinný"
    evidence := .compilerNote "unbalanced parentheses in § 42b odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42b odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_19992b8dcb56 : Fault :=
  { id := "f_19992b8dcb56"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42b, "3", some 9⟩
    words := "(3) Byla-li žádost o vydání povolení k dlouhodobému pobytu za účelem společného soužití rodiny s nositelem oprávnění ke sloučení rodiny, kterému byl udělen azyl podle zvláštního pr"
    evidence := .compilerNote "unbalanced parentheses in § 42b odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42b odst. 3 zákona č. 326/1999 Sb." }

theorem ok0 : [f_1d0212029e06, f_2a7ac95872cf, f_40b97d9029f5, f_cee73cee35ea, f_d71465894a79, f_c7897ced09a1, f_657a314a8b6e, f_59cac40f223e, f_335c853cf616, f_08033472eb8e].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_56cd38b76ee9, f_0c50bcb5557f, f_5db710c4c692, f_421a5780d83f, f_45d8399d5390, f_da490395132f, f_eda42f69c55a, f_db9b568e62e2, f_f55b0cb200fb, f_23a44273c420].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_0b9278d5f1c4, f_dacf36ea3db5, f_9870e5591b7f, f_9a9c965a40d0, f_8277bac30bce, f_bf528407aa3f, f_bf7931e71a4b, f_2d43f98b09a2, f_a58f80a8c51e, f_261a4b777bce].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_cbf404d69c4c, f_6f1aa52a25c0, f_c086d448a58e, f_4be7a0836ff2, f_17469ff4e403, f_71f77979c90c, f_0b19442e9918, f_4e61f417411b, f_d910424f91d9, f_e29f6312965a].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_3bff2bb46ca9, f_adbf1ce75775, f_fcdd241c24df, f_1df706cb2892, f_3677f837a71d, f_677ad65d93b9, f_679345819800, f_26d3b95ff3fd, f_668af66b263a, f_7a80094b2476].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_721aaeeeeb87, f_c7a1263d4914, f_94feb0b7c056, f_980a9de23023, f_ce96eab464fb, f_f923412d6a41, f_13a443ef24df, f_81b0992cf52d, f_c51c5a254afe, f_e66533c5f038].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_05236ed0c2af, f_4d08e5cef841, f_67995879fced, f_792c9a538673, f_390933d33045, f_6b8eb0b2e964, f_7cfb671fb390, f_0920e9a2bf70, f_2e1af9be9e7c, f_9b5e30af991c].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_c03191fcb99e, f_77ae5c2f0c9e, f_fa1b846cad6a, f_4d95bbfb74ca, f_583879f8a4a4, f_5b3cd6f79b83, f_7ac547c6edf5, f_8a654af2b052, f_f1fd4d525dba, f_f906cb204e18].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_554a6acbbb02, f_d664d2aceb29, f_53b6598674c6, f_2c0d7b9f4854, f_836e0ee09fb0, f_60a00807403f, f_82661da7e636, f_c6db019c4d85, f_67a5eb226780, f_83e7fad41cae].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_38065b99da93, f_dab2517e9991, f_75117111113d, f_de10e2ac71de, f_f01ece46be41, f_1e644999597b, f_131d0937c336, f_33e796171a2c, f_138e3d20518b, f_19992b8dcb56].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_1d0212029e06, f_2a7ac95872cf, f_40b97d9029f5, f_cee73cee35ea, f_d71465894a79, f_c7897ced09a1, f_657a314a8b6e, f_59cac40f223e, f_335c853cf616, f_08033472eb8e, f_56cd38b76ee9, f_0c50bcb5557f, f_5db710c4c692, f_421a5780d83f, f_45d8399d5390, f_da490395132f, f_eda42f69c55a, f_db9b568e62e2, f_f55b0cb200fb, f_23a44273c420, f_0b9278d5f1c4, f_dacf36ea3db5, f_9870e5591b7f, f_9a9c965a40d0, f_8277bac30bce, f_bf528407aa3f, f_bf7931e71a4b, f_2d43f98b09a2, f_a58f80a8c51e, f_261a4b777bce, f_cbf404d69c4c, f_6f1aa52a25c0, f_c086d448a58e, f_4be7a0836ff2, f_17469ff4e403, f_71f77979c90c, f_0b19442e9918, f_4e61f417411b, f_d910424f91d9, f_e29f6312965a, f_3bff2bb46ca9, f_adbf1ce75775, f_fcdd241c24df, f_1df706cb2892, f_3677f837a71d, f_677ad65d93b9, f_679345819800, f_26d3b95ff3fd, f_668af66b263a, f_7a80094b2476, f_721aaeeeeb87, f_c7a1263d4914, f_94feb0b7c056, f_980a9de23023, f_ce96eab464fb, f_f923412d6a41, f_13a443ef24df, f_81b0992cf52d, f_c51c5a254afe, f_e66533c5f038, f_05236ed0c2af, f_4d08e5cef841, f_67995879fced, f_792c9a538673, f_390933d33045, f_6b8eb0b2e964, f_7cfb671fb390, f_0920e9a2bf70, f_2e1af9be9e7c, f_9b5e30af991c, f_c03191fcb99e, f_77ae5c2f0c9e, f_fa1b846cad6a, f_4d95bbfb74ca, f_583879f8a4a4, f_5b3cd6f79b83, f_7ac547c6edf5, f_8a654af2b052, f_f1fd4d525dba, f_f906cb204e18, f_554a6acbbb02, f_d664d2aceb29, f_53b6598674c6, f_2c0d7b9f4854, f_836e0ee09fb0, f_60a00807403f, f_82661da7e636, f_c6db019c4d85, f_67a5eb226780, f_83e7fad41cae, f_38065b99da93, f_dab2517e9991, f_75117111113d, f_de10e2ac71de, f_f01ece46be41, f_1e644999597b, f_131d0937c336, f_33e796171a2c, f_138e3d20518b, f_19992b8dcb56]

end CzLaw.Faults.Punctuation.F4
