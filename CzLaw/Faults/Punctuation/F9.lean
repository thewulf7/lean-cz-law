import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2006_262.S0

namespace CzLaw.Faults.Punctuation.F9
open CzLaw

noncomputable def f_4dc88f137b53 : Fault :=
  { id := "f_4dc88f137b53"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s100, "1/e", some 5⟩
    words := "e) členové posádky letadla a zaměstnanci zajišťující provozování letiště 28 ) ,"
    evidence := .parens (chars! "e) členové posádky letadla a zaměstnanci zajišťující provozování letiště 28 ) ,")
    note := "Unbalanced parentheses in § 100 odst. 1 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_ac480cb9bb39 : Fault :=
  { id := "f_ac480cb9bb39"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s100, "2", some 7⟩
    words := "(2) Vláda může stanovit nařízením odchylky úpravy pracovní doby a doby odpočinku členů jednotky hasičského záchranného sboru podniku 31 ) , který je složen ze zaměstnanců zaměstnav"
    evidence := .compilerNote "unbalanced parentheses in § 100 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 100 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_005fa3102c39 : Fault :=
  { id := "f_005fa3102c39"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s103, "1/b", some 2⟩
    words := "b) informovat zaměstnance o tom, do jaké kategorie byla jím vykonávaná práce zařazena; kategorizaci prací upravuje zvláštní právní předpis 32 ) ,"
    evidence := .parens (chars! "b) informovat zaměstnance o tom, do jaké kategorie byla jím vykonávaná práce zařazena; kategorizaci prací upravuje zvláštní právní předpis 32 ) ,")
    note := "Unbalanced parentheses in § 103 odst. 1 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_20a52b38a8b2 : Fault :=
  { id := "f_20a52b38a8b2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s103, "1/f", some 6⟩
    words := "f) zajistit zaměstnancům, zejména zaměstnancům v pracovním poměru na dobu určitou, zaměstnancům agentury práce dočasně přiděleným k výkonu práce k jinému zaměstnavateli, mladistvým"
    evidence := .compilerNote "unbalanced parentheses in § 103 odst. 1 písm. f) zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 103 odst. 1 písm. f) zákona č. 262/2006 Sb." }

noncomputable def f_b16a47521e83 : Fault :=
  { id := "f_b16a47521e83"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s103, "1/l", some 12⟩
    words := "l) zajistit dodržování zákazu kouření na pracovištích stanoveného zvláštními právními předpisy 33 ) ."
    evidence := .parens (chars! "l) zajistit dodržování zákazu kouření na pracovištích stanoveného zvláštními právními předpisy 33 ) .")
    note := "Unbalanced parentheses in § 103 odst. 1 písm. l) zákona č. 262/2006 Sb." }

noncomputable def f_00b32cbd6fd9 : Fault :=
  { id := "f_00b32cbd6fd9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s104, "1", some 0⟩
    words := "(1) Není-li možné rizika odstranit nebo dostatečně omezit prostředky kolektivní ochrany nebo opatřeními v oblasti organizace práce, je zaměstnavatel povinen poskytnout zaměstnancům"
    evidence := .compilerNote "unbalanced parentheses in § 104 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 104 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_b0da99380784 : Fault :=
  { id := "f_b0da99380784"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s106, "4/b", some 5⟩
    words := "b) podrobit se pracovnělékařským prohlídkám, vyšetřením nebo očkováním stanoveným zvláštními právními předpisy 32 ) ,"
    evidence := .parens (chars! "b) podrobit se pracovnělékařským prohlídkám, vyšetřením nebo očkováním stanoveným zvláštními právními předpisy 32 ) ,")
    note := "Unbalanced parentheses in § 106 odst. 4 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_c9a38059482d : Fault :=
  { id := "f_c9a38059482d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s106, "4/e", some 8⟩
    words := "e) nepožívat alkoholické nápoje a nezneužívat jiné návykové látky 35 ) na pracovištích zaměstnavatele a v pracovní době i mimo tato pracoviště, nevstupovat pod jejich vlivem na pra"
    evidence := .compilerNote "unbalanced parentheses in § 106 odst. 4 písm. e) zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 106 odst. 4 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_7830c7d3acef : Fault :=
  { id := "f_7830c7d3acef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s106, "4/g", some 10⟩
    words := "g) s ohledem na druh jím vykonávané práce se podle svých možností podílet na odstraňování nedostatků zjištěných při kontrolách orgánů, kterým přísluší výkon kontroly podle zvláštních právních předpisů 36 ) ,"
    evidence := .parens (chars! "g) s ohledem na druh jím vykonávané práce se podle svých možností podílet na odstraňování nedostatků zjištěných při kontrolách orgánů, kterým přísluší výkon kontroly podle zvláštních právních předpisů 36 ) ,")
    note := "Unbalanced parentheses in § 106 odst. 4 písm. g) zákona č. 262/2006 Sb." }

noncomputable def f_49e183dd1a24 : Fault :=
  { id := "f_49e183dd1a24"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s106, "4/i", some 12⟩
    words := "i) podrobit se na pokyn oprávněného vedoucího zaměstnance písemně určeného zaměstnavatelem zjištění, zda není pod vlivem alkoholu nebo jiných návykových látek 33 ) , 35 ) ."
    evidence := .parens (chars! "i) podrobit se na pokyn oprávněného vedoucího zaměstnance písemně určeného zaměstnavatelem zjištění, zda není pod vlivem alkoholu nebo jiných návykových látek 33 ) , 35 ) .")
    note := "Unbalanced parentheses in § 106 odst. 4 písm. i) zákona č. 262/2006 Sb." }

noncomputable def f_6407a812c54b : Fault :=
  { id := "f_6407a812c54b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s107, "", none⟩
    words := "§ 107 Další požadavky bezpečnosti a ochrany zdraví při práci v pracovněprávních vztazích, jakož i zajištění bezpečnosti a ochrany zdraví při činnosti nebo poskytování služeb mimo pracovněprávní vztahy stanoví zákon o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) ."
    evidence := .parens (chars! "§ 107 Další požadavky bezpečnosti a ochrany zdraví při práci v pracovněprávních vztazích, jakož i zajištění bezpečnosti a ochrany zdraví při činnosti nebo poskytování služeb mimo pracovněprávní vztahy stanoví zákon o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) .")
    note := "Unbalanced parentheses in § 107 zákona č. 262/2006 Sb." }

noncomputable def f_2cf488234c91 : Fault :=
  { id := "f_2cf488234c91"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "2/c/2", some 6⟩
    words := "2. vyhodnocení rizik, přijetí a provádění opatření ke snížení jejich působení, výkon prací v kontrolovaných pásmech a zařazení prací do kategorií podle zvláštního právního předpisu 38 ) ,"
    evidence := .parens (chars! "2. vyhodnocení rizik, přijetí a provádění opatření ke snížení jejich působení, výkon prací v kontrolovaných pásmech a zařazení prací do kategorií podle zvláštního právního předpisu 38 ) ,")
    note := "Unbalanced parentheses in § 108 odst. 2 písm. c) bod 2 zákona č. 262/2006 Sb." }

noncomputable def f_fd14101ff8bc : Fault :=
  { id := "f_fd14101ff8bc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "2/c/4", some 8⟩
    words := "4. určení odborně způsobilé fyzické osoby k prevenci rizik podle zákona o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) ."
    evidence := .parens (chars! "4. určení odborně způsobilé fyzické osoby k prevenci rizik podle zákona o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) .")
    note := "Unbalanced parentheses in § 108 odst. 2 písm. c) bod 4 zákona č. 262/2006 Sb." }

noncomputable def f_4974b9feeb9c : Fault :=
  { id := "f_4974b9feeb9c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "3/c", some 12⟩
    words := "c) určení odborně způsobilé fyzické osoby k prevenci rizik podle zákona o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) ,"
    evidence := .parens (chars! "c) určení odborně způsobilé fyzické osoby k prevenci rizik podle zákona o zajištění dalších podmínek bezpečnosti a ochrany zdraví při práci 37 ) ,")
    note := "Unbalanced parentheses in § 108 odst. 3 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_8e5a13610a00 : Fault :=
  { id := "f_8e5a13610a00"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "4", some 14⟩
    words := "(4) Odborová organizace a zástupce pro oblast bezpečnosti a ochrany zdraví při práci anebo zaměstnanci jsou povinni spolupracovat se zaměstnavatelem a s odborně způsobilými fyzický"
    evidence := .compilerNote "unbalanced parentheses in § 108 odst. 4 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 108 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_6aab26326700 : Fault :=
  { id := "f_6aab26326700"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "6/c", some 19⟩
    words := "c) výkonu kontroly a opatřeních orgánů, kterým přísluší výkon kontroly nad bezpečností a ochranou zdraví při práci podle zvláštních právních předpisů 36 ) ."
    evidence := .parens (chars! "c) výkonu kontroly a opatřeních orgánů, kterým přísluší výkon kontroly nad bezpečností a ochranou zdraví při práci podle zvláštních právních předpisů 36 ) .")
    note := "Unbalanced parentheses in § 108 odst. 6 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_2dbb9a53f1ed : Fault :=
  { id := "f_2dbb9a53f1ed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s108, "7", some 20⟩
    words := "(7) Zaměstnavatel je povinen umožnit odborové organizaci a zástupci pro oblast bezpečnosti a ochrany zdraví při práci při kontrolách orgánů, kterým přísluší výkon kontroly podle zvláštních právních předpisů 36 ) , přednést své připomínky."
    evidence := .parens (chars! "(7) Zaměstnavatel je povinen umožnit odborové organizaci a zástupci pro oblast bezpečnosti a ochrany zdraví při práci při kontrolách orgánů, kterým přísluší výkon kontroly podle zvláštních právních předpisů 36 ) , přednést své připomínky.")
    note := "Unbalanced parentheses in § 108 odst. 7 zákona č. 262/2006 Sb." }

noncomputable def f_2cdd73c7297d : Fault :=
  { id := "f_2cdd73c7297d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "1", some 0⟩
    words := "(1) Za vykonanou práci přísluší zaměstnanci mzda, plat nebo odměna z dohody za podmínek stanovených tímto zákonem, nestanoví-li tento zákon nebo zvláštní právní předpis jinak 39 ) ."
    evidence := .parens (chars! "(1) Za vykonanou práci přísluší zaměstnanci mzda, plat nebo odměna z dohody za podmínek stanovených tímto zákonem, nestanoví-li tento zákon nebo zvláštní právní předpis jinak 39 ) .")
    note := "Unbalanced parentheses in § 109 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_aa5f347337d8 : Fault :=
  { id := "f_aa5f347337d8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/a", some 3⟩
    words := "a) stát 6 ) ,"
    evidence := .parens (chars! "a) stát 6 ) ,")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_f3020e329d23 : Fault :=
  { id := "f_f3020e329d23"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/b", some 4⟩
    words := "b) územní samosprávný celek 40 ) ,"
    evidence := .parens (chars! "b) územní samosprávný celek 40 ) ,")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_001f16033221 : Fault :=
  { id := "f_001f16033221"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/c", some 5⟩
    words := "c) státní fond 14 ) ,"
    evidence := .parens (chars! "c) státní fond 14 ) ,")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_66a5336fe1bb : Fault :=
  { id := "f_66a5336fe1bb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/d", some 6⟩
    words := "d) příspěvková organizace, jejíž náklady na platy a odměny za pracovní pohotovost jsou plně zabezpečovány z příspěvku na provoz 15 ) poskytovaného z rozpočtu zřizovatele nebo z úhrad podle zvláštních právních předpisů,"
    evidence := .parens (chars! "d) příspěvková organizace, jejíž náklady na platy a odměny za pracovní pohotovost jsou plně zabezpečovány z příspěvku na provoz 15 ) poskytovaného z rozpočtu zřizovatele nebo z úhrad podle zvláštních právních předpisů,")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. d) zákona č. 262/2006 Sb." }

noncomputable def f_c330a330c43d : Fault :=
  { id := "f_c330a330c43d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s109, "3/e", some 7⟩
    words := "e) školská právnická osoba zřízená Ministerstvem školství, mládeže a tělovýchovy, krajem, obcí nebo dobrovolným svazkem obcí podle školského zákona 41 ) , nebo"
    evidence := .parens (chars! "e) školská právnická osoba zřízená Ministerstvem školství, mládeže a tělovýchovy, krajem, obcí nebo dobrovolným svazkem obcí podle školského zákona 41 ) , nebo")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_8d82241d3f4e : Fault :=
  { id := "f_8d82241d3f4e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s115, "1", some 0⟩
    words := "(1) Za dobu práce ve svátek 23 ) přísluší zaměstnanci dosažená mzda a náhradní volno v rozsahu práce konané ve svátek 23 ) , které mu zaměstnavatel poskytne nejpozději do konce tře"
    evidence := .compilerNote "unbalanced parentheses in § 115 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 115 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_0be581728487 : Fault :=
  { id := "f_0be581728487"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s119, "3", some 2⟩
    words := "(3) Výše naturální mzdy se vyjadřuje v peněžní formě tak, aby odpovídala ceně, kterou zaměstnavatel účtuje za srovnatelné výrobky, výkony, práce nebo služby ostatním odběratelům 42"
    evidence := .compilerNote "unbalanced parentheses in § 119 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 119 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_3ab7d4e87ebe : Fault :=
  { id := "f_3ab7d4e87ebe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s122, "1", some 0⟩
    words := "(1) Plat určuje zaměstnanci zaměstnavatel , není-li v odstavci 2 stanoveno jinak, a to podle tohoto zákona, nařízení vlády vydaného k jeho provedení podle § 111 odst. 2 , § 112 ods"
    evidence := .compilerNote "unbalanced parentheses in § 122 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 122 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_7e61d33ab61b : Fault :=
  { id := "f_7e61d33ab61b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s122, "2", some 1⟩
    words := "(2) Vedoucímu zaměstnanci , který je statutárním orgánem zaměstnavatele , nebo který je vedoucím organizační složky státu 7 ) nebo územního samosprávného celku 44 ) (dále jen „vedo"
    evidence := .compilerNote "unbalanced parentheses in § 122 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 122 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_a671159eebf5 : Fault :=
  { id := "f_a671159eebf5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s132, "", none⟩
    words := "§ 132 Příplatek za přímou pedagogickou činnost nad stanovený rozsah Pedagogickému pracovníkovi 45 ) přísluší za hodinu přímé vyučovací, přímé výchovné, přímé speciálně pedagogické "
    evidence := .compilerNote "unbalanced parentheses in § 132 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 132 zákona č. 262/2006 Sb." }

noncomputable def f_a56a87f587fe : Fault :=
  { id := "f_a56a87f587fe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s133, "", none⟩
    words := "§ 133 Specializační příplatek pedagogického pracovníka Pedagogickému pracovníkovi 45 ) , který vedle přímé pedagogické činnosti vykonává také specializované činnosti, k jejichž výkonu jsou nezbytné další kvalifikační předpoklady 47 ) , se poskytuje příplatek ve výši 1 000 až 2 000 Kč měsíčně."
    evidence := .parens (chars! "§ 133 Specializační příplatek pedagogického pracovníka Pedagogickému pracovníkovi 45 ) , který vedle přímé pedagogické činnosti vykonává také specializované činnosti, k jejichž výkonu jsou nezbytné další kvalifikační předpoklady 47 ) , se poskytuje příplatek ve výši 1 000 až 2 000 Kč měsíčně.")
    note := "Unbalanced parentheses in § 133 zákona č. 262/2006 Sb." }

noncomputable def f_ed8479dbe6de : Fault :=
  { id := "f_ed8479dbe6de"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s137, "1", some 0⟩
    words := "(1) Pro hodnocení a rozvoj platového systému vede Ministerstvo financí Informační systém o platech a údaje z tohoto systému poskytuje Ministerstvu práce a sociálních věcí, Ministerstvu vnitra a Úřadu vlády České republiky. Informační systém o platech je informačním systémem veřejné správy 48 ) ."
    evidence := .parens (chars! "(1) Pro hodnocení a rozvoj platového systému vede Ministerstvo financí Informační systém o platech a údaje z tohoto systému poskytuje Ministerstvu práce a sociálních věcí, Ministerstvu vnitra a Úřadu vlády České republiky. Informační systém o platech je informačním systémem veřejné správy 48 ) .")
    note := "Unbalanced parentheses in § 137 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_efcf97c2710c : Fault :=
  { id := "f_efcf97c2710c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s137, "2", some 1⟩
    words := "(2) Informačním systémem o platech se rozumí shromažďování, zpracovávání a uchovávání údajů o prostředcích na platy a na odměny za pracovní pohotovost, průměrných výdělcích a o osobních údajích zaměstnanců 49 ) ovlivňujících výši platu."
    evidence := .parens (chars! "(2) Informačním systémem o platech se rozumí shromažďování, zpracovávání a uchovávání údajů o prostředcích na platy a na odměny za pracovní pohotovost, průměrných výdělcích a o osobních údajích zaměstnanců 49 ) ovlivňujících výši platu.")
    note := "Unbalanced parentheses in § 137 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_ccbeaba36363 : Fault :=
  { id := "f_ccbeaba36363"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s139, "1/a", some 1⟩
    words := "a) z důvodů ohrožení nemocí z povolání nebo dosáhl-li na pracovišti určeném rozhodnutím příslušného orgánu ochrany veřejného zdraví nejvyšší přípustné expozice podle zvláštního právního předpisu 19 ) [ § 41 odst. 1 písm. a) ],"
    evidence := .parens (chars! "a) z důvodů ohrožení nemocí z povolání nebo dosáhl-li na pracovišti určeném rozhodnutím příslušného orgánu ochrany veřejného zdraví nejvyšší přípustné expozice podle zvláštního právního předpisu 19 ) [ § 41 odst. 1 písm. a) ],")
    note := "Unbalanced parentheses in § 139 odst. 1 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_f6ecec4d6e08 : Fault :=
  { id := "f_f6ecec4d6e08"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s142, "1", some 0⟩
    words := "(1) Mzdu nebo plat je zaměstnavatel povinen zaměstnanci vyplácet v zákonných penězích 50 ) ."
    evidence := .parens (chars! "(1) Mzdu nebo plat je zaměstnavatel povinen zaměstnanci vyplácet v zákonných penězích 50 ) .")
    note := "Unbalanced parentheses in § 142 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_794dfe87fbe1 : Fault :=
  { id := "f_794dfe87fbe1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s142, "7", some 6⟩
    words := "(7) Jiné osobě než zaměstnanci je možné vyplatit mzdu nebo plat jen na základě písemné plné moci; to platí i pro manžela nebo partnera 51a ) zaměstnance . Bez písemného zmocnění může být mzda nebo plat vyplacen jiné osobě než zaměstnanci , jen pokud to stanoví tento zákon nebo zvláštní právní předpis 33 ) ."
    evidence := .parens (chars! "(7) Jiné osobě než zaměstnanci je možné vyplatit mzdu nebo plat jen na základě písemné plné moci; to platí i pro manžela nebo partnera 51a ) zaměstnance . Bez písemného zmocnění může být mzda nebo plat vyplacen jiné osobě než zaměstnanci , jen pokud to stanoví tento zákon nebo zvláštní právní předpis 33 ) .")
    note := "Unbalanced parentheses in § 142 odst. 7 zákona č. 262/2006 Sb." }

noncomputable def f_3d801024781f : Fault :=
  { id := "f_3d801024781f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s144a, "4", some 3⟩
    words := "(4) Započtení proti pohledávce na mzdu, plat, odměnu z dohody a náhradu mzdy nebo platu smí být provedeno jen za podmínek stanovených v úpravě výkonu rozhodnutí srážkami ze mzdy v občanském soudním řádu 54 ) ."
    evidence := .parens (chars! "(4) Započtení proti pohledávce na mzdu, plat, odměnu z dohody a náhradu mzdy nebo platu smí být provedeno jen za podmínek stanovených v úpravě výkonu rozhodnutí srážkami ze mzdy v občanském soudním řádu 54 ) .")
    note := "Unbalanced parentheses in § 144a odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_edf5ecb5096f : Fault :=
  { id := "f_edf5ecb5096f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s147, "2", some 6⟩
    words := "(2) Výkon rozhodnutí ( exekuce ) nařízených nebo vedených soudem, soudním exekutorem 51 ) , správcem daně 52 ) , orgánem správního úřadu, jiného státního orgánu nebo orgánu územního samosprávného celku 53 ) se řídí zvláštním právním předpisem 54 ) ."
    evidence := .parens (chars! "(2) Výkon rozhodnutí ( exekuce ) nařízených nebo vedených soudem, soudním exekutorem 51 ) , správcem daně 52 ) , orgánem správního úřadu, jiného státního orgánu nebo orgánu územního samosprávného celku 53 ) se řídí zvláštním právním předpisem 54 ) .")
    note := "Unbalanced parentheses in § 147 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_09ac142c3319 : Fault :=
  { id := "f_09ac142c3319"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s148, "1", some 0⟩
    words := "(1) Srážky ze mzdy se přednostně provedou jen podle § 147 odst. 1 písm. a) a b) 55 ) ."
    evidence := .parens (chars! "(1) Srážky ze mzdy se přednostně provedou jen podle § 147 odst. 1 písm. a) a b) 55 ) .")
    note := "Unbalanced parentheses in § 148 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_bad7791c6fde : Fault :=
  { id := "f_bad7791c6fde"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s148, "2", some 1⟩
    words := "(2) Srážky ze mzdy smějí být provedeny jen za podmínek stanovených v úpravě výkonu rozhodnutí srážkami ze mzdy v občanském soudním řádu 54 ) ; těmito podmínkami se řídí u pohledáve"
    evidence := .compilerNote "unbalanced parentheses in § 148 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 148 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_31dfb0b2c158 : Fault :=
  { id := "f_31dfb0b2c158"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s150, "", none⟩
    words := "§ 150 Zaměstnavatel eviduje údaje, jimiž jsou jméno, popřípadě jména a příjmení, adresa, jde-li o fyzickou osobu, název a sídlo, jde-li o právnickou osobu, a písemnosti týkající se prováděných srážek ze mzdy, a to po stejnou dobu jako ostatní údaje a doklady týkající se mzdy nebo platu 56 ) ."
    evidence := .parens (chars! "§ 150 Zaměstnavatel eviduje údaje, jimiž jsou jméno, popřípadě jména a příjmení, adresa, jde-li o fyzickou osobu, název a sídlo, jde-li o právnickou osobu, a písemnosti týkající se prováděných srážek ze mzdy, a to po stejnou dobu jako ostatní údaje a doklady týkající se mzdy nebo platu 56 ) .")
    note := "Unbalanced parentheses in § 150 zákona č. 262/2006 Sb." }

noncomputable def f_efb1cd04388b : Fault :=
  { id := "f_efb1cd04388b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s16, "3", some 2⟩
    words := "(3) Pojmy přímá diskriminace , nepřímá diskriminace, obtěžování, sexuální obtěžování, pronásledování, pokyn k diskriminaci a navádění k diskriminaci a případy, kdy je rozdílné zacházení přípustné, upravuje antidiskriminační zákon 108 ) ."
    evidence := .parens (chars! "(3) Pojmy přímá diskriminace , nepřímá diskriminace, obtěžování, sexuální obtěžování, pronásledování, pokyn k diskriminaci a navádění k diskriminaci a případy, kdy je rozdílné zacházení přípustné, upravuje antidiskriminační zákon 108 ) .")
    note := "Unbalanced parentheses in § 16 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_5ed085b888a3 : Fault :=
  { id := "f_5ed085b888a3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s179, "2", some 1⟩
    words := "(2) Vedoucím organizačních složek státu a jejich zástupcům a statutárním orgánům a jejich zástupcům je možné určit zahraniční stravné až do výše přesahující o 15 % základní sazbu zahraničního stravného uvedenou v odstavci 1 , pokud zvláštní právní předpis nestanoví jinak 57 ) ."
    evidence := .parens (chars! "(2) Vedoucím organizačních složek státu a jejich zástupcům a statutárním orgánům a jejich zástupcům je možné určit zahraniční stravné až do výše přesahující o 15 % základní sazbu zahraničního stravného uvedenou v odstavci 1 , pokud zvláštní právní předpis nestanoví jinak 57 ) .")
    note := "Unbalanced parentheses in § 179 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_39029026e63e : Fault :=
  { id := "f_39029026e63e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s187, "", none⟩
    words := "§ 187 Za člena rodiny zaměstnance se pro účely poskytování cestovních náhrad, s výjimkou § 177 odst. 2 , považuje jeho manžel, partner 51a ) , vlastní dítě, osvojenec, dítě svěřené"
    evidence := .compilerNote "unbalanced parentheses in § 187 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 187 zákona č. 262/2006 Sb." }

noncomputable def f_04f55b68c985 : Fault :=
  { id := "f_04f55b68c985"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s191, "", none⟩
    words := "§ 191 Zaměstnavatel je povinen omluvit nepřítomnost zaměstnance v práci po dobu jeho dočasné pracovní neschopnosti podle zvláštních právních předpisů 58 ) , po dobu karantény naříz"
    evidence := .compilerNote "unbalanced parentheses in § 191 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 191 zákona č. 262/2006 Sb." }

noncomputable def f_f88cc97edab2 : Fault :=
  { id := "f_f88cc97edab2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s192, "1", some 0⟩
    words := "(1) Zaměstnanci , který byl uznán dočasně práce neschopným nebo kterému byla nařízena karanténa, přísluší v době prvních 14 kalendářních dnů trvání dočasné pracovní neschopnosti ne"
    evidence := .compilerNote "unbalanced parentheses in § 192 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 192 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_3eb465d45809 : Fault :=
  { id := "f_3eb465d45809"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s192, "2", some 1⟩
    words := "(2) Náhrada mzdy nebo platu podle odstavce 1 přísluší ve výši 60 % průměrného výdělku. Pro účely stanovení náhrady mzdy nebo platu se zjištěný průměrný výdělek upraví obdobným způs"
    evidence := .compilerNote "unbalanced parentheses in § 192 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 192 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_85bc9ea4d393 : Fault :=
  { id := "f_85bc9ea4d393"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s192, "4", some 3⟩
    words := "(4) Náhrada mzdy nebo platu stanovená podle odstavců 2 a 3 musí být snížena o 50 %, jde-li o případy, kdy je podle předpisů o nemocenském pojištění nárok na nemocenské v poloviční výši 65 ) ."
    evidence := .parens (chars! "(4) Náhrada mzdy nebo platu stanovená podle odstavců 2 a 3 musí být snížena o 50 %, jde-li o případy, kdy je podle předpisů o nemocenském pojištění nárok na nemocenské v poloviční výši 65 ) .")
    note := "Unbalanced parentheses in § 192 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_69ffba8072b6 : Fault :=
  { id := "f_69ffba8072b6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s192, "6", some 5⟩
    words := "(6) Zaměstnavatel je oprávněn kontrolovat, zda zaměstnanec , který byl uznán dočasně práce neschopným, dodržuje v období prvních 14 kalendářních dnů dočasné pracovní neschopnosti s"
    evidence := .compilerNote "unbalanced parentheses in § 192 odst. 6 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 192 odst. 6 zákona č. 262/2006 Sb." }

noncomputable def f_99d6bf248277 : Fault :=
  { id := "f_99d6bf248277"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s197, "1", some 0⟩
    words := "(1) Právo na mateřskou a rodičovskou dovolenou má též zaměstnankyně nebo zaměstnanec , kteří převzali dítě do péče nahrazující péči rodičů na základě rozhodnutí příslušného orgánu;"
    evidence := .compilerNote "unbalanced parentheses in § 197 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 197 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_9be2d24dc442 : Fault :=
  { id := "f_9be2d24dc442"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s199, "3", some 2⟩
    words := "(3) Poskytne-li zaměstnavatel zaměstnanci pracovní volno za účelem vyslání národního experta 69 ) do orgánu nebo instituce Evropské unie, do jiné mezinárodní vládní organizace, do "
    evidence := .compilerNote "unbalanced parentheses in § 199 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 199 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_a877b7359bf8 : Fault :=
  { id := "f_a877b7359bf8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203, "1", some 0⟩
    words := "(1) Jiné úkony v obecném zájmu stanoví tento zákon nebo zvláštní zákon 70 ) ."
    evidence := .parens (chars! "(1) Jiné úkony v obecném zájmu stanoví tento zákon nebo zvláštní zákon 70 ) .")
    note := "Unbalanced parentheses in § 203 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_7ea37883b558 : Fault :=
  { id := "f_7ea37883b558"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203, "2/a/4", some 6⟩
    words := "4. orgánu právnické osoby voleného za zaměstnance podle zvláštního právního předpisu 71 ) ,"
    evidence := .parens (chars! "4. orgánu právnické osoby voleného za zaměstnance podle zvláštního právního předpisu 71 ) ,")
    note := "Unbalanced parentheses in § 203 odst. 2 písm. a) bod 4 zákona č. 262/2006 Sb." }

noncomputable def f_630d42701713 : Fault :=
  { id := "f_630d42701713"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203, "2/a/5", some 7⟩
    words := "5. vyjednávacího výboru a člena výboru zaměstnanců podle zvláštního právního předpisu 71a ) ."
    evidence := .parens (chars! "5. vyjednávacího výboru a člena výboru zaměstnanců podle zvláštního právního předpisu 71a ) .")
    note := "Unbalanced parentheses in § 203 odst. 2 písm. a) bod 5 zákona č. 262/2006 Sb." }

noncomputable def f_aebe222ca260 : Fault :=
  { id := "f_aebe222ca260"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s203a, "6", some 14⟩
    words := "(6) Zaměstnavatel má nárok na úhradu poskytnuté náhrady mzdy nebo platu ze státního rozpočtu podle jiného právního předpisu 71b ) ; nehradí se náhrada mzdy nebo platu nad rozsah stanovený v odstavcích 3 až 5. Zaměstnavatel musí doložit poskytnutí náhrady mzdy nebo platu a splnění podmínek pro její poskytnutí."
    evidence := .parens (chars! "(6) Zaměstnavatel má nárok na úhradu poskytnuté náhrady mzdy nebo platu ze státního rozpočtu podle jiného právního předpisu 71b ) ; nehradí se náhrada mzdy nebo platu nad rozsah stanovený v odstavcích 3 až 5. Zaměstnavatel musí doložit poskytnutí náhrady mzdy nebo platu a splnění podmínek pro její poskytnutí.")
    note := "Unbalanced parentheses in § 203a odst. 6 zákona č. 262/2006 Sb." }

noncomputable def f_56dee0df9878 : Fault :=
  { id := "f_56dee0df9878"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s212, "3", some 2⟩
    words := "(3) Výměra dovolené pedagogických pracovníků 47 ) a akademických pracovníků vysokých škol 72 ) činí 8 týdnů v kalendářním roce."
    evidence := .parens (chars! "(3) Výměra dovolené pedagogických pracovníků 47 ) a akademických pracovníků vysokých škol 72 ) činí 8 týdnů v kalendářním roce.")
    note := "Unbalanced parentheses in § 212 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_a0129ed6a8ff : Fault :=
  { id := "f_a0129ed6a8ff"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s215, "4/e", some 8⟩
    words := "e) jako vychovatelé provádějí výchovu mládeže za ztížených podmínek nebo jako zdravotničtí pracovníci pracují ve zdravotnické službě Vězeňské služby České republiky nebo ve státní "
    evidence := .compilerNote "unbalanced parentheses in § 215 odst. 4 písm. e) zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 215 odst. 4 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_41d13d710ecb : Fault :=
  { id := "f_41d13d710ecb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s216, "2/b", some 3⟩
    words := "b) karantény nařízené podle jiného právního předpisu 59 ) ,"
    evidence := .parens (chars! "b) karantény nařízené podle jiného právního předpisu 59 ) ,")
    note := "Unbalanced parentheses in § 216 odst. 2 písm. b) zákona č. 262/2006 Sb." }

noncomputable def f_235bb12b23d7 : Fault :=
  { id := "f_235bb12b23d7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s217, "4", some 3⟩
    words := "(4) Zaměstnavatel nesmí určit čerpání dovolené na dobu, kdy zaměstnanec vykonává vojenské cvičení nebo službu v operačním nasazení, kdy je uznán dočasně práce neschopným podle zvlá"
    evidence := .compilerNote "unbalanced parentheses in § 217 odst. 4 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 217 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_572e003ad43a : Fault :=
  { id := "f_572e003ad43a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s222a, "", none⟩
    words := "§ 222a Zaměstnanci , který byl vyslán k výkonu práce v rámci nadnárodního poskytování služeb 91 ) do jiného členského státu Evropské unie, nepřísluší náhrada mzdy nebo platu za dovolenou v rozsahu, ve kterém mu náhrada za dovolenou přísluší podle právních předpisů členského státu, do něhož byl vyslán."
    evidence := .parens (chars! "§ 222a Zaměstnanci , který byl vyslán k výkonu práce v rámci nadnárodního poskytování služeb 91 ) do jiného členského státu Evropské unie, nepřísluší náhrada mzdy nebo platu za dovolenou v rozsahu, ve kterém mu náhrada za dovolenou přísluší podle právních předpisů členského státu, do něhož byl vyslán.")
    note := "Unbalanced parentheses in § 222a zákona č. 262/2006 Sb." }

noncomputable def f_ae86b3ccc906 : Fault :=
  { id := "f_ae86b3ccc906"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s225, "", none⟩
    words := "§ 225 Zaměstnavatel , který podle zvláštního právního předpisu 73 ) vytváří fond kulturních a sociálních potřeb, spolurozhoduje s odborovou organizací o přídělu do tohoto fondu a o jeho čerpání."
    evidence := .parens (chars! "§ 225 Zaměstnavatel , který podle zvláštního právního předpisu 73 ) vytváří fond kulturních a sociálních potřeb, spolurozhoduje s odborovou organizací o přídělu do tohoto fondu a o jeho čerpání.")
    note := "Unbalanced parentheses in § 225 zákona č. 262/2006 Sb." }

noncomputable def f_4087488ae2f6 : Fault :=
  { id := "f_4087488ae2f6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s23, "4", some 5⟩
    words := "(4) Postup při uzavírání kolektivní smlouvy včetně řešení sporů mezi smluvními stranami se řídí zákonem upravujícím kolektivní vyjednávání 11 ) ."
    evidence := .parens (chars! "(4) Postup při uzavírání kolektivní smlouvy včetně řešení sporů mezi smluvními stranami se řídí zákonem upravujícím kolektivní vyjednávání 11 ) .")
    note := "Unbalanced parentheses in § 23 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_71eacff8eab0 : Fault :=
  { id := "f_71eacff8eab0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s230, "5", some 4⟩
    words := "(5) Zvláštní právní předpisy 110 ) upravující prohlubování kvalifikace nejsou tímto zákonem dotčeny."
    evidence := .parens (chars! "(5) Zvláštní právní předpisy 110 ) upravující prohlubování kvalifikace nejsou tímto zákonem dotčeny.")
    note := "Unbalanced parentheses in § 230 odst. 5 zákona č. 262/2006 Sb." }

noncomputable def f_e8404673b9df : Fault :=
  { id := "f_e8404673b9df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s231, "3", some 2⟩
    words := "(3) Zvláštní právní předpisy 110 ) upravující zvyšování kvalifikace nejsou tímto zákonem dotčeny."
    evidence := .parens (chars! "(3) Zvláštní právní předpisy 110 ) upravující zvyšování kvalifikace nejsou tímto zákonem dotčeny.")
    note := "Unbalanced parentheses in § 231 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_ac9116de8fb2 : Fault :=
  { id := "f_ac9116de8fb2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s236, "2", some 1⟩
    words := "(2) Bylo-li to dohodnuto v kolektivní smlouvě nebo stanoveno ve vnitřním předpisu, poskytuje se zaměstnancům stravování; zároveň mohou být dohodnuty nebo stanoveny další podmínky p"
    evidence := .compilerNote "unbalanced parentheses in § 236 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 236 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_ffaaa0fc6cf1 : Fault :=
  { id := "f_ffaaa0fc6cf1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s237, "", none⟩
    words := "§ 237 Povinnosti zaměstnavatelů k zaměstnávání fyzických osob se zdravotním postižením a k vytváření potřebných pracovních podmínek pro ně stanoví zvláštní právní předpisy 76 ) ."
    evidence := .parens (chars! "§ 237 Povinnosti zaměstnavatelů k zaměstnávání fyzických osob se zdravotním postižením a k vytváření potřebných pracovních podmínek pro ně stanoví zvláštní právní předpisy 76 ) .")
    note := "Unbalanced parentheses in § 237 zákona č. 262/2006 Sb." }

noncomputable def f_479c1d5ad822 : Fault :=
  { id := "f_479c1d5ad822"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s239, "3", some 2⟩
    words := "(3) Dosahuje-li zaměstnankyně při práci, na niž byla převedena, bez svého zavinění nižšího výdělku než na dosavadní práci, poskytuje se jí na vyrovnání tohoto rozdílu vyrovnávací příspěvek podle zvláštního právního předpisu 77 ) ."
    evidence := .parens (chars! "(3) Dosahuje-li zaměstnankyně při práci, na niž byla převedena, bez svého zavinění nižšího výdělku než na dosavadní práci, poskytuje se jí na vyrovnání tohoto rozdílu vyrovnávací příspěvek podle zvláštního právního předpisu 77 ) .")
    note := "Unbalanced parentheses in § 239 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_dec73fc0282b : Fault :=
  { id := "f_dec73fc0282b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s240, "2", some 1⟩
    words := "(2) Ustanovení odstavce 1 platí i pro osamělou zaměstnankyni a osamělého zaměstnance , kteří pečují o dítě mladší než 15 let, jakož i pro zaměstnankyni nebo zaměstnance , kteří pře"
    evidence := .compilerNote "unbalanced parentheses in § 240 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 240 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_8f5f815a48c5 : Fault :=
  { id := "f_8f5f815a48c5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s241, "2/c", some 4⟩
    words := "c) zaměstnankyně nebo zaměstnanec , kteří převážně sami dlouhodobě pečují o osobu, která se podle zvláštního právního předpisu považuje za osobu závislou na pomoci jiné fyzické osoby ve stupni II (středně těžká závislost), ve stupni III (těžká závislost) nebo stupni IV (úplná závislost) 77a ) ,"
    evidence := .parens (chars! "c) zaměstnankyně nebo zaměstnanec , kteří převážně sami dlouhodobě pečují o osobu, která se podle zvláštního právního předpisu považuje za osobu závislou na pomoci jiné fyzické osoby ve stupni II (středně těžká závislost), ve stupni III (těžká závislost) nebo stupni IV (úplná závislost) 77a ) ,")
    note := "Unbalanced parentheses in § 241 odst. 2 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_170c6cfa1eb3 : Fault :=
  { id := "f_170c6cfa1eb3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s241a, "c", some 2⟩
    words := "c) zaměstnankyně nebo zaměstnanec , kteří převážně sami dlouhodobě pečují o osobu, která se podle zvláštního právního předpisu považuje za osobu závislou na pomoci jiné fyzické osoby ve stupni II (středně těžká závislost), ve stupni III (těžká závislost) nebo stupni IV (úplná závislost) 77a ) ,"
    evidence := .parens (chars! "c) zaměstnankyně nebo zaměstnanec , kteří převážně sami dlouhodobě pečují o osobu, která se podle zvláštního právního předpisu považuje za osobu závislou na pomoci jiné fyzické osoby ve stupni II (středně těžká závislost), ve stupni III (těžká závislost) nebo stupni IV (úplná závislost) 77a ) ,")
    note := "Unbalanced parentheses in § 241a písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_41fa1f2d5943 : Fault :=
  { id := "f_41fa1f2d5943"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s244a, "", none⟩
    words := "§ 244a Mladistvý zaměstnanec mladší než 15 let nebo mladistvý zaměstnanec , který neukončil povinnou školní docházku, smí v období hlavních prázdnin 123 ) konat pouze lehké práce ,"
    evidence := .compilerNote "unbalanced parentheses in § 244a zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 244a zákona č. 262/2006 Sb." }

noncomputable def f_2743671c6d74 : Fault :=
  { id := "f_2743671c6d74"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s27, "2", some 1⟩
    words := "(2) K ujednáním kolektivní smlouvy vyššího stupně, která upravují práva z pracovněprávních vztahů zaměstnanců v menším rozsahu než kolektivní smlouvy vyššího stupně, jejichž závaznost byla rozšířena na další zaměstnavatele podle jiného právního předpisu 11 ) , se nepřihlíží."
    evidence := .parens (chars! "(2) K ujednáním kolektivní smlouvy vyššího stupně, která upravují práva z pracovněprávních vztahů zaměstnanců v menším rozsahu než kolektivní smlouvy vyššího stupně, jejichž závaznost byla rozšířena na další zaměstnavatele podle jiného právního předpisu 11 ) , se nepřihlíží.")
    note := "Unbalanced parentheses in § 27 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_de8082778696 : Fault :=
  { id := "f_de8082778696"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s271f, "", none⟩
    words := "§ 271f Jednorázová náhrada nemajetkové újmy při zvlášť závažném ublížení na zdraví zaměstnance Při zvlášť závažném ublížení na zdraví zaměstnance přísluší jeho manželovi, partnerov"
    evidence := .compilerNote "unbalanced parentheses in § 271f zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 271f zákona č. 262/2006 Sb." }

noncomputable def f_797c49174dd9 : Fault :=
  { id := "f_797c49174dd9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s271i, "1/a", some 1⟩
    words := "a) manželovi nebo partnerovi 51a ) zemřelého zaměstnance ,"
    evidence := .parens (chars! "a) manželovi nebo partnerovi 51a ) zemřelého zaměstnance ,")
    note := "Unbalanced parentheses in § 271i odst. 1 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_e7a0496b9f16 : Fault :=
  { id := "f_e7a0496b9f16"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s276, "3", some 2⟩
    words := "(3) Důvěrnou informací se rozumí informace, jejíž poskytnutí může ohrozit nebo poškodit činnost zaměstnavatele nebo porušit oprávněné zájmy zaměstnavatele nebo zaměstnanců. Za důvě"
    evidence := .compilerNote "unbalanced parentheses in § 276 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 276 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_8952c163b238 : Fault :=
  { id := "f_8952c163b238"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s279, "1/c", some 3⟩
    words := "c) právním postavení zaměstnavatele a jeho změnách, vnitřním uspořádání a osobě oprávněné jednat za zaměstnavatele v pracovněprávních vztazích, o převažující činnosti zaměstnavatele označené kódem Klasifikace ekonomické činnosti 111 ) a uskutečněných změnách v předmětu činnosti zaměstnavatele ,"
    evidence := .parens (chars! "c) právním postavení zaměstnavatele a jeho změnách, vnitřním uspořádání a osobě oprávněné jednat za zaměstnavatele v pracovněprávních vztazích, o převažující činnosti zaměstnavatele označené kódem Klasifikace ekonomické činnosti 111 ) a uskutečněných změnách v předmětu činnosti zaměstnavatele ,")
    note := "Unbalanced parentheses in § 279 odst. 1 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_a3a638ddc4c9 : Fault :=
  { id := "f_a3a638ddc4c9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s279, "1/h", some 8⟩
    words := "h) bezpečnosti a ochraně zdraví při práci v rozsahu stanoveném v § 101 až § 106 odst. 1 a § 108 a zvláštním zákonem 37 ) ,"
    evidence := .parens (chars! "h) bezpečnosti a ochraně zdraví při práci v rozsahu stanoveném v § 101 až § 106 odst. 1 a § 108 a zvláštním zákonem 37 ) ,")
    note := "Unbalanced parentheses in § 279 odst. 1 písm. h) zákona č. 262/2006 Sb." }

noncomputable def f_626886dbb37b : Fault :=
  { id := "f_626886dbb37b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s280, "1/e", some 5⟩
    words := "e) bezpečnost a ochranu zdraví při práci v rozsahu stanoveném v § 101 až § 106 odst. 1 a § 108 a zvláštním zákonem 37 ) ,"
    evidence := .parens (chars! "e) bezpečnost a ochranu zdraví při práci v rozsahu stanoveném v § 101 až § 106 odst. 1 a § 108 a zvláštním zákonem 37 ) ,")
    note := "Unbalanced parentheses in § 280 odst. 1 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_769eac456657 : Fault :=
  { id := "f_769eac456657"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s285, "2", some 1⟩
    words := "(2) Každý zaměstnanec zaměstnavatele v pracovním poměru a zaměstnavatel se může podáním návrhu na vyslovení neplatnosti volby domáhat ochrany u soudu podle zvláštního zákona 79 ) ,"
    evidence := .compilerNote "unbalanced parentheses in § 285 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 285 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_d2539604dc3b : Fault :=
  { id := "f_d2539604dc3b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s289, "1", some 0⟩
    words := "pokud se neprokáže, že jiný zaměstnavatel ve skupině zaměstnavatelů má vliv silnější. Jestliže ve skupině zaměstnavatelů existuje více zaměstnavatelů , kteří splňují tyto požadavky"
    evidence := .compilerNote "unbalanced parentheses in § 289 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 289 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_b62157abb920 : Fault :=
  { id := "f_b62157abb920"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s299, "", none⟩
    words := "§ 299 Ustanovení § 288 až 298a se nepoužijí pro evropskou společnost a evropskou družstevní společnost, pokud zvláštní právní předpis nestanoví jinak 82 ) ."
    evidence := .parens (chars! "§ 299 Ustanovení § 288 až 298a se nepoužijí pro evropskou společnost a evropskou družstevní společnost, pokud zvláštní právní předpis nestanoví jinak 82 ) .")
    note := "Unbalanced parentheses in § 299 zákona č. 262/2006 Sb." }

noncomputable def f_ad9feec28515 : Fault :=
  { id := "f_ad9feec28515"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s3, "", none⟩
    words := "§ 3 Závislá práce může být vykonávána výlučně v základním pracovněprávním vztahu , není-li upravena zvláštními právními předpisy 2 ) . Základními pracovněprávními vztahy jsou pracovní poměr a právní vztahy založené dohodami o pracích konaných mimo pracovní poměr."
    evidence := .parens (chars! "§ 3 Závislá práce může být vykonávána výlučně v základním pracovněprávním vztahu , není-li upravena zvláštními právními předpisy 2 ) . Základními pracovněprávními vztahy jsou pracovní poměr a právní vztahy založené dohodami o pracích konaných mimo pracovní poměr.")
    note := "Unbalanced parentheses in § 3 zákona č. 262/2006 Sb." }

noncomputable def f_187be70924f6 : Fault :=
  { id := "f_187be70924f6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s30, "1", some 0⟩
    words := "(1) Výběr fyzických osob ucházejících se o zaměstnání z hlediska kvalifikace, nezbytných požadavků nebo zvláštních schopností je v působnosti zaměstnavatele, nevyplývá-li ze zvlášt"
    evidence := .compilerNote "unbalanced parentheses in § 30 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 30 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_8213886c9e3c : Fault :=
  { id := "f_8213886c9e3c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s301a, "", none⟩
    words := "§ 301a Jiné povinnosti zaměstnanců Zaměstnanci jsou v době prvních 14 kalendářních dnů trvání dočasné pracovní neschopnosti povinni dodržovat stanovený režim dočasně práce neschopn"
    evidence := .compilerNote "unbalanced parentheses in § 301a zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 301a zákona č. 262/2006 Sb." }

noncomputable def f_cc6a182757cf : Fault :=
  { id := "f_cc6a182757cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "1/b/2", some 4⟩
    words := "2. ozbrojených silách České republiky 83 ) ,"
    evidence := .parens (chars! "2. ozbrojených silách České republiky 83 ) ,")
    note := "Unbalanced parentheses in § 303 odst. 1 písm. b) bod 2 zákona č. 262/2006 Sb." }

noncomputable def f_9a85384e727f : Fault :=
  { id := "f_9a85384e727f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "1/e", some 27⟩
    words := "s výjimkou úředníků územních samosprávných celků podle zvláštního právního předpisu 84 ) ,"
    evidence := .parens (chars! "s výjimkou úředníků územních samosprávných celků podle zvláštního právního předpisu 84 ) ,")
    note := "Unbalanced parentheses in § 303 odst. 1 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_52a7cbc221f1 : Fault :=
  { id := "f_52a7cbc221f1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "1/g", some 35⟩
    words := "g) zaměstnanci škol zřizovaných Ministerstvem vnitra 85 ) a zaměstnanci Policejní akademie České republiky 86 ) ,"
    evidence := .parens (chars! "g) zaměstnanci škol zřizovaných Ministerstvem vnitra 85 ) a zaměstnanci Policejní akademie České republiky 86 ) ,")
    note := "Unbalanced parentheses in § 303 odst. 1 písm. g) zákona č. 262/2006 Sb." }

noncomputable def f_eb9196171777 : Fault :=
  { id := "f_eb9196171777"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "3", some 42⟩
    words := "(3) Zaměstnanci uvedení v odstavci 1 mohou být členy řídících nebo kontrolních orgánů právnických osob provozujících podnikatelskou činnost jen s předchozím písemným souhlasem zamě"
    evidence := .compilerNote "unbalanced parentheses in § 303 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 303 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_7a1d6c565c04 : Fault :=
  { id := "f_7a1d6c565c04"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s303, "6", some 45⟩
    words := "(6) Ustanovení odstavců 1 až 5 se použijí, pokud zvláštní zákon nestanoví jinak 88 ) ."
    evidence := .parens (chars! "(6) Ustanovení odstavců 1 až 5 se použijí, pokud zvláštní zákon nestanoví jinak 88 ) .")
    note := "Unbalanced parentheses in § 303 odst. 6 zákona č. 262/2006 Sb." }

noncomputable def f_b92c7f1d887c : Fault :=
  { id := "f_b92c7f1d887c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s304, "4", some 3⟩
    words := "(4) Ustanovení odstavců 2 a 3 se použijí, pokud zvláštní zákon nestanoví jinak 88 ) ."
    evidence := .parens (chars! "(4) Ustanovení odstavců 2 a 3 se použijí, pokud zvláštní zákon nestanoví jinak 88 ) .")
    note := "Unbalanced parentheses in § 304 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_d5dec56efb28 : Fault :=
  { id := "f_d5dec56efb28"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s309a, "", none⟩
    words := "§ 309a Uživatel je povinen v dostatečném předstihu informovat agenturu práce, která k němu dočasně přidělila zaměstnance k výkonu práce, o tom, že tohoto zaměstnance vyšle k výkonu práce v rámci nadnárodního poskytování služeb 91 ) na území jiného členského státu Evropské unie; informace musí obsahovat alespoň údaje o"
    evidence := .parens (chars! "§ 309a Uživatel je povinen v dostatečném předstihu informovat agenturu práce, která k němu dočasně přidělila zaměstnance k výkonu práce, o tom, že tohoto zaměstnance vyšle k výkonu práce v rámci nadnárodního poskytování služeb 91 ) na území jiného členského státu Evropské unie; informace musí obsahovat alespoň údaje o")
    note := "Unbalanced parentheses in § 309a zákona č. 262/2006 Sb." }

noncomputable def f_05589b6b99f8 : Fault :=
  { id := "f_05589b6b99f8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s311, "", none⟩
    words := "§ 311 Ustanovení § 310 není možné použít na pedagogické pracovníky škol a školských zařízení zřizovaných Ministerstvem školství, mládeže a tělovýchovy, krajem, obcí a dobrovolným svazkem obcí , jehož předmětem činnosti jsou úkoly v oblasti školství, a na pedagogické pracovníky v zařízeních sociálních služeb 89 ) ."
    evidence := .parens (chars! "§ 311 Ustanovení § 310 není možné použít na pedagogické pracovníky škol a školských zařízení zřizovaných Ministerstvem školství, mládeže a tělovýchovy, krajem, obcí a dobrovolným svazkem obcí , jehož předmětem činnosti jsou úkoly v oblasti školství, a na pedagogické pracovníky v zařízeních sociálních služeb 89 ) .")
    note := "Unbalanced parentheses in § 311 zákona č. 262/2006 Sb." }

noncomputable def f_8e466f21665d : Fault :=
  { id := "f_8e466f21665d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s313, "1", some 0⟩
    words := "(1) Při skončení pracovního poměru nebo právního vztahu založeného dohodou o pracovní činnosti nebo dohodou o provedení práce, pokud dohoda o provedení práce založila účast na nemo"
    evidence := .compilerNote "unbalanced parentheses in § 313 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 313 odst. 1 zákona č. 262/2006 Sb." }

noncomputable def f_6a57aa10b688 : Fault :=
  { id := "f_6a57aa10b688"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s313, "2", some 7⟩
    words := "(2) Údaje o výši průměrného výdělku, o tom, zda pracovní poměr, dohoda o provedení práce nebo dohoda o pracovní činnosti byly zaměstnavatelem rozvázány z důvodu porušení povinnosti"
    evidence := .compilerNote "unbalanced parentheses in § 313 odst. 2 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 313 odst. 2 zákona č. 262/2006 Sb." }

noncomputable def f_c4908f4bff41 : Fault :=
  { id := "f_c4908f4bff41"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s317, "3", some 2⟩
    words := "(3) Zaměstnavatel je oprávněn zaměstnanci práci na dálku písemně nařídit jen v případě, že tak stanoví opatření orgánu veřejné moci podle jiného zákona 119 ) , a to na nezbytně nut"
    evidence := .compilerNote "unbalanced parentheses in § 317 odst. 3 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 317 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_c8dd9feec569 : Fault :=
  { id := "f_c8dd9feec569"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s318, "", none⟩
    words := "§ 318 Základní pracovněprávní vztah uvedený v § 3 nemůže být mezi manžely nebo partnery 51a ) ."
    evidence := .parens (chars! "§ 318 Základní pracovněprávní vztah uvedený v § 3 nemůže být mezi manžely nebo partnery 51a ) .")
    note := "Unbalanced parentheses in § 318 zákona č. 262/2006 Sb." }

noncomputable def f_60adfdc09b5d : Fault :=
  { id := "f_60adfdc09b5d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s319, "3", some 12⟩
    words := "(3) Ustanovení odstavce 1 a odstavce 2 věty první platí obdobně, jde-li o cizince , který je držitelem karty vnitropodnikově převedeného zaměstnance 115 ) a cizince uvedeného v § 98 písm. s) zákona o zaměstnanosti . Pro odměňování cizinců uvedených ve větě první platí § 43a odst. 6 obdobně."
    evidence := .parens (chars! "(3) Ustanovení odstavce 1 a odstavce 2 věty první platí obdobně, jde-li o cizince , který je držitelem karty vnitropodnikově převedeného zaměstnance 115 ) a cizince uvedeného v § 98 písm. s) zákona o zaměstnanosti . Pro odměňování cizinců uvedených ve větě první platí § 43a odst. 6 obdobně.")
    note := "Unbalanced parentheses in § 319 odst. 3 zákona č. 262/2006 Sb." }

noncomputable def f_3c84bcebc212 : Fault :=
  { id := "f_3c84bcebc212"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s320, "4", some 3⟩
    words := "(4) Odborové organizace jednající v pracovněprávních vztazích za zaměstnance státu 6 ) , příspěvkových organizací 15 ) , 92 ) , státních fondů 14 ) a územních samosprávných celků 40 ) mají právo zejména"
    evidence := .parens (chars! "(4) Odborové organizace jednající v pracovněprávních vztazích za zaměstnance státu 6 ) , příspěvkových organizací 15 ) , 92 ) , státních fondů 14 ) a územních samosprávných celků 40 ) mají právo zejména")
    note := "Unbalanced parentheses in § 320 odst. 4 zákona č. 262/2006 Sb." }

noncomputable def f_5d10b2a529a5 : Fault :=
  { id := "f_5d10b2a529a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s323, "", none⟩
    words := "§ 323 Výkon kontroly v pracovněprávních vztazích upravují zvláštní právní předpisy 36 ) ."
    evidence := .parens (chars! "§ 323 Výkon kontroly v pracovněprávních vztazích upravují zvláštní právní předpisy 36 ) .")
    note := "Unbalanced parentheses in § 323 zákona č. 262/2006 Sb." }

noncomputable def f_3f779b2fc421 : Fault :=
  { id := "f_3f779b2fc421"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s328, "1", some 0⟩
    words := "(1) Peněžitá práva zaměstnance jeho smrtí nezanikají. Do výše odpovídající trojnásobku jeho průměrného měsíčního výdělku přecházejí mzdová a platová práva z pracovněprávního vztahu"
    evidence := .compilerNote "unbalanced parentheses in § 328 odst. 1 zákona č. 262/2006 Sb."
    note := "Unbalanced parentheses in § 328 odst. 1 zákona č. 262/2006 Sb." }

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

theorem ok0 : [f_4dc88f137b53, f_ac480cb9bb39, f_005fa3102c39, f_20a52b38a8b2, f_b16a47521e83, f_00b32cbd6fd9, f_b0da99380784, f_c9a38059482d, f_7830c7d3acef, f_49e183dd1a24].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_6407a812c54b, f_2cf488234c91, f_fd14101ff8bc, f_4974b9feeb9c, f_8e5a13610a00, f_6aab26326700, f_2dbb9a53f1ed, f_2cdd73c7297d, f_aa5f347337d8, f_f3020e329d23].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_001f16033221, f_66a5336fe1bb, f_c330a330c43d, f_8d82241d3f4e, f_0be581728487, f_3ab7d4e87ebe, f_7e61d33ab61b, f_a671159eebf5, f_a56a87f587fe, f_ed8479dbe6de].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_efcf97c2710c, f_ccbeaba36363, f_f6ecec4d6e08, f_794dfe87fbe1, f_3d801024781f, f_edf5ecb5096f, f_09ac142c3319, f_bad7791c6fde, f_31dfb0b2c158, f_efb1cd04388b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_5ed085b888a3, f_39029026e63e, f_04f55b68c985, f_f88cc97edab2, f_3eb465d45809, f_85bc9ea4d393, f_69ffba8072b6, f_99d6bf248277, f_9be2d24dc442, f_a877b7359bf8].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_7ea37883b558, f_630d42701713, f_aebe222ca260, f_56dee0df9878, f_a0129ed6a8ff, f_41d13d710ecb, f_235bb12b23d7, f_572e003ad43a, f_ae86b3ccc906, f_4087488ae2f6].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_71eacff8eab0, f_e8404673b9df, f_ac9116de8fb2, f_ffaaa0fc6cf1, f_479c1d5ad822, f_dec73fc0282b, f_8f5f815a48c5, f_170c6cfa1eb3, f_41fa1f2d5943, f_2743671c6d74].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_de8082778696, f_797c49174dd9, f_e7a0496b9f16, f_8952c163b238, f_a3a638ddc4c9, f_626886dbb37b, f_769eac456657, f_d2539604dc3b, f_b62157abb920, f_ad9feec28515].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_187be70924f6, f_8213886c9e3c, f_cc6a182757cf, f_9a85384e727f, f_52a7cbc221f1, f_eb9196171777, f_7a1d6c565c04, f_b92c7f1d887c, f_d5dec56efb28, f_05589b6b99f8].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_8e466f21665d, f_6a57aa10b688, f_c4908f4bff41, f_c8dd9feec569, f_60adfdc09b5d, f_3c84bcebc212, f_5d10b2a529a5, f_3f779b2fc421, f_7ac4d42e20ba, f_ad1e0bd0a51f].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_4dc88f137b53, f_ac480cb9bb39, f_005fa3102c39, f_20a52b38a8b2, f_b16a47521e83, f_00b32cbd6fd9, f_b0da99380784, f_c9a38059482d, f_7830c7d3acef, f_49e183dd1a24, f_6407a812c54b, f_2cf488234c91, f_fd14101ff8bc, f_4974b9feeb9c, f_8e5a13610a00, f_6aab26326700, f_2dbb9a53f1ed, f_2cdd73c7297d, f_aa5f347337d8, f_f3020e329d23, f_001f16033221, f_66a5336fe1bb, f_c330a330c43d, f_8d82241d3f4e, f_0be581728487, f_3ab7d4e87ebe, f_7e61d33ab61b, f_a671159eebf5, f_a56a87f587fe, f_ed8479dbe6de, f_efcf97c2710c, f_ccbeaba36363, f_f6ecec4d6e08, f_794dfe87fbe1, f_3d801024781f, f_edf5ecb5096f, f_09ac142c3319, f_bad7791c6fde, f_31dfb0b2c158, f_efb1cd04388b, f_5ed085b888a3, f_39029026e63e, f_04f55b68c985, f_f88cc97edab2, f_3eb465d45809, f_85bc9ea4d393, f_69ffba8072b6, f_99d6bf248277, f_9be2d24dc442, f_a877b7359bf8, f_7ea37883b558, f_630d42701713, f_aebe222ca260, f_56dee0df9878, f_a0129ed6a8ff, f_41d13d710ecb, f_235bb12b23d7, f_572e003ad43a, f_ae86b3ccc906, f_4087488ae2f6, f_71eacff8eab0, f_e8404673b9df, f_ac9116de8fb2, f_ffaaa0fc6cf1, f_479c1d5ad822, f_dec73fc0282b, f_8f5f815a48c5, f_170c6cfa1eb3, f_41fa1f2d5943, f_2743671c6d74, f_de8082778696, f_797c49174dd9, f_e7a0496b9f16, f_8952c163b238, f_a3a638ddc4c9, f_626886dbb37b, f_769eac456657, f_d2539604dc3b, f_b62157abb920, f_ad9feec28515, f_187be70924f6, f_8213886c9e3c, f_cc6a182757cf, f_9a85384e727f, f_52a7cbc221f1, f_eb9196171777, f_7a1d6c565c04, f_b92c7f1d887c, f_d5dec56efb28, f_05589b6b99f8, f_8e466f21665d, f_6a57aa10b688, f_c4908f4bff41, f_c8dd9feec569, f_60adfdc09b5d, f_3c84bcebc212, f_5d10b2a529a5, f_3f779b2fc421, f_7ac4d42e20ba, f_ad1e0bd0a51f]

end CzLaw.Faults.Punctuation.F9
