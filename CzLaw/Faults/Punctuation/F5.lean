import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2006_182.S0
import CzLaw.Acts.A2006_182.S1
import CzLaw.Acts.A2006_262.S0

namespace CzLaw.Faults.Punctuation.F5
open CzLaw

noncomputable def f_7432d3f2a1e7 : Fault :=
  { id := "f_7432d3f2a1e7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s103, "1", some 0⟩
    words := "(1) Insolvenční návrh musí kromě obecných náležitostí podání 20 ) obsahovat označení insolvenčního navrhovatele a označení dlužníka, kterého se týká, popřípadě označení jejich zást"
    evidence := .compilerNote "unbalanced parentheses in § 103 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 103 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_219f8a5f7d6c : Fault :=
  { id := "f_219f8a5f7d6c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s104, "3", some 6⟩
    words := "(3) V seznamu závazků je dlužník povinen jako své věřitele označit všechny osoby, o kterých je mu známo, že vůči němu mají pohledávky nebo jiná majetková práva, nebo které vůči něm"
    evidence := .compilerNote "unbalanced parentheses in § 104 odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 104 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_9742082c3b98 : Fault :=
  { id := "f_9742082c3b98"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s105, "1", some 0⟩
    words := "(1) Podá-li insolvenční návrh věřitel, je povinen doložit, že má proti dlužníkovi splatnou pohledávku, a k návrhu připojit její přihlášku; je-li dlužníkem právnická osoba, je insol"
    evidence := .compilerNote "unbalanced parentheses in § 105 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 105 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_5790d286ccba : Fault :=
  { id := "f_5790d286ccba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s111, "2", some 1⟩
    words := "(2) Omezení podle odstavce 1 se netýká úkonů nutných ke splnění povinností stanovených zvláštními právními předpisy 22 ) , k provozování podniku v rámci obvyklého hospodaření, k od"
    evidence := .compilerNote "unbalanced parentheses in § 111 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 111 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_e608bf13927c : Fault :=
  { id := "f_e608bf13927c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s112, "3", some 2⟩
    words := "(3) Povinností předběžného správce je provést opatření ke zjištění dlužníkova majetku a k jeho zajištění, jakož i k přezkoumání dlužníkova účetnictví nebo evidence vedené podle zvláštního právního předpisu 13 ) ."
    evidence := .parens (chars! "(3) Povinností předběžného správce je provést opatření ke zjištění dlužníkova majetku a k jeho zajištění, jakož i k přezkoumání dlužníkova účetnictví nebo evidence vedené podle zvláštního právního předpisu 13 ) .")
    note := "Unbalanced parentheses in § 112 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_f528434c2357 : Fault :=
  { id := "f_f528434c2357"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s116, "1", some 0⟩
    words := "(1) Návrh na moratorium musí kromě obecných náležitostí podání 18 ) obsahovat všechny skutečnosti, které odůvodňují jeho vyhlášení."
    evidence := .parens (chars! "(1) Návrh na moratorium musí kromě obecných náležitostí podání 18 ) obsahovat všechny skutečnosti, které odůvodňují jeho vyhlášení.")
    note := "Unbalanced parentheses in § 116 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_5e6a498f7071 : Fault :=
  { id := "f_5e6a498f7071"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s140a, "3", some 2⟩
    words := "(3) Přerušení řízení působí na účastníky řízení, kteří v řízení vystupují na téže straně jako dlužník, jen jde-li o nerozlučné společenství 37 ) nebo o vedlejší účastenství 38 ) ."
    evidence := .parens (chars! "(3) Přerušení řízení působí na účastníky řízení, kteří v řízení vystupují na téže straně jako dlužník, jen jde-li o nerozlučné společenství 37 ) nebo o vedlejší účastenství 38 ) .")
    note := "Unbalanced parentheses in § 140a odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_88601728f804 : Fault :=
  { id := "f_88601728f804"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s140d, "2/c", some 4⟩
    words := "c) řízení o dlužných mzdových nárocích zaměstnanců dlužníka podle zvláštního právního předpisu 39 ) ,"
    evidence := .parens (chars! "c) řízení o dlužných mzdových nárocích zaměstnanců dlužníka podle zvláštního právního předpisu 39 ) ,")
    note := "Unbalanced parentheses in § 140d odst. 2 písm. c) zákona č. 182/2006 Sb." }

noncomputable def f_74f7cd1cccab : Fault :=
  { id := "f_74f7cd1cccab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s140d, "2/d", some 5⟩
    words := "d) řízení o pojistném na sociální zabezpečení a příspěvku na státní politiku zaměstnanosti 40 ) ."
    evidence := .parens (chars! "d) řízení o pojistném na sociální zabezpečení a příspěvku na státní politiku zaměstnanosti 40 ) .")
    note := "Unbalanced parentheses in § 140d odst. 2 písm. d) zákona č. 182/2006 Sb." }

noncomputable def f_2f13b990973d : Fault :=
  { id := "f_2f13b990973d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s147, "6", some 5⟩
    words := "(6) Je-li zřejmé, že určité osobě vznikla zahájením insolvenčního řízení a opatřeními přijatými v jeho průběhu vinou insolvenčního navrhovatele škoda nebo jiná újma, může insolvenč"
    evidence := .compilerNote "unbalanced parentheses in § 147 odst. 6 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 147 odst. 6 zákona č. 182/2006 Sb." }

noncomputable def f_3228ddc5f73e : Fault :=
  { id := "f_3228ddc5f73e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s154, "1", some 0⟩
    words := "(1) Odměna znalce ustanoveného insolvenčním soudem podle § 153 se řídí předpisy, které obecně upravují odměňování znalce při úkonech mimo soudní řízení 23 ) ."
    evidence := .parens (chars! "(1) Odměna znalce ustanoveného insolvenčním soudem podle § 153 se řídí předpisy, které obecně upravují odměňování znalce při úkonech mimo soudní řízení 23 ) .")
    note := "Unbalanced parentheses in § 154 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_78bdecb559d3 : Fault :=
  { id := "f_78bdecb559d3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s160, "1", some 0⟩
    words := "(1) Incidenční spor se projedná a rozhodne na návrh oprávněné osoby, podaný v rámci insolvenčního řízení u insolvenčního soudu ; tento návrh má povahu žaloby 24 ) ."
    evidence := .parens (chars! "(1) Incidenční spor se projedná a rozhodne na návrh oprávněné osoby, podaný v rámci insolvenčního řízení u insolvenčního soudu ; tento návrh má povahu žaloby 24 ) .")
    note := "Unbalanced parentheses in § 160 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_43b94339edf4 : Fault :=
  { id := "f_43b94339edf4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s160, "4", some 3⟩
    words := "(4) Žalobu podanou podle odstavce 1 opožděně nebo osobou, která k tomu nebyla oprávněna, insolvenční soud odmítne. Stejně postupuje, má-li žaloba nedostatky, které se nepodařilo odstranit a které mu brání v řízení o ní pokračovat 25 ) ."
    evidence := .parens (chars! "(4) Žalobu podanou podle odstavce 1 opožděně nebo osobou, která k tomu nebyla oprávněna, insolvenční soud odmítne. Stejně postupuje, má-li žaloba nedostatky, které se nepodařilo odstranit a které mu brání v řízení o ní pokračovat 25 ) .")
    note := "Unbalanced parentheses in § 160 odst. 4 zákona č. 182/2006 Sb." }

noncomputable def f_674725ff28ad : Fault :=
  { id := "f_674725ff28ad"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s17, "", none⟩
    words := "§ 17 Vstup do řízení 7 ) a záměna účastníka řízení 8 ) nejsou v insolvenčním řízení přípustné."
    evidence := .parens (chars! "§ 17 Vstup do řízení 7 ) a záměna účastníka řízení 8 ) nejsou v insolvenčním řízení přípustné.")
    note := "Unbalanced parentheses in § 17 zákona č. 182/2006 Sb." }

noncomputable def f_a51ad27e123e : Fault :=
  { id := "f_a51ad27e123e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s172, "2", some 1⟩
    words := "(2) Podřízenou pohledávkou je pohledávka, která má být podle smlouvy uspokojena až po uspokojení jiné pohledávky případně ostatních pohledávek dlužníka, zejména je-li vydáno rozhod"
    evidence := .compilerNote "unbalanced parentheses in § 172 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 172 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_7821ca15b65a : Fault :=
  { id := "f_7821ca15b65a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s174, "2", some 1⟩
    words := "(2) Přihláška pohledávky musí kromě obecných náležitostí podání 20 ) obsahovat důvod vzniku a výši přihlašované pohledávky. Důvodem vzniku přihlašované pohledávky se rozumí uvedení skutečností, na nichž se pohledávka zakládá."
    evidence := .parens (chars! "(2) Přihláška pohledávky musí kromě obecných náležitostí podání 20 ) obsahovat důvod vzniku a výši přihlašované pohledávky. Důvodem vzniku přihlašované pohledávky se rozumí uvedení skutečností, na nichž se pohledávka zakládá.")
    note := "Unbalanced parentheses in § 174 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_48c36c19c2ab : Fault :=
  { id := "f_48c36c19c2ab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s177, "3", some 2⟩
    words := "(3) Věřitel nemá povinnost podle odstavce 2 , jestliže se na obchod podle zvláštního zákona 67 ) , z něhož pohledávka věřitele vznikla, uzavřený mezi povinnou osobou podle zvláštní"
    evidence := .compilerNote "unbalanced parentheses in § 177 odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 177 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_0aa6cbc2ecbd : Fault :=
  { id := "f_0aa6cbc2ecbd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s18, "1", some 0⟩
    words := "(1) Nastane-li v průběhu insolvenčního řízení skutečnost, se kterou právní předpisy spojují převod nebo přechod přihlášené pohledávky z původního věřitele na nabyvatele pohledávky,"
    evidence := .compilerNote "unbalanced parentheses in § 18 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 18 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_8bf727ee2f91 : Fault :=
  { id := "f_8bf727ee2f91"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s183, "2", some 1⟩
    words := "(2) Přihláškou pohledávky není dotčeno ani právo věřitele domáhat se uspokojení pohledávky po kterékoli z osob odpovídajících mu společně a nerozdílně s dlužníkem; o právu věřitele požadovat plnění od dlužníkova ručitele, včetně bankovní záruky a zvláštních případů ručení 27 ) , to platí obdobně."
    evidence := .parens (chars! "(2) Přihláškou pohledávky není dotčeno ani právo věřitele domáhat se uspokojení pohledávky po kterékoli z osob odpovídajících mu společně a nerozdílně s dlužníkem; o právu věřitele požadovat plnění od dlužníkova ručitele, včetně bankovní záruky a zvláštních případů ručení 27 ) , to platí obdobně.")
    note := "Unbalanced parentheses in § 183 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_0077d1904e08 : Fault :=
  { id := "f_0077d1904e08"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s188, "1", some 0⟩
    words := "(1) Insolvenční správce přezkoumá podané přihlášky pohledávek zejména podle přiložených dokladů a podle účetnictví dlužníka nebo jeho evidence vedené podle zvláštního právního před"
    evidence := .compilerNote "unbalanced parentheses in § 188 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 188 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_ad750659e1aa : Fault :=
  { id := "f_ad750659e1aa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s203, "2", some 1⟩
    words := "(2) Neuplatní-li dlužníkův zaměstnanec pracovněprávní pohledávku uvedenou v § 169 odst. 1 písm. a) v jiné výši, pokládá se jeho pohledávka za uplatněnou ve výši vyplývající z účetnictví dlužníka nebo z evidence vedené podle zvláštního právního předpisu 13 ) ."
    evidence := .parens (chars! "(2) Neuplatní-li dlužníkův zaměstnanec pracovněprávní pohledávku uvedenou v § 169 odst. 1 písm. a) v jiné výši, pokládá se jeho pohledávka za uplatněnou ve výši vyplývající z účetnictví dlužníka nebo z evidence vedené podle zvláštního právního předpisu 13 ) .")
    note := "Unbalanced parentheses in § 203 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_74fc1734cb4f : Fault :=
  { id := "f_74fc1734cb4f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s207, "1", some 0⟩
    words := "(1) Nestanoví-li tento zákon jinak, do majetkové podstaty nepatří majetek, který nelze postihnout výkonem rozhodnutí nebo exekucí 28 ) ; věci sloužící k podnikání dlužníka však z majetkové podstaty vyloučeny nejsou."
    evidence := .parens (chars! "(1) Nestanoví-li tento zákon jinak, do majetkové podstaty nepatří majetek, který nelze postihnout výkonem rozhodnutí nebo exekucí 28 ) ; věci sloužící k podnikání dlužníka však z majetkové podstaty vyloučeny nejsou.")
    note := "Unbalanced parentheses in § 207 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_c4c9c8087dc0 : Fault :=
  { id := "f_c4c9c8087dc0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s207, "2", some 1⟩
    words := "(2) Příjmy dlužníka náleží do majetkové podstaty ve stejném rozsahu, v jakém z nich mohou být při výkonu rozhodnutí nebo při exekuci uspokojeny přednostní pohledávky 29 ) ."
    evidence := .parens (chars! "(2) Příjmy dlužníka náleží do majetkové podstaty ve stejném rozsahu, v jakém z nich mohou být při výkonu rozhodnutí nebo při exekuci uspokojeny přednostní pohledávky 29 ) .")
    note := "Unbalanced parentheses in § 207 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_d8bfce6beaf5 : Fault :=
  { id := "f_d8bfce6beaf5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s208, "", none⟩
    words := "§ 208 Nestanoví-li tento zákon jinak, do majetkové podstaty nepatří též majetek, se kterým lze podle zvláštního právního předpisu naložit pouze způsobem, k němuž byl určen, zejména"
    evidence := .compilerNote "unbalanced parentheses in § 208 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 208 zákona č. 182/2006 Sb." }

noncomputable def f_96d4149fdabe : Fault :=
  { id := "f_96d4149fdabe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s21, "2", some 1⟩
    words := "(2) Náležitosti seznamu insolvenčních správců , údaje do něj zapisované, jeho členění, vedení a podmínky zápisu do něj a vznik práva vykonávat činnost insolvenčního správce a hostujícího insolvenčního správce upravuje zvláštní právní předpis 9a ) ."
    evidence := .parens (chars! "(2) Náležitosti seznamu insolvenčních správců , údaje do něj zapisované, jeho členění, vedení a podmínky zápisu do něj a vznik práva vykonávat činnost insolvenčního správce a hostujícího insolvenčního správce upravuje zvláštní právní předpis 9a ) .")
    note := "Unbalanced parentheses in § 21 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_55c07856edbe : Fault :=
  { id := "f_55c07856edbe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s218, "2", some 1⟩
    words := "(2) Podnik 32 ) nebo jiná hromadná věc a soubory věcí se zapisují jedinou položkou, ze které však musí být zřejmé, co všechno do podniku nebo souboru věcí náleží v den zápisu do soupisu podstaty."
    evidence := .parens (chars! "(2) Podnik 32 ) nebo jiná hromadná věc a soubory věcí se zapisují jedinou položkou, ze které však musí být zřejmé, co všechno do podniku nebo souboru věcí náleží v den zápisu do soupisu podstaty.")
    note := "Unbalanced parentheses in § 218 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_80adcfabc04f : Fault :=
  { id := "f_80adcfabc04f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s219, "1", some 0⟩
    words := "(1) Součástí soupisu je i ocenění provedené insolvenčním správcem , který přitom vychází z údajů v účetnictví dlužníka nebo v evidenci vedené podle zvláštního právního předpisu 13 ) a z dalších dostupných informací. Ocenění se nepromítá do účetnictví dlužníka."
    evidence := .parens (chars! "(1) Součástí soupisu je i ocenění provedené insolvenčním správcem , který přitom vychází z údajů v účetnictví dlužníka nebo v evidenci vedené podle zvláštního právního předpisu 13 ) a z dalších dostupných informací. Ocenění se nepromítá do účetnictví dlužníka.")
    note := "Unbalanced parentheses in § 219 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_f63778b00b99 : Fault :=
  { id := "f_f63778b00b99"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s224, "4", some 3⟩
    words := "(4) Je-li do soupisu zapsána kulturní památka 33 ) , sbírka muzejní povahy nebo předmět kulturní hodnoty, vyrozumí o tom insolvenční správce neprodleně Ministerstvo kultury."
    evidence := .parens (chars! "(4) Je-li do soupisu zapsána kulturní památka 33 ) , sbírka muzejní povahy nebo předmět kulturní hodnoty, vyrozumí o tom insolvenční správce neprodleně Ministerstvo kultury.")
    note := "Unbalanced parentheses in § 224 odst. 4 zákona č. 182/2006 Sb." }

noncomputable def f_a4a3245687df : Fault :=
  { id := "f_a4a3245687df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s226, "2", some 1⟩
    words := "(2) V návrhu podle odstavce 1 musí dlužník kromě obecných náležitostí podání 20 ) označit věc, právo, pohledávku nebo jinou majetkovou hodnotu, o jejíž vynětí ze soupisu žádá, a uv"
    evidence := .compilerNote "unbalanced parentheses in § 226 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 226 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_0122efe75529 : Fault :=
  { id := "f_0122efe75529"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s228, "c", some 2⟩
    words := "c) výkon práv a povinností společníka jiné obchodní společnosti spojených s obchodním podílem dlužníka zahrnutým do majetkové podstaty , včetně práva hlasovat na valné hromadě obchodní společnosti 34 ) ,"
    evidence := .parens (chars! "c) výkon práv a povinností společníka jiné obchodní společnosti spojených s obchodním podílem dlužníka zahrnutým do majetkové podstaty , včetně práva hlasovat na valné hromadě obchodní společnosti 34 ) ,")
    note := "Unbalanced parentheses in § 228 písm. c) zákona č. 182/2006 Sb." }

noncomputable def f_ff9bd3aef4d1 : Fault :=
  { id := "f_ff9bd3aef4d1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s24, "2", some 1⟩
    words := "(2) Veřejná obchodní společnost, která je ustanovena insolvenčním správcem , oznámí insolvenčnímu soudu neprodleně, kdo z jejích společníků, prostřednictvím kterých vykonává činnost insolvenčního správce 60 ) , bude jejím jménem funkci insolvenčního správce vykonávat; odstavec 1 platí pro tohoto společníka obdobně."
    evidence := .parens (chars! "(2) Veřejná obchodní společnost, která je ustanovena insolvenčním správcem , oznámí insolvenčnímu soudu neprodleně, kdo z jejích společníků, prostřednictvím kterých vykonává činnost insolvenčního správce 60 ) , bude jejím jménem funkci insolvenčního správce vykonávat; odstavec 1 platí pro tohoto společníka obdobně.")
    note := "Unbalanced parentheses in § 24 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_16396721f456 : Fault :=
  { id := "f_16396721f456"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s240, "2", some 1⟩
    words := "(2) Právním úkonem bez přiměřeného protiplnění se rozumí pouze právní úkon, který dlužník učinil v době, kdy byl v úpadku, nebo právní úkon, který vedl k dlužníkovu úpadku. Má se z"
    evidence := .compilerNote "unbalanced parentheses in § 240 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 240 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_46af98457ded : Fault :=
  { id := "f_46af98457ded"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s241, "2", some 1⟩
    words := "(2) Zvýhodňujícím právním úkonem se rozumí pouze právní úkon, který dlužník učinil v době, kdy byl v úpadku, nebo právní úkon, který vedl k dlužníkovu úpadku. Má se za to, že zvýho"
    evidence := .compilerNote "unbalanced parentheses in § 241 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 241 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_f69cfe72ae07 : Fault :=
  { id := "f_f69cfe72ae07"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s242, "2", some 1⟩
    words := "(2) Má se za to, že u úmyslně zkracujícího právního úkonu učiněného ve prospěch osoby dlužníku blízké nebo osoby, která tvoří s dlužníkem koncern 21 ) , byl dlužníkův úmysl této osobě znám."
    evidence := .parens (chars! "(2) Má se za to, že u úmyslně zkracujícího právního úkonu učiněného ve prospěch osoby dlužníku blízké nebo osoby, která tvoří s dlužníkem koncern 21 ) , byl dlužníkův úmysl této osobě znám.")
    note := "Unbalanced parentheses in § 242 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_8bfd55ce6a43 : Fault :=
  { id := "f_8bfd55ce6a43"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s243, "", none⟩
    words := "§ 243 Jestliže dlužníkův věřitel dosáhl na základě své odpůrčí žaloby 4 ) rozhodnutí o neúčinnosti právního úkonu, které nabylo právní moci před právní mocí rozhodnutí o úpadku, mů"
    evidence := .compilerNote "unbalanced parentheses in § 243 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 243 zákona č. 182/2006 Sb." }

noncomputable def f_6c7021dc2e7e : Fault :=
  { id := "f_6c7021dc2e7e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s25, "2/a", some 2⟩
    words := "a) pro obvod krajského soudu, který je insolvenčním soudem dlužníka, je-li v době určení podán návrh na prohlášení konkursu nebo není-li v době určení podán návrh na jiný způsob řešení úpadku a není-li dlužník osobou podle § 3 odst. 2 zákona o insolvenčních správcích 9a ) ,"
    evidence := .parens (chars! "a) pro obvod krajského soudu, který je insolvenčním soudem dlužníka, je-li v době určení podán návrh na prohlášení konkursu nebo není-li v době určení podán návrh na jiný způsob řešení úpadku a není-li dlužník osobou podle § 3 odst. 2 zákona o insolvenčních správcích 9a ) ,")
    note := "Unbalanced parentheses in § 25 odst. 2 písm. a) zákona č. 182/2006 Sb." }

noncomputable def f_b82e5a978fc3 : Fault :=
  { id := "f_b82e5a978fc3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s25, "3", some 4⟩
    words := "(3) Je-li v době určení podán návrh na povolení reorganizace nebo je-li dlužník osobou podle § 3 odst. 2 zákona o insolvenčních správcích 9a ) bez ohledu na způsob řešení úpadku, u"
    evidence := .compilerNote "unbalanced parentheses in § 25 odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 25 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_18602008004f : Fault :=
  { id := "f_18602008004f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s261, "1", some 0⟩
    words := "(1) Prohlášením konkursu nekončí provoz dlužníkova podniku, nestanoví-li zvláštní právní předpis jinak 35 ) ."
    evidence := .parens (chars! "(1) Prohlášením konkursu nekončí provoz dlužníkova podniku, nestanoví-li zvláštní právní předpis jinak 35 ) .")
    note := "Unbalanced parentheses in § 261 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_303fa7661e3c : Fault :=
  { id := "f_303fa7661e3c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s262, "", none⟩
    words := "§ 262 Zvláštní právní předpisy stanoví další účinky prohlášení konkursu v souvislosti s předmětem jejich úpravy 36 ) ."
    evidence := .parens (chars! "§ 262 Zvláštní právní předpisy stanoví další účinky prohlášení konkursu v souvislosti s předmětem jejich úpravy 36 ) .")
    note := "Unbalanced parentheses in § 262 zákona č. 182/2006 Sb." }

noncomputable def f_5048820c8f88 : Fault :=
  { id := "f_5048820c8f88"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s263, "3", some 2⟩
    words := "(3) Přerušení řízení působí na účastníky řízení, kteří v řízení vystupují na téže straně jako dlužník, jen jde-li o nerozlučné společenství 37 ) nebo o vedlejší účastenství 38 ) ."
    evidence := .parens (chars! "(3) Přerušení řízení působí na účastníky řízení, kteří v řízení vystupují na téže straně jako dlužník, jen jde-li o nerozlučné společenství 37 ) nebo o vedlejší účastenství 38 ) .")
    note := "Unbalanced parentheses in § 263 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_38f5a2191252 : Fault :=
  { id := "f_38f5a2191252"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s277, "3", some 2⟩
    words := "(3) Jde-li o dlužníka, který vede účetnictví nebo evidenci podle zvláštního právního předpisu 13 ) , sestaví insolvenční správce ke dni předcházejícímu dni, kterým nastanou účinky prohlášení konkursu, mezitímní účetní závěrku nebo přehled o příjmech, výdajích, majetku a závazcích."
    evidence := .parens (chars! "(3) Jde-li o dlužníka, který vede účetnictví nebo evidenci podle zvláštního právního předpisu 13 ) , sestaví insolvenční správce ke dni předcházejícímu dni, kterým nastanou účinky prohlášení konkursu, mezitímní účetní závěrku nebo přehled o příjmech, výdajích, majetku a závazcích.")
    note := "Unbalanced parentheses in § 277 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_cbad5650d0de : Fault :=
  { id := "f_cbad5650d0de"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s284, "1", some 0⟩
    words := "(1) K nemovitostem , které tvoří pozemní část veřejného přístavu 41 ) , má při jejich zpeněžení předkupní právo stát."
    evidence := .parens (chars! "(1) K nemovitostem , které tvoří pozemní část veřejného přístavu 41 ) , má při jejich zpeněžení předkupní právo stát.")
    note := "Unbalanced parentheses in § 284 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_823040086f82 : Fault :=
  { id := "f_823040086f82"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s286, "1/a", some 1⟩
    words := "a) veřejnou dražbou podle zvláštního právního předpisu 45 ) ,"
    evidence := .parens (chars! "a) veřejnou dražbou podle zvláštního právního předpisu 45 ) ,")
    note := "Unbalanced parentheses in § 286 odst. 1 písm. a) zákona č. 182/2006 Sb." }

noncomputable def f_37e3eef1e29d : Fault :=
  { id := "f_37e3eef1e29d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s287, "1", some 0⟩
    words := "(1) Zpeněžení veřejnou dražbou se provede podle ustanovení zvláštního právního předpisu 38 ) ."
    evidence := .parens (chars! "(1) Zpeněžení veřejnou dražbou se provede podle ustanovení zvláštního právního předpisu 38 ) .")
    note := "Unbalanced parentheses in § 287 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_d4f175aa4dc5 : Fault :=
  { id := "f_d4f175aa4dc5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s298, "8", some 7⟩
    words := "(8) V případě, že je zpeněžena jednotka v domě a osoba odpovědná za správu domu a pozemku 72 ) přihlásila do insolvenčního řízení pohledávku související se správou domu a pozemku v"
    evidence := .compilerNote "unbalanced parentheses in § 298 odst. 8 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 298 odst. 8 zákona č. 182/2006 Sb." }

noncomputable def f_441bf8f7a176 : Fault :=
  { id := "f_441bf8f7a176"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s31, "3", some 2⟩
    words := "(3) Insolvenčního správce , kterému zaniklo ze zákona právo vykonávat činnost insolvenčního správce nebo mu bylo právo pozastaveno podle zákona o insolvenčních správcích 9a ) , můž"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 31 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_d7cc5029f1a6 : Fault :=
  { id := "f_d7cc5029f1a6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s31, "4", some 3⟩
    words := "(4) Insolvenčního správce , kterému bylo zrušeno povolení nebo kterému zaniklo jeho právo dočasně nebo příležitostně vykonávat činnost insolvenčního správce na základě rozhodnutí m"
    evidence := .compilerNote "unbalanced parentheses in § 31 odst. 4 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 31 odst. 4 zákona č. 182/2006 Sb." }

noncomputable def f_699377291c14 : Fault :=
  { id := "f_699377291c14"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s313, "2", some 1⟩
    words := "(2) Insolvenční správce je povinen ke dni zrušení konkursu uzavřít účetní knihy, sestavit účetní závěrku, splnit povinnosti uložené daňovými předpisy a předat dlužníku potřebné úče"
    evidence := .compilerNote "unbalanced parentheses in § 313 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 313 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_8eacab1d8809 : Fault :=
  { id := "f_8eacab1d8809"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s314, "1/b", some 2⟩
    words := "b) nebyl zjištěn celkový obrat dlužníka podle zvláštního právního předpisu 46 ) za poslední účetní období předcházející prohlášení konkursu přesahující 2 000 000 Kč a dlužník nemá více než 50 věřitelů."
    evidence := .parens (chars! "b) nebyl zjištěn celkový obrat dlužníka podle zvláštního právního předpisu 46 ) za poslední účetní období předcházející prohlášení konkursu přesahující 2 000 000 Kč a dlužník nemá více než 50 věřitelů.")
    note := "Unbalanced parentheses in § 314 odst. 1 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_397b45e8847d : Fault :=
  { id := "f_397b45e8847d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s316, "4", some 3⟩
    words := "(4) Reorganizace je přípustná, jestliže celkový roční úhrn čistého obratu dlužníka podle zvláštního právního předpisu 46 ) za poslední účetní období předcházející insolvenčnímu náv"
    evidence := .compilerNote "unbalanced parentheses in § 316 odst. 4 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 316 odst. 4 zákona č. 182/2006 Sb." }

noncomputable def f_ddcfe72d9ce3 : Fault :=
  { id := "f_ddcfe72d9ce3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s319, "1", some 0⟩
    words := "(1) Návrh na povolení reorganizace , podaný dlužníkem, musí vedle obecných náležitostí podání 20 ) obsahovat"
    evidence := .parens (chars! "(1) Návrh na povolení reorganizace , podaný dlužníkem, musí vedle obecných náležitostí podání 20 ) obsahovat")
    note := "Unbalanced parentheses in § 319 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_c4fd7baabd6e : Fault :=
  { id := "f_c4fd7baabd6e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s319, "1/b", some 2⟩
    words := "b) dlužníkovi známé údaje o kapitálové struktuře a majetku osob, které dlužníka ovládají nebo které tvoří s dlužníkem koncern 21 ) , včetně údaje o tom, zda ohledně některé z těchto osob neprobíhá insolvenční řízení , anebo prohlášení, že není takových osob,"
    evidence := .parens (chars! "b) dlužníkovi známé údaje o kapitálové struktuře a majetku osob, které dlužníka ovládají nebo které tvoří s dlužníkem koncern 21 ) , včetně údaje o tom, zda ohledně některé z těchto osob neprobíhá insolvenční řízení , anebo prohlášení, že není takových osob,")
    note := "Unbalanced parentheses in § 319 odst. 1 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_57b20bea3a5e : Fault :=
  { id := "f_57b20bea3a5e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s319, "3", some 5⟩
    words := "(3) Návrh na povolení reorganizace podaný věřitelem musí kromě obecných náležitostí podání 20 ) obsahovat údaje uvedené v odstavci 1 písm. a) a c) . Ostatní údaje podle odstavce 1 uvede věřitel, jen pokud jsou mu známy."
    evidence := .parens (chars! "(3) Návrh na povolení reorganizace podaný věřitelem musí kromě obecných náležitostí podání 20 ) obsahovat údaje uvedené v odstavci 1 písm. a) a c) . Ostatní údaje podle odstavce 1 uvede věřitel, jen pokud jsou mu známy.")
    note := "Unbalanced parentheses in § 319 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_60424781e01d : Fault :=
  { id := "f_60424781e01d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s341, "1/d", some 4⟩
    words := "d) fúzí dlužníka - právnické osoby s jinou osobou nebo převodem jeho jmění na společníka se zachováním nebo změnou práv třetích osob, připouštějí-li to právní předpisy o hospodářské soutěži 47 ) ,"
    evidence := .parens (chars! "d) fúzí dlužníka - právnické osoby s jinou osobou nebo převodem jeho jmění na společníka se zachováním nebo změnou práv třetích osob, připouštějí-li to právní předpisy o hospodářské soutěži 47 ) ,")
    note := "Unbalanced parentheses in § 341 odst. 1 písm. d) zákona č. 182/2006 Sb." }

noncomputable def f_9c1730da0879 : Fault :=
  { id := "f_9c1730da0879"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s345, "1", some 0⟩
    words := "(1) O přijetí reorganizačního plánu mohou věřitelé hlasovat i mimo schůzi věřitelů, a to i před podáním návrhu na povolení reorganizace nebo i před podáním insolvenčního návrhu, je"
    evidence := .compilerNote "unbalanced parentheses in § 345 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 345 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_e29e89a72b84 : Fault :=
  { id := "f_e29e89a72b84"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s366, "2", some 3⟩
    words := "(2) Ustanovení tohoto zákona nemají vliv na závěrečné vyrovnání podle zákona upravujícího podnikání na kapitálovém trhu 50 ) , jestliže závěrečné vyrovnání bylo uzavřeno před zahájením insolvenčního řízení ."
    evidence := .parens (chars! "(2) Ustanovení tohoto zákona nemají vliv na závěrečné vyrovnání podle zákona upravujícího podnikání na kapitálovém trhu 50 ) , jestliže závěrečné vyrovnání bylo uzavřeno před zahájením insolvenčního řízení .")
    note := "Unbalanced parentheses in § 366 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_6a63a960da71 : Fault :=
  { id := "f_6a63a960da71"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s367, "1", some 0⟩
    words := "(1) Ustanovení tohoto dílu zapracovávají příslušné předpisy Evropských společenství 51 ) a použijí se na úpadek"
    evidence := .parens (chars! "(1) Ustanovení tohoto dílu zapracovávají příslušné předpisy Evropských společenství 51 ) a použijí se na úpadek")
    note := "Unbalanced parentheses in § 367 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_79b491228ba5 : Fault :=
  { id := "f_79b491228ba5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s367, "1/b", some 2⟩
    words := "b) zahraniční banky podnikající na území České republiky na základě jednotné licence podle zvláštního právního předpisu 52 ) ,"
    evidence := .parens (chars! "b) zahraniční banky podnikající na území České republiky na základě jednotné licence podle zvláštního právního předpisu 52 ) ,")
    note := "Unbalanced parentheses in § 367 odst. 1 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_800559469999 : Fault :=
  { id := "f_800559469999"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s367, "1/e", some 5⟩
    words := "e) zahraničního obchodníka s cennými papíry poskytujícího investiční služby na území České republiky na základě povolení podle zákona upravujícího podnikání na kapitálovém trhu 62 ) ,"
    evidence := .parens (chars! "e) zahraničního obchodníka s cennými papíry poskytujícího investiční služby na území České republiky na základě povolení podle zákona upravujícího podnikání na kapitálovém trhu 62 ) ,")
    note := "Unbalanced parentheses in § 367 odst. 1 písm. e) zákona č. 182/2006 Sb." }

noncomputable def f_2de6ea063132 : Fault :=
  { id := "f_2de6ea063132"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s370, "1", some 0⟩
    words := "(1) Insolvenční soud prostřednictvím orgánu dozoru nebo dohledu informuje o vydání rozhodnutí o úpadku a o prohlášení konkursu na majetek banky , spořitelního a úvěrního družstva, "
    evidence := .compilerNote "unbalanced parentheses in § 370 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 370 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_2e25d4e71259 : Fault :=
  { id := "f_2e25d4e71259"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s374, "1/a", some 1⟩
    words := "a) z té části vkladů fyzických osob, malých a středních podniků 63 ) , která přesahuje limit pojištění podle § 41e odst. 2 zákona o bankách ,"
    evidence := .parens (chars! "a) z té části vkladů fyzických osob, malých a středních podniků 63 ) , která přesahuje limit pojištění podle § 41e odst. 2 zákona o bankách ,")
    note := "Unbalanced parentheses in § 374 odst. 1 písm. a) zákona č. 182/2006 Sb." }

noncomputable def f_8c45c7590877 : Fault :=
  { id := "f_8c45c7590877"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s379, "1", some 0⟩
    words := "(1) Ustanovení tohoto dílu zapracovávají příslušné předpisy Evropských společenství 54 ) a použijí se na úpadek"
    evidence := .parens (chars! "(1) Ustanovení tohoto dílu zapracovávají příslušné předpisy Evropských společenství 54 ) a použijí se na úpadek")
    note := "Unbalanced parentheses in § 379 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_d8a8ce7b2a0b : Fault :=
  { id := "f_d8a8ce7b2a0b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s379, "1/b", some 2⟩
    words := "b) pobočky pojišťovny z třetího státu poté, co jí bylo odejmuto povolení podle zvláštního právního předpisu 55 ) ,"
    evidence := .parens (chars! "b) pobočky pojišťovny z třetího státu poté, co jí bylo odejmuto povolení podle zvláštního právního předpisu 55 ) ,")
    note := "Unbalanced parentheses in § 379 odst. 1 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_f2f251d16672 : Fault :=
  { id := "f_f2f251d16672"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s379, "1/c", some 3⟩
    words := "c) pobočky pojišťovny z jiného členského státu Evropské unie provozující pojišťovací činnost na území České republiky na základě práva zřizovat své pobočky v rozsahu, v jakém jí bylo uděleno povolení k provozování pojišťovací činnosti ve státě jejího sídla 56 ) ."
    evidence := .parens (chars! "c) pobočky pojišťovny z jiného členského státu Evropské unie provozující pojišťovací činnost na území České republiky na základě práva zřizovat své pobočky v rozsahu, v jakém jí bylo uděleno povolení k provozování pojišťovací činnosti ve státě jejího sídla 56 ) .")
    note := "Unbalanced parentheses in § 379 odst. 1 písm. c) zákona č. 182/2006 Sb." }

noncomputable def f_98249de94d85 : Fault :=
  { id := "f_98249de94d85"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s38, "1", some 0⟩
    words := "(1) Insolvenční správce má právo na odměnu a náhradu hotových výdajů. V případě konkursu se výše odměny určí z počtu přezkoumaných přihlášek pohledávek a z výtěžku zpeněžení určené"
    evidence := .compilerNote "unbalanced parentheses in § 38 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 38 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_048367768646 : Fault :=
  { id := "f_048367768646"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s380, "1", some 0⟩
    words := "(1) Insolvenční návrh ohledně osob uvedených v § 379 odst. 1 písm. a) a b) podává orgán dozoru, který uděluje povolení k provozování činnosti podle zvláštního právního předpisu 57 "
    evidence := .compilerNote "unbalanced parentheses in § 380 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 380 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_706bf0e53733 : Fault :=
  { id := "f_706bf0e53733"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s391, "1", some 0⟩
    words := "(1) Návrh na povolení oddlužení musí vedle obecných náležitostí podání 20 ) obsahovat"
    evidence := .parens (chars! "(1) Návrh na povolení oddlužení musí vedle obecných náležitostí podání 20 ) obsahovat")
    note := "Unbalanced parentheses in § 391 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_cf2a793a5c7f : Fault :=
  { id := "f_cf2a793a5c7f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s398, "3", some 2⟩
    words := "(3) Při oddlužení plněním splátkového kalendáře se zpeněžením majetkové podstaty je dlužník povinen vydat insolvenčnímu správci majetek náležející do majetkové podstaty ke zpeněžen"
    evidence := .compilerNote "unbalanced parentheses in § 398 odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 398 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_eadb71a51d71 : Fault :=
  { id := "f_eadb71a51d71"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s398b, "3", some 2⟩
    words := "(3) Zálohová splátka se určí z jedné dvanáctiny zjištěného zisku dlužníka za poslední zdaňovací období podle zvláštního zákona 73 ) předcházející podání návrhu na povolení oddlužen"
    evidence := .compilerNote "unbalanced parentheses in § 398b odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 398b odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_f167bc02c0dc : Fault :=
  { id := "f_f167bc02c0dc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s398b, "6", some 5⟩
    words := "(6) Dlužník je povinen vždy po uplynutí 12 kalendářních měsíců k patnáctému dni následujícího kalendářního měsíce předložit insolvenčnímu správci listiny osvědčující jeho reálně do"
    evidence := .compilerNote "unbalanced parentheses in § 398b odst. 6 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 398b odst. 6 zákona č. 182/2006 Sb." }

noncomputable def f_175762029644 : Fault :=
  { id := "f_175762029644"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s402, "1", some 0⟩
    words := "(1) Právo hlasovat o způsobu oddlužení mají pouze nezajištění věřitelé, kteří včas přihlásili svou pohledávku. Zajištění věřitelé nehlasují ani v rozsahu, ve kterém je podle znalec"
    evidence := .compilerNote "unbalanced parentheses in § 402 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 402 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_f95e96e6f7f4 : Fault :=
  { id := "f_f95e96e6f7f4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s41, "1", some 0⟩
    words := "(1) Insolvenční správce může pro udržení nebo obnovení provozu podniku, který je součástí majetkové podstaty , uzavřít za obvyklých obchodních podmínek smlouvy o úvěru a smlouvy obdobné, jakož i smlouvy na dodávky energií 11 ) a surovin, včetně smluv o zajištění splnění těchto smluv (dále jen „úvěrové financování“)."
    evidence := .parens (chars! "(1) Insolvenční správce může pro udržení nebo obnovení provozu podniku, který je součástí majetkové podstaty , uzavřít za obvyklých obchodních podmínek smlouvy o úvěru a smlouvy obdobné, jakož i smlouvy na dodávky energií 11 ) a surovin, včetně smluv o zajištění splnění těchto smluv (dále jen „úvěrové financování“).")
    note := "Unbalanced parentheses in § 41 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_8233839fef74 : Fault :=
  { id := "f_8233839fef74"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s418c, "3", some 7⟩
    words := "(3) Za účelem doložení bezúhonnosti osoby podle § 418b písm. b) si ministerstvo vyžádá podle zvláštního právního předpisu 68 ) výpis z evidence Rejstříku trestů. Žádost o vydání vý"
    evidence := .compilerNote "unbalanced parentheses in § 418c odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 418c odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_a635196afa46 : Fault :=
  { id := "f_a635196afa46"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s418c, "6", some 14⟩
    words := "(6) Ministerstvo si opatří podle zvláštního právního předpisu 69 ) úředně ověřený elektronický opis zakladatelského právního jednání uloženého do sbírky listin podle zvláštního prá"
    evidence := .compilerNote "unbalanced parentheses in § 418c odst. 6 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 418c odst. 6 zákona č. 182/2006 Sb." }

noncomputable def f_ade7b68be39f : Fault :=
  { id := "f_ade7b68be39f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s425, "3", some 2⟩
    words := "(3) Při uchovávání znepřístupněných údajů se postupuje podle zvláštního právního předpisu 58 ) ."
    evidence := .parens (chars! "(3) Při uchovávání znepřístupněných údajů se postupuje podle zvláštního právního předpisu 58 ) .")
    note := "Unbalanced parentheses in § 425 odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_69d13de16920 : Fault :=
  { id := "f_69d13de16920"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s426, "1", some 0⟩
    words := "(1) Insolvenční řízení s evropským mezinárodním prvkem a jeho účinky se řídí přímo použitelným předpisem práva Evropské unie 59 ) a ustanoveními právního řádu toho členského státu Evropské unie, na něž přímo použitelný předpis práva Evropské unie odkazuje."
    evidence := .parens (chars! "(1) Insolvenční řízení s evropským mezinárodním prvkem a jeho účinky se řídí přímo použitelným předpisem práva Evropské unie 59 ) a ustanoveními právního řádu toho členského státu Evropské unie, na něž přímo použitelný předpis práva Evropské unie odkazuje.")
    note := "Unbalanced parentheses in § 426 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_146fa76e1b61 : Fault :=
  { id := "f_146fa76e1b61"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s426, "2", some 1⟩
    words := "(2) Evropským mezinárodním prvkem se rozumí v souladu s přímo použitelným právním předpisem Evropské unie 59 ) zejména skutečnost, že hlavní zájmy dlužníka jsou soustředěny v někte"
    evidence := .compilerNote "unbalanced parentheses in § 426 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 426 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_2d1e3968757d : Fault :=
  { id := "f_2d1e3968757d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s427, "1", some 0⟩
    words := "(1) V insolvenčním řízení s evropským mezinárodním prvkem musí rozhodnutí o úpadku obsahovat výrok o mezinárodní příslušnosti insolvenčního soudu podle přímo použitelného právního předpisu Evropské unie 59 ) spolu s odkazem na ustanovení, jímž je jeho mezinárodní příslušnost založena."
    evidence := .parens (chars! "(1) V insolvenčním řízení s evropským mezinárodním prvkem musí rozhodnutí o úpadku obsahovat výrok o mezinárodní příslušnosti insolvenčního soudu podle přímo použitelného právního předpisu Evropské unie 59 ) spolu s odkazem na ustanovení, jímž je jeho mezinárodní příslušnost založena.")
    note := "Unbalanced parentheses in § 427 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_da8ff54e57dc : Fault :=
  { id := "f_da8ff54e57dc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s429, "1", some 0⟩
    words := "(1) Rozhodnutí o zahájení insolvenčního řízení a rozhodnutí o ustanovení insolvenčního správce vydané v členském státě Evropské unie podle přímo použitelného předpisu práva Evropsk"
    evidence := .compilerNote "unbalanced parentheses in § 429 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 429 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_af3627468043 : Fault :=
  { id := "f_af3627468043"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s430, "2", some 1⟩
    words := "(2) Povinnost vyrozumět známé věřitele podle odstavce 1 splní insolvenční soud tím, že jim zvlášť doručí rozhodnutí, kterým se oznamuje zahájení insolvenčního řízení , rozhodnutí o"
    evidence := .compilerNote "unbalanced parentheses in § 430 odst. 2 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 430 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_181dfce9235c : Fault :=
  { id := "f_181dfce9235c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s430a, "1", some 0⟩
    words := "(1) Učinil-li insolvenční správce v hlavním insolvenčním řízení jednostranný příslib podle přímo použitelného právního předpisu Evropské unie 59 ) , vyrozumí místní věřitele v jiném členském státu Evropské unie, jichž se jednostranný příslib týká, o konečné zprávě nebo o zprávě o reorganizačním plánu."
    evidence := .parens (chars! "(1) Učinil-li insolvenční správce v hlavním insolvenčním řízení jednostranný příslib podle přímo použitelného právního předpisu Evropské unie 59 ) , vyrozumí místní věřitele v jiném členském státu Evropské unie, jichž se jednostranný příslib týká, o konečné zprávě nebo o zprávě o reorganizačním plánu.")
    note := "Unbalanced parentheses in § 430a odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_0aaa74f49197 : Fault :=
  { id := "f_0aaa74f49197"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s430a, "2", some 1⟩
    words := "(2) Místní věřitelé v jiném členském státu Evropské unie mohou proti konečné zprávě podat námitky do 15 dnů od jejího zveřejnění v insolvenčním rejstříku z důvodů podle přímo použitelného právního předpisu Evropské unie 59 ) ."
    evidence := .parens (chars! "(2) Místní věřitelé v jiném členském státu Evropské unie mohou proti konečné zprávě podat námitky do 15 dnů od jejího zveřejnění v insolvenčním rejstříku z důvodů podle přímo použitelného právního předpisu Evropské unie 59 ) .")
    note := "Unbalanced parentheses in § 430a odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_dc0c095b6ae0 : Fault :=
  { id := "f_dc0c095b6ae0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s430a, "4", some 3⟩
    words := "(4) V případech podle odstavce 1 mohou místní věřitelé v jiném členském státu Evropské unie u insolvenčního soudu podat odvolání proti rozhodnutí o schválení reorganizačního plánu z důvodů podle přímo použitelného právního předpisu Evropské unie 59 ) ."
    evidence := .parens (chars! "(4) V případech podle odstavce 1 mohou místní věřitelé v jiném členském státu Evropské unie u insolvenčního soudu podat odvolání proti rozhodnutí o schválení reorganizačního plánu z důvodů podle přímo použitelného právního předpisu Evropské unie 59 ) .")
    note := "Unbalanced parentheses in § 430a odst. 4 zákona č. 182/2006 Sb." }

noncomputable def f_d23a662ab96b : Fault :=
  { id := "f_d23a662ab96b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s49, "2", some 1⟩
    words := "(2) Náleží-li pohledávka více osobám, musí se dohodnout, kdo bude vykonávat práva s ní spojená. Nedohodnou-li se, vykonávají tato práva jen ohledně svého dílu pohledávky; pro tyto účely platí, že každé z těchto osob náleží stejný díl pohledávky. Ustanovení občanského zákoníku 12 ) o spoluvlastnictví se použijí obdobně."
    evidence := .parens (chars! "(2) Náleží-li pohledávka více osobám, musí se dohodnout, kdo bude vykonávat práva s ní spojená. Nedohodnou-li se, vykonávají tato práva jen ohledně svého dílu pohledávky; pro tyto účely platí, že každé z těchto osob náleží stejný díl pohledávky. Ustanovení občanského zákoníku 12 ) o spoluvlastnictví se použijí obdobně.")
    note := "Unbalanced parentheses in § 49 odst. 2 zákona č. 182/2006 Sb." }

noncomputable def f_427ac756f22a : Fault :=
  { id := "f_427ac756f22a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s58, "2/e", some 6⟩
    words := "e) může nahlížet do dlužníkova účetnictví nebo evidence vedené podle zvláštního právního předpisu 13 ) ,"
    evidence := .parens (chars! "e) může nahlížet do dlužníkova účetnictví nebo evidence vedené podle zvláštního právního předpisu 13 ) ,")
    note := "Unbalanced parentheses in § 58 odst. 2 písm. e) zákona č. 182/2006 Sb." }

noncomputable def f_fbb5c22ffeda : Fault :=
  { id := "f_fbb5c22ffeda"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s6, "1/b", some 2⟩
    words := "b) územní samosprávný celek 2 ) ,"
    evidence := .parens (chars! "b) územní samosprávný celek 2 ) ,")
    note := "Unbalanced parentheses in § 6 odst. 1 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_5e2f4b5d7751 : Fault :=
  { id := "f_5e2f4b5d7751"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s6, "1/h", some 8⟩
    words := "h) právnickou osobu, jestliže stát nebo vyšší územní samosprávný celek 2 ) před zahájením insolvenčního řízení převzal všechny její dluhy nebo se za ně zaručil."
    evidence := .parens (chars! "h) právnickou osobu, jestliže stát nebo vyšší územní samosprávný celek 2 ) před zahájením insolvenčního řízení převzal všechny její dluhy nebo se za ně zaručil.")
    note := "Unbalanced parentheses in § 6 odst. 1 písm. h) zákona č. 182/2006 Sb." }

noncomputable def f_dc10d47af239 : Fault :=
  { id := "f_dc10d47af239"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s6, "2/b", some 11⟩
    words := "b) zdravotní pojišťovnu zřízenou podle zvláštního právního předpisu 3 ) , po dobu, po kterou je nositelem povolení k provádění veřejného zdravotního pojištění,"
    evidence := .parens (chars! "b) zdravotní pojišťovnu zřízenou podle zvláštního právního předpisu 3 ) , po dobu, po kterou je nositelem povolení k provádění veřejného zdravotního pojištění,")
    note := "Unbalanced parentheses in § 6 odst. 2 písm. b) zákona č. 182/2006 Sb." }

noncomputable def f_d5b6ad9f23d3 : Fault :=
  { id := "f_d5b6ad9f23d3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s7, "", none⟩
    words := "§ 7 Použití občanského soudního řádu a zákona o zvláštních řízeních soudních Nestanoví-li tento zákon jinak nebo není-li takový postup v rozporu se zásadami, na kterých spočívá ins"
    evidence := .compilerNote "unbalanced parentheses in § 7 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 7 zákona č. 182/2006 Sb." }

noncomputable def f_c1aff8ece4dd : Fault :=
  { id := "f_c1aff8ece4dd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s77, "1", some 0⟩
    words := "(1) Písemnost určenou insolvenčnímu správci doručuje insolvenční soud do datové schránky insolvenčního správce . 16a ) Není-li možné doručit písemnost tímto způsobem, předá insolve"
    evidence := .compilerNote "unbalanced parentheses in § 77 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 77 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_c104b2933ddc : Fault :=
  { id := "f_c104b2933ddc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s78, "1", some 0⟩
    words := "(1) Je-li insolvenčním správcem fyzická osoba, které se podle občanského soudního řádu písemnosti vzhledem k jejímu postavení doručují jinak než ostatním fyzickým osobám, a není-li"
    evidence := .compilerNote "unbalanced parentheses in § 78 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 78 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_ac456de8d951 : Fault :=
  { id := "f_ac456de8d951"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s79, "1", some 0⟩
    words := "(1) Písemnost určenou věřitelskému výboru insolvenční soud doručuje do datové schránky jeho předsedy 16a ) . Není-li možné doručit písemnost tímto způsobem, předá písemnost doručujícímu orgánu k doručení na adresu pro doručování jeho předsedy."
    evidence := .parens (chars! "(1) Písemnost určenou věřitelskému výboru insolvenční soud doručuje do datové schránky jeho předsedy 16a ) . Není-li možné doručit písemnost tímto způsobem, předá písemnost doručujícímu orgánu k doručení na adresu pro doručování jeho předsedy.")
    note := "Unbalanced parentheses in § 79 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_84902d79ada5 : Fault :=
  { id := "f_84902d79ada5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s7b, "3", some 2⟩
    words := "(3) Jde-li o insolvenční řízení , v němž se má řešit úpadek nebo hrozící úpadek dlužníka, který je zahraniční osobou, a nebrání-li tomu přímo použitelný předpis práva Evropské unie"
    evidence := .compilerNote "unbalanced parentheses in § 7b odst. 3 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 7b odst. 3 zákona č. 182/2006 Sb." }

noncomputable def f_dd99e08ec744 : Fault :=
  { id := "f_dd99e08ec744"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s81, "1", some 0⟩
    words := "(1) Pořádkovou pokutu 17 ) může insolvenční soud uložit i členům nebo náhradníkům věřitelského výboru, kteří se bez řádné omluvy neúčastní jeho schůzí nebo jinak neplní své povinnosti."
    evidence := .parens (chars! "(1) Pořádkovou pokutu 17 ) může insolvenční soud uložit i členům nebo náhradníkům věřitelského výboru, kteří se bez řádné omluvy neúčastní jeho schůzí nebo jinak neplní své povinnosti.")
    note := "Unbalanced parentheses in § 81 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_33b08f836384 : Fault :=
  { id := "f_33b08f836384"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s84, "1", some 0⟩
    words := "(1) Přerušení insolvenčního řízení není přípustné; po dobu, po kterou Česká národní banka pozastavila obchodování se všemi investičními nástroji na regulovaném trhu podle zvláštního právního předpisu 18 ) , však nelze vydat rozhodnutí o úpadku dlužníka, který je podnikatelem."
    evidence := .parens (chars! "(1) Přerušení insolvenčního řízení není přípustné; po dobu, po kterou Česká národní banka pozastavila obchodování se všemi investičními nástroji na regulovaném trhu podle zvláštního právního předpisu 18 ) , však nelze vydat rozhodnutí o úpadku dlužníka, který je podnikatelem.")
    note := "Unbalanced parentheses in § 84 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_79b04faeac79 : Fault :=
  { id := "f_79b04faeac79"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S1.s98, "1", some 0⟩
    words := "(1) Dlužník, který je právnickou osobou nebo fyzickou osobou - podnikatelem, je povinen podat insolvenční návrh bez zbytečného odkladu poté, co se dozvěděl nebo při náležité pečliv"
    evidence := .compilerNote "unbalanced parentheses in § 98 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 98 odst. 1 zákona č. 182/2006 Sb." }

noncomputable def f_1dfd384451da : Fault :=
  { id := "f_1dfd384451da"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s1, "c", some 2⟩
    words := "c) zapracovává příslušné předpisy Evropské unie 1 ) ,"
    evidence := .parens (chars! "c) zapracovává příslušné předpisy Evropské unie 1 ) ,")
    note := "Unbalanced parentheses in § 1 písm. c) zákona č. 262/2006 Sb." }

noncomputable def f_c3a0e64bb201 : Fault :=
  { id := "f_c3a0e64bb201"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s1, "e", some 4⟩
    words := "e) upravuje některá práva a povinnosti zaměstnavatelů a zaměstnanců při dodržování režimu dočasně práce neschopného pojištěnce podle zákona o nemocenském pojištění 107 ) a některé sankce za jeho porušení."
    evidence := .parens (chars! "e) upravuje některá práva a povinnosti zaměstnavatelů a zaměstnanců při dodržování režimu dočasně práce neschopného pojištěnce podle zákona o nemocenském pojištění 107 ) a některé sankce za jeho porušení.")
    note := "Unbalanced parentheses in § 1 písm. e) zákona č. 262/2006 Sb." }

noncomputable def f_03ef851052cd : Fault :=
  { id := "f_03ef851052cd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s100, "1/a", some 1⟩
    words := "a) členové osádky nákladního automobilu nebo autobusu 24 ) ,"
    evidence := .parens (chars! "a) členové osádky nákladního automobilu nebo autobusu 24 ) ,")
    note := "Unbalanced parentheses in § 100 odst. 1 písm. a) zákona č. 262/2006 Sb." }

noncomputable def f_2a2b0e062f56 : Fault :=
  { id := "f_2a2b0e062f56"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_262.S0.s100, "1/b", some 2⟩
    words := "b) zaměstnanci údržby pozemních komunikací 25 ) ,"
    evidence := .parens (chars! "b) zaměstnanci údržby pozemních komunikací 25 ) ,")
    note := "Unbalanced parentheses in § 100 odst. 1 písm. b) zákona č. 262/2006 Sb." }

theorem ok0 : [f_7432d3f2a1e7, f_219f8a5f7d6c, f_9742082c3b98, f_5790d286ccba, f_e608bf13927c, f_f528434c2357, f_5e6a498f7071, f_88601728f804, f_74f7cd1cccab, f_2f13b990973d].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_3228ddc5f73e, f_78bdecb559d3, f_43b94339edf4, f_674725ff28ad, f_a51ad27e123e, f_7821ca15b65a, f_48c36c19c2ab, f_0aa6cbc2ecbd, f_8bf727ee2f91, f_0077d1904e08].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_ad750659e1aa, f_74fc1734cb4f, f_c4c9c8087dc0, f_d8bfce6beaf5, f_96d4149fdabe, f_55c07856edbe, f_80adcfabc04f, f_f63778b00b99, f_a4a3245687df, f_0122efe75529].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_ff9bd3aef4d1, f_16396721f456, f_46af98457ded, f_f69cfe72ae07, f_8bfd55ce6a43, f_6c7021dc2e7e, f_b82e5a978fc3, f_18602008004f, f_303fa7661e3c, f_5048820c8f88].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_38f5a2191252, f_cbad5650d0de, f_823040086f82, f_37e3eef1e29d, f_d4f175aa4dc5, f_441bf8f7a176, f_d7cc5029f1a6, f_699377291c14, f_8eacab1d8809, f_397b45e8847d].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_ddcfe72d9ce3, f_c4fd7baabd6e, f_57b20bea3a5e, f_60424781e01d, f_9c1730da0879, f_e29e89a72b84, f_6a63a960da71, f_79b491228ba5, f_800559469999, f_2de6ea063132].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_2e25d4e71259, f_8c45c7590877, f_d8a8ce7b2a0b, f_f2f251d16672, f_98249de94d85, f_048367768646, f_706bf0e53733, f_cf2a793a5c7f, f_eadb71a51d71, f_f167bc02c0dc].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_175762029644, f_f95e96e6f7f4, f_8233839fef74, f_a635196afa46, f_ade7b68be39f, f_69d13de16920, f_146fa76e1b61, f_2d1e3968757d, f_da8ff54e57dc, f_af3627468043].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_181dfce9235c, f_0aaa74f49197, f_dc0c095b6ae0, f_d23a662ab96b, f_427ac756f22a, f_fbb5c22ffeda, f_5e2f4b5d7751, f_dc10d47af239, f_d5b6ad9f23d3, f_c1aff8ece4dd].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_c104b2933ddc, f_ac456de8d951, f_84902d79ada5, f_dd99e08ec744, f_33b08f836384, f_79b04faeac79, f_1dfd384451da, f_c3a0e64bb201, f_03ef851052cd, f_2a2b0e062f56].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_7432d3f2a1e7, f_219f8a5f7d6c, f_9742082c3b98, f_5790d286ccba, f_e608bf13927c, f_f528434c2357, f_5e6a498f7071, f_88601728f804, f_74f7cd1cccab, f_2f13b990973d, f_3228ddc5f73e, f_78bdecb559d3, f_43b94339edf4, f_674725ff28ad, f_a51ad27e123e, f_7821ca15b65a, f_48c36c19c2ab, f_0aa6cbc2ecbd, f_8bf727ee2f91, f_0077d1904e08, f_ad750659e1aa, f_74fc1734cb4f, f_c4c9c8087dc0, f_d8bfce6beaf5, f_96d4149fdabe, f_55c07856edbe, f_80adcfabc04f, f_f63778b00b99, f_a4a3245687df, f_0122efe75529, f_ff9bd3aef4d1, f_16396721f456, f_46af98457ded, f_f69cfe72ae07, f_8bfd55ce6a43, f_6c7021dc2e7e, f_b82e5a978fc3, f_18602008004f, f_303fa7661e3c, f_5048820c8f88, f_38f5a2191252, f_cbad5650d0de, f_823040086f82, f_37e3eef1e29d, f_d4f175aa4dc5, f_441bf8f7a176, f_d7cc5029f1a6, f_699377291c14, f_8eacab1d8809, f_397b45e8847d, f_ddcfe72d9ce3, f_c4fd7baabd6e, f_57b20bea3a5e, f_60424781e01d, f_9c1730da0879, f_e29e89a72b84, f_6a63a960da71, f_79b491228ba5, f_800559469999, f_2de6ea063132, f_2e25d4e71259, f_8c45c7590877, f_d8a8ce7b2a0b, f_f2f251d16672, f_98249de94d85, f_048367768646, f_706bf0e53733, f_cf2a793a5c7f, f_eadb71a51d71, f_f167bc02c0dc, f_175762029644, f_f95e96e6f7f4, f_8233839fef74, f_a635196afa46, f_ade7b68be39f, f_69d13de16920, f_146fa76e1b61, f_2d1e3968757d, f_da8ff54e57dc, f_af3627468043, f_181dfce9235c, f_0aaa74f49197, f_dc0c095b6ae0, f_d23a662ab96b, f_427ac756f22a, f_fbb5c22ffeda, f_5e2f4b5d7751, f_dc10d47af239, f_d5b6ad9f23d3, f_c1aff8ece4dd, f_c104b2933ddc, f_ac456de8d951, f_84902d79ada5, f_dd99e08ec744, f_33b08f836384, f_79b04faeac79, f_1dfd384451da, f_c3a0e64bb201, f_03ef851052cd, f_2a2b0e062f56]

end CzLaw.Faults.Punctuation.F5
