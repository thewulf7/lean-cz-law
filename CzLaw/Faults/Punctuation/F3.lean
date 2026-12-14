import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_106.S0
import CzLaw.Acts.A1999_326.S0

namespace CzLaw.Faults.Punctuation.F3
open CzLaw

noncomputable def f_8b3efeb25764 : Fault :=
  { id := "f_8b3efeb25764"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "1/c", some 3⟩
    words := "c) jde o informaci poskytnutou Organizací Severoatlantické smlouvy nebo Evropskou unií, která je v zájmu bezpečnosti státu, veřejné bezpečnosti nebo ochrany práv třetích osob chrán"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 1 písm. c) zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 11 odst. 1 písm. c) zákona č. 106/1999 Sb." }

noncomputable def f_aab02c351c78 : Fault :=
  { id := "f_aab02c351c78"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "1/e", some 5⟩
    words := "e) její poskytnutí významně nebo přímo ohrožuje výkon zahraniční služby při ochraně zájmů České republiky a jejích občanů v zahraničí 20 ) , nebo"
    evidence := .parens (chars! "e) její poskytnutí významně nebo přímo ohrožuje výkon zahraniční služby při ochraně zájmů České republiky a jejích občanů v zahraničí 20 ) , nebo")
    note := "Unbalanced parentheses in § 11 odst. 1 písm. e) zákona č. 106/1999 Sb." }

noncomputable def f_27be47f0e9f3 : Fault :=
  { id := "f_27be47f0e9f3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "2/b", some 9⟩
    words := "b) ji zveřejňuje na základě zvláštního zákona 9 ) a v předem stanovených pravidelných obdobích až do nejbližšího následujícího období,"
    evidence := .parens (chars! "b) ji zveřejňuje na základě zvláštního zákona 9 ) a v předem stanovených pravidelných obdobích až do nejbližšího následujícího období,")
    note := "Unbalanced parentheses in § 11 odst. 2 písm. b) zákona č. 106/1999 Sb." }

noncomputable def f_1508dff6cc80 : Fault :=
  { id := "f_1508dff6cc80"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "2/c", some 10⟩
    words := "c) by tím byla porušena ochrana práv třetích osob k předmětu práva autorského nebo práv souvisejících s právem autorským (dále jen „právo autorské“) 2b ) ,"
    evidence := .parens (chars! "c) by tím byla porušena ochrana práv třetích osob k předmětu práva autorského nebo práv souvisejících s právem autorským (dále jen „právo autorské“) 2b ) ,")
    note := "Unbalanced parentheses in § 11 odst. 2 písm. c) zákona č. 106/1999 Sb." }

noncomputable def f_076c61b9dc40 : Fault :=
  { id := "f_076c61b9dc40"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "2/d", some 11⟩
    words := "d) jde o informaci , která se týká stability finančního systému 18 ) , nebo"
    evidence := .parens (chars! "d) jde o informaci , která se týká stability finančního systému 18 ) , nebo")
    note := "Unbalanced parentheses in § 11 odst. 2 písm. d) zákona č. 106/1999 Sb." }

noncomputable def f_5f82be87c255 : Fault :=
  { id := "f_5f82be87c255"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "2/e", some 12⟩
    words := "e) jde o informaci poskytnutou členským státem Organizace Severoatlantické smlouvy, Evropské unie nebo jiným státem, se kterým Česká republika spolupracuje při výměně informací v o"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 2 písm. e) zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 11 odst. 2 písm. e) zákona č. 106/1999 Sb." }

