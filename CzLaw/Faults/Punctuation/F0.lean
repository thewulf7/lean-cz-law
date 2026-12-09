import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1961_141.S0
import CzLaw.Acts.A1961_141.S1
import CzLaw.Acts.A1963_99.S0
import CzLaw.Acts.A1963_99.S1

namespace CzLaw.Faults.Punctuation.F0
open CzLaw

noncomputable def f_88b638f36449 : Fault :=
  { id := "f_88b638f36449"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S0.s160, "2/b", some 3⟩
    words := "b) řediteli bezpečnostního sboru, jde-li o trestní stíhání příslušníka bezpečnostního sboru nebo zaměstnance České republiky zařazeného k výkonu práce v bezpečnostním sboru, nebo nadřízenému ředitele bezpečnostního sboru 14 ) , jde-li o trestní stíhání ředitele bezpečnostního sboru,"
    evidence := .parens (chars! "b) řediteli bezpečnostního sboru, jde-li o trestní stíhání příslušníka bezpečnostního sboru nebo zaměstnance České republiky zařazeného k výkonu práce v bezpečnostním sboru, nebo nadřízenému ředitele bezpečnostního sboru 14 ) , jde-li o trestní stíhání ředitele bezpečnostního sboru,")
    note := "Unbalanced parentheses in § 160 odst. 2 písm. b) zákona č. 141/1961 Sb." }

noncomputable def f_6f4e65917e24 : Fault :=
  { id := "f_6f4e65917e24"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S0.s190, "1", some 0⟩
    words := "(1) Má-li soud za to, že při správném použití zákona je nutno skutek, který je předmětem obžaloby, posoudit podle jiného ustanovení zákona, než podle kterého jej posuzovala obžalob"
    evidence := .compilerNote "unbalanced parentheses in § 190 odst. 1 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 190 odst. 1 zákona č. 141/1961 Sb." }

noncomputable def f_ed52d654ea28 : Fault :=
  { id := "f_ed52d654ea28"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s350b, "4", some 3⟩
    words := "(4) Požádal-li odsouzený k trestu vyhoštění o udělení mezinárodní ochrany podle zvláštního právního předpisu 4 ) , a nejde-li o případy, kdy jako žadatel není oprávněn setrvat na ú"
    evidence := .compilerNote "unbalanced parentheses in § 350b odst. 4 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 350b odst. 4 zákona č. 141/1961 Sb." }

noncomputable def f_fda2b7d007db : Fault :=
  { id := "f_fda2b7d007db"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s350b, "5", some 4⟩
    words := "(5) Byla-li odsouzenému k trestu vyhoštění udělena doplňková ochrana podle zvláštního právního předpisu 4 ) nebo zvláštní ochrana a pomoc podle zvláštního právního předpisu, předse"
    evidence := .compilerNote "unbalanced parentheses in § 350b odst. 5 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 350b odst. 5 zákona č. 141/1961 Sb." }

noncomputable def f_52379eabd179 : Fault :=
  { id := "f_52379eabd179"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s350g, "2", some 1⟩
    words := "(2) Nebyl-li občan Evropské unie anebo jeho rodinný příslušník 5 ) bez ohledu na státní příslušnost vyhoštěn do dvou let od pravomocného uložení trestu vyhoštění, předseda senátu ověří, zda nenastaly skutečnosti, pro které trest vyhoštění nelze uložit."
    evidence := .parens (chars! "(2) Nebyl-li občan Evropské unie anebo jeho rodinný příslušník 5 ) bez ohledu na státní příslušnost vyhoštěn do dvou let od pravomocného uložení trestu vyhoštění, předseda senátu ověří, zda nenastaly skutečnosti, pro které trest vyhoštění nelze uložit.")
    note := "Unbalanced parentheses in § 350g odst. 2 zákona č. 141/1961 Sb." }

noncomputable def f_3815a816bbce : Fault :=
  { id := "f_3815a816bbce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s466a, "", none⟩
    words := "§ 466a Tento zákon zapracovává příslušné předpisy Evropské unie 11 ) a zároveň navazuje na přímo použitelný předpis Evropské unie 12 ) ."
    evidence := .parens (chars! "§ 466a Tento zákon zapracovává příslušné předpisy Evropské unie 11 ) a zároveň navazuje na přímo použitelný předpis Evropské unie 12 ) .")
    note := "Unbalanced parentheses in § 466a zákona č. 141/1961 Sb." }

noncomputable def f_97bafd8098b9 : Fault :=
  { id := "f_97bafd8098b9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s468a, "", none⟩
    words := "§ 468a Jednoduchá rozhodnutí a úkony svěřené státnímu zástupci může v rozsahu a za podmínek stanovených zvláštním zákonem 9 ) vydávat, provádět a činit v souvislosti s nimi přísluš"
    evidence := .compilerNote "unbalanced parentheses in § 468a zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 468a zákona č. 141/1961 Sb." }

noncomputable def f_584ad7859c35 : Fault :=
  { id := "f_584ad7859c35"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s51b, "1", some 0⟩
    words := "(1) Jsou-li v trestním řízení projednávány utajované informace , musí být obviněný, zúčastněná osoba, poškozený, jejich zákonní zástupci, opatrovníci, zmocněnci a důvěrníci, obhájc"
    evidence := .compilerNote "unbalanced parentheses in § 51b odst. 1 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 51b odst. 1 zákona č. 141/1961 Sb." }

noncomputable def f_3746b08d1509 : Fault :=
  { id := "f_3746b08d1509"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s51b, "3", some 2⟩
    words := "(3) Poučení podle odstavce 1 není potřebné u těch osob, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení utajovaných informací a poučením, vydanými podle zvláštního právního předpisu. 1a )"
    evidence := .parens (chars! "(3) Poučení podle odstavce 1 není potřebné u těch osob, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení utajovaných informací a poučením, vydanými podle zvláštního právního předpisu. 1a )")
    note := "Unbalanced parentheses in § 51b odst. 3 zákona č. 141/1961 Sb." }

noncomputable def f_1aec40600046 : Fault :=
  { id := "f_1aec40600046"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s62, "1", some 0⟩
    words := "(1) Nebyla-li písemnost doručena při úkonu trestního řízení , doručuje ji orgán činný v trestním řízení do datové schránky 1b ) . Není-li možné doručit písemnost tímto způsobem, do"
    evidence := .compilerNote "unbalanced parentheses in § 62 odst. 1 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 62 odst. 1 zákona č. 141/1961 Sb." }

noncomputable def f_206d9e5a7bd2 : Fault :=
  { id := "f_206d9e5a7bd2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s70, "2/a", some 2⟩
    words := "a) příslušníka bezpečnostního sboru nebo zaměstnance České republiky zařazeného k výkonu práce v bezpečnostním sboru se vyrozumí též ředitel tohoto bezpečnostního sboru nebo, jde-li o vzetí do vazby ředitele bezpečnostního sboru, nadřízený ředitele bezpečnostního sboru 14 ) ,"
    evidence := .parens (chars! "a) příslušníka bezpečnostního sboru nebo zaměstnance České republiky zařazeného k výkonu práce v bezpečnostním sboru se vyrozumí též ředitel tohoto bezpečnostního sboru nebo, jde-li o vzetí do vazby ředitele bezpečnostního sboru, nadřízený ředitele bezpečnostního sboru 14 ) ,")
    note := "Unbalanced parentheses in § 70 odst. 2 písm. a) zákona č. 141/1961 Sb." }

noncomputable def f_64d583b38f1d : Fault :=
  { id := "f_64d583b38f1d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s73, "5", some 8⟩
    words := "(5) V souvislosti s nahrazením vazby některým opatřením uvedeným v odstavci 1 může orgán rozhodující o vazbě současně uložit obviněnému omezení spočívající v zákazu vycestování do "
    evidence := .compilerNote "unbalanced parentheses in § 73 odst. 5 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 73 odst. 5 zákona č. 141/1961 Sb." }

