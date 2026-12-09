import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1992_586.S0
import CzLaw.Acts.A1999_106.S0

namespace CzLaw.Faults.Punctuation.F2
open CzLaw

noncomputable def f_adf1c6554a56 : Fault :=
  { id := "f_adf1c6554a56"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zt", some 94⟩
    words := "zt) paušální výdaj na dopravu silničním motorovým vozidlem 3d ) (dále jen „paušální výdaj na dopravu“), pokud nebyl uplatněn výdaj na dopravu silničním motorovým vozidlem podle pís"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. zt) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zt) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f53539df4337 : Fault :=
  { id := "f_f53539df4337"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "2/zv", some 96⟩
    words := "zv) jmenovitá hodnota pohledávky, nebo části pohledávky, z úvěru pojištěné u pojistitele se sídlem na území členského státu Evropské unie, která nikdy nevstoupila do základu pro vý"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 2 písm. zv) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 2 písm. zv) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_db67a5010f8f : Fault :=
  { id := "f_db67a5010f8f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "5/b", some 103⟩
    words := "b) pozemku nebude nižší než cena určená podle zvláštního právního předpisu, 1a ) platná ke dni nabytí pozemku. Je-li mezi nájemcem a pronajímatelem sjednána dohoda o budoucí koupi "
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 5 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 5 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_cc3c640e6869 : Fault :=
  { id := "f_cc3c640e6869"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "5/c", some 104⟩
    words := "c) hmotného majetku vyloučeného z odpisování ( § 27 ) nebude nižší než cena určená podle zvláštního právního předpisu, 1a ) platná ke dni sjednání kupní smlouvy."
    evidence := .parens (chars! "c) hmotného majetku vyloučeného z odpisování ( § 27 ) nebude nižší než cena určená podle zvláštního právního předpisu, 1a ) platná ke dni sjednání kupní smlouvy.")
    note := "Unbalanced parentheses in § 24 odst. 5 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e504d15e8555 : Fault :=
  { id := "f_e504d15e8555"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "7", some 106⟩
    words := "Nabývací cena podílu na obchodní korporaci se nemění při změně právní formy obchodní korporace a při fúzi, převodu jmění na společníka nebo rozdělení obchodní korporace 131 ) . Nab"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 7 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 7 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_30d53cc10c8b : Fault :=
  { id := "f_30d53cc10c8b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "7/b/1", some 109⟩
    words := "1. poplatníkem uvedeným v § 2 odst. 2 , obdobně jako hodnota nepeněžitého příjmu v době provedení vkladu ( § 3 odst. 3 ). Hmotný majetek, který byl zahrnut v obchodním majetku popl"
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 7 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 7 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e068ea214468 : Fault :=
  { id := "f_e068ea214468"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "7/b/2", some 110⟩
    words := "2. poplatníkem uvedeným v § 17 odst. 3 , ve výši zůstatkové ceny ( § 29 odst. 2 ) vkládaného hmotného majetku a dále ve výši účetní hodnoty 20 ) ostatního vkládaného majetku,"
    evidence := .parens (chars! "2. poplatníkem uvedeným v § 17 odst. 3 , ve výši zůstatkové ceny ( § 29 odst. 2 ) vkládaného hmotného majetku a dále ve výši účetní hodnoty 20 ) ostatního vkládaného majetku,")
    note := "Unbalanced parentheses in § 24 odst. 7 písm. b) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d5dad5689d94 : Fault :=
  { id := "f_d5dad5689d94"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "7/c", some 112⟩
    words := "c) pořizovací cena 20 ) majetkové účasti v případě nabytí podílu koupí nebo cena určená podle zvláštního právního předpisu o oceňování majetku 1a ) ke dni nabytí v případě nabytí podílu bezúplatně."
    evidence := .parens (chars! "c) pořizovací cena 20 ) majetkové účasti v případě nabytí podílu koupí nebo cena určená podle zvláštního právního předpisu o oceňování majetku 1a ) ke dni nabytí v případě nabytí podílu bezúplatně.")
    note := "Unbalanced parentheses in § 24 odst. 7 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e595a2d97310 : Fault :=
  { id := "f_e595a2d97310"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s24, "9", some 115⟩
    words := "(9) U pohledávky nabyté při přeměně 131 ) , nebyla-li nikdy součástí podrozvahových účtů zanikající nebo rozdělované obchodní korporace, pokračuje nástupnická obchodní korporace v "
    evidence := .compilerNote "unbalanced parentheses in § 24 odst. 9 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 24 odst. 9 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_07306ca66251 : Fault :=
  { id := "f_07306ca66251"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/a", some 1⟩
    words := "a) výdaje (náklady) na pořízení hmotného majetku 20 ) a nehmotného majetku, 20 ) s výjimkou uvedenou v § 24 odst. 2 , včetně splátek a úroků z úvěrů a zápůjček spojených s jejich pořízením, jsou-li součástí jejich ocenění, 20 )"
    evidence := .parens (chars! "a) výdaje (náklady) na pořízení hmotného majetku 20 ) a nehmotného majetku, 20 ) s výjimkou uvedenou v § 24 odst. 2 , včetně splátek a úroků z úvěrů a zápůjček spojených s jejich pořízením, jsou-li součástí jejich ocenění, 20 )")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c46d24fb5064 : Fault :=
  { id := "f_c46d24fb5064"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/c", some 3⟩
    words := "c) pořizovací cenu 20 ) cenného papíru s výjimkou uvedenou v § 24 odst. 2 písm. r) , w) a ze) , a dále s výjimkou opčních listů při uplatnění přednostního práva,"
    evidence := .parens (chars! "c) pořizovací cenu 20 ) cenného papíru s výjimkou uvedenou v § 24 odst. 2 písm. r) , w) a ze) , a dále s výjimkou opčních listů při uplatnění přednostního práva,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ab845e655b94 : Fault :=
  { id := "f_ab845e655b94"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/g", some 7⟩
    words := "g) pojistné na sociální zabezpečení a příspěvek na státní politiku zaměstnanosti a pojistné na veřejné zdravotní pojištění hrazené veřejnou obchodní společností za společníky této "
    evidence := .compilerNote "unbalanced parentheses in § 25 odst. 1 písm. g) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 25 odst. 1 písm. g) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c3fa62af5131 : Fault :=
  { id := "f_c3fa62af5131"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/j", some 12⟩
    words := "j) výdaje nad limity stanovené tímto zákonem nebo zvláštními předpisy, 5 ) , 23 )"
    evidence := .parens (chars! "j) výdaje nad limity stanovené tímto zákonem nebo zvláštními předpisy, 5 ) , 23 )")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. j) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_67333b0a1756 : Fault :=
  { id := "f_67333b0a1756"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/m", some 15⟩
    words := "m) plnění ve prospěch vlastního kapitálu s výjimkou uvedenou v § 10 odst. 6 a § 24 odst. 2 písm. r) a w) a členský příspěvek poskytnutý evropskému hospodářskému zájmovému sdružení se sídlem na území České republiky 25a ) ,"
    evidence := .parens (chars! "m) plnění ve prospěch vlastního kapitálu s výjimkou uvedenou v § 10 odst. 6 a § 24 odst. 2 písm. r) a w) a členský příspěvek poskytnutý evropskému hospodářskému zájmovému sdružení se sídlem na území České republiky 25a ) ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. m) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_eb745523448f : Fault :=
  { id := "f_eb745523448f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/o", some 17⟩
    words := "o) zůstatkovou cenu ( § 29 odst. 2 ) hmotného majetku vyřazeného v důsledku darování nebo bezúplatného převodu, ke kterému není poplatník povinen podle zvláštního právního předpisu. Toto se vztahuje i na hmotný majetek a nehmotný majetek odpisovaný pouze podle zvláštního právního předpisu, 20 )"
    evidence := .parens (chars! "o) zůstatkovou cenu ( § 29 odst. 2 ) hmotného majetku vyřazeného v důsledku darování nebo bezúplatného převodu, ke kterému není poplatník povinen podle zvláštního právního předpisu. Toto se vztahuje i na hmotný majetek a nehmotný majetek odpisovaný pouze podle zvláštního právního předpisu, 20 )")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. o) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_75041848dd02 : Fault :=
  { id := "f_75041848dd02"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/s", some 20⟩
    words := "s) daň z příjmu fyzických osob a daň z příjmů právnických osob a obdobné daně zaplacené v zahraničí, s výjimkou uvedenou v § 24 odst. 2 písm. ch) a dále odloženou daň podle zvláštního právního předpisu 20 ) ,"
    evidence := .parens (chars! "s) daň z příjmu fyzických osob a daň z příjmů právnických osob a obdobné daně zaplacené v zahraničí, s výjimkou uvedenou v § 24 odst. 2 písm. ch) a dále odloženou daň podle zvláštního právního předpisu 20 ) ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. s) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_503e7b0826b6 : Fault :=
  { id := "f_503e7b0826b6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/v", some 23⟩
    words := "v) tvorbu opravných položek na vrub nákladů, 20 ) s výjimkou uvedenou v § 24 ,"
    evidence := .parens (chars! "v) tvorbu opravných položek na vrub nákladů, 20 ) s výjimkou uvedenou v § 24 ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. v) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_46c74092314e : Fault :=
  { id := "f_46c74092314e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/z", some 27⟩
    words := "z) jmenovitá hodnota pohledávky nebo pořizovací cena 20 ) postoupené pohledávky s výjimkou uvedenou v § 24 a § 10 ,"
    evidence := .parens (chars! "z) jmenovitá hodnota pohledávky nebo pořizovací cena 20 ) postoupené pohledávky s výjimkou uvedenou v § 24 a § 10 ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. z) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_da5a9d6c3ed1 : Fault :=
  { id := "f_da5a9d6c3ed1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/zc", some 30⟩
    words := "zc) odpis pohledávky 22b ) nebo tvorbu opravné položky 22a ) u pohledávky nabyté obchodní korporací na základě vkladu uskutečněného od 1. července 1996, s výjimkou pohledávek uvedených v § 24 odst. 9 ,"
    evidence := .parens (chars! "zc) odpis pohledávky 22b ) nebo tvorbu opravné položky 22a ) u pohledávky nabyté obchodní korporací na základě vkladu uskutečněného od 1. července 1996, s výjimkou pohledávek uvedených v § 24 odst. 9 ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. zc) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fbdd4e354177 : Fault :=
  { id := "f_fbdd4e354177"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/zg", some 34⟩
    words := "zg) účetní odpisy dlouhodobého majetku, 20 ) a hodnota majetku nebo její část zaúčtovaná na vrub nákladů, který není dlouhodobým majetkem podle zvláštního právního předpisu, 20 ) ale zároveň je hmotným majetkem podle § 26 až 33 ,"
    evidence := .parens (chars! "zg) účetní odpisy dlouhodobého majetku, 20 ) a hodnota majetku nebo její část zaúčtovaná na vrub nákladů, který není dlouhodobým majetkem podle zvláštního právního předpisu, 20 ) ale zároveň je hmotným majetkem podle § 26 až 33 ,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. zg) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fe32ce0e6ab0 : Fault :=
  { id := "f_fe32ce0e6ab0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/zh", some 35⟩
    words := "zh) oceňovací rozdíl vzniklý jinak než koupí, pokud je podle zvláštního právního předpisu 20 ) výdajem (nákladem), není-li v tomto zákoně stanoveno jinak,"
    evidence := .parens (chars! "zh) oceňovací rozdíl vzniklý jinak než koupí, pokud je podle zvláštního právního předpisu 20 ) výdajem (nákladem), není-li v tomto zákoně stanoveno jinak,")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. zh) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e62366fa97fd : Fault :=
  { id := "f_e62366fa97fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s25, "1/zi", some 36⟩
    words := "zi) kladný rozdíl mezi oceněním obchodního závodu při nabytí vkladem nebo přeměnou 131 ) a souhrnem jeho individuálně přeceněných složek majetku sníženým o převzaté dluhy (goodwill), pokud jsou podle zvláštního právního předpisu 20 ) výdajem (nákladem),"
    evidence := .parens (chars! "zi) kladný rozdíl mezi oceněním obchodního závodu při nabytí vkladem nebo přeměnou 131 ) a souhrnem jeho individuálně přeceněných složek majetku sníženým o převzaté dluhy (goodwill), pokud jsou podle zvláštního právního předpisu 20 ) výdajem (nákladem),")
    note := "Unbalanced parentheses in § 25 odst. 1 písm. zi) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_82fdc4ce9388 : Fault :=
  { id := "f_82fdc4ce9388"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s26, "2/e", some 9⟩
    words := "e) dospělá zvířata a jejich skupiny 20 ) , jejichž vstupní cena ( § 29 ) je vyšší než 80 000 Kč,"
    evidence := .parens (chars! "e) dospělá zvířata a jejich skupiny 20 ) , jejichž vstupní cena ( § 29 ) je vyšší než 80 000 Kč,")
    note := "Unbalanced parentheses in § 26 odst. 2 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_43c3f9bfc8c5 : Fault :=
  { id := "f_43c3f9bfc8c5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s26, "3/b", some 14⟩
    words := "b) technické rekultivace, pokud zvláštní zákon nestanoví jinak, 29b )"
    evidence := .parens (chars! "b) technické rekultivace, pokud zvláštní zákon nestanoví jinak, 29b )")
    note := "Unbalanced parentheses in § 26 odst. 3 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_dd0c4d1eb975 : Fault :=
  { id := "f_dd0c4d1eb975"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s26, "3/c", some 15⟩
    words := "c) výdaje hrazené uživatelem, které podle zvláštních předpisů 20 ) nebo podle daňové evidence tvoří součást ocenění hmotného majetku, který je předmětem finančního leasingu , a které v úhrnu se sjednanou kupní cenou ve smlouvě převýší u movitého majetku hodnotu 80 000 Kč,"
    evidence := .parens (chars! "c) výdaje hrazené uživatelem, které podle zvláštních předpisů 20 ) nebo podle daňové evidence tvoří součást ocenění hmotného majetku, který je předmětem finančního leasingu , a které v úhrnu se sjednanou kupní cenou ve smlouvě převýší u movitého majetku hodnotu 80 000 Kč,")
    note := "Unbalanced parentheses in § 26 odst. 3 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d07575da88cc : Fault :=
  { id := "f_d07575da88cc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s26, "7/a/2", some 23⟩
    words := "2. k převedení majetku na jiné právnické nebo fyzické osoby podle zvláštních právních předpisů, 29a ) který je evidován u poplatníka k datu předcházejícímu dni převodu majetku,"
    evidence := .parens (chars! "2. k převedení majetku na jiné právnické nebo fyzické osoby podle zvláštních právních předpisů, 29a ) který je evidován u poplatníka k datu předcházejícímu dni převodu majetku,")
    note := "Unbalanced parentheses in § 26 odst. 7 písm. a) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a19453e5db7b : Fault :=
  { id := "f_a19453e5db7b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s27, "g", some 6⟩
    words := "g) inventarizační přebytky hmotného majetku zjištěné podle zvláštního právního předpisu, 20 ) pokud nebyly při zjištění zaúčtovány ve prospěch výnosů,"
    evidence := .parens (chars! "g) inventarizační přebytky hmotného majetku zjištěné podle zvláštního právního předpisu, 20 ) pokud nebyly při zjištění zaúčtovány ve prospěch výnosů,")
    note := "Unbalanced parentheses in § 27 písm. g) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_bf59750301aa : Fault :=
  { id := "f_bf59750301aa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s28, "5", some 14⟩
    words := "(5) Hmotný majetek vymezený v § 26 odst. 2 písm. c) a d) , který je dokončen na cizím pozemku a jeho hodnota není u odpisovatele součástí ocenění tohoto pozemku podle zvláštního právního předpisu, 20 ) může odpisovat poplatník, u něhož je tento hmotný majetek evidován ( § 26 odst. 5 )."
    evidence := .parens (chars! "(5) Hmotný majetek vymezený v § 26 odst. 2 písm. c) a d) , který je dokončen na cizím pozemku a jeho hodnota není u odpisovatele součástí ocenění tohoto pozemku podle zvláštního právního předpisu, 20 ) může odpisovat poplatník, u něhož je tento hmotný majetek evidován ( § 26 odst. 5 ).")
    note := "Unbalanced parentheses in § 28 odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ab6c4f972ddd : Fault :=
  { id := "f_ab6c4f972ddd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "1", some 0⟩
    words := "Součástí vstupní ceny podle písmen a) až f) je i technické zhodnocení provedené po uvedení věci do stavu způsobilého obvyklému užívání, s výjimkou technického zhodnocení provedenéh"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6339868034b2 : Fault :=
  { id := "f_6339868034b2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "1/a", some 1⟩
    words := "a) pořizovací cena, 31 ) je-li pořízen úplatně. Při odkoupení najatého majetku, u něhož nájemce odpisoval technické zhodnocení podle § 28 odst. 3 , je součástí vstupní ceny, s výji"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 1 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 1 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c65c64afd261 : Fault :=
  { id := "f_c65c64afd261"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "1/b", some 2⟩
    words := "b) vlastní náklady, 31 ) je-li pořízen nebo vyroben ve vlastní režii. Toto ustanovení se použije i u poplatníků, kteří nevedou účetnictví. U nemovitých věcí, které poplatník uveden"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 1 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 1 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_4e1dd2b5ae87 : Fault :=
  { id := "f_4e1dd2b5ae87"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "1/d", some 4⟩
    words := "d) reprodukční pořizovací cena v ostatních případech určená podle zvláštního právního předpisu; 1a ) přitom u nemovité kulturní památky se reprodukční pořizovací cena stanoví jako "
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 1 písm. d) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 1 písm. d) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_61b0a2dbd887 : Fault :=
  { id := "f_61b0a2dbd887"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "1/e", some 5⟩
    words := "e) při nabytí majetku bezúplatně cena určená podle zvláštního právního předpisu o oceňování majetku 1a ) ke dni nabytí, s výjimkou majetku odpisovaného podle § 30 odst. 10 písm. a)"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 1 písm. e) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 1 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_7d7d630a2862 : Fault :=
  { id := "f_7d7d630a2862"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "8", some 19⟩
    words := "(8) U hmotného majetku, který poplatník uvedený v § 2 pořídil v době kratší než 5 let před jeho vložením do obchodní korporace a nebyl zahrnut do obchodního majetku, je u nabyvatel"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 8 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 29 odst. 8 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_03adc33a3364 : Fault :=
  { id := "f_03adc33a3364"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s29, "9/a", some 21⟩
    words := "a) dochází-li k ocenění jmění při fúzi nebo rozdělení obchodní korporace podle zvláštního právního předpisu 20 ) v případě, kdy to vyžaduje zvláštní právní předpis, 131 )"
    evidence := .parens (chars! "a) dochází-li k ocenění jmění při fúzi nebo rozdělení obchodní korporace podle zvláštního právního předpisu 20 ) v případě, kdy to vyžaduje zvláštní právní předpis, 131 )")
    note := "Unbalanced parentheses in § 29 odst. 9 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_7c68385bc6ab : Fault :=
  { id := "f_7c68385bc6ab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s3, "4/d", some 21⟩
    words := "d) příjem plynoucí z titulu spravedlivého zadostiučinění přiznaného Evropským soudem pro lidská práva ve výši, kterou je Česká republika povinna uhradit, nebo z titulu urovnání zál"
    evidence := .compilerNote "unbalanced parentheses in § 3 odst. 4 písm. d) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 3 odst. 4 písm. d) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6430c7728c6c : Fault :=
  { id := "f_6430c7728c6c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s30, "1", some 0⟩
    words := "Stanovená doba odpisování se nevztahuje na hmotný majetek, u něhož došlo v průběhu odpisování k prodloužení doby odpisování . Stavební dílo (dům, budova, stavba) se zařazuje do odp"
    evidence := .compilerNote "unbalanced parentheses in § 30 odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 30 odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_dd3bc23371e2 : Fault :=
  { id := "f_dd3bc23371e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s30, "10", some 11⟩
    words := "V odpisování hmotného movitého majetku pokračuje i poplatník, pokud k tomuto majetku nabyl znovu vlastnická práva splněním dluhu, který byl zajištěn převodem práva, 29b ) a to způs"
    evidence := .compilerNote "unbalanced parentheses in § 30 odst. 10 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 30 odst. 10 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_04cc6aceb13d : Fault :=
  { id := "f_04cc6aceb13d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s30, "10/e", some 19⟩
    words := "e) poplatník u hmotného majetku, který nabyl bezúplatným převodem podle zvláštních předpisů 31c ) nebo bezúplatným převodem v důsledku delimitace státních organizací,"
    evidence := .parens (chars! "e) poplatník u hmotného majetku, který nabyl bezúplatným převodem podle zvláštních předpisů 31c ) nebo bezúplatným převodem v důsledku delimitace státních organizací,")
    note := "Unbalanced parentheses in § 30 odst. 10 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_52f01430cf76 : Fault :=
  { id := "f_52f01430cf76"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s30, "10/h", some 22⟩
    words := "h) poplatník, který nabyl právo k užívání hmotného movitého majetku smlouvou o výpůjčce, a to po dobu zajištění dluhu převodem práva 29b ) k tomuto majetku,"
    evidence := .parens (chars! "h) poplatník, který nabyl právo k užívání hmotného movitého majetku smlouvou o výpůjčce, a to po dobu zajištění dluhu převodem práva 29b ) k tomuto majetku,")
    note := "Unbalanced parentheses in § 30 odst. 10 písm. h) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_2aed4c576027 : Fault :=
  { id := "f_2aed4c576027"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s30g, "1", some 0⟩
    words := "(1) Vozidlem kategorie M 1 se pro účely daní z příjmů rozumí vozidlo kategorie M 1 podle nařízení Evropského parlamentu a Rady upravujícího schvalování motorových vozidel a jejich přípojných vozidel 142 ) ."
    evidence := .parens (chars! "(1) Vozidlem kategorie M 1 se pro účely daní z příjmů rozumí vozidlo kategorie M 1 podle nařízení Evropského parlamentu a Rady upravujícího schvalování motorových vozidel a jejich přípojných vozidel 142 ) .")
    note := "Unbalanced parentheses in § 30g odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b89ea4971ab3 : Fault :=
  { id := "f_b89ea4971ab3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s31, "2", some 9⟩
    words := "(2) Roční odpisovou sazbu uvedenou v odstavci 1 písm. b) může použít poplatník s převážně zemědělskou a lesní výrobou, 7 ) který je prvním odpisovatelem stroje pro zemědělství a le"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 31 odst. 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ffd40cc063f8 : Fault :=
  { id := "f_ffd40cc063f8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s31, "3", some 10⟩
    words := "(3) Roční odpisovou sazbu uvedenou v odstavci 1 písm. c) může použít poplatník, který je prvním odpisovatelem zařízení pro čištění a úpravu vod v klasifikaci produkce CZ-CPA označe"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 31 odst. 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_79c73171c5a3 : Fault :=
  { id := "f_79c73171c5a3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s31, "5", some 12⟩
    words := "(5) Roční odpisovou sazbu podle odstavce 1 písm. b) až d) nelze uplatnit u letadel, pokud nejsou využívána provozovateli letecké dopravy a leteckých prací na základě vydané koncese"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 5 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 31 odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_259587599f27 : Fault :=
  { id := "f_259587599f27"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s32, "2/a/1", some 4⟩
    words := "1. 20 % vstupní ceny stroje pro zemědělství a lesnictví, v klasifikaci produkce CZ-CPA označeného kódem 28.3, a to jen u poplatníka s převážně zemědělskou a lesní výrobou, 7 )"
    evidence := .parens (chars! "1. 20 % vstupní ceny stroje pro zemědělství a lesnictví, v klasifikaci produkce CZ-CPA označeného kódem 28.3, a to jen u poplatníka s převážně zemědělskou a lesní výrobou, 7 )")
    note := "Unbalanced parentheses in § 32 odst. 2 písm. a) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_3686740bdab1 : Fault :=
  { id := "f_3686740bdab1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s32, "2/a/2", some 5⟩
    words := "2. 15 % vstupní ceny zařízení pro čištění a úpravu vod v klasifikaci produkce CZ-CPA označeného kódem 28.29.12 využívaného ve stavbách zařazených podle Klasifikace stavebních děl C"
    evidence := .compilerNote "unbalanced parentheses in § 32 odst. 2 písm. a) bod 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 32 odst. 2 písm. a) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f363de605809 : Fault :=
  { id := "f_f363de605809"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35, "1/a", some 1⟩
    words := "a) částku 18 000 Kč za každého zaměstnance se zdravotním postižením, s výjimkou zaměstnance s těžším zdravotním postižením 33 ) a poměrnou část z této částky, je-li výsledkem průměrného ročního přepočteného počtu těchto zaměstnanců podle odstavce 2 desetinné číslo,"
    evidence := .parens (chars! "a) částku 18 000 Kč za každého zaměstnance se zdravotním postižením, s výjimkou zaměstnance s těžším zdravotním postižením 33 ) a poměrnou část z této částky, je-li výsledkem průměrného ročního přepočteného počtu těchto zaměstnanců podle odstavce 2 desetinné číslo,")
    note := "Unbalanced parentheses in § 35 odst. 1 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_32d6f47adb95 : Fault :=
  { id := "f_32d6f47adb95"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35, "1/b", some 2⟩
    words := "b) částku 60 000 Kč za každého zaměstnance s těžším zdravotním postižením 33 ) a poměrnou část z této částky, je-li výsledkem průměrného ročního přepočteného počtu těchto zaměstnanců podle odstavce 2 desetinné číslo."
    evidence := .parens (chars! "b) částku 60 000 Kč za každého zaměstnance s těžším zdravotním postižením 33 ) a poměrnou část z této částky, je-li výsledkem průměrného ročního přepočteného počtu těchto zaměstnanců podle odstavce 2 desetinné číslo.")
    note := "Unbalanced parentheses in § 35 odst. 1 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a3f7f7f26c3f : Fault :=
  { id := "f_a3f7f7f26c3f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35, "2", some 4⟩
    words := "(2) Pro výpočet slev podle odstavce 1 písm. a) a b) je rozhodný průměrný roční přepočtený počet zaměstnanců se zdravotním postižením 33 ) . Průměrný přepočtený počet zaměstnanců se"
    evidence := .compilerNote "unbalanced parentheses in § 35 odst. 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35 odst. 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_5601149a8dad : Fault :=
  { id := "f_5601149a8dad"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "1", some 0⟩
    words := "(1) Poplatník, kterému byl poskytnut příslib investiční pobídky podle zvláštního právního předpisu, 67 ) který pro poskytnutí příslibu zahájil podnikání a je registrován jako popla"
    evidence := .compilerNote "unbalanced parentheses in § 35a odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35a odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_31e18dbfb7be : Fault :=
  { id := "f_31e18dbfb7be"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "2/a/2", some 7⟩
    words := "2. opravné položky k pohledávkám podle zvláštního právního předpisu 22a ) ,"
    evidence := .parens (chars! "2. opravné položky k pohledávkám podle zvláštního právního předpisu 22a ) ,")
    note := "Unbalanced parentheses in § 35a odst. 2 písm. a) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a45e140f7d88 : Fault :=
  { id := "f_a45e140f7d88"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "2/b", some 9⟩
    words := "b) poplatník bude u dlouhodobého hmotného majetku, 20 ) s výjimkou nemovitých věcí, pořízeného v rámci investiční akce posuzované pro účely poskytnutí veřejné podpory, prvním vlast"
    evidence := .compilerNote "unbalanced parentheses in § 35a odst. 2 písm. b) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35a odst. 2 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c6845da02a5e : Fault :=
  { id := "f_c6845da02a5e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "2/e", some 12⟩
    words := "e) poplatník pořídí a eviduje v majetku dlouhodobý hmotný a nehmotný majetek 20 ) nejméně v částkách uvedených ve všeobecných podmínkách pro investiční akci podle zákona upravujícího investiční pobídky,"
    evidence := .parens (chars! "e) poplatník pořídí a eviduje v majetku dlouhodobý hmotný a nehmotný majetek 20 ) nejméně v částkách uvedených ve všeobecných podmínkách pro investiční akci podle zákona upravujícího investiční pobídky,")
    note := "Unbalanced parentheses in § 35a odst. 2 písm. e) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c00b48642629 : Fault :=
  { id := "f_c00b48642629"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "2/f", some 13⟩
    words := "f) poplatník, kterému bylo poskytnuto podle zvláštního právního předpisu 67 ) více příslibů investičních pobídek pro stejný typ investiční akce vymezený v zákoně upravujícím invest"
    evidence := .compilerNote "unbalanced parentheses in § 35a odst. 2 písm. f) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35a odst. 2 písm. f) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_15266f934a4d : Fault :=
  { id := "f_15266f934a4d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35a, "3", some 14⟩
    words := "(3) Slevu na dani podle odstavce 1 lze uplatňovat po dobu deseti po sobě bezprostředně následujících zdaňovacích období, přičemž prvním zdaňovacím obdobím, za které lze slevu na da"
    evidence := .compilerNote "unbalanced parentheses in § 35a odst. 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35a odst. 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_0f1e143ff5b7 : Fault :=
  { id := "f_0f1e143ff5b7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35b, "4", some 7⟩
    words := "(4) Slevu na dani podle odstavce 1 lze uplatňovat po dobu deseti po sobě bezprostředně následujících zdaňovacích období, přičemž prvním zdaňovacím obdobím, za které lze slevu na da"
    evidence := .compilerNote "unbalanced parentheses in § 35b odst. 4 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35b odst. 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c82ad4faae53 : Fault :=
  { id := "f_c82ad4faae53"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35ba, "1/c", some 3⟩
    words := "c) základní slevu na invaliditu ve výši 2 520 Kč, je-li poplatníkovi přiznán invalidní důchod pro invaliditu prvního nebo druhého stupně z důchodového pojištění podle zákona o důch"
    evidence := .compilerNote "unbalanced parentheses in § 35ba odst. 1 písm. c) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35ba odst. 1 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c8f1529dfbae : Fault :=
  { id := "f_c8f1529dfbae"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35ba, "1/d", some 4⟩
    words := "d) rozšířenou slevu na invaliditu ve výši 5 040 Kč, je-li poplatníkovi přiznán invalidní důchod pro invaliditu třetího stupně nebo jiný důchod z důchodového pojištění podle zákona "
    evidence := .compilerNote "unbalanced parentheses in § 35ba odst. 1 písm. d) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 35ba odst. 1 písm. d) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_df1458a487a7 : Fault :=
  { id := "f_df1458a487a7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s35c, "6/b/1", some 8⟩
    words := "1. soustavně se připravuje na budoucí povolání; příprava na budoucí povolání se posuzuje podle zákona o státní sociální podpoře , 14 d )"
    evidence := .parens (chars! "1. soustavně se připravuje na budoucí povolání; příprava na budoucí povolání se posuzuje podle zákona o státní sociální podpoře , 14 d )")
    note := "Unbalanced parentheses in § 35c odst. 6 písm. b) bod 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ed9fb2fd9afb : Fault :=
  { id := "f_ed9fb2fd9afb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s36, "1/b/2", some 7⟩
    words := "2. u poplatníků daně z příjmů fyzických osob z podílu připadajícího na podílový list při zrušení podílového fondu, sníženého o pořizovací cenu 20 ) podílového listu, je-li plátci poplatníkem prokázána,"
    evidence := .parens (chars! "2. u poplatníků daně z příjmů fyzických osob z podílu připadajícího na podílový list při zrušení podílového fondu, sníženého o pořizovací cenu 20 ) podílového listu, je-li plátci poplatníkem prokázána,")
    note := "Unbalanced parentheses in § 36 odst. 1 písm. b) bod 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_0f94365a1453 : Fault :=
  { id := "f_0f94365a1453"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s36, "2/g", some 21⟩
    words := "g) u poplatníků daně z příjmů fyzických osob z podílu připadajícího na podílový list při zrušení podílového fondu, sníženého o pořizovací cenu 20 ) podílového listu, je-li plátci poplatníkem prokázána,"
    evidence := .parens (chars! "g) u poplatníků daně z příjmů fyzických osob z podílu připadajícího na podílový list při zrušení podílového fondu, sníženého o pořizovací cenu 20 ) podílového listu, je-li plátci poplatníkem prokázána,")
    note := "Unbalanced parentheses in § 36 odst. 2 písm. g) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_41993020ddd7 : Fault :=
  { id := "f_41993020ddd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s36, "2/l", some 26⟩
    words := "l) z vypláceného dalšího podílu v rámci transformace družstev podle zvláštního právního předpisu 13 ) , a to i v případě, kdy je vyplácen členovi transformovaného družstva při záni"
    evidence := .compilerNote "unbalanced parentheses in § 36 odst. 2 písm. l) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 36 odst. 2 písm. l) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fd7040dfd4fa : Fault :=
  { id := "f_fd7040dfd4fa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s37a, "5", some 4⟩
    words := "(5) Evropská společnost 35f ) postupuje při stanovení základu daně, daňové ztráty a daňové povinnosti a v daňovém řízení obdobně jako akciová společnost ."
    evidence := .parens (chars! "(5) Evropská společnost 35f ) postupuje při stanovení základu daně, daňové ztráty a daňové povinnosti a v daňovém řízení obdobně jako akciová společnost .")
    note := "Unbalanced parentheses in § 37a odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_30c11e5c4a05 : Fault :=
  { id := "f_30c11e5c4a05"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s37a, "6", some 5⟩
    words := "(6) Evropská družstevní společnost 35g ) postupuje při stanovení základu daně, daňové ztráty a daňové povinnosti a v daňovém řízení obdobně jako družstvo."
    evidence := .parens (chars! "(6) Evropská družstevní společnost 35g ) postupuje při stanovení základu daně, daňové ztráty a daňové povinnosti a v daňovém řízení obdobně jako družstvo.")
    note := "Unbalanced parentheses in § 37a odst. 6 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f8b65c3483a9 : Fault :=
  { id := "f_f8b65c3483a9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s37b, "", none⟩
    words := "§ 37b U stálé provozovny evropské společnosti 35f ) nebo evropské družstevní společnosti 35g ) vzniklé na území České republiky po přemístění sídla evropské společnosti nebo evrops"
    evidence := .compilerNote "unbalanced parentheses in § 37b zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 37b zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_a74e9ff18061 : Fault :=
  { id := "f_a74e9ff18061"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38a, "1", some 0⟩
    words := "(1) Zálohy na daň z příjmů se platí v průběhu zálohového období. Zálohové období je období od prvního dne následujícího po uplynutí posledního dne lhůty pro podání daňového přiznán"
    evidence := .compilerNote "unbalanced parentheses in § 38a odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38a odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_92e190352f9d : Fault :=
  { id := "f_92e190352f9d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38d, "1", some 0⟩
    words := "(1) Daň se vybírá srážkou z příjmů , na které se vztahuje zvláštní sazba daně podle § 36 . Je-li plnění hrazeno formou záloh, je samostatným příjmem každá záloha i doplatek z vyúčt"
    evidence := .compilerNote "unbalanced parentheses in § 38d odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38d odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d5da38d5de3e : Fault :=
  { id := "f_d5da38d5de3e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38e, "2", some 5⟩
    words := "(2) K zajištění daně ze zdanitelných příjmů poplatníků podle § 17 , z nichž není daň vybírána srážkou podle zvláštní sazby daně, je plátce daně při výplatě, poukázání nebo připsání"
    evidence := .compilerNote "unbalanced parentheses in § 38e odst. 2 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38e odst. 2 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b4adbab73066 : Fault :=
  { id := "f_b4adbab73066"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38f, "12", some 11⟩
    words := "(12) Byla-li poplatníkovi daně z příjmů fyzických osob, který je daňovým rezidentem České republiky, z příjmů úrokového charakteru v zahraničí sražena daň vyšší, než jaká je uveden"
    evidence := .compilerNote "unbalanced parentheses in § 38f odst. 12 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38f odst. 12 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_4c618a48bbf4 : Fault :=
  { id := "f_4c618a48bbf4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38l, "2/c", some 16⟩
    words := "c) potvrzením správce daně příslušného podle místa bydliště poplatníka o tom, že poplatník pobírá jiný důchod z důchodového pojištění 43 ) , u něhož jednou z podmínek přiznání je, "
    evidence := .compilerNote "unbalanced parentheses in § 38l odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38l odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_0aba1e503f3c : Fault :=
  { id := "f_0aba1e503f3c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38na, "3", some 2⟩
    words := "(3) Ustanovení odstavce 1 se nepoužije, pokud poplatník, u nějž k podstatné změně došlo, prokáže správci daně, že nejméně 80 % tržeb za vlastní výkony a zboží zaúčtovaných do výnos"
    evidence := .compilerNote "unbalanced parentheses in § 38na odst. 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38na odst. 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_3592ebd8ab78 : Fault :=
  { id := "f_3592ebd8ab78"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38na, "4", some 3⟩
    words := "(4) Zaniká-li při přeměně společnosti 131 ) daňový poplatník, může právní nástupce daňovou ztrátu převzatou podle § 23c odst. 8 písm. b) odčítat od základu daně maximálně do výše č"
    evidence := .compilerNote "unbalanced parentheses in § 38na odst. 4 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38na odst. 4 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_aab393d7898c : Fault :=
  { id := "f_aab393d7898c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38na, "5", some 4⟩
    words := "(5) Obchodní korporace, která při přeměně sloučením nebo rozdělením nezaniká, může odčítat daňovou ztrátu, která jí byla stanovena před přeměnou a nebyla převedena na nástupnickou "
    evidence := .compilerNote "unbalanced parentheses in § 38na odst. 5 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38na odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_051b3429f9af : Fault :=
  { id := "f_051b3429f9af"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38na, "6", some 5⟩
    words := "(6) Při převodu obchodního závodu lze daňovou ztrátu nebo část daňové ztráty, převzaté podle § 23a odst. 5 písm. b) , odčítat od základu daně přijímající obchodní korporace v jedno"
    evidence := .compilerNote "unbalanced parentheses in § 38na odst. 6 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38na odst. 6 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_84b77b9d3670 : Fault :=
  { id := "f_84b77b9d3670"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38nb, "2/c", some 4⟩
    words := "c) potvrzení zahraničního správce daně, že příjemce licenčních poplatků nebo úroků z úvěrového finančního nástroje podléhá některé z daní uvedených v příslušném právním předpisu Evropských společenství, 93 ) které mají stejný nebo podobný charakter jako daň z příjmů [ § 19 odst. 3 písm. a) bod 3 ],"
    evidence := .parens (chars! "c) potvrzení zahraničního správce daně, že příjemce licenčních poplatků nebo úroků z úvěrového finančního nástroje podléhá některé z daní uvedených v příslušném právním předpisu Evropských společenství, 93 ) které mají stejný nebo podobný charakter jako daň z příjmů [ § 19 odst. 3 písm. a) bod 3 ],")
    note := "Unbalanced parentheses in § 38nb odst. 2 písm. c) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_196d7dd876ee : Fault :=
  { id := "f_196d7dd876ee"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38nb, "2/d", some 5⟩
    words := "d) informace prokazující, že příjemce licenčních poplatků nebo úroků z úvěrového finančního nástroje má právní formu uvedenou v příslušném právním předpisu Evropských společenství, 93 )"
    evidence := .parens (chars! "d) informace prokazující, že příjemce licenčních poplatků nebo úroků z úvěrového finančního nástroje má právní formu uvedenou v příslušném právním předpisu Evropských společenství, 93 )")
    note := "Unbalanced parentheses in § 38nb odst. 2 písm. d) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_954ae2f3da34 : Fault :=
  { id := "f_954ae2f3da34"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38r, "5", some 4⟩
    words := "(5) Ustanovení odstavců 2 až 4 se vztahují na všechny poplatníky bez ohledu na to, zda jim byla poskytnuta investiční pobídka podle zvláštního právního předpisu 67 ) ."
    evidence := .parens (chars! "(5) Ustanovení odstavců 2 až 4 se vztahují na všechny poplatníky bez ohledu na to, zda jim byla poskytnuta investiční pobídka podle zvláštního právního předpisu 67 ) .")
    note := "Unbalanced parentheses in § 38r odst. 5 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_8c8b792124ca : Fault :=
  { id := "f_8c8b792124ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s38zg, "1", some 0⟩
    words := "(1) Na žádost poplatníka daně z příjmů právnických osob povolí správce daně rozložení úhrady části daně z příjmů právnických osob připadající na přemístění majetku bez změny vlastn"
    evidence := .compilerNote "unbalanced parentheses in § 38zg odst. 1 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 38zg odst. 1 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b559d1ead2fe : Fault :=
  { id := "f_b559d1ead2fe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s4, "1/l", some 43⟩
    words := "l) plnění poskytovaná ozbrojenými silami žákům škol, kteří nejsou vojáky v činné službě 3 ) , vojákům v záloze povolaným k výkonu vojenské činné služby s výjimkou služného a zvláštního příplatku podle zvláštních právních předpisů 3a ) ,"
    evidence := .parens (chars! "l) plnění poskytovaná ozbrojenými silami žákům škol, kteří nejsou vojáky v činné službě 3 ) , vojákům v záloze povolaným k výkonu vojenské činné služby s výjimkou služného a zvláštního příplatku podle zvláštních právních předpisů 3a ) ,")
    note := "Unbalanced parentheses in § 4 odst. 1 písm. l) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_0f05e1ca0f7f : Fault :=
  { id := "f_0f05e1ca0f7f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s4, "1/m", some 44⟩
    words := "m) kázeňské odměny poskytované příslušníkům ozbrojených sil a bezpečnostních sborů podle zvláštních právních předpisů 3 ) ,"
    evidence := .parens (chars! "m) kázeňské odměny poskytované příslušníkům ozbrojených sil a bezpečnostních sborů podle zvláštních právních předpisů 3 ) ,")
    note := "Unbalanced parentheses in § 4 odst. 1 písm. m) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_398465f6af8c : Fault :=
  { id := "f_398465f6af8c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s4, "1/n", some 45⟩
    words := "n) výsluhové náležitosti a služební příspěvek na bydlení u vojáků z povolání a výsluhové nároky u příslušníků bezpečnostních sborů podle zvláštních právních předpisů 3 ) ,"
    evidence := .parens (chars! "n) výsluhové náležitosti a služební příspěvek na bydlení u vojáků z povolání a výsluhové nároky u příslušníků bezpečnostních sborů podle zvláštních právních předpisů 3 ) ,")
    note := "Unbalanced parentheses in § 4 odst. 1 písm. n) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_c548d0f07e37 : Fault :=
  { id := "f_c548d0f07e37"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "23", some 25⟩
    words := "(23) Částky zúčtované do výnosů, 20 ) které souvisejí s rozpouštěním rezerv vytvořených na vrub nákladů před nabytím účinnosti tohoto zákona, které nejsou podle § 24 odst. 1 písm. i) výdajem (nákladem) na dosažení, zajištění a udržení příjmů, se zahrnují do základu daně."
    evidence := .parens (chars! "(23) Částky zúčtované do výnosů, 20 ) které souvisejí s rozpouštěním rezerv vytvořených na vrub nákladů před nabytím účinnosti tohoto zákona, které nejsou podle § 24 odst. 1 písm. i) výdajem (nákladem) na dosažení, zajištění a udržení příjmů, se zahrnují do základu daně.")
    note := "Unbalanced parentheses in § 40 odst. 23 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_ef2e92125485 : Fault :=
  { id := "f_ef2e92125485"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s40, "9", some 12⟩
    words := "(9) Pro odpisování rozdílů mezi vyvolávací cenou a cenou dosaženou vydražením se použije až do ukončení jeho odpisování sdělení federálního ministerstva financí 38 ) i po nabytí účinnosti tohoto zákona."
    evidence := .parens (chars! "(9) Pro odpisování rozdílů mezi vyvolávací cenou a cenou dosaženou vydražením se použije až do ukončení jeho odpisování sdělení federálního ministerstva financí 38 ) i po nabytí účinnosti tohoto zákona.")
    note := "Unbalanced parentheses in § 40 odst. 9 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fa6c0c58c480 : Fault :=
  { id := "f_fa6c0c58c480"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s5, "9", some 8⟩
    words := "(9) Pro poplatníky uvedené v § 2 se hodnotou pohledávky rozumí jmenovitá hodnota nebo pořizovací cena u pohledávky nabyté postoupením a u pohledávky nabyté bezúplatně cena určená k"
    evidence := .compilerNote "unbalanced parentheses in § 5 odst. 9 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 5 odst. 9 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_05c67e50daf3 : Fault :=
  { id := "f_05c67e50daf3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "10/a", some 72⟩
    words := "a) funkční platy a plnění poskytovaná v souvislosti se současným nebo dřívějším výkonem funkce, jejichž výše se stanoví podle zákona upravujícího platy a další náležitosti spojené "
    evidence := .compilerNote "unbalanced parentheses in § 6 odst. 10 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 6 odst. 10 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_f029c2e4e1a5 : Fault :=
  { id := "f_f029c2e4e1a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "7/a", some 27⟩
    words := "a) náhrady cestovních výdajů poskytované v souvislosti s výkonem činnosti, ze které plyne příjem ze závislé činnosti, do výše stanovené nebo umožněné zvláštním právním předpisem 5 "
    evidence := .compilerNote "unbalanced parentheses in § 6 odst. 7 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 6 odst. 7 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_abf013aaf2d4 : Fault :=
  { id := "f_abf013aaf2d4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/a", some 34⟩
    words := "a) nepeněžní plnění vynaložená zaměstnavatelem na odborný rozvoj zaměstnanců související s předmětem činnosti zaměstnavatele nebo nepeněžní plnění vynaložená zaměstnavatelem na rek"
    evidence := .compilerNote "unbalanced parentheses in § 6 odst. 9 písm. a) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 6 odst. 9 písm. a) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6f99d83abffb : Fault :=
  { id := "f_6f99d83abffb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/ch", some 48⟩
    words := "ch) náhrady za ztrátu na služebním příjmu (platu) poskytované příslušníkům ozbrojených sil a bezpečnostních sborů podle zvláštních právních předpisů, 3 )"
    evidence := .parens (chars! "ch) náhrady za ztrátu na služebním příjmu (platu) poskytované příslušníkům ozbrojených sil a bezpečnostních sborů podle zvláštních právních předpisů, 3 )")
    note := "Unbalanced parentheses in § 6 odst. 9 písm. ch) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_e39bf2f626d1 : Fault :=
  { id := "f_e39bf2f626d1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/h", some 47⟩
    words := "h) peněžní plnění za výstrojní a proviantní náležitosti poskytované příslušníkům ozbrojených sil a naturální náležitosti poskytované příslušníkům bezpečnostních sborů podle zvláštn"
    evidence := .compilerNote "unbalanced parentheses in § 6 odst. 9 písm. h) zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 6 odst. 9 písm. h) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_b8648433e6a7 : Fault :=
  { id := "f_b8648433e6a7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/l", some 52⟩
    words := "l) zvláštní příplatek nebo příplatek za službu v zahraničí poskytovaný podle zvláštních právních předpisů vojákům a příslušníkům bezpečnostních sborů 6e ) vyslaným v rámci jednotky mnohonárodních sil nebo mezinárodních bezpečnostních sborů mimo území České republiky po dobu působení v zahraničí,"
    evidence := .parens (chars! "l) zvláštní příplatek nebo příplatek za službu v zahraničí poskytovaný podle zvláštních právních předpisů vojákům a příslušníkům bezpečnostních sborů 6e ) vyslaným v rámci jednotky mnohonárodních sil nebo mezinárodních bezpečnostních sborů mimo území České republiky po dobu působení v zahraničí,")
    note := "Unbalanced parentheses in § 6 odst. 9 písm. l) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_0b90613143c8 : Fault :=
  { id := "f_0b90613143c8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/n", some 54⟩
    words := "n) naturální plnění poskytované podle zvláštních právních předpisů 6g ) představitelům státní moci a některých státních orgánů a soudcům a bývalému prezidentu republiky podle zákona upravujícího zabezpečení prezidenta republiky po skončení funkce,"
    evidence := .parens (chars! "n) naturální plnění poskytované podle zvláštních právních předpisů 6g ) představitelům státní moci a některých státních orgánů a soudcům a bývalému prezidentu republiky podle zákona upravujícího zabezpečení prezidenta republiky po skončení funkce,")
    note := "Unbalanced parentheses in § 6 odst. 9 písm. n) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_fe734c2390a7 : Fault :=
  { id := "f_fe734c2390a7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/o", some 55⟩
    words := "o) náhrada prokázaných výdajů poskytovaná podle zvláštních právních předpisů 6g ) představitelům státní moci a některých státních orgánů a soudcům, jde-li o"
    evidence := .parens (chars! "o) náhrada prokázaných výdajů poskytovaná podle zvláštních právních předpisů 6g ) představitelům státní moci a některých státních orgánů a soudcům, jde-li o")
    note := "Unbalanced parentheses in § 6 odst. 9 písm. o) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_06514c9a2a4f : Fault :=
  { id := "f_06514c9a2a4f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s6, "9/p", some 66⟩
    words := "p) příjem získaný ve formě náhrady mzdy, platu nebo odměny nebo sníženého platu nebo snížené odměny za dobu dočasné pracovní neschopnosti nebo karantény podle zvláštních právních předpisů 47a ) , do výše minimálního nároku určeného zvláštním právním předpisem upravujícím pracovně právní vztahy 47b ) ,"
    evidence := .parens (chars! "p) příjem získaný ve formě náhrady mzdy, platu nebo odměny nebo sníženého platu nebo snížené odměny za dobu dočasné pracovní neschopnosti nebo karantény podle zvláštních právních předpisů 47a ) , do výše minimálního nároku určeného zvláštním právním předpisem upravujícím pracovně právní vztahy 47b ) ,")
    note := "Unbalanced parentheses in § 6 odst. 9 písm. p) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d9b2ec56f252 : Fault :=
  { id := "f_d9b2ec56f252"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s7, "10", some 21⟩
    words := "(10) Za příjmy podle § 7 odst. 1 písm. d) se nepovažují a předmětem daně nejsou náhrady cestovních výdajů poskytované společníkům veřejných obchodních společností a komplementářům komanditních společností do výše stanovené zvláštním předpisem. 5 )"
    evidence := .parens (chars! "(10) Za příjmy podle § 7 odst. 1 písm. d) se nepovažují a předmětem daně nejsou náhrady cestovních výdajů poskytované společníkům veřejných obchodních společností a komplementářům komanditních společností do výše stanovené zvláštním předpisem. 5 )")
    note := "Unbalanced parentheses in § 7 odst. 10 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_1af17d14154f : Fault :=
  { id := "f_1af17d14154f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s7, "12", some 23⟩
    words := "(12) Pokud poplatník s příjmy podle § 7 odst. 1 písm. a) nebo b) uplatní jako účetní období hospodářský rok, 20 ) je dílčím základem daně nebo daňovou ztrátou rozdíl mezi příjmy a "
    evidence := .compilerNote "unbalanced parentheses in § 7 odst. 12 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 7 odst. 12 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_d84b1d77a8c0 : Fault :=
  { id := "f_d84b1d77a8c0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s7b, "3", some 4⟩
    words := "(3) Pro ocenění majetku a dluhů v daňové evidenci se hmotný majetek oceňuje podle § 29 , pohledávky se oceňují podle § 5 . Ostatní majetek se oceňuje pořizovací cenou, 31 ) je-li p"
    evidence := .compilerNote "unbalanced parentheses in § 7b odst. 3 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 7b odst. 3 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_266f17374294 : Fault :=
  { id := "f_266f17374294"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s9, "6", some 7⟩
    words := "(6) Poplatníci mající příjmy z nájmu a uplatňující u těchto příjmů skutečné výdaje vynaložené na jejich dosažení, zajištění a udržení vedou záznamy o příjmech a výdajích vynaložený"
    evidence := .compilerNote "unbalanced parentheses in § 9 odst. 6 zákona České národní rady č. 586/1992 Sb."
    note := "Unbalanced parentheses in § 9 odst. 6 zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_6369a470390d : Fault :=
  { id := "f_6369a470390d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1992_586.S0.s9, "7/b", some 10⟩
    words := "b) neuhrazený rozdíl mezi hodnotou věcí v obchodním závodu na začátku pachtu a jejich vyšší hodnotou při ukončení pachtu stanovenou podle zvláštního právního předpisu 1a ) nebo podle údajů uvedených v účetnictví pachtýře, vedeném podle zvláštních právních předpisů. 20 )"
    evidence := .parens (chars! "b) neuhrazený rozdíl mezi hodnotou věcí v obchodním závodu na začátku pachtu a jejich vyšší hodnotou při ukončení pachtu stanovenou podle zvláštního právního předpisu 1a ) nebo podle údajů uvedených v účetnictví pachtýře, vedeném podle zvláštních právních předpisů. 20 )")
    note := "Unbalanced parentheses in § 9 odst. 7 písm. b) zákona České národní rady č. 586/1992 Sb." }

noncomputable def f_28d57a2630d8 : Fault :=
  { id := "f_28d57a2630d8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s1, "", none⟩
    words := "§ 1 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) a upravuje pravidla pro poskytování informací a dále upravuje podmínky práva svobodného přístupu k těmto informacím ."
    evidence := .parens (chars! "§ 1 Tento zákon zapracovává příslušné předpisy Evropské unie 1 ) a upravuje pravidla pro poskytování informací a dále upravuje podmínky práva svobodného přístupu k těmto informacím .")
    note := "Unbalanced parentheses in § 1 zákona č. 106/1999 Sb." }

noncomputable def f_1b2c12d3958c : Fault :=
  { id := "f_1b2c12d3958c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s10, "", none⟩
    words := "§ 10 Ochrana důvěrnosti majetkových poměrů Informace o majetkových poměrech osoby, která není povinným subjektem , získané na základě zákonů o daních, poplatcích, penzijním nebo zdravotním pojištění anebo sociálním zabezpečení 8 ) povinný subjekt podle tohoto zákona neposkytne."
    evidence := .parens (chars! "§ 10 Ochrana důvěrnosti majetkových poměrů Informace o majetkových poměrech osoby, která není povinným subjektem , získané na základě zákonů o daních, poplatcích, penzijním nebo zdravotním pojištění anebo sociálním zabezpečení 8 ) povinný subjekt podle tohoto zákona neposkytne.")
    note := "Unbalanced parentheses in § 10 zákona č. 106/1999 Sb." }

theorem ok0 : [f_adf1c6554a56, f_f53539df4337, f_db67a5010f8f, f_cc3c640e6869, f_e504d15e8555, f_30d53cc10c8b, f_e068ea214468, f_d5dad5689d94, f_e595a2d97310, f_07306ca66251].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_c46d24fb5064, f_ab845e655b94, f_c3fa62af5131, f_67333b0a1756, f_eb745523448f, f_75041848dd02, f_503e7b0826b6, f_46c74092314e, f_da5a9d6c3ed1, f_fbdd4e354177].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_fe32ce0e6ab0, f_e62366fa97fd, f_82fdc4ce9388, f_43c3f9bfc8c5, f_dd0c4d1eb975, f_d07575da88cc, f_a19453e5db7b, f_bf59750301aa, f_ab6c4f972ddd, f_6339868034b2].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_c65c64afd261, f_4e1dd2b5ae87, f_61b0a2dbd887, f_7d7d630a2862, f_03adc33a3364, f_7c68385bc6ab, f_6430c7728c6c, f_dd3bc23371e2, f_04cc6aceb13d, f_52f01430cf76].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_2aed4c576027, f_b89ea4971ab3, f_ffd40cc063f8, f_79c73171c5a3, f_259587599f27, f_3686740bdab1, f_f363de605809, f_32d6f47adb95, f_a3f7f7f26c3f, f_5601149a8dad].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_31e18dbfb7be, f_a45e140f7d88, f_c6845da02a5e, f_c00b48642629, f_15266f934a4d, f_0f1e143ff5b7, f_c82ad4faae53, f_c8f1529dfbae, f_df1458a487a7, f_ed9fb2fd9afb].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_0f94365a1453, f_41993020ddd7, f_fd7040dfd4fa, f_30c11e5c4a05, f_f8b65c3483a9, f_a74e9ff18061, f_92e190352f9d, f_d5da38d5de3e, f_b4adbab73066, f_4c618a48bbf4].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_0aba1e503f3c, f_3592ebd8ab78, f_aab393d7898c, f_051b3429f9af, f_84b77b9d3670, f_196d7dd876ee, f_954ae2f3da34, f_8c8b792124ca, f_b559d1ead2fe, f_0f05e1ca0f7f].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_398465f6af8c, f_c548d0f07e37, f_ef2e92125485, f_fa6c0c58c480, f_05c67e50daf3, f_f029c2e4e1a5, f_abf013aaf2d4, f_6f99d83abffb, f_e39bf2f626d1, f_b8648433e6a7].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_0b90613143c8, f_fe734c2390a7, f_06514c9a2a4f, f_d9b2ec56f252, f_1af17d14154f, f_d84b1d77a8c0, f_266f17374294, f_6369a470390d, f_28d57a2630d8, f_1b2c12d3958c].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_adf1c6554a56, f_f53539df4337, f_db67a5010f8f, f_cc3c640e6869, f_e504d15e8555, f_30d53cc10c8b, f_e068ea214468, f_d5dad5689d94, f_e595a2d97310, f_07306ca66251, f_c46d24fb5064, f_ab845e655b94, f_c3fa62af5131, f_67333b0a1756, f_eb745523448f, f_75041848dd02, f_503e7b0826b6, f_46c74092314e, f_da5a9d6c3ed1, f_fbdd4e354177, f_fe32ce0e6ab0, f_e62366fa97fd, f_82fdc4ce9388, f_43c3f9bfc8c5, f_dd0c4d1eb975, f_d07575da88cc, f_a19453e5db7b, f_bf59750301aa, f_ab6c4f972ddd, f_6339868034b2, f_c65c64afd261, f_4e1dd2b5ae87, f_61b0a2dbd887, f_7d7d630a2862, f_03adc33a3364, f_7c68385bc6ab, f_6430c7728c6c, f_dd3bc23371e2, f_04cc6aceb13d, f_52f01430cf76, f_2aed4c576027, f_b89ea4971ab3, f_ffd40cc063f8, f_79c73171c5a3, f_259587599f27, f_3686740bdab1, f_f363de605809, f_32d6f47adb95, f_a3f7f7f26c3f, f_5601149a8dad, f_31e18dbfb7be, f_a45e140f7d88, f_c6845da02a5e, f_c00b48642629, f_15266f934a4d, f_0f1e143ff5b7, f_c82ad4faae53, f_c8f1529dfbae, f_df1458a487a7, f_ed9fb2fd9afb, f_0f94365a1453, f_41993020ddd7, f_fd7040dfd4fa, f_30c11e5c4a05, f_f8b65c3483a9, f_a74e9ff18061, f_92e190352f9d, f_d5da38d5de3e, f_b4adbab73066, f_4c618a48bbf4, f_0aba1e503f3c, f_3592ebd8ab78, f_aab393d7898c, f_051b3429f9af, f_84b77b9d3670, f_196d7dd876ee, f_954ae2f3da34, f_8c8b792124ca, f_b559d1ead2fe, f_0f05e1ca0f7f, f_398465f6af8c, f_c548d0f07e37, f_ef2e92125485, f_fa6c0c58c480, f_05c67e50daf3, f_f029c2e4e1a5, f_abf013aaf2d4, f_6f99d83abffb, f_e39bf2f626d1, f_b8648433e6a7, f_0b90613143c8, f_fe734c2390a7, f_06514c9a2a4f, f_d9b2ec56f252, f_1af17d14154f, f_d84b1d77a8c0, f_266f17374294, f_6369a470390d, f_28d57a2630d8, f_1b2c12d3958c]

end CzLaw.Faults.Punctuation.F2
