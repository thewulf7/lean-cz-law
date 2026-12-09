import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_106.S0
import CzLaw.Acts.A2000_128.S0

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

noncomputable def f_f313c21ade83 : Fault :=
  { id := "f_f313c21ade83"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s10, "c", some 2⟩
    words := "c) k zajištění udržování čistoty ulic a jiných veřejných prostranství , k ochraně životního prostředí, zeleně v zástavbě a ostatní veřejné zeleně 3 ) (dále jen „veřejná zeleň“) a k užívání zařízení obce sloužících potřebám veřejnosti,"
    evidence := .parens (chars! "c) k zajištění udržování čistoty ulic a jiných veřejných prostranství , k ochraně životního prostředí, zeleně v zástavbě a ostatní veřejné zeleně 3 ) (dále jen „veřejná zeleň“) a k užívání zařízení obce sloužících potřebám veřejnosti,")
    note := "Unbalanced parentheses in § 10 písm. c) zákona č. 128/2000 Sb." }

noncomputable def f_8f6014cdea12 : Fault :=
  { id := "f_8f6014cdea12"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s102, "2/g", some 8⟩
    words := "g) na návrh tajemníka obecního úřadu jmenovat a odvolávat vedoucí odborů obecního úřadu v souladu se zvláštním zákonem 32b ) ; bez tohoto návrhu je jmenování nebo odvolání vedoucího odboru obecního úřadu neplatné,"
    evidence := .parens (chars! "g) na návrh tajemníka obecního úřadu jmenovat a odvolávat vedoucí odborů obecního úřadu v souladu se zvláštním zákonem 32b ) ; bez tohoto návrhu je jmenování nebo odvolání vedoucího odboru obecního úřadu neplatné,")
    note := "Unbalanced parentheses in § 102 odst. 2 písm. g) zákona č. 128/2000 Sb." }