noncomputable def f_f2078c6836f5 : Fault :=
  { id := "f_f2078c6836f5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s77a, "2", some 1⟩
    words := "(2) Bylo-li obviněnému uloženo omezení podle odstavce 1 , předseda senátu a v přípravném řízení soudce vyzve obviněného nebo toho, kdo má cestovní doklad obviněného u sebe, aby mu cestovní doklad 10 ) ve lhůtě jím stanovené vydal, jinak mu bude odejmut; na postup při odnětí cestovního dokladu se § 79 použije přiměřeně."
    evidence := .parens (chars! "(2) Bylo-li obviněnému uloženo omezení podle odstavce 1 , předseda senátu a v přípravném řízení soudce vyzve obviněného nebo toho, kdo má cestovní doklad obviněného u sebe, aby mu cestovní doklad 10 ) ve lhůtě jím stanovené vydal, jinak mu bude odejmut; na postup při odnětí cestovního dokladu se § 79 použije přiměřeně.")
    note := "Unbalanced parentheses in § 77a odst. 2 zákona č. 141/1961 Sb." }

noncomputable def f_60f650632eb0 : Fault :=
  { id := "f_60f650632eb0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1961_141.S1.s8, "2", some 1⟩
    words := "(2) Jestliže je toho v trestním řízení třeba k řádnému objasnění okolností nasvědčujících tomu, že byl spáchán trestný čin , k zjištění povahy, rozsahu nebo umístění věcí pro účely"
    evidence := .compilerNote "unbalanced parentheses in § 8 odst. 2 zákona č. 141/1961 Sb."
    note := "Unbalanced parentheses in § 8 odst. 2 zákona č. 141/1961 Sb." }