noncomputable def f_eb1077f8d0f2 : Fault :=
  { id := "f_eb1077f8d0f2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "3", some 13⟩
    words := "(3) Informace , které získal povinný subjekt od třetí osoby při plnění úkolů v rámci kontrolní, dozorové, dohledové nebo obdobné činnosti prováděné na základě zvláštního právního p"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 3 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 11 odst. 3 zákona č. 106/1999 Sb." }

noncomputable def f_5f4b41734705 : Fault :=
  { id := "f_5f4b41734705"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "4", some 14⟩
    words := "Ustanovení zvláštních zákonů 13 ) o poskytování informací v uvedených oblastech tím nejsou dotčena."
    evidence := .parens (chars! "Ustanovení zvláštních zákonů 13 ) o poskytování informací v uvedených oblastech tím nejsou dotčena.")
    note := "Unbalanced parentheses in § 11 odst. 4 zákona č. 106/1999 Sb." }

noncomputable def f_de171fff8245 : Fault :=
  { id := "f_de171fff8245"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "4/c", some 17⟩
    words := "c) plnění úkolů zpravodajských služeb, 12 ) nebo o činnosti zpravodajských služeb, pokud by poskytnutí této informace ohrozilo plnění jejich úkolů či ochranu utajovaných informací ,"
    evidence := .parens (chars! "c) plnění úkolů zpravodajských služeb, 12 ) nebo o činnosti zpravodajských služeb, pokud by poskytnutí této informace ohrozilo plnění jejich úkolů či ochranu utajovaných informací ,")
    note := "Unbalanced parentheses in § 11 odst. 4 písm. c) zákona č. 106/1999 Sb." }

noncomputable def f_98dcdbdaf93b : Fault :=
  { id := "f_98dcdbdaf93b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5", some 22⟩
    words := "(5) Povinný subjekt neposkytne informaci , která je předmětem ochrany práva autorského 2b ) , je-li v držení"
    evidence := .parens (chars! "(5) Povinný subjekt neposkytne informaci , která je předmětem ochrany práva autorského 2b ) , je-li v držení")
    note := "Unbalanced parentheses in § 11 odst. 5 zákona č. 106/1999 Sb." }

noncomputable def f_db9714296f3e : Fault :=
  { id := "f_db9714296f3e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5/a", some 23⟩
    words := "a) provozovatelů rozhlasového nebo televizního vysílání, kteří toto vysílání provozují na základě zvláštních právních předpisů 13a ) ,"
    evidence := .parens (chars! "a) provozovatelů rozhlasového nebo televizního vysílání, kteří toto vysílání provozují na základě zvláštních právních předpisů 13a ) ,")
    note := "Unbalanced parentheses in § 11 odst. 5 písm. a) zákona č. 106/1999 Sb." }

noncomputable def f_f459516f4aca : Fault :=
  { id := "f_f459516f4aca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5/b", some 24⟩
    words := "b) škol a školských zařízení, které jsou součástí vzdělávací soustavy podle školského zákona 13b ) a podle zákona o vysokých školách 13c ) ,"
    evidence := .parens (chars! "b) škol a školských zařízení, které jsou součástí vzdělávací soustavy podle školského zákona 13b ) a podle zákona o vysokých školách 13c ) ,")
    note := "Unbalanced parentheses in § 11 odst. 5 písm. b) zákona č. 106/1999 Sb." }

noncomputable def f_1aaf093d42b1 : Fault :=
  { id := "f_1aaf093d42b1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5/c", some 25⟩
    words := "c) Akademie věd České republiky a dalších veřejných institucí, které jsou příjemci nebo spolupříjemci podpory výzkumu a vývoje z veřejných prostředků podle zákona o podpoře výzkumu a vývoje 13d ) , nebo"
    evidence := .parens (chars! "c) Akademie věd České republiky a dalších veřejných institucí, které jsou příjemci nebo spolupříjemci podpory výzkumu a vývoje z veřejných prostředků podle zákona o podpoře výzkumu a vývoje 13d ) , nebo")
    note := "Unbalanced parentheses in § 11 odst. 5 písm. c) zákona č. 106/1999 Sb." }

noncomputable def f_d73594e5f351 : Fault :=
  { id := "f_d73594e5f351"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s11, "5/d", some 26⟩
    words := "d) kulturních institucí hospodařících s veřejnými prostředky , jako jsou divadla, orchestry a další umělecké soubory, s výjimkou knihoven poskytujících veřejné knihovnické a informační služby podle knihovního zákona 2a ) a muzeí a galerií poskytujících standardizované veřejné služby 19 ) ."
    evidence := .parens (chars! "d) kulturních institucí hospodařících s veřejnými prostředky , jako jsou divadla, orchestry a další umělecké soubory, s výjimkou knihoven poskytujících veřejné knihovnické a informační služby podle knihovního zákona 2a ) a muzeí a galerií poskytujících standardizované veřejné služby 19 ) .")
    note := "Unbalanced parentheses in § 11 odst. 5 písm. d) zákona č. 106/1999 Sb." }

noncomputable def f_de0d806c7f4b : Fault :=
  { id := "f_de0d806c7f4b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s14b, "1", some 0⟩
    words := "(1) Má-li být informace , která je předmětem práva autorského, poskytnuta na základě licenční smlouvy a majetková práva k předmětu práva autorského vykonává povinný subjekt , který"
    evidence := .compilerNote "unbalanced parentheses in § 14b odst. 1 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 14b odst. 1 zákona č. 106/1999 Sb." }

noncomputable def f_59d87a1419f4 : Fault :=
  { id := "f_59d87a1419f4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s14c, "", none⟩
    words := "§ 14c Zvláštní právo pořizovatele databáze Má-li být poskytnuta informace , která je předmětem zvláštního práva pořizovatele databáze podle autorského zákona 2b ) , a majetková prá"
    evidence := .compilerNote "unbalanced parentheses in § 14c zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 14c zákona č. 106/1999 Sb." }

noncomputable def f_df20cef09ab7 : Fault :=
  { id := "f_df20cef09ab7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s15, "2", some 1⟩
    words := "(2) Pokud nebylo žádosti vyhověno z důvodů ochrany obchodního tajemství podle § 9 nebo ochrany práv třetích osob k předmětu práva autorského podle § 11 odst. 2 písm. c) , musí být "
    evidence := .compilerNote "unbalanced parentheses in § 15 odst. 2 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 15 odst. 2 zákona č. 106/1999 Sb." }

noncomputable def f_0689746f050a : Fault :=
  { id := "f_0689746f050a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s19, "", none⟩
    words := "§ 19 Umožnění přístupu k informacím nebo poskytnutí informací za podmínek a způsobem stanoveným tímto zákonem není porušení povinnosti zachovávat mlčenlivost uložené zvláštními zákony. 15 )"
    evidence := .parens (chars! "§ 19 Umožnění přístupu k informacím nebo poskytnutí informací za podmínek a způsobem stanoveným tímto zákonem není porušení povinnosti zachovávat mlčenlivost uložené zvláštními zákony. 15 )")
    note := "Unbalanced parentheses in § 19 zákona č. 106/1999 Sb." }

noncomputable def f_fd4335a6d0d9 : Fault :=
  { id := "f_fd4335a6d0d9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s2, "3", some 2⟩
    words := "(3) Zákon se nevztahuje na poskytování informací o údajích vedených v centrální evidenci účtů a v navazujících evidencích, informací , které jsou předmětem průmyslového vlastnictví"
    evidence := .compilerNote "unbalanced parentheses in § 2 odst. 3 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 2 odst. 3 zákona č. 106/1999 Sb." }

noncomputable def f_10e83f0e7729 : Fault :=
  { id := "f_10e83f0e7729"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s20, "1", some 0⟩
    words := "(1) Povinnost uvedená v § 5 odst. 2 nastává dnem 1. ledna 2001. Pro obce, které nejsou městy, 16 ) povinnost podle § 5 odst. 2 nastává dnem 1. ledna 2002."
    evidence := .parens (chars! "(1) Povinnost uvedená v § 5 odst. 2 nastává dnem 1. ledna 2001. Pro obce, které nejsou městy, 16 ) povinnost podle § 5 odst. 2 nastává dnem 1. ledna 2002.")
    note := "Unbalanced parentheses in § 20 odst. 1 zákona č. 106/1999 Sb." }

noncomputable def f_c3b68e80a14d : Fault :=
  { id := "f_c3b68e80a14d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s20, "4", some 3⟩
    words := "ustanovení správního řádu 17 ) ; dále se při postupu podle tohoto zákona použijí ustanovení správního řádu o základních zásadách činnosti správních orgánů, ustanovení o počítání lh"
    evidence := .compilerNote "unbalanced parentheses in § 20 odst. 4 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 20 odst. 4 zákona č. 106/1999 Sb." }

noncomputable def f_57ddd73bdc42 : Fault :=
  { id := "f_57ddd73bdc42"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s2a, "1/a/1", some 2⟩
    words := "1. vykonává relevantní činnost podle zákona o zadávání veřejných zakázek 21 ) ,"
    evidence := .parens (chars! "1. vykonává relevantní činnost podle zákona o zadávání veřejných zakázek 21 ) ,")
    note := "Unbalanced parentheses in § 2a odst. 1 písm. a) bod 1 zákona č. 106/1999 Sb." }

noncomputable def f_0fdc35a87938 : Fault :=
  { id := "f_0fdc35a87938"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s3, "2", some 1⟩
    words := "(2) Možností dálkového přístupu pro účel tohoto zákona je přístup k informaci neomezeného okruhu žadatelů pomocí sítě nebo služby elektronických komunikací 2 ) ."
    evidence := .parens (chars! "(2) Možností dálkového přístupu pro účel tohoto zákona je přístup k informaci neomezeného okruhu žadatelů pomocí sítě nebo služby elektronických komunikací 2 ) .")
    note := "Unbalanced parentheses in § 3 odst. 2 zákona č. 106/1999 Sb." }

noncomputable def f_268e2367074a : Fault :=
  { id := "f_268e2367074a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s3, "5", some 4⟩
    words := "(5) Zveřejněnou informací pro účel tohoto zákona je taková informace , která může být vždy znovu vyhledána a získána, zejména vydaná tiskem nebo na jiném nosiči dat umožňujícím záp"
    evidence := .compilerNote "unbalanced parentheses in § 3 odst. 5 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 3 odst. 5 zákona č. 106/1999 Sb." }

noncomputable def f_4cd00940c678 : Fault :=
  { id := "f_4cd00940c678"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s7, "", none⟩
    words := "§ 7 Ochrana utajovaných informací Je-li požadovaná informace v souladu s právními předpisy 4 ) označena za utajovanou informaci , k níž žadatel nemá oprávněný přístup, povinný subj"
    evidence := .compilerNote "unbalanced parentheses in § 7 zákona č. 106/1999 Sb."
    note := "Unbalanced parentheses in § 7 zákona č. 106/1999 Sb." }

noncomputable def f_6c74b3c5c59c : Fault :=
  { id := "f_6c74b3c5c59c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s8a, "1", some 0⟩
    words := "(1) Informace týkající se osobnosti, projevů osobní povahy, soukromí fyzické osoby a osobní údaje povinný subjekt poskytne jen v souladu s právními předpisy, upravujícími jejich ochranu 4a ) ."
    evidence := .parens (chars! "(1) Informace týkající se osobnosti, projevů osobní povahy, soukromí fyzické osoby a osobní údaje povinný subjekt poskytne jen v souladu s právními předpisy, upravujícími jejich ochranu 4a ) .")
    note := "Unbalanced parentheses in § 8a odst. 1 zákona č. 106/1999 Sb." }

noncomputable def f_78e01bfb3a29 : Fault :=
  { id := "f_78e01bfb3a29"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s8b, "1", some 0⟩
    words := "(1) Povinný subjekt poskytne základní osobní údaje 4b ) o osobě, které poskytl veřejné prostředky ."
    evidence := .parens (chars! "(1) Povinný subjekt poskytne základní osobní údaje 4b ) o osobě, které poskytl veřejné prostředky .")
    note := "Unbalanced parentheses in § 8b odst. 1 zákona č. 106/1999 Sb." }

noncomputable def f_8a1af3d13ae8 : Fault :=
  { id := "f_8a1af3d13ae8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s8b, "2", some 1⟩
    words := "(2) Ustanovení odstavce 1 se nevztahuje na poskytování veřejných prostředků podle zákonů v oblasti sociální, poskytování zdravotních služeb, hmotného zabezpečení v nezaměstnanosti, státní podpory stavebního spoření a státní pomoci při obnově území 4c ) ."
    evidence := .parens (chars! "(2) Ustanovení odstavce 1 se nevztahuje na poskytování veřejných prostředků podle zákonů v oblasti sociální, poskytování zdravotních služeb, hmotného zabezpečení v nezaměstnanosti, státní podpory stavebního spoření a státní pomoci při obnově území 4c ) .")
    note := "Unbalanced parentheses in § 8b odst. 2 zákona č. 106/1999 Sb." }

noncomputable def f_20d7a771e3ad : Fault :=
  { id := "f_20d7a771e3ad"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_106.S0.s9, "1", some 0⟩
    words := "(1) Pokud je požadovaná informace obchodním tajemstvím 6 ) , povinný subjekt ji neposkytne."
    evidence := .parens (chars! "(1) Pokud je požadovaná informace obchodním tajemstvím 6 ) , povinný subjekt ji neposkytne.")
    note := "Unbalanced parentheses in § 9 odst. 1 zákona č. 106/1999 Sb." }

noncomputable def f_1b3e8f66db17 : Fault :=
  { id := "f_1b3e8f66db17"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s1, "1", some 0⟩
    words := "(1) Tento zákon upravuje v návaznosti na přímo použitelný předpis Evropské unie 1 ) podmínky vstupu cizince na území České republiky (dále jen „území“) a vycestování cizince z územ"
    evidence := .compilerNote "unbalanced parentheses in § 1 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 1 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_d6280d10850e : Fault :=
  { id := "f_d6280d10850e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s1, "2", some 1⟩
    words := "(2) Cizincem se rozumí fyzická osoba, která není státním občanem České republiky 1a ) , včetně občana Evropské unie 1b ) ."
    evidence := .parens (chars! "(2) Cizincem se rozumí fyzická osoba, která není státním občanem České republiky 1a ) , včetně občana Evropské unie 1b ) .")
    note := "Unbalanced parentheses in § 1 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_855ede1e6494 : Fault :=
  { id := "f_855ede1e6494"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s1, "3", some 2⟩
    words := "(3) Ustanovení tohoto zákona vztahující se na občana Evropské unie se použijí i na občana státu, který je vázán mezinárodní smlouvou sjednanou s Evropskou unií 1c ) , z níž mu vypl"
    evidence := .compilerNote "unbalanced parentheses in § 1 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 1 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_1648711cc802 : Fault :=
  { id := "f_1648711cc802"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s103, "o", some 14⟩
    words := "o) na požádání policie prokázat zajištění prostředků k pobytu; to neplatí, jde-li o občana Evropské unie 1b ) , jeho rodinného příslušníka podle § 15a odst. 1 nebo 2 s povoleným přechodným pobytem nebo o cizince , který na území pobývá na základě povolení k dlouhodobému pobytu za účelem ochrany,"
    evidence := .parens (chars! "o) na požádání policie prokázat zajištění prostředků k pobytu; to neplatí, jde-li o občana Evropské unie 1b ) , jeho rodinného příslušníka podle § 15a odst. 1 nebo 2 s povoleným přechodným pobytem nebo o cizince , který na území pobývá na základě povolení k dlouhodobému pobytu za účelem ochrany,")
    note := "Unbalanced parentheses in § 103 písm. o) zákona č. 326/1999 Sb." }

noncomputable def f_617f245bc71f : Fault :=
  { id := "f_617f245bc71f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s104, "3", some 2⟩
    words := "Dopravu do zahraničí je dopravce povinen zajistit nejpozději ve lhůtě do 48 hodin od obdržení pokynu policie , jde-li o provozovatele vodní nebo pozemní dopravy, anebo ve lhůtě do "
    evidence := .compilerNote "unbalanced parentheses in § 104 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 104 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_ae4d2aa92690 : Fault :=
  { id := "f_ae4d2aa92690"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s104, "3", some 2⟩
    words := "(3) Dopravce 15a ) je povinen na základě pokynu policie zajistit v souladu s přímo použitelným předpisem Evropské unie 15b ) dopravu cizince do zahraničí, pokud byl cizinci odepřen vstup na území. Povinnost dopravit cizince do zahraničí se dále vztahuje na leteckého dopravce, který cizince"
    evidence := .parens (chars! "(3) Dopravce 15a ) je povinen na základě pokynu policie zajistit v souladu s přímo použitelným předpisem Evropské unie 15b ) dopravu cizince do zahraničí, pokud byl cizinci odepřen vstup na území. Povinnost dopravit cizince do zahraničí se dále vztahuje na leteckého dopravce, který cizince")
    note := "Unbalanced parentheses in § 104 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_a68462b45818 : Fault :=
  { id := "f_a68462b45818"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s104, "5", some 10⟩
    words := "(5) Dopravce je povinen nést náklady 15c ) spojené s pobytem cizince na území nebo v tranzitním prostoru mezinárodního letiště na území do doby, než bude v souladu s přímo použitelným předpisem Evropské unie 15b ) dopraven do zahraničí."
    evidence := .parens (chars! "(5) Dopravce je povinen nést náklady 15c ) spojené s pobytem cizince na území nebo v tranzitním prostoru mezinárodního letiště na území do doby, než bude v souladu s přímo použitelným předpisem Evropské unie 15b ) dopraven do zahraničí.")
    note := "Unbalanced parentheses in § 104 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_eeeb8a715bbe : Fault :=
  { id := "f_eeeb8a715bbe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s104, "6", some 11⟩
    words := "(6) Povinnosti dopravce uvedené v odstavcích 1 a 3 až 5 se vztahují rovněž na velitele letadla na vnějším letu 3b ) jiném než prováděném provozovatelem obchodní letecké dopravy."
    evidence := .parens (chars! "(6) Povinnosti dopravce uvedené v odstavcích 1 a 3 až 5 se vztahují rovněž na velitele letadla na vnějším letu 3b ) jiném než prováděném provozovatelem obchodní letecké dopravy.")
    note := "Unbalanced parentheses in § 104 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_c82fe3d7ca67 : Fault :=
  { id := "f_c82fe3d7ca67"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s106, "3", some 7⟩
    words := "(3) Orgán pomoci v hmotné nouzi 9o ) je povinen neprodleně písemně oznámit ministerstvu, že úhrnný měsíční příjem rezidenta jiného členského státu Evropské unie nebo jeho rodinného"
    evidence := .compilerNote "unbalanced parentheses in § 106 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 106 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_47ef8781e0c1 : Fault :=
  { id := "f_47ef8781e0c1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s106, "5", some 9⟩
    words := "(5) Soud, který je určený k vedení obchodního rejstříku, nebo správní orgán, který je příslušný k vedení rejstříku, seznamu nebo evidence podnikajících fyzických osob podle zvláštn"
    evidence := .compilerNote "unbalanced parentheses in § 106 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 106 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_b2f35e93cb3b : Fault :=
  { id := "f_b2f35e93cb3b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s107, "6", some 5⟩
    words := "(6) Výzkumná organizace , která s cizincem uzavřela dohodu o hostování, 9j ) neprodleně písemně oznámí ministerstvu ukončení platnosti této dohody nebo sdělí skutečnosti, které brá"
    evidence := .compilerNote "unbalanced parentheses in § 107 odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 107 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_b184ed5b5a14 : Fault :=
  { id := "f_b184ed5b5a14"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s107, "7", some 6⟩
    words := "(7) Ministerstvo školství, mládeže a tělovýchovy neprodleně písemně oznámí ministerstvu vyřazení výzkumné organizace ze seznamu výzkumných organizací schválených pro přijímání výzkumných pracovníků ze třetích zemí vedeného podle zvláštního právního předpisu. 9j )"
    evidence := .parens (chars! "(7) Ministerstvo školství, mládeže a tělovýchovy neprodleně písemně oznámí ministerstvu vyřazení výzkumné organizace ze seznamu výzkumných organizací schválených pro přijímání výzkumných pracovníků ze třetích zemí vedeného podle zvláštního právního předpisu. 9j )")
    note := "Unbalanced parentheses in § 107 odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_eac63a9048e1 : Fault :=
  { id := "f_eac63a9048e1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s108, "1/c", some 3⟩
    words := "c) průkaz totožnosti občana Evropské unie, 1b )"
    evidence := .parens (chars! "c) průkaz totožnosti občana Evropské unie, 1b )")
    note := "Unbalanced parentheses in § 108 odst. 1 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_6aee941aad95 : Fault :=
  { id := "f_6aee941aad95"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s108, "1/g", some 7⟩
    words := "g) náhradní cestovní doklad Evropské unie, 15e )"
    evidence := .parens (chars! "g) náhradní cestovní doklad Evropské unie, 15e )")
    note := "Unbalanced parentheses in § 108 odst. 1 písm. g) zákona č. 326/1999 Sb." }

noncomputable def f_d2e2aa12011d : Fault :=
  { id := "f_d2e2aa12011d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s108, "1/h", some 8⟩
    words := "h) seznam žáků cestujících na školní výlet v rámci Evropské unie, 7b ) obsahuje-li"
    evidence := .parens (chars! "h) seznam žáků cestujících na školní výlet v rámci Evropské unie, 7b ) obsahuje-li")
    note := "Unbalanced parentheses in § 108 odst. 1 písm. h) zákona č. 326/1999 Sb." }

noncomputable def f_6766154953cf : Fault :=
  { id := "f_6766154953cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s108, "1/i", some 11⟩
    words := "i) evropský cestovní doklad pro návrat neoprávněně pobývajících státních příslušníků třetích zemí 59 ) (dále jen „evropský cestovní doklad pro návrat“)."
    evidence := .parens (chars! "i) evropský cestovní doklad pro návrat neoprávněně pobývajících státních příslušníků třetích zemí 59 ) (dále jen „evropský cestovní doklad pro návrat“).")
    note := "Unbalanced parentheses in § 108 odst. 1 písm. i) zákona č. 326/1999 Sb." }

noncomputable def f_8b30d1ef2da1 : Fault :=
  { id := "f_8b30d1ef2da1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s113, "1", some 0⟩
    words := "(1) Cizinecký pas je opatřen nosičem dat s biometrickými údaji a vydává se s územní platností do všech států světa a s dobou platnosti na 10 let, cizincům mladším 15 let s dobou pl"
    evidence := .compilerNote "unbalanced parentheses in § 113 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 113 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_3bffc5f3e401 : Fault :=
  { id := "f_3bffc5f3e401"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s113, "2", some 1⟩
    words := "(2) Cizinci mladšímu 12 let, pokud přímo použitelný předpis Evropské unie 15f ) nestanoví odlišnou věkovou hranici, nebo cizinci , u něhož není možné z důvodů anatomických nebo fyz"
    evidence := .compilerNote "unbalanced parentheses in § 113 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 113 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_d0a64fca1145 : Fault :=
  { id := "f_d0a64fca1145"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s113, "4", some 3⟩
    words := "(4) Platnost cizineckého pasu nelze prodloužit. Cizinecký pas ztrácí platnost dnem právní moci rozhodnutí o zrušení platnosti povolení k trvalému pobytu nebo dnem zániku oprávnění "
    evidence := .compilerNote "unbalanced parentheses in § 113 odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 113 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_1e4dd89885ce : Fault :=
  { id := "f_1e4dd89885ce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s113, "6/c", some 8⟩
    words := "c) požívajícího dočasné ochrany podle zvláštního právního předpisu 3a ) , který není držitelem cestovního dokladu."
    evidence := .parens (chars! "c) požívajícího dočasné ochrany podle zvláštního právního předpisu 3a ) , který není držitelem cestovního dokladu.")
    note := "Unbalanced parentheses in § 113 odst. 6 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_d1b052d7a8df : Fault :=
  { id := "f_d1b052d7a8df"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s114, "5/b", some 8⟩
    words := "b) kterému bylo uděleno vízum k pobytu nad 90 dnů za účelem strpění pobytu na území podle § 33 odst. 1 písm. a) nebo b) nebo vízum k pobytu nad 90 dnů za účelem strpění pobytu na území podle zvláštního právního předpisu 2 ) , pokud pobývá na území bez platného cestovního dokladu, nebo"
    evidence := .parens (chars! "b) kterému bylo uděleno vízum k pobytu nad 90 dnů za účelem strpění pobytu na území podle § 33 odst. 1 písm. a) nebo b) nebo vízum k pobytu nad 90 dnů za účelem strpění pobytu na území podle zvláštního právního předpisu 2 ) , pokud pobývá na území bez platného cestovního dokladu, nebo")
    note := "Unbalanced parentheses in § 114 odst. 5 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_c57cba4e4bff : Fault :=
  { id := "f_c57cba4e4bff"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s114, "7", some 20⟩
    words := "pokud tento cizinec nemá platný cestovní doklad a nemůže si ho z důvodů na jeho vůli nezávislých opatřit nebo mu hrozí důvodné nebezpečí vážné újmy 39 ) při použití cestovního dokladu, jehož je držitelem."
    evidence := .parens (chars! "pokud tento cizinec nemá platný cestovní doklad a nemůže si ho z důvodů na jeho vůli nezávislých opatřit nebo mu hrozí důvodné nebezpečí vážné újmy 39 ) při použití cestovního dokladu, jehož je držitelem.")
    note := "Unbalanced parentheses in § 114 odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_e9ec3c76d71a : Fault :=
  { id := "f_e9ec3c76d71a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s117a, "2", some 1⟩
    words := "(2) Průkaz o povolení k pobytu se vydává jako samostatný doklad obsahující nosič dat s biometrickými údaji, jimiž jsou údaje o zobrazení obličeje a údaje o otiscích prstů. Cizinci "
    evidence := .compilerNote "unbalanced parentheses in § 117a odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 117a odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_2851ed07c026 : Fault :=
  { id := "f_2851ed07c026"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s117a, "3", some 2⟩
    words := "(3) Průkaz o povolení k pobytu obsahuje údaje stanovené přímo použitelným předpisem Evropské unie 40 ) a dále"
    evidence := .parens (chars! "(3) Průkaz o povolení k pobytu obsahuje údaje stanovené přímo použitelným předpisem Evropské unie 40 ) a dále")
    note := "Unbalanced parentheses in § 117a odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_109edbfbdeac : Fault :=
  { id := "f_109edbfbdeac"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s117b, "10", some 14⟩
    words := "(10) Ministerstvo v průkazu o povolení k pobytu vydaném občanu Spojeného království vyznačí záznam „článek 50 Smlouvy o EU“, jeho rodinnému příslušníkovi uvedenému v § 15b odst. 1 "
    evidence := .compilerNote "unbalanced Czech quotes (3 vs 2)"
    note := "Unbalanced Czech quotation marks in § 117b odst. 10 zákona č. 326/1999 Sb. (opening „ = 3, closing “ = 2)" }

noncomputable def f_58f05c3c058b : Fault :=
  { id := "f_58f05c3c058b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s117d, "6", some 5⟩
    words := "(6) Uplyne-li doba platnosti průkazu o povolení k pobytu před rozhodnutím o žádosti o prodloužení platnosti tohoto průkazu, vyznačí se na požádání cizince do cestovního dokladu víz"
    evidence := .compilerNote "unbalanced parentheses in § 117d odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 117d odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_ab60763b10a0 : Fault :=
  { id := "f_ab60763b10a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s118, "5", some 4⟩
    words := "(5) Pro účely správního vyhoštění se za přechodný pobyt na území považuje i neoprávněné zdržování se cizince na území, setrvání na základě výjezdního příkazu nebo zdržování se cizi"
    evidence := .compilerNote "unbalanced parentheses in § 118 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 118 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_584146eb440d : Fault :=
  { id := "f_584146eb440d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s119, "1/c/1", some 15⟩
    words := "1. je-li cizinec na území zaměstnán bez platného oprávnění k pobytu nebo povolení k zaměstnání , ačkoli je toto povolení podmínkou výkonu zaměstnání , na území provozuje dani podlé"
    evidence := .compilerNote "unbalanced parentheses in § 119 odst. 1 písm. c) bod 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 119 odst. 1 písm. c) bod 1 zákona č. 326/1999 Sb." }

noncomputable def f_d14becf293fd : Fault :=
  { id := "f_d14becf293fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s119, "2", some 19⟩
    words := "(2) Rozhodnutí o správním vyhoštění občana Evropské unie 1b ) nebo jeho rodinného příslušníka, který na území pobývá přechodně, lze vydat pouze v případě, že občan Evropské unie 1b ) nebo jeho rodinný příslušník"
    evidence := .parens (chars! "(2) Rozhodnutí o správním vyhoštění občana Evropské unie 1b ) nebo jeho rodinného příslušníka, který na území pobývá přechodně, lze vydat pouze v případě, že občan Evropské unie 1b ) nebo jeho rodinný příslušník")
    note := "Unbalanced parentheses in § 119 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_ada037177686 : Fault :=
  { id := "f_ada037177686"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s119, "7", some 27⟩
    words := "jestliže marně uplynula lhůta pro podání žaloby proti rozhodnutí ministerstva ve věci mezinárodní ochrany nebo jestliže podle zvláštního právního předpisu 2 ) podání žaloby proti r"
    evidence := .compilerNote "unbalanced parentheses in § 119 odst. 7 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 119 odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_a1b79ab7c281 : Fault :=
  { id := "f_a1b79ab7c281"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s119, "8", some 33⟩
    words := "(8) Rozhodnutí o správním vyhoštění cizince , který požádal o oprávnění k pobytu za účelem poskytnutí dočasné ochrany na území podle zvláštního právního předpisu 3a ) , je vykonate"
    evidence := .compilerNote "unbalanced parentheses in § 119 odst. 8 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 119 odst. 8 zákona č. 326/1999 Sb." }

noncomputable def f_726f19dd879d : Fault :=
  { id := "f_726f19dd879d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s119a, "1", some 0⟩
    words := "(1) Rozhodnutí o správním vyhoštění podle § 119 odst. 1 písm. b) bodů 6 a 7 se nevydá, jestliže cizinec žádající o mezinárodní ochranu podle zvláštního právního předpisu 2 ) na úze"
    evidence := .compilerNote "unbalanced parentheses in § 119a odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 119a odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_6177cf924890 : Fault :=
  { id := "f_6177cf924890"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s12, "", none⟩
    words := "§ 12 Jsou-li splněny podmínky podle čl. 23a Schengenského hraničního kodexu, může policie rozhodnout o zpětném přemístění občana třetí země z území a přijmout občana třetí země zpě"
    evidence := .compilerNote "unbalanced parentheses in § 12 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 12 zákona č. 326/1999 Sb." }

noncomputable def f_d4e7f6b69395 : Fault :=
  { id := "f_d4e7f6b69395"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s120, "2", some 4⟩
    words := "(2) Rozhodnutí o správním vyhoštění občana Evropské unie 1b ) nebo jeho rodinného příslušníka, kterému bylo uděleno povolení k trvalému pobytu, lze vydat pouze v případě, že závažn"
    evidence := .compilerNote "unbalanced parentheses in § 120 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 120 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_54d6011d85bc : Fault :=
  { id := "f_54d6011d85bc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s120a, "11", some 17⟩
    words := "(11) Policie informuje cizince , který se na území zdržuje neoprávněně a se kterým bylo zahájeno řízení o správním vyhoštění z důvodu podle § 119 odst. 1 písm. c) bodu 1 , o právu "
    evidence := .compilerNote "unbalanced parentheses in § 120a odst. 11 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 120a odst. 11 zákona č. 326/1999 Sb." }

noncomputable def f_5bb7ade7f40e : Fault :=
  { id := "f_5bb7ade7f40e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s120a, "3", some 7⟩
    words := "(3) Vzniknou-li důvody znemožňující vycestování cizince po dni nabytí právní moci rozhodnutí o vyhoštění, policie vydá prvním úkonem v řízení nové rozhodnutí pouze ve věci, zda vycestování cizince je možné, podle zvláštního právního předpisu 5d ) po vyžádání a na základě nového závazného stanoviska ministerstva ."
    evidence := .parens (chars! "(3) Vzniknou-li důvody znemožňující vycestování cizince po dni nabytí právní moci rozhodnutí o vyhoštění, policie vydá prvním úkonem v řízení nové rozhodnutí pouze ve věci, zda vycestování cizince je možné, podle zvláštního právního předpisu 5d ) po vyžádání a na základě nového závazného stanoviska ministerstva .")
    note := "Unbalanced parentheses in § 120a odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_5beecca1f63f : Fault :=
  { id := "f_5beecca1f63f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s120a, "6", some 10⟩
    words := "(6) Policie nejméně jedenkrát ročně zkoumá, zda trvají důvody znemožňující cizinci vycestování. Pominou-li důvody znemožňující cizinci vycestování, policie vydá nové rozhodnutí pou"
    evidence := .compilerNote "unbalanced parentheses in § 120a odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 120a odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_6280edbe8214 : Fault :=
  { id := "f_6280edbe8214"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s122, "5", some 4⟩
    words := "(5) Policie může na žádost cizince vydat nové rozhodnutí 5d ) , kterým zruší platnost rozhodnutí o správním vyhoštění nebo zkrátí dobu, po kterou nelze cizinci umožnit vstup na úze"
    evidence := .compilerNote "unbalanced parentheses in § 122 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 122 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_8d73f3e68557 : Fault :=
  { id := "f_8d73f3e68557"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s122, "6", some 8⟩
    words := "(6) Policie může na žádost občana Evropské unie nebo jeho rodinného příslušníka vydat nové rozhodnutí 5d ) , kterým zruší platnost rozhodnutí o správním vyhoštění , jestliže"
    evidence := .parens (chars! "(6) Policie může na žádost občana Evropské unie nebo jeho rodinného příslušníka vydat nové rozhodnutí 5d ) , kterým zruší platnost rozhodnutí o správním vyhoštění , jestliže")
    note := "Unbalanced parentheses in § 122 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_c0bef38da264 : Fault :=
  { id := "f_c0bef38da264"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s122, "7", some 11⟩
    words := "(7) Policie vydá na žádost cizince , který se po nabytí právní moci rozhodnutí o správním vyhoštění stal občanem jiného členského státu Evropské unie, nové rozhodnutí 5d ) , kterým"
    evidence := .compilerNote "unbalanced parentheses in § 122 odst. 7 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 122 odst. 7 zákona č. 326/1999 Sb." }

noncomputable def f_3c0ddbd41ec8 : Fault :=
  { id := "f_3c0ddbd41ec8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s122, "9", some 13⟩
    words := "(9) Policie může z moci úřední na základě důvodných vlastních poznatků vydat nové rozhodnutí 5d ) , kterým zruší platnost rozhodnutí o správním vyhoštění nebo zkrátí platnost délky zákazu vstupu."
    evidence := .parens (chars! "(9) Policie může z moci úřední na základě důvodných vlastních poznatků vydat nové rozhodnutí 5d ) , kterým zruší platnost rozhodnutí o správním vyhoštění nebo zkrátí platnost délky zákazu vstupu.")
    note := "Unbalanced parentheses in § 122 odst. 9 zákona č. 326/1999 Sb." }

noncomputable def f_dd566a2c513e : Fault :=
  { id := "f_dd566a2c513e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "2", some 1⟩
    words := "(2) Jde-li o správní vyhoštění cizince , který byl na území zaměstnán bez povolení k zaměstnání , je-li podle zvláštního právního předpisu 8e ) vyžadováno, nebo platného oprávnění "
    evidence := .compilerNote "unbalanced parentheses in § 123 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 123 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_73957400618e : Fault :=
  { id := "f_73957400618e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "4/a", some 6⟩
    words := "a) osoba, která se k tomu zavázala v pozvání ověřeném policií , nebo jde-li o výzkumného pracovníka, výzkumná organizace , která se k tomu písemně zavázala; výzkumná organizace uhradí náklady spojené se správním vyhoštěním vzniklé do 6 měsíců ode dne skončení platnosti dohody o hostování 9j ) ,"
    evidence := .parens (chars! "a) osoba, která se k tomu zavázala v pozvání ověřeném policií , nebo jde-li o výzkumného pracovníka, výzkumná organizace , která se k tomu písemně zavázala; výzkumná organizace uhradí náklady spojené se správním vyhoštěním vzniklé do 6 měsíců ode dne skončení platnosti dohody o hostování 9j ) ,")
    note := "Unbalanced parentheses in § 123 odst. 4 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_6188033ba6ba : Fault :=
  { id := "f_6188033ba6ba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123, "6/a", some 13⟩
    words := "a) policie , jde-li o cizince zajištěného podle zvláštního právního předpisu 42 ) , nebo"
    evidence := .parens (chars! "a) policie , jde-li o cizince zajištěného podle zvláštního právního předpisu 42 ) , nebo")
    note := "Unbalanced parentheses in § 123 odst. 6 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_f736f10152ef : Fault :=
  { id := "f_f736f10152ef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123a, "1/c", some 3⟩
    words := "c) kterému byla stanovena lhůta k dobrovolnému opuštění území členských států Evropské unie, Islandské republiky, Lichtenštejnského knížectví, Norského království a Švýcarské konfederace uvedená v záznamu podle přímo použitelného předpisu Evropské unie 69 ) , nebo"
    evidence := .parens (chars! "c) kterému byla stanovena lhůta k dobrovolnému opuštění území členských států Evropské unie, Islandské republiky, Lichtenštejnského knížectví, Norského království a Švýcarské konfederace uvedená v záznamu podle přímo použitelného předpisu Evropské unie 69 ) , nebo")
    note := "Unbalanced parentheses in § 123a odst. 1 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_bd3383fb1b41 : Fault :=
  { id := "f_bd3383fb1b41"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123a, "1/d", some 4⟩
    words := "d) u kterého došlo ke zrušení nebo uplynutí platnosti dlouhodobého víza , k zamítnutí žádosti o vydání povolení k dlouhodobému nebo trvalému pobytu, ke zrušení nebo zániku platnost"
    evidence := .compilerNote "unbalanced parentheses in § 123a odst. 1 písm. d) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 123a odst. 1 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_4747aeee1927 : Fault :=
  { id := "f_4747aeee1927"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123c, "1", some 0⟩
    words := "(1) Finanční záruka se skládá na účet policie a je vratná po vycestování cizince z území nebo poté, co mu byl povolen dlouhodobý anebo trvalý pobyt nebo pobyt podle zvláštního práv"
    evidence := .compilerNote "unbalanced parentheses in § 123c odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 123c odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c214840db1f0 : Fault :=
  { id := "f_c214840db1f0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123c, "3", some 2⟩
    words := "(3) V případě, že cizinec z území vycestoval, je povinen žádost podat osobně prostřednictvím zastupitelského úřadu ve státě, jehož je občanem, ve státě, ve kterém má povolen pobyt,"
    evidence := .compilerNote "unbalanced parentheses in § 123c odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 123c odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_798418f371ac : Fault :=
  { id := "f_798418f371ac"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s123c, "4/a", some 4⟩
    words := "a) cizinec z území nevycestoval a nebyl mu povolen dlouhodobý anebo trvalý pobyt nebo pobyt podle zvláštního právního předpisu 2 ) , 3a ) ,"
    evidence := .parens (chars! "a) cizinec z území nevycestoval a nebyl mu povolen dlouhodobý anebo trvalý pobyt nebo pobyt podle zvláštního právního předpisu 2 ) , 3a ) ,")
    note := "Unbalanced parentheses in § 123c odst. 4 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_9abad6e5a6f1 : Fault :=
  { id := "f_9abad6e5a6f1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s125, "4", some 6⟩
    words := "(4) O zajištění cizince za účelem správního vyhoštění policie neprodleně vyrozumí jeho příbuzného s povoleným pobytem na území; je-li zajištěným nezletilý cizinec bez doprovodu , v"
    evidence := .compilerNote "unbalanced parentheses in § 125 odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 125 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_a45cc8acb95c : Fault :=
  { id := "f_a45cc8acb95c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s127, "1/d", some 4⟩
    words := "d) je-li cizinci udělen azyl nebo doplňková ochrana, 2 )"
    evidence := .parens (chars! "d) je-li cizinci udělen azyl nebo doplňková ochrana, 2 )")
    note := "Unbalanced parentheses in § 127 odst. 1 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_8cc4b84fbdec : Fault :=
  { id := "f_8cc4b84fbdec"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s129, "1", some 0⟩
    words := "(1) Nelze-li účinně uplatnit zvláštní opatření za účelem vycestování, policie zajistí na dobu nezbytně nutnou cizince , který neoprávněně vstoupil nebo pobýval na území, za účelem "
    evidence := .compilerNote "unbalanced parentheses in § 129 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 129 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_d9f4522dbd29 : Fault :=
  { id := "f_d9f4522dbd29"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s129, "4", some 3⟩
    words := "(4) Policie rozhodne o zajištění cizince za účelem jeho předání do státu vázaného přímo použitelným předpisem Evropské unie 37 ) , pouze pokud existuje riziko útěku. Za riziko útěku se považuje, pokud cizinec"
    evidence := .parens (chars! "(4) Policie rozhodne o zajištění cizince za účelem jeho předání do státu vázaného přímo použitelným předpisem Evropské unie 37 ) , pouze pokud existuje riziko útěku. Za riziko útěku se považuje, pokud cizinec")
    note := "Unbalanced parentheses in § 129 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_93fde75cf1e8 : Fault :=
  { id := "f_93fde75cf1e8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s129, "4/b", some 5⟩
    words := "b) vyhnul se již dříve předání do státu vázaného přímo použitelným předpisem Evropské unie 37 ) nebo návratu,"
    evidence := .parens (chars! "b) vyhnul se již dříve předání do státu vázaného přímo použitelným předpisem Evropské unie 37 ) nebo návratu,")
    note := "Unbalanced parentheses in § 129 odst. 4 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_8e206e6b8b8a : Fault :=
  { id := "f_8e206e6b8b8a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s129, "4/d", some 7⟩
    words := "d) vyjádřil úmysl nerespektovat rozhodnutí o přemístění do státu vázaného přímo použitelným předpisem Evropské unie 37 ) nebo jiné rozhodnutí o návratu, anebo je takový úmysl zjevný z jeho jednání,"
    evidence := .parens (chars! "d) vyjádřil úmysl nerespektovat rozhodnutí o přemístění do státu vázaného přímo použitelným předpisem Evropské unie 37 ) nebo jiné rozhodnutí o návratu, anebo je takový úmysl zjevný z jeho jednání,")
    note := "Unbalanced parentheses in § 129 odst. 4 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_3bed43c715e9 : Fault :=
  { id := "f_3bed43c715e9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s129, "4/e", some 8⟩
    words := "e) bude předán do státu vázaného přímo použitelným předpisem Evropské unie 37 ) přímo nesousedícího s Českou republikou, nemůže oprávněně samostatně do tohoto státu cestovat a nemůže uvést adresu místa pobytu na území,"
    evidence := .parens (chars! "e) bude předán do státu vázaného přímo použitelným předpisem Evropské unie 37 ) přímo nesousedícího s Českou republikou, nemůže oprávněně samostatně do tohoto státu cestovat a nemůže uvést adresu místa pobytu na území,")
    note := "Unbalanced parentheses in § 129 odst. 4 písm. e) zákona č. 326/1999 Sb." }

noncomputable def f_aea302fdc467 : Fault :=
  { id := "f_aea302fdc467"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s13, "1/a/1", some 2⟩
    words := "1. 0,5násobku částky existenčního minima stanovené zvláštním právním předpisem 6 ) (dále jen „částka existenčního minima“) na 1 den pobytu, jestliže tento pobyt nemá vcelku přesáhnout dobu 30 dnů,"
    evidence := .parens (chars! "1. 0,5násobku částky existenčního minima stanovené zvláštním právním předpisem 6 ) (dále jen „částka existenčního minima“) na 1 den pobytu, jestliže tento pobyt nemá vcelku přesáhnout dobu 30 dnů,")
    note := "Unbalanced parentheses in § 13 odst. 1 písm. a) bod 1 zákona č. 326/1999 Sb." }

noncomputable def f_22095ebde869 : Fault :=
  { id := "f_22095ebde869"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s137, "5", some 4⟩
    words := "(5) Policie zadržené věci předá, s výjimkou cestovního dokladu, dokladu totožnosti , písemnosti potvrzující jeho totožnost nebo státní občanství, zbraní podle zvláštního právního p"
    evidence := .compilerNote "unbalanced parentheses in § 137 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 137 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_82e10ba81eb1 : Fault :=
  { id := "f_82e10ba81eb1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s141, "2/b", some 3⟩
    words := "b) muži od žen, s výjimkou osob blízkých 14 ) , pokud s tím souhlasí."
    evidence := .parens (chars! "b) muži od žen, s výjimkou osob blízkých 14 ) , pokud s tím souhlasí.")
    note := "Unbalanced parentheses in § 141 odst. 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_66381e555e0b : Fault :=
  { id := "f_66381e555e0b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s142, "1", some 0⟩
    words := "(1) Provozovatel je cizinci umístěnému v zařízení, který podléhá povinné školní docházce podle zvláštního zákona 19a ) , povinen umožnit plnění této povinnosti."
    evidence := .parens (chars! "(1) Provozovatel je cizinci umístěnému v zařízení, který podléhá povinné školní docházce podle zvláštního zákona 19a ) , povinen umožnit plnění této povinnosti.")
    note := "Unbalanced parentheses in § 142 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_6b1e14f6dcb6 : Fault :=
  { id := "f_6b1e14f6dcb6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s145, "2", some 1⟩
    words := "(2) Policie balíčky na žádost provozovatele zkontroluje. Policie vyjme a zadrží věci, jejichž vnášení do zařízení, vyrábění nebo přechovávání v zařízení je zakázáno. Zadržené věci,"
    evidence := .compilerNote "unbalanced parentheses in § 145 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 145 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_291333ed63da : Fault :=
  { id := "f_291333ed63da"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s15, "", none⟩
    words := "§ 15 Pozvání Rozsah údajů uvedených v pozvání k pobytu cizince na území, který nepřesáhne dobu 3 měsíců, stanoví přímo použitelný předpis Evropské unie 27 ) ."
    evidence := .parens (chars! "§ 15 Pozvání Rozsah údajů uvedených v pozvání k pobytu cizince na území, který nepřesáhne dobu 3 měsíců, stanoví přímo použitelný předpis Evropské unie 27 ) .")
    note := "Unbalanced parentheses in § 15 zákona č. 326/1999 Sb." }

noncomputable def f_cf8c71a42d7a : Fault :=
  { id := "f_cf8c71a42d7a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s150, "1", some 0⟩
    words := "(1) Provozovatel pro zajištění vnitřního provozu zařízení, vedení soustavy jeho účetních záznamů a zajištění práv a právem chráněných zájmů cizinců umístěných v zařízení a cizinců "
    evidence := .compilerNote "unbalanced parentheses in § 150 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 150 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_cebd0ab2d99d : Fault :=
  { id := "f_cebd0ab2d99d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s152, "1", some 0⟩
    words := "(1) Průvozem cizince přes území se pro účely tohoto zákona rozumí vstup a pobyt na území a vycestování cizince z území prováděné policií nezávisle na vůli cizince ; jde-li o průvoz"
    evidence := .compilerNote "unbalanced parentheses in § 152 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 152 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_ea9355d3f3cf : Fault :=
  { id := "f_ea9355d3f3cf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s152, "2", some 1⟩
    words := "(2) Policie provádí průvoz cizince přes území na základě mezinárodní smlouvy nebo na základě vyžádání příslušného orgánu členského státu Evropské unie nebo jiného státu, který uplatňuje společný postup 20 ) , jde-li o průvoz leteckou cestou."
    evidence := .parens (chars! "(2) Policie provádí průvoz cizince přes území na základě mezinárodní smlouvy nebo na základě vyžádání příslušného orgánu členského státu Evropské unie nebo jiného státu, který uplatňuje společný postup 20 ) , jde-li o průvoz leteckou cestou.")
    note := "Unbalanced parentheses in § 152 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_8fa3ea1f0473 : Fault :=
  { id := "f_8fa3ea1f0473"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s152, "4", some 8⟩
    words := "(4) Policie je oprávněna požádat o zajištění průvozu územím jiného státu na základě mezinárodní smlouvy. Vyžaduje-li předání cizince leteckou cestou do země určení mezipřistání na "
    evidence := .compilerNote "unbalanced parentheses in § 152 odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 152 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_8f67519d6a7d : Fault :=
  { id := "f_8f67519d6a7d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s154, "3/a", some 3⟩
    words := "a) pravomocného rozhodnutí soudu o trestu vyhoštění z území, 10 )"
    evidence := .parens (chars! "a) pravomocného rozhodnutí soudu o trestu vyhoštění z území, 10 )")
    note := "Unbalanced parentheses in § 154 odst. 3 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_0704cafa842e : Fault :=
  { id := "f_0704cafa842e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s154, "6", some 11⟩
    words := "(6) Cizinec označený za nežádoucí osobu je evidován v evidenci nežádoucích osob . Je-li důvodné nebezpečí, že cizinec označený za nežádoucí osobu může závažným způsobem narušit veř"
    evidence := .compilerNote "unbalanced parentheses in § 154 odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 154 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_c52d45bfc3cd : Fault :=
  { id := "f_c52d45bfc3cd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s156, "1/m", some 13⟩
    words := "m) předloží cestovní doklad vydaný jinému cizinci nebo cestovní doklad vydaný podle zvláštního právního předpisu 21 ) jako doklad vlastní,"
    evidence := .parens (chars! "m) předloží cestovní doklad vydaný jinému cizinci nebo cestovní doklad vydaný podle zvláštního právního předpisu 21 ) jako doklad vlastní,")
    note := "Unbalanced parentheses in § 156 odst. 1 písm. m) zákona č. 326/1999 Sb." }

noncomputable def f_3d7269a25c4a : Fault :=
  { id := "f_3d7269a25c4a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s157, "3", some 4⟩
    words := "(3) Dopravce uvedený v přímo použitelném předpisu Evropské unie 15a ) , jímž se stanoví pravidla, kterými se řídí opatření na ochranu hranic ve vztahu k osobám překračujícím hranic"
    evidence := .compilerNote "unbalanced parentheses in § 157 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 157 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_4a179cca7deb : Fault :=
  { id := "f_4a179cca7deb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s158, "1/b/15", some 21⟩
    words := "15. zákazu pobytu 46 ) , místu zákazu pobytu a době jeho trvání, datu nabytí právní moci rozhodnutí soudu nebo správního orgánu o zákazu pobytu včetně uvedení čísla jednacího a označení soudu nebo správního orgánu, který rozhodl o zákazu pobytu,"
    evidence := .parens (chars! "15. zákazu pobytu 46 ) , místu zákazu pobytu a době jeho trvání, datu nabytí právní moci rozhodnutí soudu nebo správního orgánu o zákazu pobytu včetně uvedení čísla jednacího a označení soudu nebo správního orgánu, který rozhodl o zákazu pobytu,")
    note := "Unbalanced parentheses in § 158 odst. 1 písm. b) bod 15 zákona č. 326/1999 Sb." }

theorem ok0 : [f_8b3efeb25764, f_aab02c351c78, f_27be47f0e9f3, f_1508dff6cc80, f_076c61b9dc40, f_5f82be87c255, f_eb1077f8d0f2, f_5f4b41734705, f_de171fff8245, f_98dcdbdaf93b].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_db9714296f3e, f_f459516f4aca, f_1aaf093d42b1, f_d73594e5f351, f_de0d806c7f4b, f_59d87a1419f4, f_df20cef09ab7, f_0689746f050a, f_fd4335a6d0d9, f_10e83f0e7729].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_c3b68e80a14d, f_57ddd73bdc42, f_0fdc35a87938, f_268e2367074a, f_4cd00940c678, f_6c74b3c5c59c, f_78e01bfb3a29, f_8a1af3d13ae8, f_20d7a771e3ad, f_1b3e8f66db17].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_d6280d10850e, f_855ede1e6494, f_1648711cc802, f_617f245bc71f, f_ae4d2aa92690, f_a68462b45818, f_eeeb8a715bbe, f_c82fe3d7ca67, f_47ef8781e0c1, f_b2f35e93cb3b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_b184ed5b5a14, f_eac63a9048e1, f_6aee941aad95, f_d2e2aa12011d, f_6766154953cf, f_8b30d1ef2da1, f_3bffc5f3e401, f_d0a64fca1145, f_1e4dd89885ce, f_d1b052d7a8df].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_c57cba4e4bff, f_e9ec3c76d71a, f_2851ed07c026, f_109edbfbdeac, f_58f05c3c058b, f_ab60763b10a0, f_584146eb440d, f_d14becf293fd, f_ada037177686, f_a1b79ab7c281].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_726f19dd879d, f_6177cf924890, f_d4e7f6b69395, f_54d6011d85bc, f_5bb7ade7f40e, f_5beecca1f63f, f_6280edbe8214, f_8d73f3e68557, f_c0bef38da264, f_3c0ddbd41ec8].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_dd566a2c513e, f_73957400618e, f_6188033ba6ba, f_f736f10152ef, f_bd3383fb1b41, f_4747aeee1927, f_c214840db1f0, f_798418f371ac, f_9abad6e5a6f1, f_a45cc8acb95c].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8cc4b84fbdec, f_d9f4522dbd29, f_93fde75cf1e8, f_8e206e6b8b8a, f_3bed43c715e9, f_aea302fdc467, f_22095ebde869, f_82e10ba81eb1, f_66381e555e0b, f_6b1e14f6dcb6].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_291333ed63da, f_cf8c71a42d7a, f_cebd0ab2d99d, f_ea9355d3f3cf, f_8fa3ea1f0473, f_8f67519d6a7d, f_0704cafa842e, f_c52d45bfc3cd, f_3d7269a25c4a, f_4a179cca7deb].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8b3efeb25764, f_aab02c351c78, f_27be47f0e9f3, f_1508dff6cc80, f_076c61b9dc40, f_5f82be87c255, f_eb1077f8d0f2, f_5f4b41734705, f_de171fff8245, f_98dcdbdaf93b, f_db9714296f3e, f_f459516f4aca, f_1aaf093d42b1, f_d73594e5f351, f_de0d806c7f4b, f_59d87a1419f4, f_df20cef09ab7, f_0689746f050a, f_fd4335a6d0d9, f_10e83f0e7729, f_c3b68e80a14d, f_57ddd73bdc42, f_0fdc35a87938, f_268e2367074a, f_4cd00940c678, f_6c74b3c5c59c, f_78e01bfb3a29, f_8a1af3d13ae8, f_20d7a771e3ad, f_1b3e8f66db17, f_d6280d10850e, f_855ede1e6494, f_1648711cc802, f_617f245bc71f, f_ae4d2aa92690, f_a68462b45818, f_eeeb8a715bbe, f_c82fe3d7ca67, f_47ef8781e0c1, f_b2f35e93cb3b, f_b184ed5b5a14, f_eac63a9048e1, f_6aee941aad95, f_d2e2aa12011d, f_6766154953cf, f_8b30d1ef2da1, f_3bffc5f3e401, f_d0a64fca1145, f_1e4dd89885ce, f_d1b052d7a8df, f_c57cba4e4bff, f_e9ec3c76d71a, f_2851ed07c026, f_109edbfbdeac, f_58f05c3c058b, f_ab60763b10a0, f_584146eb440d, f_d14becf293fd, f_ada037177686, f_a1b79ab7c281, f_726f19dd879d, f_6177cf924890, f_d4e7f6b69395, f_54d6011d85bc, f_5bb7ade7f40e, f_5beecca1f63f, f_6280edbe8214, f_8d73f3e68557, f_c0bef38da264, f_3c0ddbd41ec8, f_dd566a2c513e, f_73957400618e, f_6188033ba6ba, f_f736f10152ef, f_bd3383fb1b41, f_4747aeee1927, f_c214840db1f0, f_798418f371ac, f_9abad6e5a6f1, f_a45cc8acb95c, f_8cc4b84fbdec, f_d9f4522dbd29, f_93fde75cf1e8, f_8e206e6b8b8a, f_3bed43c715e9, f_aea302fdc467, f_22095ebde869, f_82e10ba81eb1, f_66381e555e0b, f_6b1e14f6dcb6, f_291333ed63da, f_cf8c71a42d7a, f_cebd0ab2d99d, f_ea9355d3f3cf, f_8fa3ea1f0473, f_8f67519d6a7d, f_0704cafa842e, f_c52d45bfc3cd, f_3d7269a25c4a, f_4a179cca7deb]

end CzLaw.Faults.Punctuation.F3