noncomputable def f_b2d3e5ba018f : Fault :=
  { id := "f_b2d3e5ba018f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s102a, "2", some 1⟩
    words := "(2) Jestliže soud vyhoví návrhu na neplatnost voleb nebo hlasování, je rada obce ode dne právní moci rozhodnutí soudu do dne, ve kterém se koná ustavující zasedání nově zvoleného z"
    evidence := .compilerNote "unbalanced parentheses in § 102a odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 102a odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_044e7a37a0eb : Fault :=
  { id := "f_044e7a37a0eb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s103, "3", some 2⟩
    words := "(3) Starosta jmenuje a odvolává se souhlasem ředitele krajského úřadu tajemníka obecního úřadu v souladu se zvláštním zákonem 32b ) a stanoví jeho plat podle zvláštních předpisů; 33 ) bez souhlasu ředitele krajského úřadu je jmenování a odvolání tajemníka obecního úřadu neplatné."
    evidence := .parens (chars! "(3) Starosta jmenuje a odvolává se souhlasem ředitele krajského úřadu tajemníka obecního úřadu v souladu se zvláštním zákonem 32b ) a stanoví jeho plat podle zvláštních předpisů; 33 ) bez souhlasu ředitele krajského úřadu je jmenování a odvolání tajemníka obecního úřadu neplatné.")
    note := "Unbalanced parentheses in § 103 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_a94a101b6751 : Fault :=
  { id := "f_a94a101b6751"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s103, "4/b", some 5⟩
    words := "b) plní úkoly zaměstnavatele podle zvláštních předpisů, uzavírá a ukončuje pracovní poměr se zaměstnanci obce a stanoví jim plat podle zvláštních předpisů, 33 ) pokud není v obci tajemník obecního úřadu; vedoucí odboru jmenuje, odvolává a stanoví jim plat, jen není-li zřízena rada obce ,"
    evidence := .parens (chars! "b) plní úkoly zaměstnavatele podle zvláštních předpisů, uzavírá a ukončuje pracovní poměr se zaměstnanci obce a stanoví jim plat podle zvláštních předpisů, 33 ) pokud není v obci tajemník obecního úřadu; vedoucí odboru jmenuje, odvolává a stanoví jim plat, jen není-li zřízena rada obce ,")
    note := "Unbalanced parentheses in § 103 odst. 4 písm. b) zákona č. 128/2000 Sb." }

noncomputable def f_56eb8a91e6ef : Fault :=
  { id := "f_56eb8a91e6ef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s103, "4/e", some 8⟩
    words := "e) odpovídá za informování veřejnosti o činnosti obce , 34 )"
    evidence := .parens (chars! "e) odpovídá za informování veřejnosti o činnosti obce , 34 )")
    note := "Unbalanced parentheses in § 103 odst. 4 písm. e) zákona č. 128/2000 Sb." }

noncomputable def f_dc5be223414b : Fault :=
  { id := "f_dc5be223414b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s103a, "", none⟩
    words := "§ 103a Je-li to nezbytné v souvislosti s řešením mimořádné události podle zákona o integrovaném záchranném systému 60 ) , k zabránění jejího vzniku nebo k odstraňování jejích násle"
    evidence := .compilerNote "unbalanced parentheses in § 103a zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 103a zákona č. 128/2000 Sb." }

noncomputable def f_8825e0fa6613 : Fault :=
  { id := "f_8825e0fa6613"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s109, "3/a/3", some 6⟩
    words := "3. rozhoduje v případech stanovených tímto nebo zvláštním zákonem 34b ) ;"
    evidence := .parens (chars! "3. rozhoduje v případech stanovených tímto nebo zvláštním zákonem 34b ) ;")
    note := "Unbalanced parentheses in § 109 odst. 3 písm. a) bod 3 zákona č. 128/2000 Sb." }

noncomputable def f_d1cefa5628f0 : Fault :=
  { id := "f_d1cefa5628f0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s11, "2", some 1⟩
    words := "(2) Obec vykonávající rozšířenou působnost 3a ) ( § 66 ) může za podmínek stanovených v odstavci 1 vydávat nařízení obce pro správní obvod stanovený zvláštním právním předpisem."
    evidence := .parens (chars! "(2) Obec vykonávající rozšířenou působnost 3a ) ( § 66 ) může za podmínek stanovených v odstavci 1 vydávat nařízení obce pro správní obvod stanovený zvláštním právním předpisem.")
    note := "Unbalanced parentheses in § 11 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_1cffa63ccfcf : Fault :=
  { id := "f_1cffa63ccfcf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s110, "4/c", some 6⟩
    words := "c) stanoví podle zvláštních právních předpisů 33 ) platy všem zaměstnancům obce zařazeným do obecního úřadu,"
    evidence := .parens (chars! "c) stanoví podle zvláštních právních předpisů 33 ) platy všem zaměstnancům obce zařazeným do obecního úřadu,")
    note := "Unbalanced parentheses in § 110 odst. 4 písm. c) zákona č. 128/2000 Sb." }

noncomputable def f_42b8dfa1f737 : Fault :=
  { id := "f_42b8dfa1f737"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s111, "5", some 4⟩
    words := "(5) Obce mohou používat razítko obce v případech, kdy zvláštním zákonem není stanoveno povinné užívání úředního razítka s malým státním znakem. 34c )"
    evidence := .parens (chars! "(5) Obce mohou používat razítko obce v případech, kdy zvláštním zákonem není stanoveno povinné užívání úředního razítka s malým státním znakem. 34c )")
    note := "Unbalanced parentheses in § 111 odst. 5 zákona č. 128/2000 Sb." }

noncomputable def f_d1f0f61ee90e : Fault :=
  { id := "f_d1f0f61ee90e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s117, "3", some 2⟩
    words := "(3) Obec , v jejímž územním obvodu žije podle posledního sčítání lidu alespoň 10 % občanů obce hlásících se k národnosti jiné než české, zřizuje výbor pro národnostní menšiny, poku"
    evidence := .compilerNote "unbalanced parentheses in § 117 odst. 3 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 117 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_6e45e5c42c7b : Fault :=
  { id := "f_6e45e5c42c7b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s12, "", none⟩
    words := "§ 12 Způsob vyhlášení obecně závazných vyhlášek a nařízení obce (dále jen „právní předpis obce “) a podmínky nabytí platnosti a účinnosti právních předpisů obce stanoví zákon o Sbírce právních předpisů územních samosprávných celků a některých správních úřadů 57 ) ."
    evidence := .parens (chars! "§ 12 Způsob vyhlášení obecně závazných vyhlášek a nařízení obce (dále jen „právní předpis obce “) a podmínky nabytí platnosti a účinnosti právních předpisů obce stanoví zákon o Sbírce právních předpisů územních samosprávných celků a některých správních úřadů 57 ) .")
    note := "Unbalanced parentheses in § 12 zákona č. 128/2000 Sb." }

noncomputable def f_3e419fb57084 : Fault :=
  { id := "f_3e419fb57084"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s124, "6", some 5⟩
    words := "(6) Ustanovení odstavců 1 až 5 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti obcí upraveny zvláštním právním předpisem 37 ) ."
    evidence := .parens (chars! "(6) Ustanovení odstavců 1 až 5 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti obcí upraveny zvláštním právním předpisem 37 ) .")
    note := "Unbalanced parentheses in § 124 odst. 6 zákona č. 128/2000 Sb." }

noncomputable def f_20624c9b3e28 : Fault :=
  { id := "f_20624c9b3e28"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s127, "5", some 4⟩
    words := "(5) Ustanovení odstavců 1 až 4 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti obcí upraveny zvláštním právním předpisem 37 ) ."
    evidence := .parens (chars! "(5) Ustanovení odstavců 1 až 4 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti obcí upraveny zvláštním právním předpisem 37 ) .")
    note := "Unbalanced parentheses in § 127 odst. 5 zákona č. 128/2000 Sb." }

noncomputable def f_303b208e0caa : Fault :=
  { id := "f_303b208e0caa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s13, "2", some 1⟩
    words := "(2) Státní orgány a orgány kraje poskytují obci na požádání bezplatně údaje a informace pro výkon její působnosti. Tuto povinnost mají i obce vůči státním orgánům a orgánům kraje. Ochrana údajů a utajovaných informací podle zvláštních právních předpisů 4 ) zůstává nedotčena."
    evidence := .parens (chars! "(2) Státní orgány a orgány kraje poskytují obci na požádání bezplatně údaje a informace pro výkon její působnosti. Tuto povinnost mají i obce vůči státním orgánům a orgánům kraje. Ochrana údajů a utajovaných informací podle zvláštních právních předpisů 4 ) zůstává nedotčena.")
    note := "Unbalanced parentheses in § 13 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_55eab6411d6c : Fault :=
  { id := "f_55eab6411d6c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s132, "1", some 0⟩
    words := "(1) Svěřenou věc z vlastnictví statutárního města lze městskému obvodu nebo městské části odejmout za účelem, pro který lze majetek vyvlastnit podle zvláštního právního předpisu 39a ) nebo se souhlasem městského obvodu nebo městské části."
    evidence := .parens (chars! "(1) Svěřenou věc z vlastnictví statutárního města lze městskému obvodu nebo městské části odejmout za účelem, pro který lze majetek vyvlastnit podle zvláštního právního předpisu 39a ) nebo se souhlasem městského obvodu nebo městské části.")
    note := "Unbalanced parentheses in § 132 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_02fcba50dc4c : Fault :=
  { id := "f_02fcba50dc4c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s133, "e", some 4⟩
    words := "e) uzavření smlouvy o přijetí a poskytnutí úvěru nebo zápůjčky, o poskytnutí výpůjčky, o poskytnutí dotace, o poskytnutí návratné finanční výpomoci, o převzetí dluhu, o převzetí ručitelského závazku, o přistoupení k závazku a smlouvy o společnosti 44 ) ,"
    evidence := .parens (chars! "e) uzavření smlouvy o přijetí a poskytnutí úvěru nebo zápůjčky, o poskytnutí výpůjčky, o poskytnutí dotace, o poskytnutí návratné finanční výpomoci, o převzetí dluhu, o převzetí ručitelského závazku, o přistoupení k závazku a smlouvy o společnosti 44 ) ,")
    note := "Unbalanced parentheses in § 133 písm. e) zákona č. 128/2000 Sb." }

noncomputable def f_e80007154241 : Fault :=
  { id := "f_e80007154241"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s141, "4", some 3⟩
    words := "(4) Statutární město, městský obvod nebo městská část územně členěného statutárního města mohou používat vlastní razítko v případech, kdy zvláštním zákonem není stanoveno povinné u"
    evidence := .compilerNote "unbalanced parentheses in § 141 odst. 4 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 141 odst. 4 zákona č. 128/2000 Sb." }

noncomputable def f_b300f62653a5 : Fault :=
  { id := "f_b300f62653a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s147, "4", some 5⟩
    words := "(4) Rozhodnutí orgánů měst Brno, Ostrava a Plzeň vydaná ve správním řízení, přezkoumává příslušný krajský úřad. Řízení o přezkoumání rozhodnutí 16 ) orgánů těchto měst probíhající před příslušným ústředním správním úřadem a neskončená ke dni účinnosti tohoto ustanovení se dokončí podle dosavadních předpisů."
    evidence := .parens (chars! "(4) Rozhodnutí orgánů měst Brno, Ostrava a Plzeň vydaná ve správním řízení, přezkoumává příslušný krajský úřad. Řízení o přezkoumání rozhodnutí 16 ) orgánů těchto měst probíhající před příslušným ústředním správním úřadem a neskončená ke dni účinnosti tohoto ustanovení se dokončí podle dosavadních předpisů.")
    note := "Unbalanced parentheses in § 147 odst. 4 zákona č. 128/2000 Sb." }

noncomputable def f_c9d06aa90a32 : Fault :=
  { id := "f_c9d06aa90a32"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s149b, "1", some 0⟩
    words := "(1) Úkony podle občanského zákoníku 45 ) spočívající v doporučení k uzavření smlouvy o nájmu bytu zvláštního určení, který byl zřízen ze státních prostředků nebo přispěl-li stát na jeho zřízení, a v předchozím souhlasu s výpovědí z nájmu tohoto bytu činí obecní úřad obce s rozšířenou působností v přenesené působnosti."
    evidence := .parens (chars! "(1) Úkony podle občanského zákoníku 45 ) spočívající v doporučení k uzavření smlouvy o nájmu bytu zvláštního určení, který byl zřízen ze státních prostředků nebo přispěl-li stát na jeho zřízení, a v předchozím souhlasu s výpovědí z nájmu tohoto bytu činí obecní úřad obce s rozšířenou působností v přenesené působnosti.")
    note := "Unbalanced parentheses in § 149b odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_ba7ebcb8c8fe : Fault :=
  { id := "f_ba7ebcb8c8fe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s149b, "2", some 1⟩
    words := "(2) Jestliže za podmínek stanovených občanským zákoníkem 46 ) starosta nebo ten, kdo je podle tohoto zákona oprávněn starostu zastupovat, zaznamenává zůstavitelovu poslední vůli, č"
    evidence := .compilerNote "unbalanced parentheses in § 149b odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 149b odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_a24bc0249b98 : Fault :=
  { id := "f_a24bc0249b98"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s149b, "3", some 2⟩
    words := "(3) Výkon funkce veřejného opatrovníka podle občanského zákoníku 47 ) obcí je výkonem přenesené působnosti."
    evidence := .parens (chars! "(3) Výkon funkce veřejného opatrovníka podle občanského zákoníku 47 ) obcí je výkonem přenesené působnosti.")
    note := "Unbalanced parentheses in § 149b odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_53c171ba861d : Fault :=
  { id := "f_53c171ba861d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s152, "5", some 4⟩
    words := "(5) Zvláštní odborná způsobilost ověřená zkouškou podle právních předpisů platných v době od 24. listopadu 1990 do nabytí účinnosti tohoto zákona 41 ) se považuje za zvláštní odbornou způsobilost prokázanou podle tohoto zákona."
    evidence := .parens (chars! "(5) Zvláštní odborná způsobilost ověřená zkouškou podle právních předpisů platných v době od 24. listopadu 1990 do nabytí účinnosti tohoto zákona 41 ) se považuje za zvláštní odbornou způsobilost prokázanou podle tohoto zákona.")
    note := "Unbalanced parentheses in § 152 odst. 5 zákona č. 128/2000 Sb." }

noncomputable def f_7a28b876f34c : Fault :=
  { id := "f_7a28b876f34c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s16, "1/b", some 2⟩
    words := "b) je v obci hlášena k trvalému pobytu. 6 )"
    evidence := .parens (chars! "b) je v obci hlášena k trvalému pobytu. 6 )")
    note := "Unbalanced parentheses in § 16 odst. 1 písm. b) zákona č. 128/2000 Sb." }

noncomputable def f_d96aab3471fc : Fault :=
  { id := "f_d96aab3471fc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s16, "2/a", some 4⟩
    words := "a) volit a být volen do zastupitelstva obce za podmínek stanovených zvláštním zákonem, 7 )"
    evidence := .parens (chars! "a) volit a být volen do zastupitelstva obce za podmínek stanovených zvláštním zákonem, 7 )")
    note := "Unbalanced parentheses in § 16 odst. 2 písm. a) zákona č. 128/2000 Sb." }

noncomputable def f_12bad3bbe1c7 : Fault :=
  { id := "f_12bad3bbe1c7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s16, "2/b", some 5⟩
    words := "b) hlasovat v místním referendu za podmínek stanovených zvláštním zákonem, 8 )"
    evidence := .parens (chars! "b) hlasovat v místním referendu za podmínek stanovených zvláštním zákonem, 8 )")
    note := "Unbalanced parentheses in § 16 odst. 2 písm. b) zákona č. 128/2000 Sb." }

noncomputable def f_51d6ae52f331 : Fault :=
  { id := "f_51d6ae52f331"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s18, "1", some 0⟩
    words := "(1) Každá část území České republiky je součástí území některé obce , nestanoví-li zvláštní zákon jinak. 9 )"
    evidence := .parens (chars! "(1) Každá část území České republiky je součástí území některé obce , nestanoví-li zvláštní zákon jinak. 9 )")
    note := "Unbalanced parentheses in § 18 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_6d280b7dd472 : Fault :=
  { id := "f_6d280b7dd472"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s19, "4", some 3⟩
    words := "(4) Dohodu o sloučení obcí nebo o připojení obce lze uzavřít na základě rozhodnutí zastupitelstev dotčených obcí , pokud do 30 dnů od zveřejnění tohoto rozhodnutí není podán návrh "
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 4 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 19 odst. 4 zákona č. 128/2000 Sb." }

noncomputable def f_518dface6c7e : Fault :=
  { id := "f_518dface6c7e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s20a, "", none⟩
    words := "§ 20a Nová obec může vzniknout oddělením části obce , popřípadě změnou nebo zrušením vojenského újezdu. 9 )"
    evidence := .parens (chars! "§ 20a Nová obec může vzniknout oddělením části obce , popřípadě změnou nebo zrušením vojenského újezdu. 9 )")
    note := "Unbalanced parentheses in § 20a zákona č. 128/2000 Sb." }

noncomputable def f_c1e0580bb69c : Fault :=
  { id := "f_c1e0580bb69c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s21, "2", some 1⟩
    words := "(2) V té části obce , která se chce oddělit, ustaví občané obce přípravný výbor. Přípravný výbor tvoří oprávněný občan 10 ) a jeho zástupci. Lze ustavit pouze jeden přípravný výbor"
    evidence := .compilerNote "unbalanced parentheses in § 21 odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 21 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_fd421cf61028 : Fault :=
  { id := "f_fd421cf61028"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s21, "3/d", some 6⟩
    words := "d) je účastníkem řízení o oddělení části obce ; nemůže však podat návrh na oddělení části obce krajskému úřadu. 11 )"
    evidence := .parens (chars! "d) je účastníkem řízení o oddělení části obce ; nemůže však podat návrh na oddělení části obce krajskému úřadu. 11 )")
    note := "Unbalanced parentheses in § 21 odst. 3 písm. d) zákona č. 128/2000 Sb." }

noncomputable def f_47ee263b94cb : Fault :=
  { id := "f_47ee263b94cb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s22, "1", some 0⟩
    words := "(1) O oddělení části obce rozhoduje krajský úřad v přenesené působnosti na návrh obce , který podá obec na základě kladného výsledku místního referenda konaného v té části obce , k"
    evidence := .compilerNote "unbalanced parentheses in § 22 odst. 1 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 22 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_91d53b8f4c73 : Fault :=
  { id := "f_91d53b8f4c73"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s28, "3", some 2⟩
    words := "(3) Ke vzniku, změně názvu nebo zániku části obce a k pojmenování, přejmenování nebo zániku ulice nebo jiného veřejného prostranství dochází zápisem do základního registru územní identifikace, adres a nemovitostí 42 ) ."
    evidence := .parens (chars! "(3) Ke vzniku, změně názvu nebo zániku části obce a k pojmenování, přejmenování nebo zániku ulice nebo jiného veřejného prostranství dochází zápisem do základního registru územní identifikace, adres a nemovitostí 42 ) .")
    note := "Unbalanced parentheses in § 28 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_a79f4bcbd43f : Fault :=
  { id := "f_a79f4bcbd43f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s29, "2", some 1⟩
    words := "(2) V obci obývané příslušníky národnostních menšin se název obce , jejích částí, ulic a jiných veřejných prostranství a označení budov státních orgánů a územních samosprávných cel"
    evidence := .compilerNote "unbalanced parentheses in § 29 odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 29 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_10ccde39a1a9 : Fault :=
  { id := "f_10ccde39a1a9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s31, "1", some 0⟩
    words := "(1) Budova 13 ) musí být označena popisným číslem, pokud není dále stanoveno jinak."
    evidence := .parens (chars! "(1) Budova 13 ) musí být označena popisným číslem, pokud není dále stanoveno jinak.")
    note := "Unbalanced parentheses in § 31 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_f3c6dfb25fc9 : Fault :=
  { id := "f_f3c6dfb25fc9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s31, "3", some 8⟩
    words := "(3) Samostatnými popisnými a evidenčními čísly se neoznačují příslušenství budovy 13a ) , která jsou součástí jednoho celku."
    evidence := .parens (chars! "(3) Samostatnými popisnými a evidenčními čísly se neoznačují příslušenství budovy 13a ) , která jsou součástí jednoho celku.")
    note := "Unbalanced parentheses in § 31 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_10458e2eafef : Fault :=
  { id := "f_10458e2eafef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s31a, "1/a", some 1⟩
    words := "a) v případě nově vzniklé budovy, která je stavbou vyžadující povolení podle stavebního zákona , na základě písemné výzvy příslušného stavebního úřadu 13b ) ,"
    evidence := .parens (chars! "a) v případě nově vzniklé budovy, která je stavbou vyžadující povolení podle stavebního zákona , na základě písemné výzvy příslušného stavebního úřadu 13b ) ,")
    note := "Unbalanced parentheses in § 31a odst. 1 písm. a) zákona č. 128/2000 Sb." }

noncomputable def f_39cb8936c746 : Fault :=
  { id := "f_39cb8936c746"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s31a, "7", some 8⟩
    words := "(7) K očíslování, přečíslování nebo zrušení číslování budovy dochází zápisem do základního registru územní identifikace, adres a nemovitostí . 42 )"
    evidence := .parens (chars! "(7) K očíslování, přečíslování nebo zrušení číslování budovy dochází zápisem do základního registru územní identifikace, adres a nemovitostí . 42 )")
    note := "Unbalanced parentheses in § 31a odst. 7 zákona č. 128/2000 Sb." }

noncomputable def f_08be3ee114b4 : Fault :=
  { id := "f_08be3ee114b4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s35a, "2", some 1⟩
    words := "(2) Obce mohou zřizovat obecní policii . Zřízení a činnost obecní policie upravuje zvláštní zákon. 13c )"
    evidence := .parens (chars! "(2) Obce mohou zřizovat obecní policii . Zřízení a činnost obecní policie upravuje zvláštní zákon. 13c )")
    note := "Unbalanced parentheses in § 35a odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_25dd3aff2d6e : Fault :=
  { id := "f_25dd3aff2d6e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s38, "2", some 1⟩
    words := "(2) Majetek obce musí být chráněn před zničením, poškozením, odcizením nebo zneužitím. S nepotřebným majetkem obec naloží způsoby a za podmínek stanovených zvláštními předpisy, 15 ) pokud tento zákon nestanoví jinak."
    evidence := .parens (chars! "(2) Majetek obce musí být chráněn před zničením, poškozením, odcizením nebo zneužitím. S nepotřebným majetkem obec naloží způsoby a za podmínek stanovených zvláštními předpisy, 15 ) pokud tento zákon nestanoví jinak.")
    note := "Unbalanced parentheses in § 38 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_6312f04beaf2 : Fault :=
  { id := "f_6312f04beaf2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s39, "1", some 0⟩
    words := "(1) Záměr obce prodat, směnit, darovat, pronajmout, propachtovat nebo vypůjčit hmotnou nemovitou věc nebo právo stavby anebo je přenechat jako výprosu a záměr obce smluvně zřídit p"
    evidence := .compilerNote "unbalanced parentheses in § 39 odst. 1 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 39 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_d1170654a726 : Fault :=
  { id := "f_d1170654a726"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s39, "3", some 2⟩
    words := "(3) Ustanovení odstavce 1 se nepoužije, jde-li o pronájem bytů nebo hrobových míst anebo o pronájem, pacht nebo výpůjčku majetku obce na dobu kratší než 30 dnů nebo jde-li o pronájem, pacht, výprosu nebo výpůjčku právnické osobě zřízené nebo založené obcí nebo právnické osobě, kterou obec ovládá 49 ) ."
    evidence := .parens (chars! "(3) Ustanovení odstavce 1 se nepoužije, jde-li o pronájem bytů nebo hrobových míst anebo o pronájem, pacht nebo výpůjčku majetku obce na dobu kratší než 30 dnů nebo jde-li o pronájem, pacht, výprosu nebo výpůjčku právnické osobě zřízené nebo založené obcí nebo právnické osobě, kterou obec ovládá 49 ) .")
    note := "Unbalanced parentheses in § 39 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_21a3ad2707ca : Fault :=
  { id := "f_21a3ad2707ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s39b, "1/b", some 2⟩
    words := "b) zastavěného stavebního pozemku 61 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a práva hospodařit Ředitelství silnic a dálnic s. p., které má právo s veřejně prospěšnou stavbou hospodařit,"
    evidence := .parens (chars! "b) zastavěného stavebního pozemku 61 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a práva hospodařit Ředitelství silnic a dálnic s. p., které má právo s veřejně prospěšnou stavbou hospodařit,")
    note := "Unbalanced parentheses in § 39b odst. 1 písm. b) zákona č. 128/2000 Sb." }

noncomputable def f_aef8a0bc7ca2 : Fault :=
  { id := "f_aef8a0bc7ca2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s39b, "1/d", some 4⟩
    words := "d) zastavěného stavebního pozemku 61 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a příslušnosti hospodařit té organizační složky státu nebo státní organizace , která je příslušná s veřejně prospěšnou stavbou hospodařit,"
    evidence := .parens (chars! "d) zastavěného stavebního pozemku 61 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a příslušnosti hospodařit té organizační složky státu nebo státní organizace , která je příslušná s veřejně prospěšnou stavbou hospodařit,")
    note := "Unbalanced parentheses in § 39b odst. 1 písm. d) zákona č. 128/2000 Sb." }

noncomputable def f_96562aab4633 : Fault :=
  { id := "f_96562aab4633"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s40, "", none⟩
    words := "§ 40 Informace týkající se nabytí věci obcí nebo dobrovolným svazkem obcí (dále jen „svazek obcí “) v dražbě, ve veřejné soutěži o nejvhodnější nabídku nebo o jejím nabytí jiným ob"
    evidence := .compilerNote "unbalanced parentheses in § 40 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 40 zákona č. 128/2000 Sb." }

noncomputable def f_634c6d6731a2 : Fault :=
  { id := "f_634c6d6731a2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s42, "3", some 2⟩
    words := "(3) Přezkoumání hospodaření upravuje zvláštní právní předpis. 15b )"
    evidence := .parens (chars! "(3) Přezkoumání hospodaření upravuje zvláštní právní předpis. 15b )")
    note := "Unbalanced parentheses in § 42 odst. 3 zákona č. 128/2000 Sb." }

noncomputable def f_ce7c774ed769 : Fault :=
  { id := "f_ce7c774ed769"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s47, "", none⟩
    words := "§ 47 Na spolupráci mezi obcemi nelze užít ustanovení občanského zákoníku o spolku 18 ) a o smlouvě o společnosti 44 ) ."
    evidence := .parens (chars! "§ 47 Na spolupráci mezi obcemi nelze užít ustanovení občanského zákoníku o spolku 18 ) a o smlouvě o společnosti 44 ) .")
    note := "Unbalanced parentheses in § 47 zákona č. 128/2000 Sb." }

noncomputable def f_941302c56329 : Fault :=
  { id := "f_941302c56329"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s53e, "1", some 0⟩
    words := "(1) Výkon správních činností 59 ) může obec zajišťovat prostřednictvím zaměstnance společenství obcí , jehož je obec členem, za podmínek upravených stanovami společenství obcí a na základě dohody mezi společenstvím obcí a členskou obcí ."
    evidence := .parens (chars! "(1) Výkon správních činností 59 ) může obec zajišťovat prostřednictvím zaměstnance společenství obcí , jehož je obec členem, za podmínek upravených stanovami společenství obcí a na základě dohody mezi společenstvím obcí a členskou obcí .")
    note := "Unbalanced parentheses in § 53e odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_216d21af8b5e : Fault :=
  { id := "f_216d21af8b5e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s53g, "1", some 0⟩
    words := "(1) Plnění svých úkolů, které nejsou výkonem správní činnosti 59 ) , může obec zajišťovat prostřednictvím"
    evidence := .parens (chars! "(1) Plnění svých úkolů, které nejsou výkonem správní činnosti 59 ) , může obec zajišťovat prostřednictvím")
    note := "Unbalanced parentheses in § 53g odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_d5c7ff234712 : Fault :=
  { id := "f_d5c7ff234712"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s54, "", none⟩
    words := "§ 54 Spolupráce s právnickými a fyzickými osobami Na spolupráci mezi obcemi a právnickými a fyzickými osobami v občanskoprávních vztazích lze použít ustanovení občanského zákoníku o spolku 18 ) a o smlouvě o společnosti 44 ) ."
    evidence := .parens (chars! "§ 54 Spolupráce s právnickými a fyzickými osobami Na spolupráci mezi obcemi a právnickými a fyzickými osobami v občanskoprávních vztazích lze použít ustanovení občanského zákoníku o spolku 18 ) a o smlouvě o společnosti 44 ) .")
    note := "Unbalanced parentheses in § 54 zákona č. 128/2000 Sb." }

noncomputable def f_e1b4b9bfd143 : Fault :=
  { id := "f_e1b4b9bfd143"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s60, "", none⟩
    words := "§ 60 Volby do zastupitelstev v obcích a místní referendum upravují zvláštní zákony. 7 ) , 8 )"
    evidence := .parens (chars! "§ 60 Volby do zastupitelstev v obcích a místní referendum upravují zvláštní zákony. 7 ) , 8 )")
    note := "Unbalanced parentheses in § 60 zákona č. 128/2000 Sb." }

noncomputable def f_c9c2a7e6d587 : Fault :=
  { id := "f_c9c2a7e6d587"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s64, "2", some 1⟩
    words := "(2) Obce s pověřeným obecním úřadem stanoví zvláštní zákon. 18b )"
    evidence := .parens (chars! "(2) Obce s pověřeným obecním úřadem stanoví zvláštní zákon. 18b )")
    note := "Unbalanced parentheses in § 64 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_fcfcae3c3b4d : Fault :=
  { id := "f_fcfcae3c3b4d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s65, "2", some 1⟩
    words := "(2) Rozhodnutí krajského úřadu podle odstavce 1 se zveřejní nejméně po dobu 15 dnů na úřední desce 3b ) obecního úřadu obce , jejíž orgán nevykonával podle odstavce 1 přenesenou působnost nebo její část. Rozhodnutí krajského úřadu podle odstavce 1 se zveřejní v rejstříku převodů agend orgánů veřejné moci 58 ) ."
    evidence := .parens (chars! "(2) Rozhodnutí krajského úřadu podle odstavce 1 se zveřejní nejméně po dobu 15 dnů na úřední desce 3b ) obecního úřadu obce , jejíž orgán nevykonával podle odstavce 1 přenesenou působnost nebo její část. Rozhodnutí krajského úřadu podle odstavce 1 se zveřejní v rejstříku převodů agend orgánů veřejné moci 58 ) .")
    note := "Unbalanced parentheses in § 65 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_9d45452a0fe0 : Fault :=
  { id := "f_9d45452a0fe0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s65a, "2", some 1⟩
    words := "(2) Rozhodnutí Ministerstva vnitra podle odstavce 1 se zveřejní na úřední desce 3b ) pověřeného obecního úřadu, který nevykonával podle odstavce 1 přenesenou působnost nebo její čá"
    evidence := .compilerNote "unbalanced parentheses in § 65a odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 65a odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_474cb9446f73 : Fault :=
  { id := "f_474cb9446f73"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s66, "2", some 1⟩
    words := "(2) Obce s rozšířenou působností určuje zvláštní zákon. 18c )"
    evidence := .parens (chars! "(2) Obce s rozšířenou působností určuje zvláštní zákon. 18c )")
    note := "Unbalanced parentheses in § 66 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_681ccb4ff7a0 : Fault :=
  { id := "f_681ccb4ff7a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s66b, "2", some 1⟩
    words := "(2) Rozhodnutí Ministerstva vnitra podle odstavce 1 se zveřejní na úřední desce 3b ) obecního úřadu obce s rozšířenou působností, který nevykonával podle odstavce 1 přenesenou půso"
    evidence := .compilerNote "unbalanced parentheses in § 66b odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 66b odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_b1d47a4d4ec7 : Fault :=
  { id := "f_b1d47a4d4ec7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s66c, "2", some 1⟩
    words := "(2) Obec , která je smluvní stranou veřejnoprávní smlouvy, ji bezodkladně poté, co byla uzavřena, zveřejní na úřední desce nejméně po dobu 15 dnů. Současně se uzavřená veřejnoprávn"
    evidence := .compilerNote "unbalanced parentheses in § 66c odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 66c odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_69dc993178e4 : Fault :=
  { id := "f_69dc993178e4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s71, "2", some 3⟩
    words := "(2) Neuvolněnému členovi zastupitelstva obce poskytne zaměstnavatel pro výkon funkce pracovní volno s náhradou mzdy nebo platu; rozsah doby nezbytně nutný k výkonu funkce určí obec"
    evidence := .compilerNote "unbalanced parentheses in § 71 odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 71 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_24f12237c2c1 : Fault :=
  { id := "f_24f12237c2c1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s72, "8", some 7⟩
    words := "(8) Uvolněnému členovi zastupitelstva obce za každý kalendářní den od prvního do čtrnáctého kalendářního dne dočasné pracovní neschopnosti nebo karantény náleží odměna ve výši 60 %"
    evidence := .compilerNote "unbalanced parentheses in § 72 odst. 8 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 72 odst. 8 zákona č. 128/2000 Sb." }

noncomputable def f_43f822ffb06a : Fault :=
  { id := "f_43f822ffb06a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s73, "5", some 4⟩
    words := "(5) Při určení výše odměny člena zastupitelstva obce se vychází z počtu obyvatel obce 52 ) , kteří byli hlášeni v obci k trvalému pobytu k 1. lednu kalendářního roku, ve kterém se konaly volby do zastupitelstva obce ."
    evidence := .parens (chars! "(5) Při určení výše odměny člena zastupitelstva obce se vychází z počtu obyvatel obce 52 ) , kteří byli hlášeni v obci k trvalému pobytu k 1. lednu kalendářního roku, ve kterém se konaly volby do zastupitelstva obce .")
    note := "Unbalanced parentheses in § 73 odst. 5 zákona č. 128/2000 Sb." }

noncomputable def f_f809a2bb97f6 : Fault :=
  { id := "f_f809a2bb97f6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s74, "1", some 0⟩
    words := "(1) Neuvolněnému členovi zastupitelstva obce , který je oprávněn k přijímání projevu vůle snoubenců, že spolu vstupují do manželství 53 ) , může zastupitelstvo obce s přihlédnutím "
    evidence := .compilerNote "unbalanced parentheses in § 74 odst. 1 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 74 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_c17469856004 : Fault :=
  { id := "f_c17469856004"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s80, "1/a", some 1⟩
    words := "a) příspěvek na úhradu zvýšených nákladů na úpravu zevnějšku, jde-li o starostu, místostarostu nebo člena zastupitelstva obce pověřeného k přijímání projevu vůle snoubenců, že spolu vstupují do manželství 53 ) ,"
    evidence := .parens (chars! "a) příspěvek na úhradu zvýšených nákladů na úpravu zevnějšku, jde-li o starostu, místostarostu nebo člena zastupitelstva obce pověřeného k přijímání projevu vůle snoubenců, že spolu vstupují do manželství 53 ) ,")
    note := "Unbalanced parentheses in § 80 odst. 1 písm. a) zákona č. 128/2000 Sb." }

noncomputable def f_416b090f1acc : Fault :=
  { id := "f_416b090f1acc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s81, "1", some 0⟩
    words := "(1) Členovi zastupitelstva obce náleží v souvislosti s výkonem jeho funkce cestovní náhrady ve výši a za podmínek stanovených právními předpisy platnými pro zaměstnance obce 55 ) a v jejich mezích podle pravidel pro poskytování cestovních náhrad členům zastupitelstva obce , stanovených zastupitelstvem obce ."
    evidence := .parens (chars! "(1) Členovi zastupitelstva obce náleží v souvislosti s výkonem jeho funkce cestovní náhrady ve výši a za podmínek stanovených právními předpisy platnými pro zaměstnance obce 55 ) a v jejich mezích podle pravidel pro poskytování cestovních náhrad členům zastupitelstva obce , stanovených zastupitelstvem obce .")
    note := "Unbalanced parentheses in § 81 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_de865d8b8d3f : Fault :=
  { id := "f_de865d8b8d3f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s81a, "1", some 0⟩
    words := "(1) Uvolněný člen zastupitelstva obce má nárok na dovolenou v délce 5 týdnů za kalendářní rok, přičemž nejvýše 25 dnů dovolené může připadnout na pondělí až pátek, pokud tento den není svátkem 56 ) ."
    evidence := .parens (chars! "(1) Uvolněný člen zastupitelstva obce má nárok na dovolenou v délce 5 týdnů za kalendářní rok, přičemž nejvýše 25 dnů dovolené může připadnout na pondělí až pátek, pokud tento den není svátkem 56 ) .")
    note := "Unbalanced parentheses in § 81a odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_1bc0f8e2c0bf : Fault :=
  { id := "f_1bc0f8e2c0bf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s84, "2/e", some 6⟩
    words := "e) rozhodovat o založení nebo rušení právnických osob, schvalovat jejich zakladatelské listiny, společenské smlouvy, zakládací smlouvy a stanovy, včetně jejich změn, a rozhodovat o účasti v již založených právnických osobách, 29 )"
    evidence := .parens (chars! "e) rozhodovat o založení nebo rušení právnických osob, schvalovat jejich zakladatelské listiny, společenské smlouvy, zakládací smlouvy a stanovy, včetně jejich změn, a rozhodovat o účasti v již založených právnických osobách, 29 )")
    note := "Unbalanced parentheses in § 84 odst. 2 písm. e) zákona č. 128/2000 Sb." }

noncomputable def f_4f84a9104386 : Fault :=
  { id := "f_4f84a9104386"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s84, "2/x", some 24⟩
    words := "x) rozhodovat o zřízení, sloučení, splynutí, rozdělení a zrušení veřejného neziskového ústavního zdravotnického zařízení, navrhovat zástupce do jeho dozorčí rady a rozhodovat o pře"
    evidence := .compilerNote "unbalanced parentheses in § 84 odst. 2 písm. x) zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 84 odst. 2 písm. x) zákona č. 128/2000 Sb." }

noncomputable def f_88eea3bfa539 : Fault :=
  { id := "f_88eea3bfa539"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s85, "c", some 2⟩
    words := "c) poskytování dotací a návratných finančních výpomocí nad 250 000 Kč v jednotlivém případě fyzickým nebo právnickým osobám a uzavření veřejnoprávních smluv o jejich poskytnutí, ne"
    evidence := .compilerNote "unbalanced parentheses in § 85 písm. c) zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 85 písm. c) zákona č. 128/2000 Sb." }

noncomputable def f_6b42e58ad3fa : Fault :=
  { id := "f_6b42e58ad3fa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s85, "d", some 3⟩
    words := "d) uzavření smlouvy o společnosti 44 ) a poskytování majetkových hodnot podle smlouvy o společnosti 44 ) , jejíž je obec společníkem,"
    evidence := .parens (chars! "d) uzavření smlouvy o společnosti 44 ) a poskytování majetkových hodnot podle smlouvy o společnosti 44 ) , jejíž je obec společníkem,")
    note := "Unbalanced parentheses in § 85 písm. d) zákona č. 128/2000 Sb." }

noncomputable def f_dbc2ff271af9 : Fault :=
  { id := "f_dbc2ff271af9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s85, "j", some 9⟩
    words := "j) uzavření smlouvy o přijetí a poskytnutí úvěru nebo zápůjčky, o převzetí dluhu, o převzetí ručitelského závazku s výjimkou převzetí ručitelského závazku na základě smlouvy o spolupráci podle zákona o podpoře bydlení, o přistoupení k závazku a smlouvy o společnosti 44 ) ,"
    evidence := .parens (chars! "j) uzavření smlouvy o přijetí a poskytnutí úvěru nebo zápůjčky, o převzetí dluhu, o převzetí ručitelského závazku s výjimkou převzetí ručitelského závazku na základě smlouvy o spolupráci podle zákona o podpoře bydlení, o přistoupení k závazku a smlouvy o společnosti 44 ) ,")
    note := "Unbalanced parentheses in § 85 písm. j) zákona č. 128/2000 Sb." }

noncomputable def f_cc2630ab025a : Fault :=
  { id := "f_cc2630ab025a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s87, "", none⟩
    words := "§ 87 K platnému usnesení zastupitelstva obce , rozhodnutí nebo volbě je třeba souhlasu nadpoloviční většiny všech členů zastupitelstva obce , nestanoví-li zvláštní právní předpis jinak 31a ) ."
    evidence := .parens (chars! "§ 87 K platnému usnesení zastupitelstva obce , rozhodnutí nebo volbě je třeba souhlasu nadpoloviční většiny všech členů zastupitelstva obce , nestanoví-li zvláštní právní předpis jinak 31a ) .")
    note := "Unbalanced parentheses in § 87 zákona č. 128/2000 Sb." }

theorem ok0 : [f_8b3efeb25764, f_aab02c351c78, f_27be47f0e9f3, f_1508dff6cc80, f_076c61b9dc40, f_5f82be87c255, f_eb1077f8d0f2, f_5f4b41734705, f_de171fff8245, f_98dcdbdaf93b].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_db9714296f3e, f_f459516f4aca, f_1aaf093d42b1, f_d73594e5f351, f_de0d806c7f4b, f_59d87a1419f4, f_df20cef09ab7, f_0689746f050a, f_fd4335a6d0d9, f_10e83f0e7729].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_c3b68e80a14d, f_57ddd73bdc42, f_0fdc35a87938, f_268e2367074a, f_4cd00940c678, f_6c74b3c5c59c, f_78e01bfb3a29, f_8a1af3d13ae8, f_20d7a771e3ad, f_f313c21ade83].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_8f6014cdea12, f_b2d3e5ba018f, f_044e7a37a0eb, f_a94a101b6751, f_56eb8a91e6ef, f_dc5be223414b, f_8825e0fa6613, f_d1cefa5628f0, f_1cffa63ccfcf, f_42b8dfa1f737].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_d1f0f61ee90e, f_6e45e5c42c7b, f_3e419fb57084, f_20624c9b3e28, f_303b208e0caa, f_55eab6411d6c, f_02fcba50dc4c, f_e80007154241, f_b300f62653a5, f_c9d06aa90a32].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_ba7ebcb8c8fe, f_a24bc0249b98, f_53c171ba861d, f_7a28b876f34c, f_d96aab3471fc, f_12bad3bbe1c7, f_51d6ae52f331, f_6d280b7dd472, f_518dface6c7e, f_c1e0580bb69c].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_fd421cf61028, f_47ee263b94cb, f_91d53b8f4c73, f_a79f4bcbd43f, f_10ccde39a1a9, f_f3c6dfb25fc9, f_10458e2eafef, f_39cb8936c746, f_08be3ee114b4, f_25dd3aff2d6e].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_6312f04beaf2, f_d1170654a726, f_21a3ad2707ca, f_aef8a0bc7ca2, f_96562aab4633, f_634c6d6731a2, f_ce7c774ed769, f_941302c56329, f_216d21af8b5e, f_d5c7ff234712].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_e1b4b9bfd143, f_c9c2a7e6d587, f_fcfcae3c3b4d, f_9d45452a0fe0, f_474cb9446f73, f_681ccb4ff7a0, f_b1d47a4d4ec7, f_69dc993178e4, f_24f12237c2c1, f_43f822ffb06a].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_f809a2bb97f6, f_c17469856004, f_416b090f1acc, f_de865d8b8d3f, f_1bc0f8e2c0bf, f_4f84a9104386, f_88eea3bfa539, f_6b42e58ad3fa, f_dbc2ff271af9, f_cc2630ab025a].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_8b3efeb25764, f_aab02c351c78, f_27be47f0e9f3, f_1508dff6cc80, f_076c61b9dc40, f_5f82be87c255, f_eb1077f8d0f2, f_5f4b41734705, f_de171fff8245, f_98dcdbdaf93b, f_db9714296f3e, f_f459516f4aca, f_1aaf093d42b1, f_d73594e5f351, f_de0d806c7f4b, f_59d87a1419f4, f_df20cef09ab7, f_0689746f050a, f_fd4335a6d0d9, f_10e83f0e7729, f_c3b68e80a14d, f_57ddd73bdc42, f_0fdc35a87938, f_268e2367074a, f_4cd00940c678, f_6c74b3c5c59c, f_78e01bfb3a29, f_8a1af3d13ae8, f_20d7a771e3ad, f_f313c21ade83, f_8f6014cdea12, f_b2d3e5ba018f, f_044e7a37a0eb, f_a94a101b6751, f_56eb8a91e6ef, f_dc5be223414b, f_8825e0fa6613, f_d1cefa5628f0, f_1cffa63ccfcf, f_42b8dfa1f737, f_d1f0f61ee90e, f_6e45e5c42c7b, f_3e419fb57084, f_20624c9b3e28, f_303b208e0caa, f_55eab6411d6c, f_02fcba50dc4c, f_e80007154241, f_b300f62653a5, f_c9d06aa90a32, f_ba7ebcb8c8fe, f_a24bc0249b98, f_53c171ba861d, f_7a28b876f34c, f_d96aab3471fc, f_12bad3bbe1c7, f_51d6ae52f331, f_6d280b7dd472, f_518dface6c7e, f_c1e0580bb69c, f_fd421cf61028, f_47ee263b94cb, f_91d53b8f4c73, f_a79f4bcbd43f, f_10ccde39a1a9, f_f3c6dfb25fc9, f_10458e2eafef, f_39cb8936c746, f_08be3ee114b4, f_25dd3aff2d6e, f_6312f04beaf2, f_d1170654a726, f_21a3ad2707ca, f_aef8a0bc7ca2, f_96562aab4633, f_634c6d6731a2, f_ce7c774ed769, f_941302c56329, f_216d21af8b5e, f_d5c7ff234712, f_e1b4b9bfd143, f_c9c2a7e6d587, f_fcfcae3c3b4d, f_9d45452a0fe0, f_474cb9446f73, f_681ccb4ff7a0, f_b1d47a4d4ec7, f_69dc993178e4, f_24f12237c2c1, f_43f822ffb06a, f_f809a2bb97f6, f_c17469856004, f_416b090f1acc, f_de865d8b8d3f, f_1bc0f8e2c0bf, f_4f84a9104386, f_88eea3bfa539, f_6b42e58ad3fa, f_dbc2ff271af9, f_cc2630ab025a]

end CzLaw.Faults.Punctuation.F3