noncomputable def f_4ea77b58ba18 : Fault :=
  { id := "f_4ea77b58ba18"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s100, "3/b", some 4⟩
    words := "b) po dobu vedení řízení o přestupku pro jednání některého z účastníků řízení, které naplňuje znaky domácího násilí 109 ) , je-li osobou přímo postiženou spácháním tohoto přestupku druhý účastník řízení nebo osoba jemu blízká, nebo"
    evidence := .parens (chars! "b) po dobu vedení řízení o přestupku pro jednání některého z účastníků řízení, které naplňuje znaky domácího násilí 109 ) , je-li osobou přímo postiženou spácháním tohoto přestupku druhý účastník řízení nebo osoba jemu blízká, nebo")
    note := "Unbalanced parentheses in § 100 odst. 3 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_c220a4ae59c0 : Fault :=
  { id := "f_c220a4ae59c0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104a, "8", some 7⟩
    words := "(8) Ustanovení odstavců 2 a 7 se nepoužije, náleží-li věc do věcné příslušnosti soudu, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví."
    evidence := .parens (chars! "(8) Ustanovení odstavců 2 a 7 se nepoužije, náleží-li věc do věcné příslušnosti soudu, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví.")
    note := "Unbalanced parentheses in § 104a odst. 8 zákona č. 99/1963 Sb." }

noncomputable def f_c6372ba2da76 : Fault :=
  { id := "f_c6372ba2da76"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104b, "1", some 0⟩
    words := "(1) Náleží-li věc do věcné příslušnosti soudu, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví, soud řízení zastaví. V usnesení o zastavení řízení musí být navrhovatel rovněž poučen o možnosti podat žalobu proti rozhodnutí správního orgánu ve správním soudnictví."
    evidence := .parens (chars! "(1) Náleží-li věc do věcné příslušnosti soudu, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví, soud řízení zastaví. V usnesení o zastavení řízení musí být navrhovatel rovněž poučen o možnosti podat žalobu proti rozhodnutí správního orgánu ve správním soudnictví.")
    note := "Unbalanced parentheses in § 104b odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_073741a3d8a6 : Fault :=
  { id := "f_073741a3d8a6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104b, "2", some 1⟩
    words := "(2) Ustanovení odstavce 1 neplatí, domáhá-li se navrhovatel podle zvláštního zákona 96 ) ochrany proti nečinnosti orgánu moci výkonné, orgánu územního samosprávného celku, jakož i "
    evidence := .compilerNote "unbalanced parentheses in § 104b odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 104b odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_54e0229ebe00 : Fault :=
  { id := "f_54e0229ebe00"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104b, "3", some 2⟩
    words := "(3) Je-li mezi specializovaným senátem krajského soudu zřízeným podle zvláštního zákona 96 ) k projednání a rozhodnutí věcí správního soudnictví a jiným senátem téhož krajského soudu sporné, zda jde o věc správního soudnictví, postupuje se podle zvláštního zákona; 97 ) ustanovení odstavců 1 a 2 se nepoužije."
    evidence := .parens (chars! "(3) Je-li mezi specializovaným senátem krajského soudu zřízeným podle zvláštního zákona 96 ) k projednání a rozhodnutí věcí správního soudnictví a jiným senátem téhož krajského soudu sporné, zda jde o věc správního soudnictví, postupuje se podle zvláštního zákona; 97 ) ustanovení odstavců 1 a 2 se nepoužije.")
    note := "Unbalanced parentheses in § 104b odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_b40bbd5151ad : Fault :=
  { id := "f_b40bbd5151ad"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104c, "1", some 0⟩
    words := "(1) Náleží-li věc do věcné příslušnosti soudu, který rozhoduje podle zvláštního zákona 96 ) věci správního soudnictví, nepostupuje se podle § 104b , jestliže soud, který rozhoduje "
    evidence := .compilerNote "unbalanced parentheses in § 104c odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 104c odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_68dacaa00cdb : Fault :=
  { id := "f_68dacaa00cdb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s104c, "2", some 1⟩
    words := "(2) Soud v případě uvedeném v odstavci 1 navrhne senátu zřízenému podle zvláštního zákona, 97 ) aby rozhodl tento spor o věcnou příslušnost."
    evidence := .parens (chars! "(2) Soud v případě uvedeném v odstavci 1 navrhne senátu zřízenému podle zvláštního zákona, 97 ) aby rozhodl tento spor o věcnou příslušnost.")
    note := "Unbalanced parentheses in § 104c odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_03d10f74c7a0 : Fault :=
  { id := "f_03d10f74c7a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s109, "1/d", some 4⟩
    words := "d) rozhodl, že požádá Soudní dvůr Evropských společenství o rozhodnutí o předběžné otázce. 62d )"
    evidence := .parens (chars! "d) rozhodl, že požádá Soudní dvůr Evropských společenství o rozhodnutí o předběžné otázce. 62d )")
    note := "Unbalanced parentheses in § 109 odst. 1 písm. d) zákona č. 99/1963 Sb." }

noncomputable def f_ecc77af061d3 : Fault :=
  { id := "f_ecc77af061d3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s114, "2", some 1⟩
    words := "(2) Zastaví-li soud řízení proto, že je tu takový nedostatek podmínky řízení, který nelze odstranit ( § 104 odst. 1 ), nebo že se nedostatek podmínky řízení nepodařilo odstranit ( § 104 odst. 2 ), popřípadě z jiných důvodů stanovených zákonem, 63 ) anebo odmítne-li návrh ( § 43 odst. 2 ), je tím řízení skončeno."
    evidence := .parens (chars! "(2) Zastaví-li soud řízení proto, že je tu takový nedostatek podmínky řízení, který nelze odstranit ( § 104 odst. 1 ), nebo že se nedostatek podmínky řízení nepodařilo odstranit ( § 104 odst. 2 ), popřípadě z jiných důvodů stanovených zákonem, 63 ) anebo odmítne-li návrh ( § 43 odst. 2 ), je tím řízení skončeno.")
    note := "Unbalanced parentheses in § 114 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_ee9cf44b112e : Fault :=
  { id := "f_ee9cf44b112e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s116, "2", some 1⟩
    words := "(2) Veřejnost může být pro celé jednání nebo pro jeho část vyloučena, jen kdyby veřejné projednání věci ohrozilo tajnost utajovaných informací chráněných zvláštním zákonem, 56 ) obchodní tajemství, důležitý zájem účastníků nebo mravnost."
    evidence := .parens (chars! "(2) Veřejnost může být pro celé jednání nebo pro jeho část vyloučena, jen kdyby veřejné projednání věci ohrozilo tajnost utajovaných informací chráněných zvláštním zákonem, 56 ) obchodní tajemství, důležitý zájem účastníků nebo mravnost.")
    note := "Unbalanced parentheses in § 116 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_2b48bd47e089 : Fault :=
  { id := "f_2b48bd47e089"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s118a, "4", some 3⟩
    words := "(4) Při jednání předseda senátu poskytuje účastníkům poučení též o jiných jejich procesních právech a povinnostech; to neplatí, je-li účastník zastoupen advokátem nebo notářem v rozsahu jeho oprávnění stanoveného zvláštními předpisy. 57 )"
    evidence := .parens (chars! "(4) Při jednání předseda senátu poskytuje účastníkům poučení též o jiných jejich procesních právech a povinnostech; to neplatí, je-li účastník zastoupen advokátem nebo notářem v rozsahu jeho oprávnění stanoveného zvláštními předpisy. 57 )")
    note := "Unbalanced parentheses in § 118a odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_247cfc2260e0 : Fault :=
  { id := "f_247cfc2260e0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s124, "", none⟩
    words := "§ 124 Dokazování je třeba provádět tak, aby byla šetřena povinnost zachovávat mlčenlivost o utajovaných informacích chráněných zvláštním zákonem 56 ) a jiná zákonem stanovená nebo "
    evidence := .compilerNote "unbalanced parentheses in § 124 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 124 zákona č. 99/1963 Sb." }

noncomputable def f_a1d745cb4cd7 : Fault :=
  { id := "f_a1d745cb4cd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s133a, "1/a", some 1⟩
    words := "a) na základě pohlaví, rasového nebo etnického původu, náboženství, víry, světového názoru, zdravotního postižení, věku anebo sexuální orientace v oblasti pracovní nebo jiné závisl"
    evidence := .compilerNote "unbalanced parentheses in § 133a odst. 1 písm. a) zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 133a odst. 1 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_6fff89705dd1 : Fault :=
  { id := "f_6fff89705dd1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s133a, "1/b", some 2⟩
    words := "b) na základě rasového nebo etnického původu při poskytování zdravotní a sociální péče, v přístupu ke vzdělání a odborné přípravě, přístupu k veřejným zakázkám, přístupu k bydlení, členství ve spolcích a jiných zájmových sdruženích a při prodeji zboží v obchodě nebo poskytování služeb 56c ) , nebo"
    evidence := .parens (chars! "b) na základě rasového nebo etnického původu při poskytování zdravotní a sociální péče, v přístupu ke vzdělání a odborné přípravě, přístupu k veřejným zakázkám, přístupu k bydlení, členství ve spolcích a jiných zájmových sdruženích a při prodeji zboží v obchodě nebo poskytování služeb 56c ) , nebo")
    note := "Unbalanced parentheses in § 133a odst. 1 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_e5f33bb67d1a : Fault :=
  { id := "f_e5f33bb67d1a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s133a, "1/c", some 3⟩
    words := "c) na základě pohlaví při přístupu ke zboží a službám 56d ) ,"
    evidence := .parens (chars! "c) na základě pohlaví při přístupu ke zboží a službám 56d ) ,")
    note := "Unbalanced parentheses in § 133a odst. 1 písm. c) zákona č. 99/1963 Sb." }

noncomputable def f_9a2f52da388c : Fault :=
  { id := "f_9a2f52da388c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s133a, "3/c", some 13⟩
    words := "je žalovaný povinen dokázat, že k výpovědi nebo okamžitému zrušení došlo z jiného důvodu 56e ) ."
    evidence := .parens (chars! "je žalovaný povinen dokázat, že k výpovědi nebo okamžitému zrušení došlo z jiného důvodu 56e ) .")
    note := "Unbalanced parentheses in § 133a odst. 3 písm. c) zákona č. 99/1963 Sb." }

noncomputable def f_7828aa78226f : Fault :=
  { id := "f_7828aa78226f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s137, "2", some 1⟩
    words := "(2) Odměna za zastupování patří k nákladům řízení, jen je-li zástupcem advokát nebo notář v rozsahu svého oprávnění stanoveného zvláštními právními předpisy 57 ) anebo patentový zástupce v rozsahu oprávnění stanoveného zvláštními právními předpisy. 57b )"
    evidence := .parens (chars! "(2) Odměna za zastupování patří k nákladům řízení, jen je-li zástupcem advokát nebo notář v rozsahu svého oprávnění stanoveného zvláštními právními předpisy 57 ) anebo patentový zástupce v rozsahu oprávnění stanoveného zvláštními právními předpisy. 57b )")
    note := "Unbalanced parentheses in § 137 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_b65166a1b030 : Fault :=
  { id := "f_b65166a1b030"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s137, "3/a", some 3⟩
    words := "a) advokát , notář v rozsahu svého oprávnění stanoveného zvláštními právními předpisy 57 ) nebo patentový zástupce v rozsahu svého oprávnění stanoveného zvláštními právními předpisy, 57b ) který je plátcem daně z přidané hodnoty podle zvláštního právního předpisu, 57d )"
    evidence := .parens (chars! "a) advokát , notář v rozsahu svého oprávnění stanoveného zvláštními právními předpisy 57 ) nebo patentový zástupce v rozsahu svého oprávnění stanoveného zvláštními právními předpisy, 57b ) který je plátcem daně z přidané hodnoty podle zvláštního právního předpisu, 57d )")
    note := "Unbalanced parentheses in § 137 odst. 3 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_9e2a8f7a5bd1 : Fault :=
  { id := "f_9e2a8f7a5bd1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s137, "3/b", some 4⟩
    words := "b) advokát , který je společníkem právnické osoby zřízené za účelem výkonu advokacie podle zvláštního právního předpisu, 57e ) a plátcem daně z přidané hodnoty podle zvláštního právního předpisu 57d ) je tato právnická osoba,"
    evidence := .parens (chars! "b) advokát , který je společníkem právnické osoby zřízené za účelem výkonu advokacie podle zvláštního právního předpisu, 57e ) a plátcem daně z přidané hodnoty podle zvláštního právního předpisu 57d ) je tato právnická osoba,")
    note := "Unbalanced parentheses in § 137 odst. 3 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_46d14c16887b : Fault :=
  { id := "f_46d14c16887b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s137, "3/c", some 5⟩
    words := "c) patentový zástupce v rozsahu svého oprávnění stanoveného zvláštními právními předpisy, 57b ) který je společníkem, akcionářem, zaměstnancem nebo členem statutárního nebo dozorčí"
    evidence := .compilerNote "unbalanced parentheses in § 137 odst. 3 písm. c) zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 137 odst. 3 písm. c) zákona č. 99/1963 Sb." }

noncomputable def f_c411685eaaba : Fault :=
  { id := "f_c411685eaaba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s137, "3/d", some 6⟩
    words := "d) advokát , který je zaměstnancem jiného advokáta nebo právnické osoby zřízené za účelem výkonu advokacie podle zvláštního právního předpisu, 57e ) a plátcem daně z přidané hodnoty podle zvláštního právního předpisu 57d ) je tento zaměstnavatel advokáta ."
    evidence := .parens (chars! "d) advokát , který je zaměstnancem jiného advokáta nebo právnické osoby zřízené za účelem výkonu advokacie podle zvláštního právního předpisu, 57e ) a plátcem daně z přidané hodnoty podle zvláštního právního předpisu 57d ) je tento zaměstnavatel advokáta .")
    note := "Unbalanced parentheses in § 137 odst. 3 písm. d) zákona č. 99/1963 Sb." }

noncomputable def f_b2755ae27a14 : Fault :=
  { id := "f_b2755ae27a14"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s140, "2", some 1⟩
    words := "(2) Byl-li ustanoven účastníku zástupcem nebo opatrovníkem advokát , platí jeho hotové výdaje a odměnu za zastupování, popřípadě též náhradu za daň z přidané hodnoty, stát; při urč"
    evidence := .compilerNote "unbalanced parentheses in § 140 odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 140 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_0d34671a4c42 : Fault :=
  { id := "f_0d34671a4c42"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s140, "3", some 2⟩
    words := "(3) Bylo-li nařízeno první setkání s mediátorem podle § 100 odst. 2 nebo § 114c odst. 3 písm. d) , platí odměnu za účastníka osvobozeného od soudních poplatků stát; při určení odmě"
    evidence := .compilerNote "unbalanced parentheses in § 140 odst. 3 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 140 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_fc001304fd23 : Fault :=
  { id := "f_fc001304fd23"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s142, "4", some 3⟩
    words := "(4) V řízení zahájeném na návrh nejvyššího státního zástupce nebo státního zastupitelství podle zvláštních předpisů 58 ) přizná soud žalovanému za podmínek uvedených v odstavcích 1"
    evidence := .compilerNote "unbalanced parentheses in § 142 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 142 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_1704ccb08672 : Fault :=
  { id := "f_1704ccb08672"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s149, "4", some 3⟩
    words := "(4) Ustanovení odstavce 1 platí obdobně, zastupoval-li účastníka notář v rozsahu svého oprávnění stanoveného zvláštními předpisy 57 ) nebo patentový zástupce v rozsahu oprávnění stanoveného zvláštními právními předpisy. 57b )"
    evidence := .parens (chars! "(4) Ustanovení odstavce 1 platí obdobně, zastupoval-li účastníka notář v rozsahu svého oprávnění stanoveného zvláštními předpisy 57 ) nebo patentový zástupce v rozsahu oprávnění stanoveného zvláštními právními předpisy. 57b )")
    note := "Unbalanced parentheses in § 149 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_8c32f169b9d6 : Fault :=
  { id := "f_8c32f169b9d6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s151, "2", some 1⟩
    words := "(2) Při rozhodování o náhradě nákladů řízení soud určí výši odměny za zastupování advokátem nebo notářem v rámci jeho oprávnění stanoveného zvláštním právním předpisem 57 ) anebo p"
    evidence := .compilerNote "unbalanced parentheses in § 151 odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 151 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_c6f36e2d9660 : Fault :=
  { id := "f_c6f36e2d9660"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s155, "2/a", some 2⟩
    words := "a) plnění vychází z právního jednání, v němž je vyjádřeno v cizí měně, žalobce (navrhovatel) požaduje plnění v cizí měně a devizové předpisy 65 ) umožňují tuzemci, 66 ) který má plnit, plnění v navrhované cizí měně poskytnout bez zvláštního povolení, nebo"
    evidence := .parens (chars! "a) plnění vychází z právního jednání, v němž je vyjádřeno v cizí měně, žalobce (navrhovatel) požaduje plnění v cizí měně a devizové předpisy 65 ) umožňují tuzemci, 66 ) který má plnit, plnění v navrhované cizí měně poskytnout bez zvláštního povolení, nebo")
    note := "Unbalanced parentheses in § 155 odst. 2 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_52987397c430 : Fault :=
  { id := "f_52987397c430"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s155, "2/b", some 3⟩
    words := "b) některý z účastníků je cizozemcem. 67 )"
    evidence := .parens (chars! "b) některý z účastníků je cizozemcem. 67 )")
    note := "Unbalanced parentheses in § 155 odst. 2 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_59d40a53bc61 : Fault :=
  { id := "f_59d40a53bc61"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s174b, "1", some 0⟩
    words := "(1) Evropský platební rozkaz 67a ) je třeba doručit žalovanému do vlastních rukou, náhradní doručení je vyloučeno."
    evidence := .parens (chars! "(1) Evropský platební rozkaz 67a ) je třeba doručit žalovanému do vlastních rukou, náhradní doručení je vyloučeno.")
    note := "Unbalanced parentheses in § 174b odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_a595d4a492be : Fault :=
  { id := "f_a595d4a492be"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s18, "2", some 1⟩
    words := "(2) Účastníku, jehož mateřštinou je jiný než český jazyk, soud ustanoví tlumočníka, jakmile taková potřeba vyjde v řízení najevo. Totéž platí, jde-li o ustanovení tlumočníka účastníku, s nímž se nelze dorozumět jinak než některým z komunikačních systémů neslyšících a hluchoslepých osob 54 ) ."
    evidence := .parens (chars! "(2) Účastníku, jehož mateřštinou je jiný než český jazyk, soud ustanoví tlumočníka, jakmile taková potřeba vyjde v řízení najevo. Totéž platí, jde-li o ustanovení tlumočníka účastníku, s nímž se nelze dorozumět jinak než některým z komunikačních systémů neslyšících a hluchoslepých osob 54 ) .")
    note := "Unbalanced parentheses in § 18 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_fd185248eebd : Fault :=
  { id := "f_fd185248eebd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s21a, "1/a", some 1⟩
    words := "a) Úřad pro zastupování státu ve věcech majetkových v případech stanovených podle zvláštního právního předpisu, 55a )"
    evidence := .parens (chars! "a) Úřad pro zastupování státu ve věcech majetkových v případech stanovených podle zvláštního právního předpisu, 55a )")
    note := "Unbalanced parentheses in § 21a odst. 1 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_73b48b6c1da5 : Fault :=
  { id := "f_73b48b6c1da5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s24, "2", some 1⟩
    words := "(2) Jsou-li v řízení projednávány utajované informace, mohou účastníky zastupovat pouze fyzické osoby, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení těchto utajovaných informací vydaným podle zvláštního právního předpisu, 56 ) nebo které byly poučeny způsobem uvedeným v § 40a odst. 1."
    evidence := .parens (chars! "(2) Jsou-li v řízení projednávány utajované informace, mohou účastníky zastupovat pouze fyzické osoby, které se prokáží platným osvědčením fyzické osoby pro příslušný stupeň utajení těchto utajovaných informací vydaným podle zvláštního právního předpisu, 56 ) nebo které byly poučeny způsobem uvedeným v § 40a odst. 1.")
    note := "Unbalanced parentheses in § 24 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_3b82fa40af24 : Fault :=
  { id := "f_3b82fa40af24"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s241, "1", some 0⟩
    words := "(1) Není-li dále stanoveno jinak, musí být dovolatel zastoupen advokátem nebo notářem. Notář může dovolatele zastupovat jen v rozsahu svého oprávnění stanoveného zvláštními právními předpisy. 57 )"
    evidence := .parens (chars! "(1) Není-li dále stanoveno jinak, musí být dovolatel zastoupen advokátem nebo notářem. Notář může dovolatele zastupovat jen v rozsahu svého oprávnění stanoveného zvláštními právními předpisy. 57 )")
    note := "Unbalanced parentheses in § 241 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_ffd1fd46f0d7 : Fault :=
  { id := "f_ffd1fd46f0d7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s244, "2/a", some 2⟩
    words := "a) rozhodl-li o sporu nebo o jiné právní věci rozhodce nebo stálý rozhodčí soud 98 ) nebo rozhodčí komise spolku,"
    evidence := .parens (chars! "a) rozhodl-li o sporu nebo o jiné právní věci rozhodce nebo stálý rozhodčí soud 98 ) nebo rozhodčí komise spolku,")
    note := "Unbalanced parentheses in § 244 odst. 2 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_254fb6c6ce33 : Fault :=
  { id := "f_254fb6c6ce33"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s244, "2/c", some 4⟩
    words := "c) odkázal-li podle zvláštního právního předpisu správní orgán účastníky právního poměru s jejich nároky na řízení před soudem. 99 )"
    evidence := .parens (chars! "c) odkázal-li podle zvláštního právního předpisu správní orgán účastníky právního poměru s jejich nároky na řízení před soudem. 99 )")
    note := "Unbalanced parentheses in § 244 odst. 2 písm. c) zákona č. 99/1963 Sb." }

noncomputable def f_f5286bd29639 : Fault :=
  { id := "f_f5286bd29639"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s256, "2", some 1⟩
    words := "(2) Přechod povinnosti nebo práva lze prokázat jen listinou vydanou anebo ověřenou státním orgánem nebo notářem, 76 ) pokud nevyplývá přímo z právního předpisu."
    evidence := .parens (chars! "(2) Přechod povinnosti nebo práva lze prokázat jen listinou vydanou anebo ověřenou státním orgánem nebo notářem, 76 ) pokud nevyplývá přímo z právního předpisu.")
    note := "Unbalanced parentheses in § 256 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_af82d332a3a0 : Fault :=
  { id := "f_af82d332a3a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s25a, "1", some 0⟩
    words := "(1) Účastník si může zvolit zástupcem též notáře; notář může účastníka zastupovat jen v rozsahu svého oprávnění stanoveného zvláštními předpisy. 57 ) Notáři lze udělit pouze procesní plnou moc."
    evidence := .parens (chars! "(1) Účastník si může zvolit zástupcem též notáře; notář může účastníka zastupovat jen v rozsahu svého oprávnění stanoveného zvláštními předpisy. 57 ) Notáři lze udělit pouze procesní plnou moc.")
    note := "Unbalanced parentheses in § 25a odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_09d72cdecc29 : Fault :=
  { id := "f_09d72cdecc29"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s25b, "", none⟩
    words := "§ 25b S výjimkou dovolání si účastník může zvolit zástupcem též patentového zástupce; patentový zástupce může účastníka zastupovat jen v rozsahu oprávnění stanoveného zvláštním právním předpisem. 57b )"
    evidence := .parens (chars! "§ 25b S výjimkou dovolání si účastník může zvolit zástupcem též patentového zástupce; patentový zástupce může účastníka zastupovat jen v rozsahu oprávnění stanoveného zvláštním právním předpisem. 57b )")
    note := "Unbalanced parentheses in § 25b zákona č. 99/1963 Sb." }

noncomputable def f_70f959aa71cb : Fault :=
  { id := "f_70f959aa71cb"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s26, "5", some 4⟩
    words := "(5) Je-li ve věcech pracovních žalobcem cizinec, může se dát v řízení zastupovat též právnickou osobou vzniklou na základě zvláštního právního předpisu, k jejímž činnostem uvedeným"
    evidence := .compilerNote "unbalanced parentheses in § 26 odst. 5 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 26 odst. 5 zákona č. 99/1963 Sb." }

noncomputable def f_db7fa5a9227b : Fault :=
  { id := "f_db7fa5a9227b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s260, "1", some 0⟩
    words := "(1) Na žádost účastníka, kterému rozhodnutí přiznává právo na zaplacení peněžité částky, dotáže se soud toho, komu je zaplacení peněžité částky uloženo, zda a od koho pobírá mzdu n"
    evidence := .compilerNote "unbalanced parentheses in § 260 odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 260 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_d4df391ad2f7 : Fault :=
  { id := "f_d4df391ad2f7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s260b, "2/a", some 2⟩
    words := "a) probíhá-li insolvenční řízení , v němž se řeší úpadek nebo hrozící úpadek povinného 53c ) a po dobu trvání účinků moratoria na majetek povinného,"
    evidence := .parens (chars! "a) probíhá-li insolvenční řízení , v němž se řeší úpadek nebo hrozící úpadek povinného 53c ) a po dobu trvání účinků moratoria na majetek povinného,")
    note := "Unbalanced parentheses in § 260b odst. 2 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_345169748636 : Fault :=
  { id := "f_345169748636"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s260d, "1", some 0⟩
    words := "(1) Předvolání k prohlášení o majetku musí obsahovat účel výslechu a poučení o následcích, jestliže prohlášení bude odmítnuto nebo jestliže v něm budou uvedeny nepravdivé nebo hrub"
    evidence := .compilerNote "unbalanced parentheses in § 260d odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 260d odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_e8891ceb08b2 : Fault :=
  { id := "f_e8891ceb08b2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s260e, "1", some 0⟩
    words := "(1) Před zahájením výslechu soud předvolaného vyzve, aby uvedl úplné a pravdivé údaje o majetku povinného, a znovu ho poučí o následcích nesplnění této povinnosti a o následcích odepření prohlášení. 78 )"
    evidence := .parens (chars! "(1) Před zahájením výslechu soud předvolaného vyzve, aby uvedl úplné a pravdivé údaje o majetku povinného, a znovu ho poučí o následcích nesplnění této povinnosti a o následcích odepření prohlášení. 78 )")
    note := "Unbalanced parentheses in § 260e odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_26e270940a08 : Fault :=
  { id := "f_26e270940a08"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s260e, "2/b", some 3⟩
    words := "b) peněžní ústavy , u nichž má účty, výši pohledávek a čísla účtů nebo jiné jedinečné identifikátory 77a ) ,"
    evidence := .parens (chars! "b) peněžní ústavy , u nichž má účty, výši pohledávek a čísla účtů nebo jiné jedinečné identifikátory 77a ) ,")
    note := "Unbalanced parentheses in § 260e odst. 2 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_63ab0b99aefd : Fault :=
  { id := "f_63ab0b99aefd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s261, "1", some 0⟩
    words := "(1) Výkon rozhodnutí lze nařídit jen na návrh oprávněného. V návrhu na výkon rozhodnutí uvede oprávněný rodné číslo povinného, je-li mu známo. V návrhu na výkon rozhodnutí ukládají"
    evidence := .compilerNote "unbalanced parentheses in § 261 odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 261 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_6baaf4bac694 : Fault :=
  { id := "f_6baaf4bac694"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s261, "4", some 3⟩
    words := "(4) Rozhodnutí Rady, Komise nebo Soudního dvora Evropských společenství (dále jen „rozhodnutí orgánů Evropských společenství“) ukládající povinnost k peněžitému plnění opatří v souladu s právními předpisy Evropských společenství 78a ) doložkou o jeho vykonatelnosti orgán, který určí vláda nařízením."
    evidence := .parens (chars! "(4) Rozhodnutí Rady, Komise nebo Soudního dvora Evropských společenství (dále jen „rozhodnutí orgánů Evropských společenství“) ukládající povinnost k peněžitému plnění opatří v souladu s právními předpisy Evropských společenství 78a ) doložkou o jeho vykonatelnosti orgán, který určí vláda nařízením.")
    note := "Unbalanced parentheses in § 261 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_3554c7bf9eb0 : Fault :=
  { id := "f_3554c7bf9eb0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s262, "2", some 1⟩
    words := "(2) V případech uvedených v odstavci 1 je třeba k potvrzení o vykonatelnosti rozhodnutí připojit listinu vydanou nebo ověřenou státním orgánem nebo notářem, 76 ) z níž je patrno, že se splnila podmínka, že oprávněný splnil svou vzájemnou povinnost, popřípadě je připraven ji splnit, nebo že nastal doložený čas."
    evidence := .parens (chars! "(2) V případech uvedených v odstavci 1 je třeba k potvrzení o vykonatelnosti rozhodnutí připojit listinu vydanou nebo ověřenou státním orgánem nebo notářem, 76 ) z níž je patrno, že se splnila podmínka, že oprávněný splnil svou vzájemnou povinnost, popřípadě je připraven ji splnit, nebo že nastal doložený čas.")
    note := "Unbalanced parentheses in § 262 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_66baa0fa7050 : Fault :=
  { id := "f_66baa0fa7050"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s267b, "1", some 0⟩
    words := "(1) Výkonu rozhodnutí na majetek platební instituce, zahraniční platební instituce, poskytovatele platebních služeb malého rozsahu, zahraničního poskytovatele platebních služeb mal"
    evidence := .compilerNote "unbalanced parentheses in § 267b odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 267b odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_e978501c75ff : Fault :=
  { id := "f_e978501c75ff"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s267b, "2", some 1⟩
    words := "(2) Výkonu rozhodnutí na majetek správce nevýkonného úvěru, zahraničního správce nevýkonného úvěru nebo nebankovního poskytovatele spotřebitelského úvěru nepodléhají peněžní prostř"
    evidence := .compilerNote "unbalanced parentheses in § 267b odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 267b odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_1f250e0369a0 : Fault :=
  { id := "f_1f250e0369a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s268, "2", some 9⟩
    words := "(2) Výkon rozhodnutí bude zastaven též tehdy, jestliže povinný provedl z vymáhané peněžité pohledávky oprávněného srážku stanovenou zvláštními předpisy 35a ) a odvedl tuto srážku příslušnému orgánu, a to v rozsahu, v jakém byl povinen tuto srážku provést."
    evidence := .parens (chars! "(2) Výkon rozhodnutí bude zastaven též tehdy, jestliže povinný provedl z vymáhané peněžité pohledávky oprávněného srážku stanovenou zvláštními předpisy 35a ) a odvedl tuto srážku příslušnému orgánu, a to v rozsahu, v jakém byl povinen tuto srážku provést.")
    note := "Unbalanced parentheses in § 268 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_856cb141bfef : Fault :=
  { id := "f_856cb141bfef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s26a, "1", some 0⟩
    words := "(1) V případech a za podmínek uvedených ve zvláštním právním předpise 55a ) může být obec v řízení zastoupena státem, za nějž před soudem vystupuje Úřad pro zastupování státu ve věcech majetkových."
    evidence := .parens (chars! "(1) V případech a za podmínek uvedených ve zvláštním právním předpise 55a ) může být obec v řízení zastoupena státem, za nějž před soudem vystupuje Úřad pro zastupování státu ve věcech majetkových.")
    note := "Unbalanced parentheses in § 26a odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_9c0125a22d7d : Fault :=
  { id := "f_9c0125a22d7d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s274, "1/e", some 5⟩
    words := "e) notářských zápisů se svolením k vykonatelnosti sepsaných podle zvláštního zákona; 80 )"
    evidence := .parens (chars! "e) notářských zápisů se svolením k vykonatelnosti sepsaných podle zvláštního zákona; 80 )")
    note := "Unbalanced parentheses in § 274 odst. 1 písm. e) zákona č. 99/1963 Sb." }

noncomputable def f_4aea92881f73 : Fault :=
  { id := "f_4aea92881f73"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s274, "1/g", some 7⟩
    words := "g) rozhodnutí orgánů Evropských společenství; 78a )"
    evidence := .parens (chars! "g) rozhodnutí orgánů Evropských společenství; 78a )")
    note := "Unbalanced parentheses in § 274 odst. 1 písm. g) zákona č. 99/1963 Sb." }

noncomputable def f_6ed8f1e4963a : Fault :=
  { id := "f_6ed8f1e4963a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s274, "2", some 10⟩
    words := "(2) Ustanovení § 337 až 337h se použijí i pro potřeby rozvrhového řízení o výtěžku z daňové exekuce 80a ) prováděného na základě návrhu správce daně."
    evidence := .parens (chars! "(2) Ustanovení § 337 až 337h se použijí i pro potřeby rozvrhového řízení o výtěžku z daňové exekuce 80a ) prováděného na základě návrhu správce daně.")
    note := "Unbalanced parentheses in § 274 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_48d833d20891 : Fault :=
  { id := "f_48d833d20891"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S0.s279, "5/b", some 19⟩
    words := "b) nedosahuje-li jedna třetina zbytku čisté mzdy částky rovnající se součtu měsíčních hotových výdajů a měsíční odměny insolvenčního správce náležejících v oddlužení za období plnění splátkového kalendáře zvýšených o daň z přidané hodnoty 110 ) ."
    evidence := .parens (chars! "b) nedosahuje-li jedna třetina zbytku čisté mzdy částky rovnající se součtu měsíčních hotových výdajů a měsíční odměny insolvenčního správce náležejících v oddlužení za období plnění splátkového kalendáře zvýšených o daň z přidané hodnoty 110 ) .")
    note := "Unbalanced parentheses in § 279 odst. 5 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_5092bd9c3690 : Fault :=
  { id := "f_5092bd9c3690"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "1/b", some 2⟩
    words := "b) nemocenské, 80b )"
    evidence := .parens (chars! "b) nemocenské, 80b )")
    note := "Unbalanced parentheses in § 299 odst. 1 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_dbb036a889fd : Fault :=
  { id := "f_dbb036a889fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "1/c", some 3⟩
    words := "c) peněžitá pomoc v mateřství, 80b )"
    evidence := .parens (chars! "c) peněžitá pomoc v mateřství, 80b )")
    note := "Unbalanced parentheses in § 299 odst. 1 písm. c) zákona č. 99/1963 Sb." }

noncomputable def f_0dfa7acc9926 : Fault :=
  { id := "f_0dfa7acc9926"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "1/g", some 7⟩
    words := "g) odstupné, popřípadě obdobná plnění poskytnutá v souvislosti se skončením zaměstnání, služebního poměru nebo výkonu veřejné funkce (dále jen „odstupné“) 106 ) ,"
    evidence := .parens (chars! "g) odstupné, popřípadě obdobná plnění poskytnutá v souvislosti se skončením zaměstnání, služebního poměru nebo výkonu veřejné funkce (dále jen „odstupné“) 106 ) ,")
    note := "Unbalanced parentheses in § 299 odst. 1 písm. g) zákona č. 99/1963 Sb." }

noncomputable def f_7f226b890347 : Fault :=
  { id := "f_7f226b890347"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "1/l", some 12⟩
    words := "l) mzdové nároky podle zákona upravujícího ochranu zaměstnanců při platební neschopnosti zaměstnavatele 107 ) ."
    evidence := .parens (chars! "l) mzdové nároky podle zákona upravujícího ochranu zaměstnanců při platební neschopnosti zaměstnavatele 107 ) .")
    note := "Unbalanced parentheses in § 299 odst. 1 písm. l) zákona č. 99/1963 Sb." }

noncomputable def f_7d32aad78b70 : Fault :=
  { id := "f_7d32aad78b70"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "2", some 13⟩
    words := "(2) Jde-li o výkon rozhodnutí srážkami z důchodu fyzické osoby, která z důchodu platí úhradu nákladů za poskytování sociální služby poskytované v pobytové formě, nepodléhá výkonu r"
    evidence := .compilerNote "unbalanced parentheses in § 299 odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 299 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_6e249dc29bd5 : Fault :=
  { id := "f_6e249dc29bd5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s299, "4", some 15⟩
    words := "(4) Z odstupného se srážky vypočítávají zvlášť z každého násobku průměrného výdělku, měsíčního platu, služebního příjmu, služebního platu nebo odměny, ze kterých byla odvozena výše"
    evidence := .compilerNote "unbalanced parentheses in § 299 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 299 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_71f9f73bd9ca : Fault :=
  { id := "f_71f9f73bd9ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s304, "5", some 4⟩
    words := "(5) Banka , spořitelní a úvěrní družstvo nebo pobočka zahraniční banky , která je smlouvou o platebních službách podle zákona o platebním styku 111 ) zavázána provádět z účtu povin"
    evidence := .compilerNote "unbalanced parentheses in § 304 odst. 5 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 304 odst. 5 zákona č. 99/1963 Sb." }

noncomputable def f_63b61dc18b19 : Fault :=
  { id := "f_63b61dc18b19"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s306, "1", some 0⟩
    words := "(1) Nestanoví-li tento zákon jinak, nařízení výkonu rozhodnutí se vztahuje až do výše vymáhané pohledávky a jejího příslušenství na pohledávku povinného z účtu ve výši, v jaké byly"
    evidence := .compilerNote "unbalanced parentheses in § 306 odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 306 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_674b0ab41991 : Fault :=
  { id := "f_674b0ab41991"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s317, "4", some 3⟩
    words := "(4) Ustanovení tohoto zákona upravující výkon rozhodnutí nemají vliv na výkon práv a splnění povinností vyplývajících z ujednání o finančním zajištění za podmínek stanovených zákon"
    evidence := .compilerNote "unbalanced parentheses in § 317 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 317 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_c3d988376c68 : Fault :=
  { id := "f_c3d988376c68"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s322, "2/f", some 7⟩
    words := "f) hotové peníze do částky odpovídající dvojnásobku životního minima jednotlivce podle zvláštního právního předpisu 80c ) ,"
    evidence := .parens (chars! "f) hotové peníze do částky odpovídající dvojnásobku životního minima jednotlivce podle zvláštního právního předpisu 80c ) ,")
    note := "Unbalanced parentheses in § 322 odst. 2 písm. f) zákona č. 99/1963 Sb." }

noncomputable def f_951aaf411c5d : Fault :=
  { id := "f_951aaf411c5d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s322, "4", some 10⟩
    words := "(4) Z výkonu rozhodnutí jsou vyloučeny technické prostředky, na nichž se podle zvláštního právního předpisu 86a ) vede evidence investičních nástrojů nebo se uchovávají dokumenty t"
    evidence := .compilerNote "unbalanced parentheses in § 322 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 322 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_6560be556070 : Fault :=
  { id := "f_6560be556070"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s326, "6", some 5⟩
    words := "(6) Zaknihované cenné papíry zapsané v příslušné evidenci se sepíší, jakmile se soud dozví, že jsou pro povinného evidovány v této evidenci. Jedná-li se o sběrné dluhopisy, soud se"
    evidence := .compilerNote "unbalanced parentheses in § 326 odst. 6 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 326 odst. 6 zákona č. 99/1963 Sb." }

noncomputable def f_b81834e4faa9 : Fault :=
  { id := "f_b81834e4faa9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s328, "1/a", some 1⟩
    words := "a) cena stanovena úředně 36 ) ,"
    evidence := .parens (chars! "a) cena stanovena úředně 36 ) ,")
    note := "Unbalanced parentheses in § 328 odst. 1 písm. a) zákona č. 99/1963 Sb." }

noncomputable def f_02117e97d2e7 : Fault :=
  { id := "f_02117e97d2e7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s328, "1/b", some 2⟩
    words := "b) uveřejněn kurs investičního nástroje přijatého k obchodování na evropském regulovaném trhu 101 ) , nebo"
    evidence := .parens (chars! "b) uveřejněn kurs investičního nástroje přijatého k obchodování na evropském regulovaném trhu 101 ) , nebo")
    note := "Unbalanced parentheses in § 328 odst. 1 písm. b) zákona č. 99/1963 Sb." }

noncomputable def f_b87f3b44361d : Fault :=
  { id := "f_b87f3b44361d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s328a, "3", some 7⟩
    words := "(3) Finanční kolaterál podle zákona upravujícího finanční zajištění 85a ) nebo podle zahraniční právní úpravy nesmí být předmětem výkonu rozhodnutí."
    evidence := .parens (chars! "(3) Finanční kolaterál podle zákona upravujícího finanční zajištění 85a ) nebo podle zahraniční právní úpravy nesmí být předmětem výkonu rozhodnutí.")
    note := "Unbalanced parentheses in § 328a odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_623bc9ddd228 : Fault :=
  { id := "f_623bc9ddd228"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s329, "5", some 4⟩
    words := "(5) Vydražitel musí nejvyšší podání či doplatek na nejvyšší podání, nepřesahují-li částku stanovenou jako nejvyšší možnou pro platbu v hotovosti podle zvláštního právního předpisu 86j ) (dále jen „limit“), ihned zaplatit; neučiní-li tak, draží se věc znovu, bez jeho účasti."
    evidence := .parens (chars! "(5) Vydražitel musí nejvyšší podání či doplatek na nejvyšší podání, nepřesahují-li částku stanovenou jako nejvyšší možnou pro platbu v hotovosti podle zvláštního právního předpisu 86j ) (dále jen „limit“), ihned zaplatit; neučiní-li tak, draží se věc znovu, bez jeho účasti.")
    note := "Unbalanced parentheses in § 329 odst. 5 zákona č. 99/1963 Sb." }

noncomputable def f_4266f4d14bd7 : Fault :=
  { id := "f_4266f4d14bd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s333, "2", some 1⟩
    words := "(2) Naleznou-li se při výkonu rozhodnutí světově obchodovatelné zlato nebo peněžní prostředky v cizí měně, provede se jejich prodej nebo směna na měnu České republiky podle zvláštních předpisů 90 ) . Dosažený výtěžek rozvrhne a vyplatí podle § 331 a 332 ."
    evidence := .parens (chars! "(2) Naleznou-li se při výkonu rozhodnutí světově obchodovatelné zlato nebo peněžní prostředky v cizí měně, provede se jejich prodej nebo směna na měnu České republiky podle zvláštních předpisů 90 ) . Dosažený výtěžek rozvrhne a vyplatí podle § 331 a 332 .")
    note := "Unbalanced parentheses in § 333 odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_042e10fc27f2 : Fault :=
  { id := "f_042e10fc27f2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s334a, "1", some 0⟩
    words := "(1) Pokud nebyly sepsané cenné papíry nebo zaknihované cenné papíry zpeněženy postupem podle § 334 odst. 1 , soud sepsané cenné papíry nebo zaknihované cenné papíry zpeněží pomocí "
    evidence := .compilerNote "unbalanced parentheses in § 334a odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 334a odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_b21b7be90990 : Fault :=
  { id := "f_b21b7be90990"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s335, "1", some 0⟩
    words := "(1) Výkon rozhodnutí prodejem nemovitých věcí může být nařízen, jen když oprávněný označí nemovitou věc, jejíž prodej navrhuje, a jestliže listinami vydanými nebo ověřenými státním"
    evidence := .compilerNote "unbalanced parentheses in § 335 odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 335 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_6c38cfde1994 : Fault :=
  { id := "f_6c38cfde1994"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s336b, "4/f", some 19⟩
    words := "f) osobu odpovědnou za správu domu a pozemku 104 ) , jde-li o prodej jednotky v domě, že se může domáhat uspokojení pohledávky související se správou domu a pozemku vůči vlastníku "
    evidence := .compilerNote "unbalanced parentheses in § 336b odst. 4 písm. f) zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 336b odst. 4 písm. f) zákona č. 99/1963 Sb." }

noncomputable def f_a2c6c49125af : Fault :=
  { id := "f_a2c6c49125af"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s336f, "1", some 0⟩
    words := "(1) Věřitel, který má pohledávku zajištěnou zástavním právem k nemovité věci anebo který má proti povinnému pohledávku přiznanou rozhodnutím, smírem nebo jiným titulem uvedeným v §"
    evidence := .compilerNote "unbalanced parentheses in § 336f odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 336f odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_2cef8f3e4380 : Fault :=
  { id := "f_2cef8f3e4380"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s336f, "6", some 9⟩
    words := "(6) Osoba odpovědná za správu domu a pozemku 104 ) předloží soudu bez zbytečného odkladu stejnopis rozhodnutí, jímž bylo řízení o zaplacení pohledávky související se správou domu a pozemku přihlášené podle odstavce 1 pravomocně skončeno, opatřený potvrzením o jeho vykonatelnosti."
    evidence := .parens (chars! "(6) Osoba odpovědná za správu domu a pozemku 104 ) předloží soudu bez zbytečného odkladu stejnopis rozhodnutí, jímž bylo řízení o zaplacení pohledávky související se správou domu a pozemku přihlášené podle odstavce 1 pravomocně skončeno, opatřený potvrzením o jeho vykonatelnosti.")
    note := "Unbalanced parentheses in § 336f odst. 6 zákona č. 99/1963 Sb." }

noncomputable def f_b9f68ac2ddb3 : Fault :=
  { id := "f_b9f68ac2ddb3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s337d, "2", some 1⟩
    words := "(2) Nebyly-li v dražbě prodány všechny nemovité věci, na nichž váznou pohledávky zajištěné vespolným zástavním právem, použije se za základ výpočtu úhrady hodnota všech nemovitých "
    evidence := .compilerNote "unbalanced parentheses in § 337d odst. 2 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 337d odst. 2 zákona č. 99/1963 Sb." }

noncomputable def f_b5e9ff3ad759 : Fault :=
  { id := "f_b5e9ff3ad759"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s338b, "1", some 0⟩
    words := "(1) Výkon rozhodnutí zřízením soudcovského zástavního práva na nemovité věci může být nařízen, jen když oprávněný přesně označí nemovitou věc, k níž má být zástavní právo zřízeno, "
    evidence := .compilerNote "unbalanced parentheses in § 338b odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 338b odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_b8a7c148176f : Fault :=
  { id := "f_b8a7c148176f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s338i, "1", some 0⟩
    words := "(1) Správcem soud ustanoví osobu zapsanou podle zvláštních předpisů v seznamu insolvenčních správců . 94 ) Výjimečně může soud správcem ustanovit i osobu do tohoto seznamu nezapsanou, splňuje-li podmínky pro zapsání do seznamu, jestliže s ustanovením správcem souhlasí."
    evidence := .parens (chars! "(1) Správcem soud ustanoví osobu zapsanou podle zvláštních předpisů v seznamu insolvenčních správců . 94 ) Výjimečně může soud správcem ustanovit i osobu do tohoto seznamu nezapsanou, splňuje-li podmínky pro zapsání do seznamu, jestliže s ustanovením správcem souhlasí.")
    note := "Unbalanced parentheses in § 338i odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_9022f63c44c7 : Fault :=
  { id := "f_9022f63c44c7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s341, "4", some 5⟩
    words := "(4) Postup podle odstavce 3 se nepoužije, jde-li o věc zjevně bezcennou. V takovém případě soud věc zdokumentuje a nařídí její zničení. O zničení věci vyrozumí povinného nejméně pě"
    evidence := .compilerNote "unbalanced parentheses in § 341 odst. 4 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 341 odst. 4 zákona č. 99/1963 Sb." }

noncomputable def f_02c205f04386 : Fault :=
  { id := "f_02c205f04386"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s353, "1", some 0⟩
    words := "(1) Na žádost oprávněného ze soudního rozhodnutí, soudního smíru nebo veřejné listiny , které splňují podmínky podle přímo použitelného předpisu Evropské unie 34f ) k potvrzení jak"
    evidence := .compilerNote "unbalanced parentheses in § 353 odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 353 odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_db040a80038a : Fault :=
  { id := "f_db040a80038a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s353, "3", some 2⟩
    words := "(3) Za podmínek stanovených přímo použitelným právním předpisem Evropské unie 34f ) soud na žádost provede opravu nebo zruší potvrzení evropského exekučního titulu nebo částečného "
    evidence := .compilerNote "unbalanced parentheses in § 353 odst. 3 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 353 odst. 3 zákona č. 99/1963 Sb." }

noncomputable def f_e5d92ecfdec9 : Fault :=
  { id := "f_e5d92ecfdec9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s354a, "", none⟩
    words := "§ 354a Soud, který rozhoduje o žalobě na náhradu ušlého zisku nebo na přiměřené zadostiučinění za vzniklou nemajetkovou újmu způsobenou rozhodnutím o vazbě nebo trestu, jde-li o vy"
    evidence := .compilerNote "unbalanced parentheses in § 354a zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 354a zákona č. 99/1963 Sb." }

noncomputable def f_b9c57335088e : Fault :=
  { id := "f_b9c57335088e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s35a, "1", some 0⟩
    words := "(1) Zvláštní právní předpis 55a ) stanoví, ve kterých případech a za jakých podmínek může podat návrh na zahájení řízení anebo do řízení vstoupit Úřad pro zastupování státu ve věcech majetkových."
    evidence := .parens (chars! "(1) Zvláštní právní předpis 55a ) stanoví, ve kterých případech a za jakých podmínek může podat návrh na zahájení řízení anebo do řízení vstoupit Úřad pro zastupování státu ve věcech majetkových.")
    note := "Unbalanced parentheses in § 35a odst. 1 zákona č. 99/1963 Sb." }

noncomputable def f_bc531a957b11 : Fault :=
  { id := "f_bc531a957b11"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1963_99.S1.s40a, "1", some 0⟩
    words := "(1) Jsou-li v řízení projednávány utajované informace , je předseda senátu povinen účastníky, osoby oprávněné za ně jednat ( § 21 až 21b ), zástupce účastníků, znalce, tlumočníky, "
    evidence := .compilerNote "unbalanced parentheses in § 40a odst. 1 zákona č. 99/1963 Sb."
    note := "Unbalanced parentheses in § 40a odst. 1 zákona č. 99/1963 Sb." }

theorem ok0 : [f_88b638f36449, f_6f4e65917e24, f_ed52d654ea28, f_fda2b7d007db, f_52379eabd179, f_3815a816bbce, f_97bafd8098b9, f_584ad7859c35, f_3746b08d1509, f_1aec40600046].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_206d9e5a7bd2, f_64d583b38f1d, f_f2078c6836f5, f_60f650632eb0, f_4ea77b58ba18, f_c220a4ae59c0, f_c6372ba2da76, f_073741a3d8a6, f_54e0229ebe00, f_b40bbd5151ad].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_68dacaa00cdb, f_03d10f74c7a0, f_ecc77af061d3, f_ee9cf44b112e, f_2b48bd47e089, f_247cfc2260e0, f_a1d745cb4cd7, f_6fff89705dd1, f_e5f33bb67d1a, f_9a2f52da388c].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_7828aa78226f, f_b65166a1b030, f_9e2a8f7a5bd1, f_46d14c16887b, f_c411685eaaba, f_b2755ae27a14, f_0d34671a4c42, f_fc001304fd23, f_1704ccb08672, f_8c32f169b9d6].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_c6f36e2d9660, f_52987397c430, f_59d40a53bc61, f_a595d4a492be, f_fd185248eebd, f_73b48b6c1da5, f_3b82fa40af24, f_ffd1fd46f0d7, f_254fb6c6ce33, f_f5286bd29639].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_af82d332a3a0, f_09d72cdecc29, f_70f959aa71cb, f_db7fa5a9227b, f_d4df391ad2f7, f_345169748636, f_e8891ceb08b2, f_26e270940a08, f_63ab0b99aefd, f_6baaf4bac694].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_3554c7bf9eb0, f_66baa0fa7050, f_e978501c75ff, f_1f250e0369a0, f_856cb141bfef, f_9c0125a22d7d, f_4aea92881f73, f_6ed8f1e4963a, f_48d833d20891, f_5092bd9c3690].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_dbb036a889fd, f_0dfa7acc9926, f_7f226b890347, f_7d32aad78b70, f_6e249dc29bd5, f_71f9f73bd9ca, f_63b61dc18b19, f_674b0ab41991, f_c3d988376c68, f_951aaf411c5d].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_6560be556070, f_b81834e4faa9, f_02117e97d2e7, f_b87f3b44361d, f_623bc9ddd228, f_4266f4d14bd7, f_042e10fc27f2, f_b21b7be90990, f_6c38cfde1994, f_a2c6c49125af].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_2cef8f3e4380, f_b9f68ac2ddb3, f_b5e9ff3ad759, f_b8a7c148176f, f_9022f63c44c7, f_02c205f04386, f_db040a80038a, f_e5d92ecfdec9, f_b9c57335088e, f_bc531a957b11].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_88b638f36449, f_6f4e65917e24, f_ed52d654ea28, f_fda2b7d007db, f_52379eabd179, f_3815a816bbce, f_97bafd8098b9, f_584ad7859c35, f_3746b08d1509, f_1aec40600046, f_206d9e5a7bd2, f_64d583b38f1d, f_f2078c6836f5, f_60f650632eb0, f_4ea77b58ba18, f_c220a4ae59c0, f_c6372ba2da76, f_073741a3d8a6, f_54e0229ebe00, f_b40bbd5151ad, f_68dacaa00cdb, f_03d10f74c7a0, f_ecc77af061d3, f_ee9cf44b112e, f_2b48bd47e089, f_247cfc2260e0, f_a1d745cb4cd7, f_6fff89705dd1, f_e5f33bb67d1a, f_9a2f52da388c, f_7828aa78226f, f_b65166a1b030, f_9e2a8f7a5bd1, f_46d14c16887b, f_c411685eaaba, f_b2755ae27a14, f_0d34671a4c42, f_fc001304fd23, f_1704ccb08672, f_8c32f169b9d6, f_c6f36e2d9660, f_52987397c430, f_59d40a53bc61, f_a595d4a492be, f_fd185248eebd, f_73b48b6c1da5, f_3b82fa40af24, f_ffd1fd46f0d7, f_254fb6c6ce33, f_f5286bd29639, f_af82d332a3a0, f_09d72cdecc29, f_70f959aa71cb, f_db7fa5a9227b, f_d4df391ad2f7, f_345169748636, f_e8891ceb08b2, f_26e270940a08, f_63ab0b99aefd, f_6baaf4bac694, f_3554c7bf9eb0, f_66baa0fa7050, f_e978501c75ff, f_1f250e0369a0, f_856cb141bfef, f_9c0125a22d7d, f_4aea92881f73, f_6ed8f1e4963a, f_48d833d20891, f_5092bd9c3690, f_dbb036a889fd, f_0dfa7acc9926, f_7f226b890347, f_7d32aad78b70, f_6e249dc29bd5, f_71f9f73bd9ca, f_63b61dc18b19, f_674b0ab41991, f_c3d988376c68, f_951aaf411c5d, f_6560be556070, f_b81834e4faa9, f_02117e97d2e7, f_b87f3b44361d, f_623bc9ddd228, f_4266f4d14bd7, f_042e10fc27f2, f_b21b7be90990, f_6c38cfde1994, f_a2c6c49125af, f_2cef8f3e4380, f_b9f68ac2ddb3, f_b5e9ff3ad759, f_b8a7c148176f, f_9022f63c44c7, f_02c205f04386, f_db040a80038a, f_e5d92ecfdec9, f_b9c57335088e, f_bc531a957b11]

end CzLaw.Faults.Punctuation.F0
