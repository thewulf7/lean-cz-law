import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2000_128.S0
import CzLaw.Acts.A2000_129.S0
import CzLaw.Acts.A2004_500.S0
import CzLaw.Acts.A2006_182.S0

namespace CzLaw.Faults.Punctuation.F7
open CzLaw

noncomputable def f_fdc85935201b : Fault :=
  { id := "f_fdc85935201b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s92, "4", some 3⟩
    words := "(4) Do lhůt stanovených v odstavcích 1 a 3 se nezapočítává doba, po niž se na území obce vztahuje krizový stav 43 ) , mimořádné opatření při epidemii nebo nebezpečí jejího vzniku nebo mimořádné veterinární opatření."
    evidence := .parens (chars! "(4) Do lhůt stanovených v odstavcích 1 a 3 se nezapočítává doba, po niž se na území obce vztahuje krizový stav 43 ) , mimořádné opatření při epidemii nebo nebezpečí jejího vzniku nebo mimořádné veterinární opatření.")
    note := "Unbalanced parentheses in § 92 odst. 4 zákona č. 128/2000 Sb." }

noncomputable def f_7af79405374d : Fault :=
  { id := "f_7af79405374d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s93, "1", some 0⟩
    words := "(1) Obecní úřad informuje o místě, době a navrženém programu připravovaného zasedání zastupitelstva obce . Informaci vyvěsí na úřední desce 3b ) obecního úřadu alespoň 7 dní před zasedáním zastupitelstva obce ; kromě toho může informaci uveřejnit způsobem v místě obvyklým."
    evidence := .parens (chars! "(1) Obecní úřad informuje o místě, době a navrženém programu připravovaného zasedání zastupitelstva obce . Informaci vyvěsí na úřední desce 3b ) obecního úřadu alespoň 7 dní před zasedáním zastupitelstva obce ; kromě toho může informaci uveřejnit způsobem v místě obvyklým.")
    note := "Unbalanced parentheses in § 93 odst. 1 zákona č. 128/2000 Sb." }

