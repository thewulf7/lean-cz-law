import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1963_99.S1
import CzLaw.Acts.A1992_586.S0

namespace CzLaw.Faults.Punctuation.F1
open CzLaw

noncomputable def f_8aeecf924623 : Fault :=
  { id := "f_8aeecf924623"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s40a, "2", some 1⟩
    words := "(2) Poučení podle odstavce 1 není potřebné u těch osob, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení utajovaných informací a poučením, vydanými podle zvláštního právního předpisu. 56 )"
    evidence := .parens (chars! "(2) Poučení podle odstavce 1 není potřebné u těch osob, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení utajovaných informací a poučením, vydanými podle zvláštního právního předpisu. 56 )")
    note := "Unbalanced parentheses in § 40a odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_ecf82059d27f : Fault :=
  { id := "f_ecf82059d27f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s42, "3", some 2⟩
    words := "(3) V případě podání v elektronické podobě podepsaného způsobem, se kterým zvláštní právní předpis spojuje účinky vlastnoručního podpisu 103 ) , se nevyžaduje doplnění podání předložením jeho originálu podle odstavce 2."
    evidence := .parens (chars! "(3) V případě podání v elektronické podobě podepsaného způsobem, se kterým zvláštní právní předpis spojuje účinky vlastnoručního podpisu 103 ) , se nevyžaduje doplnění podání předložením jeho originálu podle odstavce 2.")
    note := "Unbalanced parentheses in § 42 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_35f4ad517fb3 : Fault :=
  { id := "f_35f4ad517fb3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s42, "4", some 3⟩
    words := "(4) Pokud zákon pro podání určitého druhu nevyžaduje další náležitosti, musí být z podání patrno, kterému soudu je určeno, kdo je činí, které věci se týká a co sleduje, a musí být "
    evidence := .compilerNote "unbalanced parentheses in § 42 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 42 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_d2ecaf83b347 : Fault :=
  { id := "f_d2ecaf83b347"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s44, "3", some 2⟩
    words := "(3) Při povolování nahlížet do spisů je nutno učinit takové opatření, aby byla zachována tajnost utajovaných informací chráněných zvláštním zákonem. 56 )"
    evidence := .parens (chars! "(3) Při povolování nahlížet do spisů je nutno učinit takové opatření, aby byla zachována tajnost utajovaných informací chráněných zvláštním zákonem. 56 )")
    note := "Unbalanced parentheses in § 44 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_8ead620d11de : Fault :=
  { id := "f_8ead620d11de"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s45, "2", some 1⟩
    words := "(2) Nedošlo-li k doručení písemnosti podle odstavce 1 , doručí ji soud prostřednictvím veřejné datové sítě do datové schránky 58a ) . Není-li možné doručit písemnost prostřednictvím veřejné datové sítě do datové schránky, soud ji doručí na žádost adresáta na jinou adresu nebo na elektronickou adresu."
    evidence := .parens (chars! "(2) Nedošlo-li k doručení písemnosti podle odstavce 1 , doručí ji soud prostřednictvím veřejné datové sítě do datové schránky 58a ) . Není-li možné doručit písemnost prostřednictvím veřejné datové sítě do datové schránky, soud ji doručí na žádost adresáta na jinou adresu nebo na elektronickou adresu.")
    note := "Unbalanced parentheses in § 45 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_b0969cd324c1 : Fault :=
  { id := "f_b0969cd324c1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s46, "1", some 0⟩
    words := "(1) Adresou pro doručování prostřednictvím veřejné datové sítě je adresa datové schránky evidovaná podle zvláštního právního předpisu 58a ) ."
    evidence := .parens (chars! "(1) Adresou pro doručování prostřednictvím veřejné datové sítě je adresa datové schránky evidovaná podle zvláštního právního předpisu 58a ) .")
    note := "Unbalanced parentheses in § 46 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_065a4d4fc819 : Fault :=
  { id := "f_065a4d4fc819"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s46b, "a", some 0⟩
    words := "a) u fyzické osoby adresa evidovaná v informačním systému evidence obyvatel, na kterou jí mají být doručovány písemnosti 58b ) ; není-li taková adresa evidována, adresa místa trval"
    evidence := .compilerNote "unbalanced parentheses in § 46b písm. a) zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 46b písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_421bf183fccd : Fault :=
  { id := "f_421bf183fccd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s47, "1", some 0⟩
    words := "(1) Při doručování prostřednictvím veřejné datové sítě do datové schránky se postupuje podle zvláštního právního předpisu 58a ) ."
    evidence := .parens (chars! "(1) Při doručování prostřednictvím veřejné datové sítě do datové schránky se postupuje podle zvláštního právního předpisu 58a ) .")
    note := "Unbalanced parentheses in § 47 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_84c0d1222fc8 : Fault :=
  { id := "f_84c0d1222fc8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s48, "3", some 12⟩
    words := "(3) Prostřednictvím provozovatelů poštovních služeb lze písemnost doručovat, jen jestliže podle uzavřené poštovní smlouvy 58d ) vznikne provozovateli poštovních služeb povinnost dodat zásilku obsahující písemnost způsobem, který je předepsán pro doručování písemnosti tímto zákonem."
    evidence := .parens (chars! "(3) Prostřednictvím provozovatelů poštovních služeb lze písemnost doručovat, jen jestliže podle uzavřené poštovní smlouvy 58d ) vznikne provozovateli poštovních služeb povinnost dodat zásilku obsahující písemnost způsobem, který je předepsán pro doručování písemnosti tímto zákonem.")
    note := "Unbalanced parentheses in § 48 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_7a2e4a3813df : Fault :=
  { id := "f_7a2e4a3813df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s50j, "1", some 0⟩
    words := "(1) Při doručování do ciziny se postupuje podle mezinárodní smlouvy nebo podle přímo použitelného předpisu Evropských společenství upravujícího doručování soudních a mimosoudních písemností 58e ) anebo podle zvláštního právního předpisu. 58f )"
    evidence := .parens (chars! "(1) Při doručování do ciziny se postupuje podle mezinárodní smlouvy nebo podle přímo použitelného předpisu Evropských společenství upravujícího doručování soudních a mimosoudních písemností 58e ) anebo podle zvláštního právního předpisu. 58f )")
    note := "Unbalanced parentheses in § 50j odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_0ac19a831d36 : Fault :=
  { id := "f_0ac19a831d36"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s7, "4", some 3⟩
    words := "(4) Pravomoc soudů ve věcech správního soudnictví upravuje zvláštní zákon. 96 )"
    evidence := .parens (chars! "(4) Pravomoc soudů ve věcech správního soudnictví upravuje zvláštní zákon. 96 )")
    note := "Unbalanced parentheses in § 7 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_dfea99218400 : Fault :=
  { id := "f_dfea99218400"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s82, "3", some 2⟩
    words := "(3) Odmítl-li žalobu (návrh na zahájení řízení) soud, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví, protože šlo o věc, kterou soudy projednávají a rozhodu"
    evidence := .compilerNote "unbalanced parentheses in § 82 odst. 3 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 82 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_55e6165675a6 : Fault :=
  { id := "f_55e6165675a6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s1, "", none⟩
    words := "§ 1 Tento zákon zapracovává příslušné předpisy Evropské unie 137 ) a upravuje"
    evidence := .parens (chars! "§ 1 Tento zákon zapracovává příslušné předpisy Evropské unie 137 ) a upravuje")
    note := "Unbalanced parentheses in § 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_5ad0b967a1d2 : Fault :=
  { id := "f_5ad0b967a1d2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s10, "1/j", some 22⟩
    words := "j) příjmy z převodu jmění na společníka a příjmy z vypořádání podle zvláštního právního předpisu 131 ) ,"
    evidence := .parens (chars! "j) příjmy z převodu jmění na společníka a příjmy z vypořádání podle zvláštního právního předpisu 131 ) ,")
    note := "Unbalanced parentheses in § 10 odst. 1 písm. j) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_8a1534c6ead2 : Fault :=
  { id := "f_8a1534c6ead2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s10, "5", some 42⟩
    words := "(5) U příjmů podle odstavce 1 písm. b) je výdajem cena, za kterou poplatník věc prokazatelně nabyl, a jde-li o věc nabytou bezúplatně, cena určená podle zvláštního právního předpis"
    evidence := .compilerNote "unbalanced parentheses in § 10 odst. 5 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 10 odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_32b457d97d50 : Fault :=
  { id := "f_32b457d97d50"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s10, "6", some 43⟩
    words := "(6) U příjmů podle odstavce 1 písm. c) , f) a g) se za výdaj považuje nabývací cena podílu. Výdajem není podíl na majetku družstva převedený v rámci transformace družstev podle zvl"
    evidence := .compilerNote "unbalanced parentheses in § 10 odst. 6 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 10 odst. 6 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_01d75fd4f599 : Fault :=
  { id := "f_01d75fd4f599"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s10, "8", some 45⟩
    words := "(8) Příjmem podle odstavce 1 písm. f) a g) je také kladný rozdíl mezi oceněním majetku podle zvláštního právního předpisu 1a ) a výší jeho hodnoty zachycené v účetnictví obchodní k"
    evidence := .compilerNote "unbalanced parentheses in § 10 odst. 8 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 10 odst. 8 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e4431761e343 : Fault :=
  { id := "f_e4431761e343"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s15, "1", some 0⟩
    words := "(1) Od základu daně lze odečíst hodnotu bezúplatného plnění poskytnutého obcím, krajům, organizačním složkám státu, právnickým osobám se sídlem na území České republiky, jakož i pr"
    evidence := .compilerNote "unbalanced parentheses in § 15 odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 15 odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_517887025a04 : Fault :=
  { id := "f_517887025a04"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s15, "3", some 2⟩
    words := "(3) Od základu daně se odečte částka, která se rovná úrokům zaplaceným ve zdaňovacím období z úvěru ze stavebního spoření, 4a ) úrokům z hypotečního úvěru poskytnutého bankou , sní"
    evidence := .compilerNote "unbalanced parentheses in § 15 odst. 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 15 odst. 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_5af71d8a8d3f : Fault :=
  { id := "f_5af71d8a8d3f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s15a, "2/b", some 8⟩
    words := "b) zřízen pro účely poskytování důchodových dávek mimo povinný důchodový systém 136 ) na základě smlouvy nebo na základě jinak sjednané účasti na penzijním pojištění a vykonává činnost z toho vyplývající a"
    evidence := .parens (chars! "b) zřízen pro účely poskytování důchodových dávek mimo povinný důchodový systém 136 ) na základě smlouvy nebo na základě jinak sjednané účasti na penzijním pojištění a vykonává činnost z toho vyplývající a")
    note := "Unbalanced parentheses in § 15a odst. 2 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_2c4bdd8c1473 : Fault :=
  { id := "f_2c4bdd8c1473"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s17b, "1/a/2", some 3⟩
    words := "2. neprovozuje živnostenské podnikání za podmínek stanovených živnostenským zákonem 139 ) ,"
    evidence := .parens (chars! "2. neprovozuje živnostenské podnikání za podmínek stanovených živnostenským zákonem 139 ) ,")
    note := "Unbalanced parentheses in § 17b odst. 1 písm. a) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_31362a2dedce : Fault :=
  { id := "f_31362a2dedce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s18, "2/b", some 3⟩
    words := "b) u poplatníků, kteří mají postavení oprávněné osoby na základě zvláštního zákona, 15b ) příjmy získané s vydáním pohledávky, a to do výše náhrad podle zvláštních zákonů, 2 ) do výše nároků na vydání základního podílu, 13 ) a dále příjmy z vydání dalšího podílu 13 ) v nepeněžní formě,"
    evidence := .parens (chars! "b) u poplatníků, kteří mají postavení oprávněné osoby na základě zvláštního zákona, 15b ) příjmy získané s vydáním pohledávky, a to do výše náhrad podle zvláštních zákonů, 2 ) do výše nároků na vydání základního podílu, 13 ) a dále příjmy z vydání dalšího podílu 13 ) v nepeněžní formě,")
    note := "Unbalanced parentheses in § 18 odst. 2 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ddb3b7d5e747 : Fault :=
  { id := "f_ddb3b7d5e747"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s18, "2/c", some 4⟩
    words := "c) příjmy z vlastní činnosti Správy úložišť radioaktivních odpadů 19e ) s výjimkou příjmů podléhajících zvláštní sazbě daně vybírané srážkou podle § 36 tohoto zákona,"
    evidence := .parens (chars! "c) příjmy z vlastní činnosti Správy úložišť radioaktivních odpadů 19e ) s výjimkou příjmů podléhajících zvláštní sazbě daně vybírané srážkou podle § 36 tohoto zákona,")
    note := "Unbalanced parentheses in § 18 odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_4f004a211116 : Fault :=
  { id := "f_4f004a211116"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s18, "2/d", some 5⟩
    words := "d) příjmy plynoucí z titulu spravedlivého zadostiučinění přiznaného Evropským soudem pro lidská práva ve výši, kterou je Česká republika povinna uhradit, nebo z titulu urovnání zál"
    evidence := .compilerNote "unbalanced parentheses in § 18 odst. 2 písm. d) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 18 odst. 2 písm. d) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_16129ff5fb5f : Fault :=
  { id := "f_16129ff5fb5f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/e", some 12⟩
    words := "e) příjmy státních fondů stanovené zvláštními předpisy, 19 )"
    evidence := .parens (chars! "e) příjmy státních fondů stanovené zvláštními předpisy, 19 )")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_1cf96f437d8b : Fault :=
  { id := "f_1cf96f437d8b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/h", some 15⟩
    words := "h) příjmy plynoucí z odpisu dluhů při oddlužení nebo reorganizaci provedené podle zvláštního právního předpisu 19a ) , pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch výnosů,"
    evidence := .parens (chars! "h) příjmy plynoucí z odpisu dluhů při oddlužení nebo reorganizaci provedené podle zvláštního právního předpisu 19a ) , pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch výnosů,")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. h) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_5e6cd1d59151 : Fault :=
  { id := "f_5e6cd1d59151"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/l", some 19⟩
    words := "l) příjmy plynoucí v souvislosti s privatizovaným majetkem, které jsou vedeny Ministerstvem financí na zvláštních účtech podle zvláštního právního předpisu 125 ) a příjmy plynoucí "
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 1 písm. l) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 1 písm. l) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e7c3bcde569d : Fault :=
  { id := "f_e7c3bcde569d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/n", some 21⟩
    words := "n) příjmy z úroků z přeplatků zaviněných správcem daně 49 ) a z úroků z přeplatků zaviněných orgánem sociálního zabezpečení, 50 )"
    evidence := .parens (chars! "n) příjmy z úroků z přeplatků zaviněných správcem daně 49 ) a z úroků z přeplatků zaviněných orgánem sociálního zabezpečení, 50 )")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. n) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_cc38cb42ad36 : Fault :=
  { id := "f_cc38cb42ad36"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/t", some 26⟩
    words := "t) příjmy z úroků plynoucí zdravotní pojišťovně zřízené zvláštním právním předpisem nebo podle zvláštního právního předpisu 17e ) z vkladů u bank , pokud jsou vložené prostředky získány ze zdrojů veřejného zdravotního pojištění,"
    evidence := .parens (chars! "t) příjmy z úroků plynoucí zdravotní pojišťovně zřízené zvláštním právním předpisem nebo podle zvláštního právního předpisu 17e ) z vkladů u bank , pokud jsou vložené prostředky získány ze zdrojů veřejného zdravotního pojištění,")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. t) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_555a8cbd90d2 : Fault :=
  { id := "f_555a8cbd90d2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/v", some 28⟩
    words := "v) příjmy fondu Energetického regulačního úřadu z příspěvku na úhradu prokazatelné ztráty držitele licence plnícího povinnost dodávky nad rámec licence, 85 )"
    evidence := .parens (chars! "v) příjmy fondu Energetického regulačního úřadu z příspěvku na úhradu prokazatelné ztráty držitele licence plnícího povinnost dodávky nad rámec licence, 85 )")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. v) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a0511551ed60 : Fault :=
  { id := "f_a0511551ed60"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/y", some 31⟩
    words := "y) úrokové příjmy plynoucí z prostředků veřejné sbírky 14e ) pořádané k účelům vymezeným v § 15 odst. 1 a § 20 odst. 8 ,"
    evidence := .parens (chars! "y) úrokové příjmy plynoucí z prostředků veřejné sbírky 14e ) pořádané k účelům vymezeným v § 15 odst. 1 a § 20 odst. 8 ,")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. y) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_73410c1bed95 : Fault :=
  { id := "f_73410c1bed95"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/zb", some 34⟩
    words := "zb) příjmy plynoucí v souvislosti s výkonem dobrovolnické služby poskytované podle zvláštního právního předpisu, 4h )"
    evidence := .parens (chars! "zb) příjmy plynoucí v souvislosti s výkonem dobrovolnické služby poskytované podle zvláštního právního předpisu, 4h )")
    note := "Unbalanced parentheses in § 19 odst. 1 písm. zb) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_8057b07a13ac : Fault :=
  { id := "f_8057b07a13ac"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "1/zl", some 59⟩
    words := "zl) výnosy z prostředků rezerv uložených na zvláštním vázaném účtu v bance podle zvláštního právního předpisu 22a ) a výnosy ze státních dluhopisů pořízených z prostředků zvláštníh"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 1 písm. zl) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 1 písm. zl) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b2989fe924fc : Fault :=
  { id := "f_b2989fe924fc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "3/a/1", some 65⟩
    words := "1. má některou z forem uvedených v předpisech Evropských společenství; 93 ) tyto formy uveřejní Ministerstvo financí ve Finančním zpravodaji a v informačním systému s dálkovým přístupem a"
    evidence := .parens (chars! "1. má některou z forem uvedených v předpisech Evropských společenství; 93 ) tyto formy uveřejní Ministerstvo financí ve Finančním zpravodaji a v informačním systému s dálkovým přístupem a")
    note := "Unbalanced parentheses in § 19 odst. 3 písm. a) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6cba5da67181 : Fault :=
  { id := "f_6cba5da67181"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "3/a/3", some 67⟩
    words := "3. podléhá některé z daní uvedených v příslušném právním předpisu Evropských společenství, 93 ) které mají stejný nebo podobný charakter jako daň z příjmů . Seznam těchto daní uveř"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 3 písm. a) bod 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 3 písm. a) bod 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_113e1eea0f61 : Fault :=
  { id := "f_113e1eea0f61"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "3/b", some 68⟩
    words := "b) mateřskou společností obchodní korporace, je-li poplatníkem uvedeným v § 17 odst. 3 a má některou z forem uvedených v předpisech Evropské unie 93 ) nebo formu družstva svěřenský"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 3 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 3 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ad06c6225472 : Fault :=
  { id := "f_ad06c6225472"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "3/c", some 69⟩
    words := "c) dceřinou společností obchodní korporace, je-li poplatníkem uvedeným v § 17 odst. 3 a má některou z forem uvedených v předpisech Evropské unie 93 ) nebo formu družstva, nebo obch"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 3 písm. c) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 3 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_059645f7a3ec : Fault :=
  { id := "f_059645f7a3ec"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "4", some 71⟩
    words := "(4) Osvobození podle odstavce 1 písm. ze ), zf) a zi) a podle odstavce 9 lze uplatnit při splnění podmínky 10% podílu na základním kapitálu, i před splněním podmínky 12 měsíců nepř"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 4 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c5739f3476a0 : Fault :=
  { id := "f_c5739f3476a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s19, "9/4", some 87⟩
    words := "4. podléhá dani obdobné dani z příjmů právnických osob, u níž sazba daně není nižší než 12 %, a to alespoň ve zdaňovacím období, v němž poplatník uvedený v § 17 odst. 3 o příjmu z "
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 9 bod 4 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 19 odst. 9 bod 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_26c56a71120b : Fault :=
  { id := "f_26c56a71120b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s20, "8", some 7⟩
    words := "(8) Od základu daně sníženého podle § 34 lze odečíst hodnotu bezúplatného plnění poskytnutého obcím , krajům, organizačním složkám státu, právnickým osobám se sídlem na území České"
    evidence := .compilerNote "unbalanced parentheses in § 20 odst. 8 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 20 odst. 8 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e0d7639f3911 : Fault :=
  { id := "f_e0d7639f3911"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "10", some 90⟩
    words := "(10) Pro zjištění základu daně se vychází z účetnictví vedeného podle zvláštního předpisu, 20 ) pokud zvláštní předpis nebo tento zákon nestanoví jinak anebo pokud nedochází ke krácení daňové povinnosti jiným způsobem."
    evidence := .parens (chars! "(10) Pro zjištění základu daně se vychází z účetnictví vedeného podle zvláštního předpisu, 20 ) pokud zvláštní předpis nebo tento zákon nestanoví jinak anebo pokud nedochází ke krácení daňové povinnosti jiným způsobem.")
    note := "Unbalanced parentheses in § 23 odst. 10 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_bc76748e9163 : Fault :=
  { id := "f_bc76748e9163"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "15", some 95⟩
    words := "(15) Do základu daně se zahrnuje i rozdíl mezi oceněním obchodního závodu nabytého koupí a souhrnem ocenění jeho jednotlivých složek majetku v účetnictví prodávajícího sníženým o p"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 15 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 15 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c1d507797604 : Fault :=
  { id := "f_c1d507797604"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "2/a", some 2⟩
    words := "a) z výsledku hospodaření (zisk nebo ztráta), a to vždy bez vlivu Mezinárodních účetních standardů, u poplatníků, kteří vedou účetnictví. 20 ) Poplatník, který sestavuje účetní záv"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 2 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 2 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d56fb546fdca : Fault :=
  { id := "f_d56fb546fdca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "20", some 100⟩
    words := "(20) V případech, kdy poplatník na základě právních předpisů upravujících účetnictví postupuje podle přímo použitelného předpisu Evropské unie upravujícího účetní výkaznictví leasi"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 20 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 20 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_cd28c8044633 : Fault :=
  { id := "f_cd28c8044633"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/a/11", some 16⟩
    words := "11. výši neuhrazeného dluhu zachyceného v účetnictví dlužníka odpovídajícího pohledávce, od jejíž splatnosti uplynulo 30 měsíců nebo se promlčela. Toto se nevztahuje na dluhy dlužn"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 3 písm. a) bod 11 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 3 písm. a) bod 11 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_78fe60d0f34d : Fault :=
  { id := "f_78fe60d0f34d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/a/7", some 12⟩
    words := "7. částku zrušené rezervy, jejíž způsob tvorby a výši pro daňové účely stanoví zvláštní právní předpis, 22a ) u poplatníka, který nevede účetnictví,"
    evidence := .parens (chars! "7. částku zrušené rezervy, jejíž způsob tvorby a výši pro daňové účely stanoví zvláštní právní předpis, 22a ) u poplatníka, který nevede účetnictví,")
    note := "Unbalanced parentheses in § 23 odst. 3 písm. a) bod 7 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_2d738d940a9a : Fault :=
  { id := "f_2d738d940a9a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/b/1", some 26⟩
    words := "1. rozdíl, o který smluvní pokuty a úroky z prodlení, poplatky z prodlení, penále a jiné sankce ze závazkových vztahů zúčtované ve prospěch výnosů podle zvláštního právního předpis"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 3 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 3 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_9dfb486d5103 : Fault :=
  { id := "f_9dfb486d5103"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/b/4", some 29⟩
    words := "4. částky zaúčtované podle zvláštního právního předpisu 20 ) ve prospěch výnosů nebo nákladů v účetnictví společníka při nabytí akcií nebo podílu v obchodní společnosti v rámci přeměny podle zvláštního předpisu, pokud v této souvislosti nedojde ke zvýšení nabývací ceny ( § 24 odst. 7 ),"
    evidence := .parens (chars! "4. částky zaúčtované podle zvláštního právního předpisu 20 ) ve prospěch výnosů nebo nákladů v účetnictví společníka při nabytí akcií nebo podílu v obchodní společnosti v rámci přeměny podle zvláštního předpisu, pokud v této souvislosti nedojde ke zvýšení nabývací ceny ( § 24 odst. 7 ),")
    note := "Unbalanced parentheses in § 23 odst. 3 písm. b) bod 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_68c1d5c31fce : Fault :=
  { id := "f_68c1d5c31fce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/b/5", some 30⟩
    words := "5. částky zaúčtované podle zvláštního právního předpisu 20 ) ve prospěch výnosů nebo nákladů v účetnictví společníka při nabytí akcií tímto společníkem, pokud tyto akcie byly nově "
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 3 písm. b) bod 5 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 3 písm. b) bod 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_3491e80f8a16 : Fault :=
  { id := "f_3491e80f8a16"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/c/3", some 35⟩
    words := "3. částky související s rozpouštěním rezerv a opravných položek, jejichž tvorba nebyla pro daňové účely výdajem (nákladem) na dosažení, zajištění a udržení příjmů, pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch nákladů nebo výnosů,"
    evidence := .parens (chars! "3. částky související s rozpouštěním rezerv a opravných položek, jejichž tvorba nebyla pro daňové účely výdajem (nákladem) na dosažení, zajištění a udržení příjmů, pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch nákladů nebo výnosů,")
    note := "Unbalanced parentheses in § 23 odst. 3 písm. c) bod 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_106a2b4539a1 : Fault :=
  { id := "f_106a2b4539a1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "3/c/5", some 37⟩
    words := "5. částky ve výši záporného rozdílu mezi oceněním obchodního závodu při nabytí vkladem nebo přeměnou 131 ) a souhrnem jeho individuálně přeceněných složek majetku sníženým o převzaté dluhy (goodwill), pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch výnosů,"
    evidence := .parens (chars! "5. částky ve výši záporného rozdílu mezi oceněním obchodního závodu při nabytí vkladem nebo přeměnou 131 ) a souhrnem jeho individuálně přeceněných složek majetku sníženým o převzaté dluhy (goodwill), pokud jsou podle zvláštního právního předpisu 20 ) zaúčtovány ve prospěch výnosů,")
    note := "Unbalanced parentheses in § 23 odst. 3 písm. c) bod 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_757fa4a60ff8 : Fault :=
  { id := "f_757fa4a60ff8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "4/g", some 52⟩
    words := "g) částka zaúčtovaná do příjmů (výnosů) podle zvláštního právního předpisu, 20 ) pokud souvisí s výdajem (nákladem) vynaloženým na příjem, který nebyl v předchozích zdaňovacích obdobích předmětem daně nebo byl od daně osvobozen, a to maximálně do výše tohoto souvisejícího výdaje (nákladu),"
    evidence := .parens (chars! "g) částka zaúčtovaná do příjmů (výnosů) podle zvláštního právního předpisu, 20 ) pokud souvisí s výdajem (nákladem) vynaloženým na příjem, který nebyl v předchozích zdaňovacích obdobích předmětem daně nebo byl od daně osvobozen, a to maximálně do výše tohoto souvisejícího výdaje (nákladu),")
    note := "Unbalanced parentheses in § 23 odst. 4 písm. g) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f55cab730bca : Fault :=
  { id := "f_f55cab730bca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "4/i", some 54⟩
    words := "i) změna ocenění podílu v obchodní korporaci ekvivalencí (protihodnotou), pokud je zaúčtována podle zvláštního právního předpisu 20 ) jako náklad nebo výnos. Ocenění ekvivalencí (protihodnotou) se pro účely tohoto zákona nepovažuje za ocenění reálnou hodnotou, 20 )"
    evidence := .parens (chars! "i) změna ocenění podílu v obchodní korporaci ekvivalencí (protihodnotou), pokud je zaúčtována podle zvláštního právního předpisu 20 ) jako náklad nebo výnos. Ocenění ekvivalencí (protihodnotou) se pro účely tohoto zákona nepovažuje za ocenění reálnou hodnotou, 20 )")
    note := "Unbalanced parentheses in § 23 odst. 4 písm. i) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b895d033222e : Fault :=
  { id := "f_b895d033222e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "4/j", some 55⟩
    words := "j) změna reálné hodnoty (oceňovací rozdíl) u pohledávek, které poplatník nabyl a určil k obchodování, o kterých je účtováno jako o nákladu nebo výnosu podle zvláštního právního předpisu, 20 )"
    evidence := .parens (chars! "j) změna reálné hodnoty (oceňovací rozdíl) u pohledávek, které poplatník nabyl a určil k obchodování, o kterých je účtováno jako o nákladu nebo výnosu podle zvláštního právního předpisu, 20 )")
    note := "Unbalanced parentheses in § 23 odst. 4 písm. j) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_df37eedbdf08 : Fault :=
  { id := "f_df37eedbdf08"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "4/k", some 56⟩
    words := "k) změna reálné hodnoty (oceňovací rozdíl) u podílu, který se v souladu se zvláštním právním předpisem 20 ) oceňuje reálnou hodnotou a který by byl při převodu osvobozen podle § 19 odst. 1 písm. ze) nebo podle § 19 odst. 9 ,"
    evidence := .parens (chars! "k) změna reálné hodnoty (oceňovací rozdíl) u podílu, který se v souladu se zvláštním právním předpisem 20 ) oceňuje reálnou hodnotou a který by byl při převodu osvobozen podle § 19 odst. 1 písm. ze) nebo podle § 19 odst. 9 ,")
    note := "Unbalanced parentheses in § 23 odst. 4 písm. k) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c79518a01300 : Fault :=
  { id := "f_c79518a01300"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "8/a", some 80⟩
    words := "a) u poplatníků uvedených v § 17 , kteří vedou účetnictví, o zůstatky vytvořených rezerv 22a ) a opravných položek, výnosů příštích období, výdajů příštích období, příjmů příštích období a nákladů příštích období, které nebudou prokazatelně zúčtovány v období likvidace, 20 )"
    evidence := .parens (chars! "a) u poplatníků uvedených v § 17 , kteří vedou účetnictví, o zůstatky vytvořených rezerv 22a ) a opravných položek, výnosů příštích období, výdajů příštích období, příjmů příštích období a nákladů příštích období, které nebudou prokazatelně zúčtovány v období likvidace, 20 )")
    note := "Unbalanced parentheses in § 23 odst. 8 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_4954b38e973c : Fault :=
  { id := "f_4954b38e973c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "8/b/1", some 82⟩
    words := "1. pokud vedou účetnictví, o zůstatky vytvořených rezerv 22a ) a opravných položek, záloh, které by byly zúčtovány prostřednictvím účtů nákladů a výnosů, pokud o částkách z daného "
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 8 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 8 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_982e42f6f036 : Fault :=
  { id := "f_982e42f6f036"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "8/b/2", some 83⟩
    words := "2. pokud vedou daňovou evidenci , o hodnotu pohledávek, které by při úhradě byly zdanitelným příjmem [s výjimkou pohledávek uvedených v § 24 odst. 2 písm. y) ] a hodnotu dluhů, kte"
    evidence := .compilerNote "unbalanced parentheses in § 23 odst. 8 písm. b) bod 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23 odst. 8 písm. b) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_986dc599f06e : Fault :=
  { id := "f_986dc599f06e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23, "9", some 86⟩
    words := "(9) U poplatníků, kteří vedou účetnictví, se výsledek hospodaření neupravuje o oceňovací rozdíl ze změny reálné hodnoty podle zvláštního právního předpisu 20 )"
    evidence := .parens (chars! "(9) U poplatníků, kteří vedou účetnictví, se výsledek hospodaření neupravuje o oceňovací rozdíl ze změny reálné hodnoty podle zvláštního právního předpisu 20 )")
    note := "Unbalanced parentheses in § 23 odst. 9 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_877fd5d57109 : Fault :=
  { id := "f_877fd5d57109"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23a, "6/a", some 9⟩
    words := "a) převádějící obchodní korporace i přijímající obchodní korporace jsou poplatníky, kteří jsou daňovými rezidenty a mají formu akciové společnosti , společnosti s ručením omezeným, evropské společnosti, družstva anebo evropské družstevní společnosti 35g ) ,"
    evidence := .parens (chars! "a) převádějící obchodní korporace i přijímající obchodní korporace jsou poplatníky, kteří jsou daňovými rezidenty a mají formu akciové společnosti , společnosti s ručením omezeným, evropské společnosti, družstva anebo evropské družstevní společnosti 35g ) ,")
    note := "Unbalanced parentheses in § 23a odst. 6 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_751670c09bdf : Fault :=
  { id := "f_751670c09bdf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23a, "6/b", some 10⟩
    words := "b) převádějící obchodní korporace je obchodní korporací, která je daňovým rezidentem jiného členského státu Evropské unie než České republiky a přijímající obchodní korporace je po"
    evidence := .compilerNote "unbalanced parentheses in § 23a odst. 6 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23a odst. 6 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ccbfc5176a2f : Fault :=
  { id := "f_ccbfc5176a2f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23a, "6/c", some 11⟩
    words := "c) převádějící obchodní korporace je poplatníkem, který je daňovým rezidentem a má formu akciové společnosti , společnosti s ručením omezeným, evropské společnosti, družstva anebo "
    evidence := .compilerNote "unbalanced parentheses in § 23a odst. 6 písm. c) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23a odst. 6 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_48d7eaed7bab : Fault :=
  { id := "f_48d7eaed7bab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23b, "6", some 5⟩
    words := "(6) Ustanovení odstavců 3 až 5 se použijí, pokud nabývající obchodní korporace i nabytá obchodní korporace jsou poplatníky, kteří jsou daňovými rezidenty a mají formu akciové spole"
    evidence := .compilerNote "unbalanced parentheses in § 23b odst. 6 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23b odst. 6 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_8e1de0fcaf13 : Fault :=
  { id := "f_8e1de0fcaf13"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23c, "9/a", some 19⟩
    words := "a) zanikající obchodní korporace, rozdělovaná obchodní korporace i nástupnická existující obchodní korporace, nástupnická založená obchodní korporace, nástupnická obchodní korporac"
    evidence := .compilerNote "unbalanced parentheses in § 23c odst. 9 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23c odst. 9 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_325d327402ae : Fault :=
  { id := "f_325d327402ae"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s23c, "9/b", some 20⟩
    words := "b) zanikající obchodní korporace nebo rozdělovaná obchodní korporace je obchodní korporací, která je daňovým rezidentem jiného členského státu Evropské unie než České republiky a n"
    evidence := .compilerNote "unbalanced parentheses in § 23c odst. 9 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 23c odst. 9 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_788429940488 : Fault :=
  { id := "f_788429940488"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "1", some 0⟩
    words := "(1) Výdaje (náklady) vynaložené na dosažení, zajištění a udržení zdanitelných příjmů se pro zjištění základu daně odečtou ve výši prokázané poplatníkem a ve výši stanovené tímto zá"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b224ad13410e : Fault :=
  { id := "f_b224ad13410e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "11", some 117⟩
    words := "(11) Při prodeji majetku, který se neodpisuje podle tohoto zákona ani podle zvláštního právního předpisu, 20 ) nebo obdobného právního předpisu v zahraničí a byl nabyt vkladem , př"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 11 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 11 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6f730b35c5c5 : Fault :=
  { id := "f_6f730b35c5c5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "14", some 129⟩
    words := "(14) Úhrn pořizovacích cen pohledávek nebo jejich částí, které nelze uznat jako výdaj (náklad) podle ostatních ustanovení tohoto zákona, je možné u poplatníků, jejichž hlavním před"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 14 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 14 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_386bf1d7214a : Fault :=
  { id := "f_386bf1d7214a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/c", some 8⟩
    words := "c) zůstatková cena hmotného majetku ( § 29 odst. 2 ) vyřazeného v důsledku škody jen do výše náhrad s výjimkou uvedenou v písmenu l) . Obdobně se toto ustanovení vztahuje na zůstat"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a42b1ca39ce2 : Fault :=
  { id := "f_a42b1ca39ce2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/e", some 15⟩
    words := "e) pojistné hrazené poplatníkem, pokud souvisí s příjmem , který je předmětem daně a není od daně osvobozen, a dále pojistné hrazené zaměstnavatelem pojišťovně za pojištění rizika "
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. e) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_eb378bce96a1 : Fault :=
  { id := "f_eb378bce96a1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/i", some 22⟩
    words := "i) rezervy a opravné položky, jejichž způsob tvorby a výši pro daňové účely stanoví zvláštní zákon 22a ) a odstavec 9 pro případy, kdy pohledávka byla nabyta přeměnou 131 ) , s výj"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. i) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. i) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d276205f29a5 : Fault :=
  { id := "f_d276205f29a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/j/1", some 24⟩
    words := "1. bezpečnost a ochranu zdraví při práci a hygienické vybavení pracovišť; výdaje (náklady) na pořízení ochranných nápojů lze uplatnit v rozsahu stanoveném zvláštními právními předpisy 122 ) ,"
    evidence := .parens (chars! "1. bezpečnost a ochranu zdraví při práci a hygienické vybavení pracovišť; výdaje (náklady) na pořízení ochranných nápojů lze uplatnit v rozsahu stanoveném zvláštními právními předpisy 122 ) ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. j) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_194fb6d71ef5 : Fault :=
  { id := "f_194fb6d71ef5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/j/2", some 25⟩
    words := "2. pracovnělékařské služby poskytované poskytovatelem těchto služeb v rozsahu stanoveném zvláštními předpisy 23 ) a nehrazeném zdravotní pojišťovnou, na lékařské prohlídky a lékařská vyšetření stanovené zvláštními předpisy,"
    evidence := .parens (chars! "2. pracovnělékařské služby poskytované poskytovatelem těchto služeb v rozsahu stanoveném zvláštními předpisy 23 ) a nehrazeném zdravotní pojišťovnou, na lékařské prohlídky a lékařská vyšetření stanovené zvláštními předpisy,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. j) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_26c9790d7864 : Fault :=
  { id := "f_26c9790d7864"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/j/3", some 26⟩
    words := "3. provoz vlastních vzdělávacích zařízení nebo výdaje (náklady) spojené s odborným rozvojem zaměstnanců podle jiného právního předpisu 132 ) a rekvalifikací zaměstnanců podle jiného právního předpisu upravujícího zaměstnanost 133 ) , pokud souvisejí s předmětem činnosti zaměstnavatele,"
    evidence := .parens (chars! "3. provoz vlastních vzdělávacích zařízení nebo výdaje (náklady) spojené s odborným rozvojem zaměstnanců podle jiného právního předpisu 132 ) a rekvalifikací zaměstnanců podle jiného právního předpisu upravujícího zaměstnanost 133 ) , pokud souvisejí s předmětem činnosti zaměstnavatele,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. j) bod 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d7880ade7508 : Fault :=
  { id := "f_d7880ade7508"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/k", some 28⟩
    words := "k) výdaje (náklady) na pracovní cesty, včetně výdajů (nákladů) na pracovní cestu spolupracujících osob ( § 13 ) a společníků veřejných obchodních společností a komplementářů komanditních společností, a to maximálně ve výši podle zvláštních předpisů, 5 ) pokud není dále stanoveno jinak, přitom"
    evidence := .parens (chars! "k) výdaje (náklady) na pracovní cesty, včetně výdajů (nákladů) na pracovní cestu spolupracujících osob ( § 13 ) a společníků veřejných obchodních společností a komplementářů komanditních společností, a to maximálně ve výši podle zvláštních předpisů, 5 ) pokud není dále stanoveno jinak, přitom")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. k) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_df4ef9e1d1aa : Fault :=
  { id := "f_df4ef9e1d1aa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/k/1", some 29⟩
    words := "1. na ubytování, na dopravu hromadnými dopravními prostředky, na pohonné hmoty spotřebované silničním motorovým vozidlem zahrnutým v obchodním majetku poplatníka, pořizovaným na fi"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. k) bod 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. k) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_95099db1376a : Fault :=
  { id := "f_95099db1376a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/k/2", some 30⟩
    words := "2. zvýšené stravovací výdaje (stravné) 5b ) při tuzemských pracovních cestách delších než 12 hodin v kalendářním dnu, zahraniční stravné a kapesné při zahraničních pracovních cestá"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. k) bod 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. k) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_03af244efc6e : Fault :=
  { id := "f_03af244efc6e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/k/3", some 31⟩
    words := "3. na dopravu vlastním silničním motorovým vozidlem nezahrnutým do obchodního majetku poplatníka ve výši sazby základní náhrady, a to maximálně do výše sazby základní náhrady vymez"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. k) bod 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. k) bod 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f94668cbb2be : Fault :=
  { id := "f_f94668cbb2be"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/k/4", some 32⟩
    words := "4. na dopravu silničním motorovým vozidlem zahrnutým do obchodního majetku poplatníka, pořizovaným na finanční leasing , v nájmu nebo užívaným na základě smlouvy o výpůjčce uzavřen"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. k) bod 4 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. k) bod 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ccb71a54f79f : Fault :=
  { id := "f_ccb71a54f79f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/m", some 34⟩
    words := "m) výdaje (náklady) na zabezpečení požární ochrany, 24 )"
    evidence := .parens (chars! "m) výdaje (náklady) na zabezpečení požární ochrany, 24 )")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. m) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_9553c0d9a39d : Fault :=
  { id := "f_9553c0d9a39d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/o", some 36⟩
    words := "o) u poplatníků, kteří vedou daňovou evidenci , uhrazená pořizovací cena 20 ) u pohledávky nabyté postoupením, a to jen do výše příjmů z této pohledávky,"
    evidence := .parens (chars! "o) u poplatníků, kteří vedou daňovou evidenci , uhrazená pořizovací cena 20 ) u pohledávky nabyté postoupením, a to jen do výše příjmů z této pohledávky,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. o) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_bb33e45a50de : Fault :=
  { id := "f_bb33e45a50de"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/r", some 38⟩
    words := "r) hodnota cenného papíru při prodeji zachycená v účetnictví v souladu se zvláštním právním předpisem 20 ) ke dni jeho prodeje, s výjimkou uvedenou v písmenech w) a ze) a s výjimkou cenného papíru , u kterého je příjem z jeho převodu osvobozen podle § 19 odst. 1 písm. ze) nebo podle § 19 odst. 9 ,"
    evidence := .parens (chars! "r) hodnota cenného papíru při prodeji zachycená v účetnictví v souladu se zvláštním právním předpisem 20 ) ke dni jeho prodeje, s výjimkou uvedenou v písmenech w) a ze) a s výjimkou cenného papíru , u kterého je příjem z jeho převodu osvobozen podle § 19 odst. 1 písm. ze) nebo podle § 19 odst. 9 ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. r) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d1318aee4d4f : Fault :=
  { id := "f_d1318aee4d4f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/s", some 39⟩
    words := "Příjmy uvedené v bodech 1 a 2 lze zvýšit o vytvořenou opravnou položku nebo rezervu (její část) podle zvláštního zákona 22a ) a u pohledávky postoupené před dobou splatnosti o disk"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. s) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. s) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6e86a659c7e1 : Fault :=
  { id := "f_6e86a659c7e1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/s/2", some 41⟩
    words := "2. pořizovací cena 20 ) u pohledávky nabyté postoupením, a to do výše příjmu plynoucího z její úhrady dlužníkem nebo postupníkem při jejím následném postoupení."
    evidence := .parens (chars! "2. pořizovací cena 20 ) u pohledávky nabyté postoupením, a to do výše příjmu plynoucího z její úhrady dlužníkem nebo postupníkem při jejím následném postoupení.")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. s) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_acd4a460b1a5 : Fault :=
  { id := "f_acd4a460b1a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/v", some 54⟩
    words := "v) účetní odpisy, 20 ) s výjimkou uvedenou v § 25 odst. 1 písm. zg) , a to pouze u"
    evidence := .parens (chars! "v) účetní odpisy, 20 ) s výjimkou uvedenou v § 25 odst. 1 písm. zg) , a to pouze u")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. v) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_230c2137bba7 : Fault :=
  { id := "f_230c2137bba7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/v/1", some 55⟩
    words := "1. hmotného majetku, 20 ) který není vymezen pro účely zákona jako hmotný majetek ( § 26 odst. 2 a 3 ); přitom u tohoto majetku nabytého vkladem člena obchodní korporace s bydliště"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. v) bod 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. v) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b9f75b391279 : Fault :=
  { id := "f_b9f75b391279"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/v/2", some 56⟩
    words := "2. nehmotného majetku 20 ) za podmínky, že byl poplatníkem pořízen úplatně nebo ve vlastní režii za účelem obchodování s ním anebo nabyt vkladem , přeměnou nebo bezúplatně. U nehmo"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. v) bod 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. v) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_855b4bbd2ac8 : Fault :=
  { id := "f_855b4bbd2ac8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y", some 59⟩
    words := "y) u poplatníků, kteří vedou účetnictví, jmenovitá hodnota pohledávky nebo pořizovací cena pohledávky nabyté postoupením, vkladem a při přeměně obchodní korporace, 131 ) a to za př"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. y) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. y) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a1331453b9c3 : Fault :=
  { id := "f_a1331453b9c3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y", some 59⟩
    words := "Obdobně to platí pro pohledávku nebo její část, a to do výše kryté použitím rezervy nebo opravné položky vytvořené podle zvláštního zákona, 22a ) nebo která vznikla podle zákona č."
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. y) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. y) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_4531ef6bd3a5 : Fault :=
  { id := "f_4531ef6bd3a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y/1", some 60⟩
    words := "1. u něhož soud zrušil konkurs 26i ) proto, že majetek dlužníka je zcela nepostačující, a pohledávka byla poplatníkem přihlášena u insolvenčního soudu a měla být vypořádána z majetkové podstaty,"
    evidence := .parens (chars! "1. u něhož soud zrušil konkurs 26i ) proto, že majetek dlužníka je zcela nepostačující, a pohledávka byla poplatníkem přihlášena u insolvenčního soudu a měla být vypořádána z majetkové podstaty,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. y) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c9f0086915bb : Fault :=
  { id := "f_c9f0086915bb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y/2", some 61⟩
    words := "2. který je v úpadku nebo jemuž úpadek hrozí 26i ) na základě výsledků insolvenčního řízení ,"
    evidence := .parens (chars! "2. který je v úpadku nebo jemuž úpadek hrozí 26i ) na základě výsledků insolvenčního řízení ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. y) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b97d1226121c : Fault :=
  { id := "f_b97d1226121c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/y/5", some 64⟩
    words := "5. na jehož majetek, ke kterému se daná pohledávka váže, je uplatňována veřejná dražba, 26j ) a to na základě výsledků této dražby,"
    evidence := .parens (chars! "5. na jehož majetek, ke kterému se daná pohledávka váže, je uplatňována veřejná dražba, 26j ) a to na základě výsledků této dražby,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. y) bod 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6ffb6094d485 : Fault :=
  { id := "f_6ffb6094d485"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/z", some 68⟩
    words := "z) majetek, s výjimkou hmotného majetku podle § 26 odst. 2 , dále poskytnuté služby a zásoby, pokud jsou vydány jako plnění restitučních nároků nebo majetkových podílů na transform"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. z) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. z) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_25a265a910cf : Fault :=
  { id := "f_25a265a910cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/ze", some 73⟩
    words := "ze) pořizovací cena směnky při prodeji, o níž je účtováno podle zvláštního právního předpisu 20 ) jako o cenném papíru , zachycená v účetnictví v souladu se zvláštním právním předpisem 20 ) ke dni jejího prodeje, a to jen do výše příjmů z jejího prodeje,"
    evidence := .parens (chars! "ze) pořizovací cena směnky při prodeji, o níž je účtováno podle zvláštního právního předpisu 20 ) jako o cenném papíru , zachycená v účetnictví v souladu se zvláštním právním předpisem 20 ) ke dni jejího prodeje, a to jen do výše příjmů z jejího prodeje,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. ze) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_1038ebaa4174 : Fault :=
  { id := "f_1038ebaa4174"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zg", some 75⟩
    words := "zg) výdaje (náklady) vzniklé v důsledku prokazatelně provedené likvidace zásob materiálu, zboží, nedokončené výroby, polotovarů a hotových výrobků; u léků, léčiv či potravinářských"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. zg) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zg) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_321c568fc8b9 : Fault :=
  { id := "f_321c568fc8b9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zh", some 76⟩
    words := "zh) náhrady cestovních výdajů do výše stanovené zvláštním právním předpisem 5 ) ,"
    evidence := .parens (chars! "zh) náhrady cestovních výdajů do výše stanovené zvláštním právním předpisem 5 ) ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zh) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_9ca0d4cf8532 : Fault :=
  { id := "f_9ca0d4cf8532"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zj", some 78⟩
    words := "zj) vstupní cena etiketovacího zařízení pro povinné značení lihu podle zvláštního právního předpisu 106 ) , pokud se výrobce nebo dovozce lihu nerozhodne etiketovací zařízení odpisovat podle § 26 až 33 ,"
    evidence := .parens (chars! "zj) vstupní cena etiketovacího zařízení pro povinné značení lihu podle zvláštního právního předpisu 106 ) , pokud se výrobce nebo dovozce lihu nerozhodne etiketovací zařízení odpisovat podle § 26 až 33 ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zj) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_30dcde2b5d24 : Fault :=
  { id := "f_30dcde2b5d24"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zl", some 80⟩
    words := "zl) výdaje (náklady) hrazené uživatelem hmotného majetku, které podle zvláštního právního předpisu 20 ) tvoří součást ocenění hmotného majetku, který je předmětem finančního leasingu , pokud v úhrnu se sjednanou kupní cenou ve smlouvě nepřevýší u movitého majetku částku uvedenou v § 26 odst. 3 písm. c) ,"
    evidence := .parens (chars! "zl) výdaje (náklady) hrazené uživatelem hmotného majetku, které podle zvláštního právního předpisu 20 ) tvoří součást ocenění hmotného majetku, který je předmětem finančního leasingu , pokud v úhrnu se sjednanou kupní cenou ve smlouvě nepřevýší u movitého majetku částku uvedenou v § 26 odst. 3 písm. c) ,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zl) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_7c44e3a8069f : Fault :=
  { id := "f_7c44e3a8069f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zm", some 81⟩
    words := "zm) odvod do státního rozpočtu z titulu plnění povinného podílu zaměstnávání osob se zdravotním postižením podle zvláštního právního předpisu, 80 )"
    evidence := .parens (chars! "zm) odvod do státního rozpočtu z titulu plnění povinného podílu zaměstnávání osob se zdravotním postižením podle zvláštního právního předpisu, 80 )")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zm) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6b32f05595b9 : Fault :=
  { id := "f_6b32f05595b9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zn", some 82⟩
    words := "zn) výdaje na pořízení nehmotného majetku 20 ) nebo jeho technického zhodnocení u poplatníků s příjmy podle § 7 nebo § 9 , pokud nevedou účetnictví,"
    evidence := .parens (chars! "zn) výdaje na pořízení nehmotného majetku 20 ) nebo jeho technického zhodnocení u poplatníků s příjmy podle § 7 nebo § 9 , pokud nevedou účetnictví,")
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zn) zákona České národní rady č. 586/1992 Sb." }

theorem ok0 : [f_8aeecf924623, f_ecf82059d27f, f_35f4ad517fb3, f_d2ecaf83b347, f_8ead620d11de, f_b0969cd324c1, f_065a4d4fc819, f_421bf183fccd, f_84c0d1222fc8, f_7a2e4a3813df].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_0ac19a831d36, f_dfea99218400, f_55e6165675a6, f_5ad0b967a1d2, f_8a1534c6ead2, f_32b457d97d50, f_01d75fd4f599, f_e4431761e343, f_517887025a04, f_5af71d8a8d3f].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_2c4bdd8c1473, f_31362a2dedce, f_ddb3b7d5e747, f_4f004a211116, f_16129ff5fb5f, f_1cf96f437d8b, f_5e6cd1d59151, f_e7c3bcde569d, f_cc38cb42ad36, f_555a8cbd90d2].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_a0511551ed60, f_73410c1bed95, f_8057b07a13ac, f_b2989fe924fc, f_6cba5da67181, f_113e1eea0f61, f_ad06c6225472, f_059645f7a3ec, f_c5739f3476a0, f_26c56a71120b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_e0d7639f3911, f_bc76748e9163, f_c1d507797604, f_d56fb546fdca, f_cd28c8044633, f_78fe60d0f34d, f_2d738d940a9a, f_9dfb486d5103, f_68c1d5c31fce, f_3491e80f8a16].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_106a2b4539a1, f_757fa4a60ff8, f_f55cab730bca, f_b895d033222e, f_df37eedbdf08, f_c79518a01300, f_4954b38e973c, f_982e42f6f036, f_986dc599f06e, f_877fd5d57109].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_751670c09bdf, f_ccbfc5176a2f, f_48d7eaed7bab, f_8e1de0fcaf13, f_325d327402ae, f_788429940488, f_b224ad13410e, f_6f730b35c5c5, f_386bf1d7214a, f_a42b1ca39ce2].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_eb378bce96a1, f_d276205f29a5, f_194fb6d71ef5, f_26c9790d7864, f_d7880ade7508, f_df4ef9e1d1aa, f_95099db1376a, f_03af244efc6e, f_f94668cbb2be, f_ccb71a54f79f].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_9553c0d9a39d, f_bb33e45a50de, f_d1318aee4d4f, f_6e86a659c7e1, f_acd4a460b1a5, f_230c2137bba7, f_b9f75b391279, f_855b4bbd2ac8, f_a1331453b9c3, f_4531ef6bd3a5].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_c9f0086915bb, f_b97d1226121c, f_6ffb6094d485, f_25a265a910cf, f_1038ebaa4174, f_321c568fc8b9, f_9ca0d4cf8532, f_30dcde2b5d24, f_7c44e3a8069f, f_6b32f05595b9].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8aeecf924623, f_ecf82059d27f, f_35f4ad517fb3, f_d2ecaf83b347, f_8ead620d11de, f_b0969cd324c1, f_065a4d4fc819, f_421bf183fccd, f_84c0d1222fc8, f_7a2e4a3813df, f_0ac19a831d36, f_dfea99218400, f_55e6165675a6, f_5ad0b967a1d2, f_8a1534c6ead2, f_32b457d97d50, f_01d75fd4f599, f_e4431761e343, f_517887025a04, f_5af71d8a8d3f, f_2c4bdd8c1473, f_31362a2dedce, f_ddb3b7d5e747, f_4f004a211116, f_16129ff5fb5f, f_1cf96f437d8b, f_5e6cd1d59151, f_e7c3bcde569d, f_cc38cb42ad36, f_555a8cbd90d2, f_a0511551ed60, f_73410c1bed95, f_8057b07a13ac, f_b2989fe924fc, f_6cba5da67181, f_113e1eea0f61, f_ad06c6225472, f_059645f7a3ec, f_c5739f3476a0, f_26c56a71120b, f_e0d7639f3911, f_bc76748e9163, f_c1d507797604, f_d56fb546fdca, f_cd28c8044633, f_78fe60d0f34d, f_2d738d940a9a, f_9dfb486d5103, f_68c1d5c31fce, f_3491e80f8a16, f_106a2b4539a1, f_757fa4a60ff8, f_f55cab730bca, f_b895d033222e, f_df37eedbdf08, f_c79518a01300, f_4954b38e973c, f_982e42f6f036, f_986dc599f06e, f_877fd5d57109, f_751670c09bdf, f_ccbfc5176a2f, f_48d7eaed7bab, f_8e1de0fcaf13, f_325d327402ae, f_788429940488, f_b224ad13410e, f_6f730b35c5c5, f_386bf1d7214a, f_a42b1ca39ce2, f_eb378bce96a1, f_d276205f29a5, f_194fb6d71ef5, f_26c9790d7864, f_d7880ade7508, f_df4ef9e1d1aa, f_95099db1376a, f_03af244efc6e, f_f94668cbb2be, f_ccb71a54f79f, f_9553c0d9a39d, f_bb33e45a50de, f_d1318aee4d4f, f_6e86a659c7e1, f_acd4a460b1a5, f_230c2137bba7, f_b9f75b391279, f_855b4bbd2ac8, f_a1331453b9c3, f_4531ef6bd3a5, f_c9f0086915bb, f_b97d1226121c, f_6ffb6094d485, f_25a265a910cf, f_1038ebaa4174, f_321c568fc8b9, f_9ca0d4cf8532, f_30dcde2b5d24, f_7c44e3a8069f, f_6b32f05595b9]

end CzLaw.Faults.Punctuation.F1