noncomputable def f_9454a347fee7 : Fault :=
  { id := "f_9454a347fee7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s93, "2", some 1⟩
    words := "(2) Je-li nezbytné konat zasedání zastupitelstva obce v souvislosti s řešením mimořádné události podle zákona o integrovaném záchranném systému 60 ) , k zabránění jejího vzniku neb"
    evidence := .compilerNote "unbalanced parentheses in § 93 odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 93 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_a15fd5ac36a9 : Fault :=
  { id := "f_a15fd5ac36a9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s98, "1/a", some 1⟩
    words := "a) neuskuteční-li se v obci vyhlášené volby do zastupitelstva obce pro nedostatek kandidátů na členy zastupitelstva obce 32 ) ,"
    evidence := .parens (chars! "a) neuskuteční-li se v obci vyhlášené volby do zastupitelstva obce pro nedostatek kandidátů na členy zastupitelstva obce 32 ) ,")
    note := "Unbalanced parentheses in § 98 odst. 1 písm. a) zákona č. 128/2000 Sb." }

noncomputable def f_7722599bde21 : Fault :=
  { id := "f_7722599bde21"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s98, "2", some 4⟩
    words := "(2) Správce obce zabezpečuje úkoly v oblasti samostatné působnosti podle § 84 odst. 2 písm. b) , § 102 odst. 2 a 3 , § 103 odst. 4 písm. b) , d) , e) a i) a je oprávněn stanovit pr"
    evidence := .compilerNote "unbalanced parentheses in § 98 odst. 2 zákona č. 128/2000 Sb."
    note := "Unbalanced parentheses in § 98 odst. 2 zákona č. 128/2000 Sb." }

noncomputable def f_b1468a4258f7 : Fault :=
  { id := "f_b1468a4258f7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_128.S0.s9a, "", none⟩
    words := "§ 9a Obce zajišťují výkon finanční kontroly podle zvláštního právního předpisu. 2a )"
    evidence := .parens (chars! "§ 9a Obce zajišťují výkon finanční kontroly podle zvláštního právního předpisu. 2a )")
    note := "Unbalanced parentheses in § 9a zákona č. 128/2000 Sb." }

noncomputable def f_7ccfc07bb4c7 : Fault :=
  { id := "f_7ccfc07bb4c7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s12, "1", some 0⟩
    words := "(1) Občanem kraje je fyzická osoba, která je státním občanem České republiky a je přihlášena k trvalému pobytu 5 ) v některé obci nebo na území vojenského újezdu v územním obvodu kraje."
    evidence := .parens (chars! "(1) Občanem kraje je fyzická osoba, která je státním občanem České republiky a je přihlášena k trvalému pobytu 5 ) v některé obci nebo na území vojenského újezdu v územním obvodu kraje.")
    note := "Unbalanced parentheses in § 12 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_a3c25b8af35d : Fault :=
  { id := "f_a3c25b8af35d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s12, "2/a", some 2⟩
    words := "a) volit a být volen do zastupitelstva za podmínek stanovených zákonem, 6 )"
    evidence := .parens (chars! "a) volit a být volen do zastupitelstva za podmínek stanovených zákonem, 6 )")
    note := "Unbalanced parentheses in § 12 odst. 2 písm. a) zákona č. 129/2000 Sb." }

noncomputable def f_dada71652905 : Fault :=
  { id := "f_dada71652905"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s15, "2", some 1⟩
    words := "(2) Státní orgány a orgány obcí poskytují orgánům kraje na požádání bezplatně údaje a informace pro výkon jejich působnosti. Tuto povinnost má i kraj vůči státním orgánům a orgánům obcí . Ochrana údajů a utajovaných informací podle zvláštních právních předpisů 7 ) zůstává nedotčena."
    evidence := .parens (chars! "(2) Státní orgány a orgány obcí poskytují orgánům kraje na požádání bezplatně údaje a informace pro výkon jejich působnosti. Tuto povinnost má i kraj vůči státním orgánům a orgánům obcí . Ochrana údajů a utajovaných informací podle zvláštních právních předpisů 7 ) zůstává nedotčena.")
    note := "Unbalanced parentheses in § 15 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_6b750a22cdcf : Fault :=
  { id := "f_6b750a22cdcf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s17, "2", some 1⟩
    words := "(2) Majetek musí být chráněn před zničením, poškozením, odcizením nebo zneužitím. S nepotřebným majetkem kraj naloží způsoby a za podmínek stanovených zvláštními předpisy, 9 ) pokud tento zákon nestanoví jinak."
    evidence := .parens (chars! "(2) Majetek musí být chráněn před zničením, poškozením, odcizením nebo zneužitím. S nepotřebným majetkem kraj naloží způsoby a za podmínek stanovených zvláštními předpisy, 9 ) pokud tento zákon nestanoví jinak.")
    note := "Unbalanced parentheses in § 17 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_d2dc727046e2 : Fault :=
  { id := "f_d2dc727046e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s18, "1", some 0⟩
    words := "(1) Záměr kraje prodat, směnit, darovat, pronajmout, propachtovat nebo vypůjčit hmotnou nemovitou věc nebo právo stavby anebo je přenechat jako výprosu a záměr kraje smluvně zřídit"
    evidence := .compilerNote "unbalanced parentheses in § 18 odst. 1 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 18 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_4ac70a6eca1f : Fault :=
  { id := "f_4ac70a6eca1f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s18, "3", some 2⟩
    words := "(3) Ustanovení odstavce 1 se nepoužije, jde-li o pronájem bytů, dále jde-li o pronájem, pacht anebo výpůjčku majetku kraje na dobu kratší než 90 dnů nebo jde-li o pronájem, pacht, "
    evidence := .compilerNote "unbalanced parentheses in § 18 odst. 3 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 18 odst. 3 zákona č. 129/2000 Sb." }

noncomputable def f_7f205f01437e : Fault :=
  { id := "f_7f205f01437e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s18b, "1/b", some 2⟩
    words := "b) zastavěného stavebního pozemku 39 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a práva hospodařit Ředitelství silnic a dálnic s. p., které má právo s veřejně prospěšnou stavbou hospodařit,"
    evidence := .parens (chars! "b) zastavěného stavebního pozemku 39 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a práva hospodařit Ředitelství silnic a dálnic s. p., které má právo s veřejně prospěšnou stavbou hospodařit,")
    note := "Unbalanced parentheses in § 18b odst. 1 písm. b) zákona č. 129/2000 Sb." }

noncomputable def f_a3d94c7296b0 : Fault :=
  { id := "f_a3d94c7296b0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s18b, "1/d", some 4⟩
    words := "d) zastavěného stavebního pozemku 39 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a příslušnosti hospodařit té organizační složky státu nebo státní organizace , která je příslušná s veřejně prospěšnou stavbou hospodařit,"
    evidence := .parens (chars! "d) zastavěného stavebního pozemku 39 ) , na němž byla realizována veřejně prospěšná stavba ve vlastnictví státu, do vlastnictví státu a příslušnosti hospodařit té organizační složky státu nebo státní organizace , která je příslušná s veřejně prospěšnou stavbou hospodařit,")
    note := "Unbalanced parentheses in § 18b odst. 1 písm. d) zákona č. 129/2000 Sb." }

noncomputable def f_d9580644b520 : Fault :=
  { id := "f_d9580644b520"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s19, "", none⟩
    words := "§ 19 Informace týkající se nabytí věci krajem v dražbě, ve veřejné soutěži o nejvhodnější nabídku nebo o jejím nabytí jiným obdobným způsobem a informace týkající se vzniku užívací"
    evidence := .compilerNote "unbalanced parentheses in § 19 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 19 zákona č. 129/2000 Sb." }

noncomputable def f_e988611db1fd : Fault :=
  { id := "f_e988611db1fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s2, "4", some 3⟩
    words := "(4) Kraj zajišťuje výkon finanční kontroly podle rozpočtových pravidel územních rozpočtů a podle zvláštního právního předpisu. 1 )"
    evidence := .parens (chars! "(4) Kraj zajišťuje výkon finanční kontroly podle rozpočtových pravidel územních rozpočtů a podle zvláštního právního předpisu. 1 )")
    note := "Unbalanced parentheses in § 2 odst. 4 zákona č. 129/2000 Sb." }

noncomputable def f_dff232f2a9fd : Fault :=
  { id := "f_dff232f2a9fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s20, "3", some 2⟩
    words := "(3) Přezkoumání hospodaření upravuje zvláštní právní předpis. 9c )"
    evidence := .parens (chars! "(3) Přezkoumání hospodaření upravuje zvláštní právní předpis. 9c )")
    note := "Unbalanced parentheses in § 20 odst. 3 zákona č. 129/2000 Sb." }

noncomputable def f_59c36ce271fe : Fault :=
  { id := "f_59c36ce271fe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s24, "2", some 1⟩
    words := "(2) Na spolupráci krajů s ostatními kraji a s obcemi nelze použít ustanovení občanského zákoníku o spolku 11 ) a o smlouvě o společnosti 29 ) ."
    evidence := .parens (chars! "(2) Na spolupráci krajů s ostatními kraji a s obcemi nelze použít ustanovení občanského zákoníku o spolku 11 ) a o smlouvě o společnosti 29 ) .")
    note := "Unbalanced parentheses in § 24 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_f3f7e25aea94 : Fault :=
  { id := "f_f3f7e25aea94"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s26, "", none⟩
    words := "§ 26 Kraj nemůže být členem svazku obcí . 12 )"
    evidence := .parens (chars! "§ 26 Kraj nemůže být členem svazku obcí . 12 )")
    note := "Unbalanced parentheses in § 26 zákona č. 129/2000 Sb." }

noncomputable def f_d8a0e8f1e32f : Fault :=
  { id := "f_d8a0e8f1e32f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s27, "", none⟩
    words := "§ 27 Na spolupráci mezi kraji a právnickými a fyzickými osobami v občanskoprávních vztazích lze použít ustanovení občanského zákoníku o spolku 11 ) a o smlouvě o společnosti 29 ) ."
    evidence := .parens (chars! "§ 27 Na spolupráci mezi kraji a právnickými a fyzickými osobami v občanskoprávních vztazích lze použít ustanovení občanského zákoníku o spolku 11 ) a o smlouvě o společnosti 29 ) .")
    note := "Unbalanced parentheses in § 27 zákona č. 129/2000 Sb." }

noncomputable def f_d00e64a1722c : Fault :=
  { id := "f_d00e64a1722c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s31, "3", some 3⟩
    words := "(3) Počet členů zastupitelstva, který má být zvolen, zveřejní krajský úřad nejpozději do 2 dnů od jeho stanovení na úřední desce 2 ) a dále ve Sbírce právních předpisů územních samosprávných celků a některých správních úřadů."
    evidence := .parens (chars! "(3) Počet členů zastupitelstva, který má být zvolen, zveřejní krajský úřad nejpozději do 2 dnů od jeho stanovení na úřední desce 2 ) a dále ve Sbírce právních předpisů územních samosprávných celků a některých správních úřadů.")
    note := "Unbalanced parentheses in § 31 odst. 3 zákona č. 129/2000 Sb." }

noncomputable def f_642806697e32 : Fault :=
  { id := "f_642806697e32"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s32, "1", some 0⟩
    words := "(1) Funkce člena zastupitelstva je veřejnou funkcí. 13 ) Člen zastupitelstva nesmí být pro výkon své funkce zkrácen na právech vyplývajících z jeho pracovního poměru nebo jiného obdobného právního vztahu."
    evidence := .parens (chars! "(1) Funkce člena zastupitelstva je veřejnou funkcí. 13 ) Člen zastupitelstva nesmí být pro výkon své funkce zkrácen na právech vyplývajících z jeho pracovního poměru nebo jiného obdobného právního vztahu.")
    note := "Unbalanced parentheses in § 32 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_d02c52c84028 : Fault :=
  { id := "f_d02c52c84028"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s32, "2", some 1⟩
    words := "(2) Podmínky vzniku a zániku mandátu člena zastupitelstva upravuje zvláštní zákon. 6 )"
    evidence := .parens (chars! "(2) Podmínky vzniku a zániku mandátu člena zastupitelstva upravuje zvláštní zákon. 6 )")
    note := "Unbalanced parentheses in § 32 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_df75f2010b35 : Fault :=
  { id := "f_df75f2010b35"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s35, "2/b", some 3⟩
    words := "b) předkládat návrhy Ústavnímu soudu na zrušení právních předpisů, 15 ) má-li za to, že jsou v rozporu se zákonem,"
    evidence := .parens (chars! "b) předkládat návrhy Ústavnímu soudu na zrušení právních předpisů, 15 ) má-li za to, že jsou v rozporu se zákonem,")
    note := "Unbalanced parentheses in § 35 odst. 2 písm. b) zákona č. 129/2000 Sb." }

noncomputable def f_ef8094f1b689 : Fault :=
  { id := "f_ef8094f1b689"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s36, "c", some 2⟩
    words := "c) poskytování dotací a návratných finančních výpomocí nad 1 000 000 Kč v jednotlivém případě fyzickým nebo právnickým osobám a uzavření veřejnoprávních smluv o jejich poskytnutí, "
    evidence := .compilerNote "unbalanced parentheses in § 36 písm. c) zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 36 písm. c) zákona č. 129/2000 Sb." }

noncomputable def f_109dbbdc1404 : Fault :=
  { id := "f_109dbbdc1404"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s40, "1", some 0⟩
    words := "(1) Zastupitelstvo se schází podle potřeby, nejméně však jedenkrát za 3 měsíce. Zasedání zastupitelstva písemně svolává a řídí zpravidla hejtman. Do lhůty stanovené ve větě první s"
    evidence := .compilerNote "unbalanced parentheses in § 40 odst. 1 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 40 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_f9293ceaac57 : Fault :=
  { id := "f_f9293ceaac57"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s41, "4", some 3⟩
    words := "(4) Do lhůt stanovených v odstavcích 1 a 2 se nezapočítává doba, po niž se na území kraje vztahuje krizový stav 28 ) , mimořádné opatření při epidemii nebo nebezpečí jejího vzniku nebo mimořádné veterinární opatření."
    evidence := .parens (chars! "(4) Do lhůt stanovených v odstavcích 1 a 2 se nezapočítává doba, po niž se na území kraje vztahuje krizový stav 28 ) , mimořádné opatření při epidemii nebo nebezpečí jejího vzniku nebo mimořádné veterinární opatření.")
    note := "Unbalanced parentheses in § 41 odst. 4 zákona č. 129/2000 Sb." }

noncomputable def f_64fcc11b91f6 : Fault :=
  { id := "f_64fcc11b91f6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s42, "1", some 0⟩
    words := "(1) Zasedání zastupitelstva je veřejné. Krajský úřad zveřejní informaci o místě, době a navrženém programu připravovaného zasedání zastupitelstva vždy nejméně 10 dnů předem na úřední desce 2 ) krajského úřadu, kromě toho může informaci zveřejnit způsobem v místě obvyklým."
    evidence := .parens (chars! "(1) Zasedání zastupitelstva je veřejné. Krajský úřad zveřejní informaci o místě, době a navrženém programu připravovaného zasedání zastupitelstva vždy nejméně 10 dnů předem na úřední desce 2 ) krajského úřadu, kromě toho může informaci zveřejnit způsobem v místě obvyklým.")
    note := "Unbalanced parentheses in § 42 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_d55a9fd9ad81 : Fault :=
  { id := "f_d55a9fd9ad81"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s42, "2", some 1⟩
    words := "(2) Je-li nezbytné konat zasedání zastupitelstva v souvislosti s řešením mimořádné události podle zákona o integrovaném záchranném systému 38 ) , k zabránění jejího vzniku nebo k o"
    evidence := .compilerNote "unbalanced parentheses in § 42 odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 42 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_a68e57f235d6 : Fault :=
  { id := "f_a68e57f235d6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s45, "2", some 1⟩
    words := "(2) Jestliže se zastupitelstvo nesejde po dobu delší než 6 měsíců tak, aby bylo schopno se usnášet, nebo nezvolí-li hejtmana do 6 měsíců ode dne, kdy byl odvolán nebo se funkce vzd"
    evidence := .compilerNote "unbalanced parentheses in § 45 odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 45 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_775dda9d6616 : Fault :=
  { id := "f_775dda9d6616"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s46, "2", some 3⟩
    words := "(2) Neuvolněnému členovi zastupitelstva poskytne zaměstnavatel pro výkon funkce pracovní volno s náhradou mzdy nebo platu; rozsah doby nezbytně nutný k výkonu funkce určí kraj . Ná"
    evidence := .compilerNote "unbalanced parentheses in § 46 odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 46 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_802330b40156 : Fault :=
  { id := "f_802330b40156"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s47, "7", some 6⟩
    words := "(7) Uvolněnému členovi zastupitelstva za každý kalendářní den od prvního do čtrnáctého kalendářního dne dočasné pracovní neschopnosti nebo karantény náleží odměna ve výši 60 % jedn"
    evidence := .compilerNote "unbalanced parentheses in § 47 odst. 7 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 47 odst. 7 zákona č. 129/2000 Sb." }

noncomputable def f_e27a8075dcb7 : Fault :=
  { id := "f_e27a8075dcb7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s48, "5", some 4⟩
    words := "(5) Při určení výše odměny člena zastupitelstva se vychází z počtu obyvatel kraje 34 ) , kteří byli hlášeni v kraji k trvalému pobytu k 1. lednu kalendářního roku, ve kterém se konaly volby do zastupitelstva."
    evidence := .parens (chars! "(5) Při určení výše odměny člena zastupitelstva se vychází z počtu obyvatel kraje 34 ) , kteří byli hlášeni v kraji k trvalému pobytu k 1. lednu kalendářního roku, ve kterém se konaly volby do zastupitelstva.")
    note := "Unbalanced parentheses in § 48 odst. 5 zákona č. 129/2000 Sb." }

noncomputable def f_0df70d6f8d69 : Fault :=
  { id := "f_0df70d6f8d69"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s56, "1", some 0⟩
    words := "(1) Členovi zastupitelstva náleží v souvislosti s výkonem jeho funkce cestovní náhrady ve výši a za podmínek stanovených právními předpisy platnými pro zaměstnance kraje 35 ) a v jejich mezích podle pravidel pro poskytování cestovních náhrad členům zastupitelstva, stanovených zastupitelstvem."
    evidence := .parens (chars! "(1) Členovi zastupitelstva náleží v souvislosti s výkonem jeho funkce cestovní náhrady ve výši a za podmínek stanovených právními předpisy platnými pro zaměstnance kraje 35 ) a v jejich mezích podle pravidel pro poskytování cestovních náhrad členům zastupitelstva, stanovených zastupitelstvem.")
    note := "Unbalanced parentheses in § 56 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_dda2ae8befd3 : Fault :=
  { id := "f_dda2ae8befd3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s56a, "1", some 0⟩
    words := "(1) Uvolněný člen zastupitelstva má nárok na dovolenou v délce 5 týdnů za kalendářní rok, přičemž nejvýše 25 dnů dovolené může připadnout na pondělí až pátek, pokud tento den není svátkem 36 ) ."
    evidence := .parens (chars! "(1) Uvolněný člen zastupitelstva má nárok na dovolenou v délce 5 týdnů za kalendářní rok, přičemž nejvýše 25 dnů dovolené může připadnout na pondělí až pátek, pokud tento den není svátkem 36 ) .")
    note := "Unbalanced parentheses in § 56a odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_a757bc5a76ce : Fault :=
  { id := "f_a757bc5a76ce"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s59, "2/a", some 16⟩
    words := "a) o poskytování dotací a návratných finančních výpomocí do 1 000 000 Kč v jednotlivém případě fyzickým nebo právnickým osobám a uzavření veřejnoprávních smluv o jejich poskytnutí,"
    evidence := .compilerNote "unbalanced parentheses in § 59 odst. 2 písm. a) zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 59 odst. 2 písm. a) zákona č. 129/2000 Sb." }

noncomputable def f_c480e3154f5e : Fault :=
  { id := "f_c480e3154f5e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s60a, "2", some 1⟩
    words := "(2) Jestliže soud vyhoví návrhu na neplatnost voleb nebo hlasování, je rada ode dne právní moci rozhodnutí soudu do dne, ve kterém se koná ustavující zasedání nově zvoleného zastup"
    evidence := .compilerNote "unbalanced parentheses in § 60a odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 60a odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_107b8d33eb2b : Fault :=
  { id := "f_107b8d33eb2b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s61, "3/c", some 5⟩
    words := "c) stanoví podle zvláštního předpisu 21 ) plat řediteli a ukládá mu úkoly,"
    evidence := .parens (chars! "c) stanoví podle zvláštního předpisu 21 ) plat řediteli a ukládá mu úkoly,")
    note := "Unbalanced parentheses in § 61 odst. 3 písm. c) zákona č. 129/2000 Sb." }

noncomputable def f_41f0b530ed5b : Fault :=
  { id := "f_41f0b530ed5b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s61, "3/f", some 8⟩
    words := "f) odpovídá za informování občanů o činnosti kraje , 22 )"
    evidence := .parens (chars! "f) odpovídá za informování občanů o činnosti kraje , 22 )")
    note := "Unbalanced parentheses in § 61 odst. 3 písm. f) zákona č. 129/2000 Sb." }

noncomputable def f_b8ad6aeca020 : Fault :=
  { id := "f_b8ad6aeca020"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s61a, "", none⟩
    words := "§ 61a Je-li to nezbytné v souvislosti s řešením mimořádné události podle zákona o integrovaném záchranném systému 38 ) , k zabránění jejího vzniku nebo k odstraňování jejích násled"
    evidence := .compilerNote "unbalanced parentheses in § 61a zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 61a zákona č. 129/2000 Sb." }

noncomputable def f_47635122fea8 : Fault :=
  { id := "f_47635122fea8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s66, "", none⟩
    words := "§ 66 Krajský úřad plní úkoly v samostatné působnosti uložené mu zastupitelstvem a radou a napomáhá činnosti výborů a komisí. Rada může ukládat úkoly krajskému úřadu jen v rozsahu s"
    evidence := .compilerNote "unbalanced parentheses in § 66 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 66 zákona č. 129/2000 Sb." }

noncomputable def f_37ec4a28edac : Fault :=
  { id := "f_37ec4a28edac"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s67, "1/a", some 1⟩
    words := "a) přezkoumává rozhodnutí vydaná orgány obce v řízení podle zvláštních zákonů, 22a ) pokud není zákonem tato působnost svěřena zvláštnímu orgánu nebo zákon nestanoví jinak,"
    evidence := .parens (chars! "a) přezkoumává rozhodnutí vydaná orgány obce v řízení podle zvláštních zákonů, 22a ) pokud není zákonem tato působnost svěřena zvláštnímu orgánu nebo zákon nestanoví jinak,")
    note := "Unbalanced parentheses in § 67 odst. 1 písm. a) zákona č. 129/2000 Sb." }

noncomputable def f_cd2c8cc92bed : Fault :=
  { id := "f_cd2c8cc92bed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s67, "1/f", some 6⟩
    words := "f) zřizuje funkci koordinátora pro romské záležitosti, 22c )"
    evidence := .parens (chars! "f) zřizuje funkci koordinátora pro romské záležitosti, 22c )")
    note := "Unbalanced parentheses in § 67 odst. 1 písm. f) zákona č. 129/2000 Sb." }

noncomputable def f_a7698f302298 : Fault :=
  { id := "f_a7698f302298"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s69, "2/b", some 3⟩
    words := "b) podává Ústavnímu soudu návrh na zrušení nařízení obce za podmínek stanovených zvláštním právním předpisem 22d ) ,"
    evidence := .parens (chars! "b) podává Ústavnímu soudu návrh na zrušení nařízení obce za podmínek stanovených zvláštním právním předpisem 22d ) ,")
    note := "Unbalanced parentheses in § 69 odst. 2 písm. b) zákona č. 129/2000 Sb." }

noncomputable def f_85e90546f62a : Fault :=
  { id := "f_85e90546f62a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s69, "2/d", some 5⟩
    words := "d) stanoví podle zvláštních předpisů 21 ) platy zaměstnancům kraje zařazeným do krajského úřadu,"
    evidence := .parens (chars! "d) stanoví podle zvláštních předpisů 21 ) platy zaměstnancům kraje zařazeným do krajského úřadu,")
    note := "Unbalanced parentheses in § 69 odst. 2 písm. d) zákona č. 129/2000 Sb." }

noncomputable def f_f523dc2bbdf2 : Fault :=
  { id := "f_f523dc2bbdf2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s69a, "", none⟩
    words := "§ 69a Krajský úřad v přenesené působnosti provádí dozor nad výkonem přenesené působnosti svěřené orgánům obcí podle zvláštního právního předpisu 22e ) ."
    evidence := .parens (chars! "§ 69a Krajský úřad v přenesené působnosti provádí dozor nad výkonem přenesené působnosti svěřené orgánům obcí podle zvláštního právního předpisu 22e ) .")
    note := "Unbalanced parentheses in § 69a zákona č. 129/2000 Sb." }

noncomputable def f_2b70a169e0af : Fault :=
  { id := "f_2b70a169e0af"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s78, "2", some 1⟩
    words := "(2) Kraj , v jehož územním obvodu žije podle posledního sčítání lidu alespoň 5 % občanů kraje hlásících se k národnosti jiné než české, zřizuje výbor pro národnostní menšiny, pokud"
    evidence := .compilerNote "unbalanced parentheses in § 78 odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 78 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_3192e870747a : Fault :=
  { id := "f_3192e870747a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s8, "2", some 1⟩
    words := "(2) Způsob vyhlášení obecně závazných vyhlášek a nařízení kraje (dále jen „právní předpis kraje “) a podmínky nabytí platnosti a účinnosti právních předpisů kraje stanoví zákon o Sbírce právních předpisů územních samosprávných celků a některých správních úřadů 37 ) ."
    evidence := .parens (chars! "(2) Způsob vyhlášení obecně závazných vyhlášek a nařízení kraje (dále jen „právní předpis kraje “) a podmínky nabytí platnosti a účinnosti právních předpisů kraje stanoví zákon o Sbírce právních předpisů územních samosprávných celků a některých správních úřadů 37 ) .")
    note := "Unbalanced parentheses in § 8 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_733e07060859 : Fault :=
  { id := "f_733e07060859"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s82, "6", some 5⟩
    words := "(6) Ustanovení odstavců 1 až 5 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti krajů upraveny zvláštním právním předpisem 25 ) ."
    evidence := .parens (chars! "(6) Ustanovení odstavců 1 až 5 se nepoužijí v případě porušení právních předpisů občanského, obchodního nebo pracovního práva a v případě, kdy jsou dozor nebo kontrola výkonu samostatné působnosti krajů upraveny zvláštním právním předpisem 25 ) .")
    note := "Unbalanced parentheses in § 82 odst. 6 zákona č. 129/2000 Sb." }

noncomputable def f_7a16d5aa1d17 : Fault :=
  { id := "f_7a16d5aa1d17"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s92a, "a", some 0⟩
    words := "a) přezkoumávají rozhodnutí orgánů kraje vydaná na úseku přenesené působnosti ve správním řízení; 4 ) na přezkoumávání rozhodnutí orgánů kraje vydaných ve správním řízení se vztahují ustanovení správního řádu ,"
    evidence := .parens (chars! "a) přezkoumávají rozhodnutí orgánů kraje vydaná na úseku přenesené působnosti ve správním řízení; 4 ) na přezkoumávání rozhodnutí orgánů kraje vydaných ve správním řízení se vztahují ustanovení správního řádu ,")
    note := "Unbalanced parentheses in § 92a písm. a) zákona č. 129/2000 Sb." }

noncomputable def f_0d58c6e62f2c : Fault :=
  { id := "f_0d58c6e62f2c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s94, "1", some 0⟩
    words := "(1) Je-li orgánům kraje svěřeno rozhodování o právech a povinnostech fyzických a právnických osob ve věcech patřících do samostatné působnosti kraje , k řízení je příslušný krajský"
    evidence := .compilerNote "unbalanced parentheses in § 94 odst. 1 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 94 odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_033feb7f82d2 : Fault :=
  { id := "f_033feb7f82d2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s94, "2", some 1⟩
    words := "(2) Skutečnosti nasvědčující vyloučení zaměstnance zařazeného do krajského úřadu 27 ) z projednávání a rozhodování věci ve správním řízení se oznamují příslušnému vedoucímu odboru "
    evidence := .compilerNote "unbalanced parentheses in § 94 odst. 2 zákona č. 129/2000 Sb."
    note := "Unbalanced parentheses in § 94 odst. 2 zákona č. 129/2000 Sb." }

noncomputable def f_1857295a324a : Fault :=
  { id := "f_1857295a324a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s94, "3", some 2⟩
    words := "(3) Orgány kraje samy vykonávají správní rozhodnutí jimi vydaná, pokud není podán návrh na soudní výkon rozhodnutí. Pokuty uložené krajem vybírá a vymáhá kraj; 26 ) výnos pokut je příjmem kraje, pokud zvláštní zákon nestanoví jinak."
    evidence := .parens (chars! "(3) Orgány kraje samy vykonávají správní rozhodnutí jimi vydaná, pokud není podán návrh na soudní výkon rozhodnutí. Pokuty uložené krajem vybírá a vymáhá kraj; 26 ) výnos pokut je příjmem kraje, pokud zvláštní zákon nestanoví jinak.")
    note := "Unbalanced parentheses in § 94 odst. 3 zákona č. 129/2000 Sb." }

noncomputable def f_042bc2ffadc3 : Fault :=
  { id := "f_042bc2ffadc3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2000_129.S0.s97a, "1", some 0⟩
    words := "(1) Kraje obdrží ze státního rozpočtu příspěvek 27a ) určený na úhradu nákladů spojených s převzetím výkonu státní správy v souvislosti s druhou fází reformy veřejné správy v celkovém objemu 536 mil. Kč pro rok 2003."
    evidence := .parens (chars! "(1) Kraje obdrží ze státního rozpočtu příspěvek 27a ) určený na úhradu nákladů spojených s převzetím výkonu státní správy v souvislosti s druhou fází reformy veřejné správy v celkovém objemu 536 mil. Kč pro rok 2003.")
    note := "Unbalanced parentheses in § 97a odst. 1 zákona č. 129/2000 Sb." }

noncomputable def f_c2d91c092a77 : Fault :=
  { id := "f_c2d91c092a77"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s1, "1", some 0⟩
    words := "(1) Tento zákon upravuje postup orgánů moci výkonné, orgánů územních samosprávných celků 1 ) a jiných orgánů, právnických a fyzických osob, pokud vykonávají působnost v oblasti veřejné správy (dále jen „správní orgán“)."
    evidence := .parens (chars! "(1) Tento zákon upravuje postup orgánů moci výkonné, orgánů územních samosprávných celků 1 ) a jiných orgánů, právnických a fyzických osob, pokud vykonávají působnost v oblasti veřejné správy (dále jen „správní orgán“).")
    note := "Unbalanced parentheses in § 1 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_7033b17a01ef : Fault :=
  { id := "f_7033b17a01ef"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s108, "2", some 1⟩
    words := "(2) Přechod nebo převod nepeněžité povinnosti či práva se prokazuje jen listinou vydanou správním orgánem, soudem nebo notářem anebo ověřenou orgánem příslušným podle zvláštního právního předpisu, 31 ) pokud přechod nepeněžité povinnosti nebo práva nevyplývá přímo z právního předpisu."
    evidence := .parens (chars! "(2) Přechod nebo převod nepeněžité povinnosti či práva se prokazuje jen listinou vydanou správním orgánem, soudem nebo notářem anebo ověřenou orgánem příslušným podle zvláštního právního předpisu, 31 ) pokud přechod nepeněžité povinnosti nebo práva nevyplývá přímo z právního předpisu.")
    note := "Unbalanced parentheses in § 108 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_36a216dfb31b : Fault :=
  { id := "f_36a216dfb31b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s11, "1/c", some 3⟩
    words := "c) v ostatních řízeních týkajících se podnikatelské činnosti účastníka řízení, který je fyzickou osobou, místem podnikání, 2 )"
    evidence := .parens (chars! "c) v ostatních řízeních týkajících se podnikatelské činnosti účastníka řízení, který je fyzickou osobou, místem podnikání, 2 )")
    note := "Unbalanced parentheses in § 11 odst. 1 písm. c) zákona č. 500/2004 Sb." }

noncomputable def f_d9cbef9d7aa5 : Fault :=
  { id := "f_d9cbef9d7aa5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s11, "1/d", some 4⟩
    words := "d) v ostatních řízeních týkajících se fyzické osoby místem jejího trvalého pobytu, 3 ) popřípadě místem pobytu na území České republiky podle druhu pobytu cizince 4 ) (dále jen „mí"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 1 písm. d) zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 11 odst. 1 písm. d) zákona č. 500/2004 Sb." }

noncomputable def f_a6f8d91ee60f : Fault :=
  { id := "f_a6f8d91ee60f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s11, "1/e", some 5⟩
    words := "e) v ostatních řízeních týkajících se právnické osoby místem jejího sídla nebo místem sídla její organizační složky; 5 ) u zahraniční právnické osoby je místní příslušnost správníh"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 1 písm. e) zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 11 odst. 1 písm. e) zákona č. 500/2004 Sb." }

noncomputable def f_84ca5ce36b37 : Fault :=
  { id := "f_84ca5ce36b37"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s11, "2", some 6⟩
    words := "(2) Je-li místně příslušných více správních orgánů a nedohodnou-li se jinak, provede řízení ten z nich, u něhož jako prvního byla podána žádost nebo který z moci úřední učinil úkon"
    evidence := .compilerNote "unbalanced parentheses in § 11 odst. 2 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 11 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_77965c3aaf2c : Fault :=
  { id := "f_77965c3aaf2c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s119, "3", some 2⟩
    words := "(3) Dojde-li v souvislosti s provedením exekuce k potřebě přemístění stavebních materiálů nebo věcí mimo prostory nebo pozemky povinného a neprohlásí-li povinný při provádění exeku"
    evidence := .compilerNote "unbalanced parentheses in § 119 odst. 3 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 119 odst. 3 zákona č. 500/2004 Sb." }

noncomputable def f_47ae3fc872d1 : Fault :=
  { id := "f_47ae3fc872d1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s121, "2", some 1⟩
    words := "(2) Ukládá-li exekuční titul vyklizení objektu, který je v takovém stavu, že bezprostředně ohrožuje život nebo zdraví osob, 33 ) může oprávněná úřední osoba, nelze-li z důvodu časo"
    evidence := .compilerNote "unbalanced parentheses in § 121 odst. 2 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 121 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_b577976f6604 : Fault :=
  { id := "f_b577976f6604"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s124, "2", some 1⟩
    words := "(2) Nevyzvedne-li si povinný movité věci u schovatele do 6 měsíců ode dne, kdy byly uschovány, prodá je exekuční správní orgán podle ustanovení o prodeji movitých věcí podle zvláštního zákona. 35 )"
    evidence := .parens (chars! "(2) Nevyzvedne-li si povinný movité věci u schovatele do 6 měsíců ode dne, kdy byly uschovány, prodá je exekuční správní orgán podle ustanovení o prodeji movitých věcí podle zvláštního zákona. 35 )")
    note := "Unbalanced parentheses in § 124 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_83f035eda100 : Fault :=
  { id := "f_83f035eda100"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s13, "6", some 5⟩
    words := "(6) Dožádání do ciziny upravují zvláštní právní předpisy. 7 )"
    evidence := .parens (chars! "(6) Dožádání do ciziny upravují zvláštní právní předpisy. 7 )")
    note := "Unbalanced parentheses in § 13 odst. 6 zákona č. 500/2004 Sb." }

noncomputable def f_7492aca1f515 : Fault :=
  { id := "f_7492aca1f515"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s130, "3", some 2⟩
    words := "(3) Stanoví-li zákon, že řízení provádí jiná právnická osoba, aniž by určoval, který její orgán je k úkonům příslušný, je tímto orgánem její statutární orgán 37 ) podle zvláštního "
    evidence := .compilerNote "unbalanced parentheses in § 130 odst. 3 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 130 odst. 3 zákona č. 500/2004 Sb." }

noncomputable def f_974acf0215b5 : Fault :=
  { id := "f_974acf0215b5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s133, "4", some 3⟩
    words := "(4) Pokud se žádný správní orgán nepovažuje za příslušný k provedení řízení, může ten, kdo by byl jeho účastníkem, nebo správní orgán podat žalobu k soudu. 38 )"
    evidence := .parens (chars! "(4) Pokud se žádný správní orgán nepovažuje za příslušný k provedení řízení, může ten, kdo by byl jeho účastníkem, nebo správní orgán podat žalobu k soudu. 38 )")
    note := "Unbalanced parentheses in § 133 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_263758645cf3 : Fault :=
  { id := "f_263758645cf3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s143, "1/a", some 1⟩
    words := "a) hrozí-li životu nebo zdraví osob bezprostřední nebezpečí, hrozí-li bezprostředně někomu vážná majetková újma anebo dojde-li k náhlé havárii, 39 )"
    evidence := .parens (chars! "a) hrozí-li životu nebo zdraví osob bezprostřední nebezpečí, hrozí-li bezprostředně někomu vážná majetková újma anebo dojde-li k náhlé havárii, 39 )")
    note := "Unbalanced parentheses in § 143 odst. 1 písm. a) zákona č. 500/2004 Sb." }

noncomputable def f_78196eda9d55 : Fault :=
  { id := "f_78196eda9d55"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s147, "6", some 5⟩
    words := "(6) Jde-li o nepeněžitou záruku, rozhodne správní orgán o uspokojení této pohledávky prodejem záruky podle zvláštního zákona. 35 ) Případný přebytek bude po odečtení nákladů ocenění 40 ) a prodeje vrácen tomu, kdo záruku složil."
    evidence := .parens (chars! "(6) Jde-li o nepeněžitou záruku, rozhodne správní orgán o uspokojení této pohledávky prodejem záruky podle zvláštního zákona. 35 ) Případný přebytek bude po odečtení nákladů ocenění 40 ) a prodeje vrácen tomu, kdo záruku složil.")
    note := "Unbalanced parentheses in § 147 odst. 6 zákona č. 500/2004 Sb." }

noncomputable def f_3696762da5f2 : Fault :=
  { id := "f_3696762da5f2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s15, "4", some 3⟩
    words := "(4) O tom, kdo je v dané věci oprávněnou úřední osobou, se provede záznam do spisu a správní orgán o tom účastníka řízení na požádání informuje. Oprávněná úřední osoba na požádání účastníka řízení sdělí své jméno, příjmení, služební nebo obdobné označení a ve kterém organizačním útvaru správního orgánu je zařazena. 9 )"
    evidence := .parens (chars! "(4) O tom, kdo je v dané věci oprávněnou úřední osobou, se provede záznam do spisu a správní orgán o tom účastníka řízení na požádání informuje. Oprávněná úřední osoba na požádání účastníka řízení sdělí své jméno, příjmení, služební nebo obdobné označení a ve kterém organizačním útvaru správního orgánu je zařazena. 9 )")
    note := "Unbalanced parentheses in § 15 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_0e991ce0a039 : Fault :=
  { id := "f_0e991ce0a039"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s16, "", none⟩
    words := "§ 16 Jednací jazyk Osobě hluchoslepé bude ustanoven prostředník, který je schopen se s ní dorozumět pomocí komunikačních systémů neslyšících a hluchoslepých osob dle její vlastní v"
    evidence := .compilerNote "unbalanced parentheses in § 16 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 16 zákona č. 500/2004 Sb." }

noncomputable def f_18a420a7b10a : Fault :=
  { id := "f_18a420a7b10a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s16, "3", some 2⟩
    words := "(3) Každý, kdo prohlásí, že neovládá jazyk, jímž se vede jednání, má právo na tlumočníka 10 ) zapsaného v seznamu tlumočníků, kterého si obstará na své náklady. V řízení o žádosti si žadatel, který není občanem České republiky, obstará tlumočníka na své náklady sám, nestanoví-li zákon jinak. 11 )"
    evidence := .parens (chars! "(3) Každý, kdo prohlásí, že neovládá jazyk, jímž se vede jednání, má právo na tlumočníka 10 ) zapsaného v seznamu tlumočníků, kterého si obstará na své náklady. V řízení o žádosti si žadatel, který není občanem České republiky, obstará tlumočníka na své náklady sám, nestanoví-li zákon jinak. 11 )")
    note := "Unbalanced parentheses in § 16 odst. 3 zákona č. 500/2004 Sb." }

noncomputable def f_707ab2fe417e : Fault :=
  { id := "f_707ab2fe417e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s16, "4", some 3⟩
    words := "(4) Občan České republiky příslušející k národnostní menšině, která tradičně a dlouhodobě žije na území České republiky, 12 ) má před správním orgánem právo činit podání a jednat v"
    evidence := .compilerNote "unbalanced parentheses in § 16 odst. 4 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 16 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_1166f64e06c1 : Fault :=
  { id := "f_1166f64e06c1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s16, "5", some 4⟩
    words := "(5) Neslyšícím uživatelům českého znakového jazyka správní orgán ustanoví tlumočníka českého znakového jazyka podle zvláštního zákona 13 ) . Neslyšící osobě preferující český jazyk"
    evidence := .compilerNote "unbalanced parentheses in § 16 odst. 5 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 16 odst. 5 zákona č. 500/2004 Sb." }

noncomputable def f_b3a79c9579b6 : Fault :=
  { id := "f_b3a79c9579b6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s160, "2", some 1⟩
    words := "(2) Jednání za stát upravují zvláštní zákony. 41 )"
    evidence := .parens (chars! "(2) Jednání za stát upravují zvláštní zákony. 41 )")
    note := "Unbalanced parentheses in § 160 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_f552d89fc0d0 : Fault :=
  { id := "f_f552d89fc0d0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s19, "1", some 0⟩
    words := "(1) Písemnost doručuje správní orgán, který ji vyhotovil. Správní orgán doručí písemnost prostřednictvím veřejné datové sítě do datové schránky 13a ) . Nelze-li písemnost takto dor"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 1 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 19 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_70caafbc39af : Fault :=
  { id := "f_70caafbc39af"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s19, "2", some 1⟩
    words := "(2) Není-li možné písemnost doručit prostřednictvím veřejné datové sítě do datové schránky 13a ) , lze ji doručit také prostřednictvím provozovatele poštovních služeb. Správní orgá"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 2 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 19 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_ceffbe0ce2f1 : Fault :=
  { id := "f_ceffbe0ce2f1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s19, "3", some 2⟩
    words := "(3) Není-li možné písemnost doručit prostřednictvím veřejné datové sítě do datové schránky 13a ) , může správní orgán zaslat písemnost do datové schránky kontaktního místa veřejné "
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 3 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 19 odst. 3 zákona č. 500/2004 Sb." }

noncomputable def f_7cfeef8f3ad3 : Fault :=
  { id := "f_7cfeef8f3ad3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s19, "8", some 7⟩
    words := "(8) Doručovatelé jsou oprávněni zjišťovat totožnost adresáta a osob, které jsou za něj oprávněny písemnost převzít. Tyto osoby jsou povinny na výzvu doručovatele předložit průkaz t"
    evidence := .compilerNote "unbalanced parentheses in § 19 odst. 8 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 19 odst. 8 zákona č. 500/2004 Sb." }

noncomputable def f_270f0c280bc9 : Fault :=
  { id := "f_270f0c280bc9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s20, "1", some 0⟩
    words := "(1) Fyzické osobě se písemnost doručuje na adresu pro doručování ( § 19 odst. 4 ), na adresu evidovanou v informačním systému evidence obyvatel, na kterou jí mají být doručovány pí"
    evidence := .compilerNote "unbalanced parentheses in § 20 odst. 1 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 20 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_22c0954b8023 : Fault :=
  { id := "f_22c0954b8023"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s20, "5", some 4⟩
    words := "(5) Při doručování písemnosti, která souvisí s podnikatelskou činností fyzické osoby a která je doručována na adresu místa podnikání, 2 ) se postupuje obdobně podle § 21 ."
    evidence := .parens (chars! "(5) Při doručování písemnosti, která souvisí s podnikatelskou činností fyzické osoby a která je doručována na adresu místa podnikání, 2 ) se postupuje obdobně podle § 21 .")
    note := "Unbalanced parentheses in § 20 odst. 5 zákona č. 500/2004 Sb." }

noncomputable def f_c2aae8d11b7f : Fault :=
  { id := "f_c2aae8d11b7f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s21, "1", some 0⟩
    words := "(1) Právnické osobě se písemnost doručuje na adresu pro doručování ( § 19 odst. 4 ), na adresu jejího sídla 2 ) nebo sídla její organizační složky, jíž se řízení týká; u zahraniční"
    evidence := .compilerNote "unbalanced parentheses in § 21 odst. 1 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 21 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_8e617fcbfd9b : Fault :=
  { id := "f_8e617fcbfd9b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s26, "4", some 3⟩
    words := "(4) Nedojde-li k uzavření veřejnoprávní smlouvy podle odstavce 3 , postupuje se v případě obecního úřadu podle zvláštního zákona. 18 ) V případě jiného správního orgánu rozhodne na"
    evidence := .compilerNote "unbalanced parentheses in § 26 odst. 4 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 26 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_2df75c732725 : Fault :=
  { id := "f_2df75c732725"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s29, "1", some 0⟩
    words := "(1) Každý je způsobilý činit v řízení úkony samostatně (dále jen „procesní způsobilost“) v tom rozsahu, v jakém mu zákon přiznává svéprávnost. 19 ) Ustanovení § 28 se použije obdobně."
    evidence := .parens (chars! "(1) Každý je způsobilý činit v řízení úkony samostatně (dále jen „procesní způsobilost“) v tom rozsahu, v jakém mu zákon přiznává svéprávnost. 19 ) Ustanovení § 28 se použije obdobně.")
    note := "Unbalanced parentheses in § 29 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_0d5b7125de64 : Fault :=
  { id := "f_0d5b7125de64"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s29, "2", some 1⟩
    words := "(2) Osoby omezené ve svéprávnosti nemají procesní způsobilost v rozsahu tohoto omezení. 20 )"
    evidence := .parens (chars! "(2) Osoby omezené ve svéprávnosti nemají procesní způsobilost v rozsahu tohoto omezení. 20 )")
    note := "Unbalanced parentheses in § 29 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_ee179106fd90 : Fault :=
  { id := "f_ee179106fd90"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s29, "5", some 4⟩
    words := "(5) Úkony týkající se společných věcí nebo práv činí účastníci společně, pokud ze zvláštního zákona 21 ) nevyplývá něco jiného."
    evidence := .parens (chars! "(5) Úkony týkající se společných věcí nebo práv činí účastníci společně, pokud ze zvláštního zákona 21 ) nevyplývá něco jiného.")
    note := "Unbalanced parentheses in § 29 odst. 5 zákona č. 500/2004 Sb." }

noncomputable def f_53dfbd0d9a40 : Fault :=
  { id := "f_53dfbd0d9a40"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s30, "1", some 0⟩
    words := "(1) Jménem právnické osoby činí úkony ten, kdo je k tomu oprávněn v řízení před soudem podle zvláštního zákona. 22 )"
    evidence := .parens (chars! "(1) Jménem právnické osoby činí úkony ten, kdo je k tomu oprávněn v řízení před soudem podle zvláštního zákona. 22 )")
    note := "Unbalanced parentheses in § 30 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_956d1be62c9b : Fault :=
  { id := "f_956d1be62c9b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s32, "4", some 12⟩
    words := "(4) Opatrovníkem správní orgán ustanoví toho, u koho je osoba, jíž se opatrovník ustanovuje, v péči, anebo jinou vhodnou osobu. Tato osoba je povinna funkci opatrovníka přijmout, p"
    evidence := .compilerNote "unbalanced parentheses in § 32 odst. 4 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 32 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_cd52d6c7eb76 : Fault :=
  { id := "f_cd52d6c7eb76"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s33, "3", some 6⟩
    words := "(3) Zmocněnec může udělit plnou moc jiné osobě, aby místo něho za účastníka jednala, jen je-li v plné moci výslovně dovoleno, že tak může učinit, pokud zvláštní zákon nestanoví jinak. 23 )"
    evidence := .parens (chars! "(3) Zmocněnec může udělit plnou moc jiné osobě, aby místo něho za účastníka jednala, jen je-li v plné moci výslovně dovoleno, že tak může učinit, pokud zvláštní zákon nestanoví jinak. 23 )")
    note := "Unbalanced parentheses in § 33 odst. 3 zákona č. 500/2004 Sb." }

noncomputable def f_ee33bdf56ba8 : Fault :=
  { id := "f_ee33bdf56ba8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s36, "4", some 3⟩
    words := "(4) Účastník má při jednání se správním orgánem právo na konzultace s osobou, která mu podle občanského zákoníku může jako podpůrce 44 ) napomáhat při rozhodování; je-li takových o"
    evidence := .compilerNote "unbalanced parentheses in § 36 odst. 4 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 36 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_f6ccb83bba47 : Fault :=
  { id := "f_f6ccb83bba47"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s36, "5", some 4⟩
    words := "(5) Účastník, jeho zástupce nebo podpůrce 44 ) je povinen předložit na výzvu oprávněné úřední osoby průkaz totožnosti . Průkazem totožnosti se pro účely tohoto zákona rozumí doklad"
    evidence := .compilerNote "unbalanced parentheses in § 36 odst. 5 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 36 odst. 5 zákona č. 500/2004 Sb." }

noncomputable def f_8f7bcaf59fc2 : Fault :=
  { id := "f_8f7bcaf59fc2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s37, "7", some 6⟩
    words := "(7) Nedojde-li k uzavření veřejnoprávní smlouvy podle odstavce 7 , postupuje se v případě obecního úřadu podle zvláštního zákona; 18 ) v případě jiného správního orgánu rozhodne kr"
    evidence := .compilerNote "unbalanced parentheses in § 37 odst. 7 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 37 odst. 7 zákona č. 500/2004 Sb." }

noncomputable def f_1399f8e51583 : Fault :=
  { id := "f_1399f8e51583"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s38, "1", some 0⟩
    words := "(1) Účastníci a jejich zástupci mají právo nahlížet do spisu, a to i v případě, že je rozhodnutí ve věci již v právní moci ( § 73 ). Není-li účastník zastoupen, může spolu s účastníkem nahlížet do spisu i jeho podpůrce 44 ) ."
    evidence := .parens (chars! "(1) Účastníci a jejich zástupci mají právo nahlížet do spisu, a to i v případě, že je rozhodnutí ve věci již v právní moci ( § 73 ). Není-li účastník zastoupen, může spolu s účastníkem nahlížet do spisu i jeho podpůrce 44 ) .")
    note := "Unbalanced parentheses in § 38 odst. 1 zákona č. 500/2004 Sb." }

noncomputable def f_9ed5a1f8ee9d : Fault :=
  { id := "f_9ed5a1f8ee9d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s40, "1/c", some 3⟩
    words := "c) připadne-li konec lhůty na sobotu, neděli nebo svátek, 25 ) je posledním dnem lhůty nejbližší příští pracovní den; to neplatí, jde-li o lhůtu určenou podle hodin,"
    evidence := .parens (chars! "c) připadne-li konec lhůty na sobotu, neděli nebo svátek, 25 ) je posledním dnem lhůty nejbližší příští pracovní den; to neplatí, jde-li o lhůtu určenou podle hodin,")
    note := "Unbalanced parentheses in § 40 odst. 1 písm. c) zákona č. 500/2004 Sb." }

noncomputable def f_8b6c4ea7c04a : Fault :=
  { id := "f_8b6c4ea7c04a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s49, "5", some 4⟩
    words := "(5) I neveřejného jednání se může zúčastnit podpůrce 44 ) účastníka."
    evidence := .parens (chars! "(5) I neveřejného jednání se může zúčastnit podpůrce 44 ) účastníka.")
    note := "Unbalanced parentheses in § 49 odst. 5 zákona č. 500/2004 Sb." }

noncomputable def f_f29e26c0d244 : Fault :=
  { id := "f_f29e26c0d244"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s55, "4", some 3⟩
    words := "(4) Výpověď může odepřít ten, kdo by jí způsobil sobě nebo osobě blízké 26 ) nebezpečí stíhání pro trestný čin nebo správní delikt."
    evidence := .parens (chars! "(4) Výpověď může odepřít ten, kdo by jí způsobil sobě nebo osobě blízké 26 ) nebezpečí stíhání pro trestný čin nebo správní delikt.")
    note := "Unbalanced parentheses in § 55 odst. 4 zákona č. 500/2004 Sb." }

noncomputable def f_eaa53299bfa7 : Fault :=
  { id := "f_eaa53299bfa7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2004_500.S0.s73, "2", some 1⟩
    words := "(2) Pravomocné rozhodnutí je závazné pro účastníky a pro všechny správní orgány; ustanovení § 76 odst. 3 věty poslední tím není dotčeno. Pro jiné osoby je pravomocné rozhodnutí záv"
    evidence := .compilerNote "unbalanced parentheses in § 73 odst. 2 zákona č. 500/2004 Sb."
    note := "Unbalanced parentheses in § 73 odst. 2 zákona č. 500/2004 Sb." }

noncomputable def f_e0b54c8e439a : Fault :=
  { id := "f_e0b54c8e439a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s1, "", none⟩
    words := "§ 1 Předmět úpravy Tento zákon zapracovává příslušné předpisy Evropské unie 75 ) a upravuje"
    evidence := .parens (chars! "§ 1 Předmět úpravy Tento zákon zapracovává příslušné předpisy Evropské unie 75 ) a upravuje")
    note := "Unbalanced parentheses in § 1 zákona č. 182/2006 Sb." }

noncomputable def f_5b7d66272dcd : Fault :=
  { id := "f_5b7d66272dcd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2006_182.S0.s100, "1", some 0⟩
    words := "(1) Je-li již v průběhu insolvenčního řízení zřejmé, že věřiteli vznikla škoda nebo jiná újma porušením povinnosti podat insolvenční návrh, může insolvenční soud nařídit předběžné "
    evidence := .compilerNote "unbalanced parentheses in § 100 odst. 1 zákona č. 182/2006 Sb."
    note := "Unbalanced parentheses in § 100 odst. 1 zákona č. 182/2006 Sb." }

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

theorem ok0 : [f_fdc85935201b, f_7af79405374d, f_9454a347fee7, f_a15fd5ac36a9, f_7722599bde21, f_b1468a4258f7, f_7ccfc07bb4c7, f_a3c25b8af35d, f_dada71652905, f_6b750a22cdcf].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_d2dc727046e2, f_4ac70a6eca1f, f_7f205f01437e, f_a3d94c7296b0, f_d9580644b520, f_e988611db1fd, f_dff232f2a9fd, f_59c36ce271fe, f_f3f7e25aea94, f_d8a0e8f1e32f].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_d00e64a1722c, f_642806697e32, f_d02c52c84028, f_df75f2010b35, f_ef8094f1b689, f_109dbbdc1404, f_f9293ceaac57, f_64fcc11b91f6, f_d55a9fd9ad81, f_a68e57f235d6].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_775dda9d6616, f_802330b40156, f_e27a8075dcb7, f_0df70d6f8d69, f_dda2ae8befd3, f_a757bc5a76ce, f_c480e3154f5e, f_107b8d33eb2b, f_41f0b530ed5b, f_b8ad6aeca020].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_47635122fea8, f_37ec4a28edac, f_cd2c8cc92bed, f_a7698f302298, f_85e90546f62a, f_f523dc2bbdf2, f_2b70a169e0af, f_3192e870747a, f_733e07060859, f_7a16d5aa1d17].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_0d58c6e62f2c, f_033feb7f82d2, f_1857295a324a, f_042bc2ffadc3, f_c2d91c092a77, f_7033b17a01ef, f_36a216dfb31b, f_d9cbef9d7aa5, f_a6f8d91ee60f, f_84ca5ce36b37].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_77965c3aaf2c, f_47ae3fc872d1, f_b577976f6604, f_83f035eda100, f_7492aca1f515, f_974acf0215b5, f_263758645cf3, f_78196eda9d55, f_3696762da5f2, f_0e991ce0a039].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_18a420a7b10a, f_707ab2fe417e, f_1166f64e06c1, f_b3a79c9579b6, f_f552d89fc0d0, f_70caafbc39af, f_ceffbe0ce2f1, f_7cfeef8f3ad3, f_270f0c280bc9, f_22c0954b8023].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_c2aae8d11b7f, f_8e617fcbfd9b, f_2df75c732725, f_0d5b7125de64, f_ee179106fd90, f_53dfbd0d9a40, f_956d1be62c9b, f_cd52d6c7eb76, f_ee33bdf56ba8, f_f6ccb83bba47].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_8f7bcaf59fc2, f_1399f8e51583, f_9ed5a1f8ee9d, f_8b6c4ea7c04a, f_f29e26c0d244, f_eaa53299bfa7, f_e0b54c8e439a, f_5b7d66272dcd, f_7432d3f2a1e7, f_219f8a5f7d6c].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_fdc85935201b, f_7af79405374d, f_9454a347fee7, f_a15fd5ac36a9, f_7722599bde21, f_b1468a4258f7, f_7ccfc07bb4c7, f_a3c25b8af35d, f_dada71652905, f_6b750a22cdcf, f_d2dc727046e2, f_4ac70a6eca1f, f_7f205f01437e, f_a3d94c7296b0, f_d9580644b520, f_e988611db1fd, f_dff232f2a9fd, f_59c36ce271fe, f_f3f7e25aea94, f_d8a0e8f1e32f, f_d00e64a1722c, f_642806697e32, f_d02c52c84028, f_df75f2010b35, f_ef8094f1b689, f_109dbbdc1404, f_f9293ceaac57, f_64fcc11b91f6, f_d55a9fd9ad81, f_a68e57f235d6, f_775dda9d6616, f_802330b40156, f_e27a8075dcb7, f_0df70d6f8d69, f_dda2ae8befd3, f_a757bc5a76ce, f_c480e3154f5e, f_107b8d33eb2b, f_41f0b530ed5b, f_b8ad6aeca020, f_47635122fea8, f_37ec4a28edac, f_cd2c8cc92bed, f_a7698f302298, f_85e90546f62a, f_f523dc2bbdf2, f_2b70a169e0af, f_3192e870747a, f_733e07060859, f_7a16d5aa1d17, f_0d58c6e62f2c, f_033feb7f82d2, f_1857295a324a, f_042bc2ffadc3, f_c2d91c092a77, f_7033b17a01ef, f_36a216dfb31b, f_d9cbef9d7aa5, f_a6f8d91ee60f, f_84ca5ce36b37, f_77965c3aaf2c, f_47ae3fc872d1, f_b577976f6604, f_83f035eda100, f_7492aca1f515, f_974acf0215b5, f_263758645cf3, f_78196eda9d55, f_3696762da5f2, f_0e991ce0a039, f_18a420a7b10a, f_707ab2fe417e, f_1166f64e06c1, f_b3a79c9579b6, f_f552d89fc0d0, f_70caafbc39af, f_ceffbe0ce2f1, f_7cfeef8f3ad3, f_270f0c280bc9, f_22c0954b8023, f_c2aae8d11b7f, f_8e617fcbfd9b, f_2df75c732725, f_0d5b7125de64, f_ee179106fd90, f_53dfbd0d9a40, f_956d1be62c9b, f_cd52d6c7eb76, f_ee33bdf56ba8, f_f6ccb83bba47, f_8f7bcaf59fc2, f_1399f8e51583, f_9ed5a1f8ee9d, f_8b6c4ea7c04a, f_f29e26c0d244, f_eaa53299bfa7, f_e0b54c8e439a, f_5b7d66272dcd, f_7432d3f2a1e7, f_219f8a5f7d6c]

end CzLaw.Faults.Punctuation.F7
