import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1999_326.S0

namespace CzLaw.Faults.Punctuation.F5
open CzLaw

noncomputable def f_81a49b67490d : Fault :=
  { id := "f_81a49b67490d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42c, "1", some 0⟩
    words := "(1) Žádost o povolení k dlouhodobému pobytu na území je oprávněn podat držitel povolení k trvalému pobytu s přiznaným právním postavením dlouhodobě pobývajícího rezidenta v Evropsk"
    evidence := .compilerNote "unbalanced parentheses in § 42c odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42c odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_e9a6071451f8 : Fault :=
  { id := "f_e9a6071451f8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42c, "3/c", some 5⟩
    words := "c) doklad prokazující, že úhrnný měsíční příjem žadatele a společně s ním posuzovaných osob pobývajících na území nebude nižší než součet částek životních minim 9d ) žadatele a s n"
    evidence := .compilerNote "unbalanced parentheses in § 42c odst. 3 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42c odst. 3 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_49da7ff9b2e2 : Fault :=
  { id := "f_49da7ff9b2e2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42c, "6", some 10⟩
    words := "(6) Rodinný příslušník rezidenta jiného členského státu Evropské unie je povinen prokázat splnění podmínky podle odstavce 5 a k žádosti předložit doklad o cestovním zdravotním poji"
    evidence := .compilerNote "unbalanced parentheses in § 42c odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42c odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_7789997e268a : Fault :=
  { id := "f_7789997e268a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42d, "1", some 0⟩
    words := "(1) Žádost o povolení k dlouhodobému pobytu za účelem studia na území 9f ) je oprávněn podat na zastupitelském úřadu cizinec , pokud na území hodlá pobývat přechodně po dobu delší "
    evidence := .compilerNote "unbalanced parentheses in § 42d odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42d odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c29acda4270e : Fault :=
  { id := "f_c29acda4270e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42d, "2/c", some 4⟩
    words := "c) prokázat zajištění prostředků k pobytu na území ( § 13 ), nebo prokázat, že jeho úhrnný měsíční příjem nebude nižší než součet částky životního minima 9d ) a částek nejvyššího n"
    evidence := .compilerNote "unbalanced parentheses in § 42d odst. 2 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42d odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_2bee713d6d74 : Fault :=
  { id := "f_2bee713d6d74"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42e, "1", some 0⟩
    words := "(1) Povolení k dlouhodobému pobytu za účelem ochrany na území 9g ) vydá ministerstvo na žádost cizinci , který je"
    evidence := .parens (chars! "(1) Povolení k dlouhodobému pobytu za účelem ochrany na území 9g ) vydá ministerstvo na žádost cizinci , který je")
    note := "Unbalanced parentheses in § 42e odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_8aa76c6e588d : Fault :=
  { id := "f_8aa76c6e588d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42e, "1/a", some 1⟩
    words := "a) pravděpodobnou obětí trestného činu obchodování s lidmi 9h ) , nebo"
    evidence := .parens (chars! "a) pravděpodobnou obětí trestného činu obchodování s lidmi 9h ) , nebo")
    note := "Unbalanced parentheses in § 42e odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_7d3cbc1e11b5 : Fault :=
  { id := "f_7d3cbc1e11b5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42e, "1/b", some 2⟩
    words := "b) osobou, pro kterou bylo organizováno anebo umožněno nedovolené překročení státní hranice 9i ) , nebo osobou, které bylo napomáháno k neoprávněnému pobytu na území 9i ) , jejíž s"
    evidence := .compilerNote "unbalanced parentheses in § 42e odst. 1 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42e odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_db5bb5f29035 : Fault :=
  { id := "f_db5bb5f29035"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42e, "2", some 4⟩
    words := "(2) Cizinec podle odstavce 1 musí být neprodleně v jazyce, ve kterém je schopen se dorozumět, poučen orgánem činným v trestním řízení nebo ministerstvem o právu požádat o povolení "
    evidence := .compilerNote "unbalanced parentheses in § 42e odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42e odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_56308e400ab1 : Fault :=
  { id := "f_56308e400ab1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42e, "3", some 5⟩
    words := "(3) Žádost o povolení k dlouhodobému pobytu za účelem ochrany na území opatřenou potvrzením orgánu činného v trestním řízení o splnění podmínek podle odstavce 1 podává cizinec ministerstvu. Žádost o vydání povolení k dlouhodobému pobytu za účelem ochrany na území může podat i žadatel o udělení mezinárodní ochrany 2 ) ."
    evidence := .parens (chars! "(3) Žádost o povolení k dlouhodobému pobytu za účelem ochrany na území opatřenou potvrzením orgánu činného v trestním řízení o splnění podmínek podle odstavce 1 podává cizinec ministerstvu. Žádost o vydání povolení k dlouhodobému pobytu za účelem ochrany na území může podat i žadatel o udělení mezinárodní ochrany 2 ) .")
    note := "Unbalanced parentheses in § 42e odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_e16130206126 : Fault :=
  { id := "f_e16130206126"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42f, "1", some 0⟩
    words := "(1) Žádost o povolení k dlouhodobému pobytu za účelem vědeckého výzkumu 9f ) je oprávněn podat na zastupitelském úřadu cizinec , který uzavřel s výzkumnou organizací dohodu o hosto"
    evidence := .compilerNote "unbalanced parentheses in § 42f odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42f odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_77c46af05516 : Fault :=
  { id := "f_77c46af05516"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42f, "3/a", some 3⟩
    words := "a) dohodu o hostování, 9j )"
    evidence := .parens (chars! "a) dohodu o hostování, 9j )")
    note := "Unbalanced parentheses in § 42f odst. 3 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_e3f53f2cabb4 : Fault :=
  { id := "f_e3f53f2cabb4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42f, "3/c", some 5⟩
    words := "c) písemný závazek výzkumné organizace , že uhradí případné náklady spojené s pobytem výzkumného pracovníka na území po skončení platnosti oprávnění k pobytu na území, včetně nákla"
    evidence := .compilerNote "unbalanced parentheses in § 42f odst. 3 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42f odst. 3 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_a575c9a4d5a1 : Fault :=
  { id := "f_a575c9a4d5a1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42f, "4", some 7⟩
    words := "(4) Před vyznačením víza k pobytu nad 90 dnů za účelem převzetí povolení k dlouhodobému pobytu za účelem vědeckého výzkumu je výzkumný pracovník povinen předložit doklad o cestovní"
    evidence := .compilerNote "unbalanced parentheses in § 42f odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42f odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_83b398753ef5 : Fault :=
  { id := "f_83b398753ef5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "1", some 0⟩
    words := "(1) Zaměstnaneckou kartou se rozumí povolení k dlouhodobému pobytu opravňující cizince k přechodnému pobytu na území delšímu než 3 měsíce a k výkonu zaměstnání na pracovní pozici, "
    evidence := .compilerNote "unbalanced parentheses in § 42g odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42g odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_0ff1b0504f6f : Fault :=
  { id := "f_0ff1b0504f6f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42g, "2/c/2", some 6⟩
    words := "2. má požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a"
    evidence := .parens (chars! "2. má požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a")
    note := "Unbalanced parentheses in § 42g odst. 2 písm. c) bod 2 zákona č. 326/1999 Sb." }

noncomputable def f_c8928dbc6fe8 : Fault :=
  { id := "f_c8928dbc6fe8"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42h, "3", some 14⟩
    words := "(3) Před vyznačením víza k pobytu nad 90 dnů za účelem převzetí zaměstnanecké karty je cizinec povinen předložit doklad o cestovním zdravotním pojištění, které odpovídá podmínkám u"
    evidence := .compilerNote "unbalanced parentheses in § 42h odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42h odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_ce95818c39ab : Fault :=
  { id := "f_ce95818c39ab"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42i, "1", some 0⟩
    words := "(1) Žádost o vydání modré karty 32 ) je oprávněn podat cizinec , azylant nebo osoba požívající doplňkové ochrany, pokud na území hodlá pobývat přechodně po dobu delší než 3 měsíce "
    evidence := .compilerNote "unbalanced parentheses in § 42i odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42i odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_afe3f98b3b10 : Fault :=
  { id := "f_afe3f98b3b10"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42i, "1/d", some 4⟩
    words := "d) cizince , který je zaměstnancem zaměstnavatele z jiného členského státu Evropské unie vyslaným k výkonu práce v rámci nadnárodního poskytování služeb na území 34 ) ."
    evidence := .parens (chars! "d) cizince , který je zaměstnancem zaměstnavatele z jiného členského státu Evropské unie vyslaným k výkonu práce v rámci nadnárodního poskytování služeb na území 34 ) .")
    note := "Unbalanced parentheses in § 42i odst. 1 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_ae5cee3fe055 : Fault :=
  { id := "f_ae5cee3fe055"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42i, "5", some 8⟩
    words := "(5) Jde-li o výkon zaměstnání vyžadujícího vysokou kvalifikaci a jedná se o regulované povolání, ministerstvo rozhodne o vydání modré karty po vyjádření příslušného uznávacího orgánu 35 ) ."
    evidence := .parens (chars! "(5) Jde-li o výkon zaměstnání vyžadujícího vysokou kvalifikaci a jedná se o regulované povolání, ministerstvo rozhodne o vydání modré karty po vyjádření příslušného uznávacího orgánu 35 ) .")
    note := "Unbalanced parentheses in § 42i odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_d2264acd7f23 : Fault :=
  { id := "f_d2264acd7f23"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42i, "6/c", some 12⟩
    words := "c) se nejedná o zaměstnání na pracovní pozici vyžadující vysokou kvalifikaci, která podle zvláštního právního předpisu 8e ) může být obsazena cizincem , který není občanem Evropské unie,"
    evidence := .parens (chars! "c) se nejedná o zaměstnání na pracovní pozici vyžadující vysokou kvalifikaci, která podle zvláštního právního předpisu 8e ) může být obsazena cizincem , který není občanem Evropské unie,")
    note := "Unbalanced parentheses in § 42i odst. 6 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_c56f384f76ae : Fault :=
  { id := "f_c56f384f76ae"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42j, "2", some 6⟩
    words := "(2) Před vyznačením víza k pobytu nad 90 dnů za účelem převzetí modré karty je cizinec povinen předložit doklad o cestovním zdravotním pojištění, které odpovídá podmínkám uvedeným "
    evidence := .compilerNote "unbalanced parentheses in § 42j odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42j odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_9e167361f827 : Fault :=
  { id := "f_9e167361f827"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "2/b", some 3⟩
    words := "b) z obchodní korporace se sídlem mimo území členských států Evropské unie, se kterou má během převedení uzavřenou pracovní smlouvu, do obchodní korporace se sídlem na území, jež j"
    evidence := .compilerNote "unbalanced parentheses in § 42k odst. 2 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42k odst. 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_30eca635a3d5 : Fault :=
  { id := "f_30eca635a3d5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "6/b", some 9⟩
    words := "b) cizince , který je zaměstnancem zaměstnavatele z jiného členského státu Evropské unie vyslaným k výkonu práce v rámci nadnárodního poskytování služeb na území 34 ) ,"
    evidence := .parens (chars! "b) cizince , který je zaměstnancem zaměstnavatele z jiného členského státu Evropské unie vyslaným k výkonu práce v rámci nadnárodního poskytování služeb na území 34 ) ,")
    note := "Unbalanced parentheses in § 42k odst. 6 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_239da65ce5a0 : Fault :=
  { id := "f_239da65ce5a0"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "6/f", some 13⟩
    words := "f) cizince , který je zaměstnán v obchodní korporaci se sídlem ve státě, který je vázán mezinárodní smlouvou sjednanou s Evropskou unií 1c ) , z níž občanům tohoto státu vyplývá pr"
    evidence := .compilerNote "unbalanced parentheses in § 42k odst. 6 písm. f) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42k odst. 6 písm. f) zákona č. 326/1999 Sb." }

noncomputable def f_6ef1e8bf1722 : Fault :=
  { id := "f_6ef1e8bf1722"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42k, "8/c", some 18⟩
    words := "c) tento cizinec má požadovanou odbornou kvalifikaci, je-li podle zvláštního právního předpisu 35 ) vyžadována, splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a má vysokoškolské vzdělání, jde-li o zaměstnaného stážistu ."
    evidence := .parens (chars! "c) tento cizinec má požadovanou odbornou kvalifikaci, je-li podle zvláštního právního předpisu 35 ) vyžadována, splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a má vysokoškolské vzdělání, jde-li o zaměstnaného stážistu .")
    note := "Unbalanced parentheses in § 42k odst. 8 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_36a21582d526 : Fault :=
  { id := "f_36a21582d526"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42l, "3", some 16⟩
    words := "(3) Před vyznačením víza k pobytu nad 90 dnů za účelem převzetí karty vnitropodnikově převedeného zaměstnance je cizinec povinen předložit doklad o cestovním zdravotním pojištění, "
    evidence := .compilerNote "unbalanced parentheses in § 42l odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 42l odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_6847da985abe : Fault :=
  { id := "f_6847da985abe"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42m, "5/b", some 14⟩
    words := "b) tento cizinec má požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a"
    evidence := .parens (chars! "b) tento cizinec má požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a")
    note := "Unbalanced parentheses in § 42m odst. 5 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_1d227e2c4421 : Fault :=
  { id := "f_1d227e2c4421"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s42o, "1/c", some 3⟩
    words := "c) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,"
    evidence := .parens (chars! "c) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,")
    note := "Unbalanced parentheses in § 42o odst. 1 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_26a142d61d71 : Fault :=
  { id := "f_26a142d61d71"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s44, "6", some 15⟩
    words := "(6) Zaměstnanecká karta se vydává na dobu, na kterou byla uzavřena pracovní smlouva nebo dohoda o pracovní činnosti nebo na dobu stanovenou v rozhodnutí uznávacího orgánu o povolen"
    evidence := .compilerNote "unbalanced parentheses in § 44 odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 44 odst. 6 zákona č. 326/1999 Sb." }

noncomputable def f_6c62450ce5aa : Fault :=
  { id := "f_6c62450ce5aa"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s44b, "1/b", some 2⟩
    words := "b) cizinec má nadále požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a"
    evidence := .parens (chars! "b) cizinec má nadále požadovanou odbornou kvalifikaci, pokud je podle zvláštního právního předpisu 35 ) vyžadována, a splňuje podmínky pro výkon regulovaného povolání, jde-li o takové povolání, a")
    note := "Unbalanced parentheses in § 44b odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_cbfe19f9933e : Fault :=
  { id := "f_cbfe19f9933e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s44c, "6/d", some 16⟩
    words := "d) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,"
    evidence := .parens (chars! "d) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,")
    note := "Unbalanced parentheses in § 44c odst. 6 písm. d) zákona č. 326/1999 Sb." }

noncomputable def f_0e6a72048c4b : Fault :=
  { id := "f_0e6a72048c4b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "7/b", some 14⟩
    words := "b) doklad prokazující, že úhrnný měsíční příjem cizince a společně s ním posuzovaných osob pobývajících na území nebude nižší než součet částek životních minim 9d ) cizince a s ním"
    evidence := .compilerNote "unbalanced parentheses in § 46 odst. 7 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46 odst. 7 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_61c611c0df1f : Fault :=
  { id := "f_61c611c0df1f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "7/c", some 15⟩
    words := "c) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,"
    evidence := .parens (chars! "c) doklad o zápisu do příslušného rejstříku, seznamu nebo evidence 30 ) ,")
    note := "Unbalanced parentheses in § 46 odst. 7 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_e66b482f312d : Fault :=
  { id := "f_e66b482f312d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46, "9", some 21⟩
    words := "(9) Jde-li o vydání povolení k dlouhodobému pobytu cizinci , který je zařazen do informačního systému smluvních států, ministerstvo projedná vydání tohoto povolení se smluvním stát"
    evidence := .compilerNote "unbalanced parentheses in § 46 odst. 9 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46 odst. 9 zákona č. 326/1999 Sb." }

noncomputable def f_bc13e18d08d7 : Fault :=
  { id := "f_bc13e18d08d7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46a, "2/a", some 2⟩
    words := "a) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění cizince ze svého území 9a ) z důvodu odsouzení cizince k trestu odn"
    evidence := .compilerNote "unbalanced parentheses in § 46a odst. 2 písm. a) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46a odst. 2 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_0c3e7149ddbc : Fault :=
  { id := "f_0c3e7149ddbc"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46b, "1", some 0⟩
    words := "(1) Na žádost rezidenta jiného členského státu Evropské unie 7c ) ministerstvo platnost jeho povolení k dlouhodobému pobytu rezidenta jiného členského státu Evropské unie zruší. Mi"
    evidence := .compilerNote "unbalanced parentheses in § 46b odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46b odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c09257ef863b : Fault :=
  { id := "f_c09257ef863b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46b, "2/b", some 3⟩
    words := "b) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění držitele tohoto povolení ze svého území 9a ) z důvodu odsouzení k t"
    evidence := .compilerNote "unbalanced parentheses in § 46b odst. 2 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46b odst. 2 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_4d74d01331f9 : Fault :=
  { id := "f_4d74d01331f9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46b, "2/f", some 7⟩
    words := "f) úhrnný měsíční příjem držitele tohoto povolení a společně s ním posuzovaných osob [ § 42c odst. 3 písm. c) ] nedosahuje částky živobytí společně posuzovaných osob 9o ) ,"
    evidence := .parens (chars! "f) úhrnný měsíční příjem držitele tohoto povolení a společně s ním posuzovaných osob [ § 42c odst. 3 písm. c) ] nedosahuje částky živobytí společně posuzovaných osob 9o ) ,")
    note := "Unbalanced parentheses in § 46b odst. 2 písm. f) zákona č. 326/1999 Sb." }

noncomputable def f_0ead5888d1c2 : Fault :=
  { id := "f_0ead5888d1c2"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46c, "1", some 0⟩
    words := "(1) Ministerstvo zruší platnost povolení k dlouhodobému pobytu za účelem ochrany na území 9g ) , jestliže"
    evidence := .parens (chars! "(1) Ministerstvo zruší platnost povolení k dlouhodobému pobytu za účelem ochrany na území 9g ) , jestliže")
    note := "Unbalanced parentheses in § 46c odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_2217cf8e78ba : Fault :=
  { id := "f_2217cf8e78ba"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46d, "2/a", some 2⟩
    words := "a) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění výzkumného pracovníka ze svého území 9a ) z důvodu jeho odsouzení k"
    evidence := .compilerNote "unbalanced parentheses in § 46d odst. 2 písm. a) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46d odst. 2 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_fbbdbd162219 : Fault :=
  { id := "f_fbbdbd162219"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46d, "2/c", some 4⟩
    words := "c) výzkumná organizace , která s výzkumným pracovníkem uzavřela dohodu o hostování, 9j ) byla vyřazena ze seznamu výzkumných organizací schválených pro přijímání výzkumných pracovn"
    evidence := .compilerNote "unbalanced parentheses in § 46d odst. 2 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46d odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_2274797c29b1 : Fault :=
  { id := "f_2274797c29b1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46e, "1", some 0⟩
    words := "(1) Ministerstvo zruší platnost zaměstnanecké karty z důvodů uvedených v § 37 , z důvodu uvedeného v § 46 odst. 6 písm. b) , d) nebo e) a dále, jestliže cizinci nebyla uznána odborná kvalifikace příslušným uznávacím orgánem 35 ) ."
    evidence := .parens (chars! "(1) Ministerstvo zruší platnost zaměstnanecké karty z důvodů uvedených v § 37 , z důvodu uvedeného v § 46 odst. 6 písm. b) , d) nebo e) a dále, jestliže cizinci nebyla uznána odborná kvalifikace příslušným uznávacím orgánem 35 ) .")
    note := "Unbalanced parentheses in § 46e odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_f7d98ad60fd7 : Fault :=
  { id := "f_f7d98ad60fd7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46f, "1/h", some 8⟩
    words := "h) jejímu držiteli nebyla uznána odborná kvalifikace příslušným uznávacím orgánem 35 ) , nebo"
    evidence := .parens (chars! "h) jejímu držiteli nebyla uznána odborná kvalifikace příslušným uznávacím orgánem 35 ) , nebo")
    note := "Unbalanced parentheses in § 46f odst. 1 písm. h) zákona č. 326/1999 Sb." }

noncomputable def f_d8a8014d8145 : Fault :=
  { id := "f_d8a8014d8145"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s46g, "2/c", some 9⟩
    words := "c) jiný stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění jejího držitele ze svého území 9a ) z důvodu jeho odsouzení k trest"
    evidence := .compilerNote "unbalanced parentheses in § 46g odst. 2 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 46g odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_4ef5392a1ba9 : Fault :=
  { id := "f_4ef5392a1ba9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s47, "11", some 16⟩
    words := "(11) Oprávnění k pobytu podle odstavce 4 , 6 , 8 , 9 nebo 10 ministerstvo osvědčí vízovým štítkem vyznačovaným do cestovního dokladu podle jednotného formátu stanoveného přímo použ"
    evidence := .compilerNote "unbalanced parentheses in § 47 odst. 11 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 47 odst. 11 zákona č. 326/1999 Sb." }

noncomputable def f_cd6dda35ea19 : Fault :=
  { id := "f_cd6dda35ea19"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s48a, "1/a", some 1⟩
    words := "a) 1,6násobku částky životního minima žadatele stanovené zvláštním právním předpisem 9d ) , je-li posuzován bez společně posuzovaných osob [ § 42c odst. 3 písm. c) ],"
    evidence := .parens (chars! "a) 1,6násobku částky životního minima žadatele stanovené zvláštním právním předpisem 9d ) , je-li posuzován bez společně posuzovaných osob [ § 42c odst. 3 písm. c) ],")
    note := "Unbalanced parentheses in § 48a odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_984f6b2b126c : Fault :=
  { id := "f_984f6b2b126c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s49, "1", some 0⟩
    words := "(1) Ministerstvo zahraničních věcí vydává povolení k dlouhodobému pobytu členům zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce "
    evidence := .compilerNote "unbalanced parentheses in § 49 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 49 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_72592168b534 : Fault :=
  { id := "f_72592168b534"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s5, "1", some 0⟩
    words := "(1) Podmínky vstupu na území a provádění hraniční kontroly stanoví přímo použitelný předpis Evropské unie 1 ) . Kontrola prováděná při dočasném znovuzavedení ochrany vnitřních hranic za účelem jejich ochrany podle zákona o ochraně státních hranic 3b ) se považuje za hraniční kontrolu podle tohoto zákona."
    evidence := .parens (chars! "(1) Podmínky vstupu na území a provádění hraniční kontroly stanoví přímo použitelný předpis Evropské unie 1 ) . Kontrola prováděná při dočasném znovuzavedení ochrany vnitřních hranic za účelem jejich ochrany podle zákona o ochraně státních hranic 3b ) se považuje za hraniční kontrolu podle tohoto zákona.")
    note := "Unbalanced parentheses in § 5 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_fe959d8c46ed : Fault :=
  { id := "f_fe959d8c46ed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s5, "2", some 1⟩
    words := "(2) Při vstupu na území je cizinec při hraniční kontrole povinen prokázat splnění podmínek stanovených přímo použitelným předpisem Evropské unie 1 ) a dále je na požádání povinen"
    evidence := .parens (chars! "(2) Při vstupu na území je cizinec při hraniční kontrole povinen prokázat splnění podmínek stanovených přímo použitelným předpisem Evropské unie 1 ) a dále je na požádání povinen")
    note := "Unbalanced parentheses in § 5 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_404ffd8bd6d3 : Fault :=
  { id := "f_404ffd8bd6d3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s5, "4/a", some 6⟩
    words := "a) přebírán od orgánu cizího státu podle zvláštního zákona 5 ) ,"
    evidence := .parens (chars! "a) přebírán od orgánu cizího státu podle zvláštního zákona 5 ) ,")
    note := "Unbalanced parentheses in § 5 odst. 4 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_f94c2d1dd594 : Fault :=
  { id := "f_f94c2d1dd594"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s50, "1/b", some 2⟩
    words := "b) ministerstvo po zrušení nebo uplynutí platnosti dlouhodobého víza , po nepřiznání postavení osoby bez státní příslušnosti, po zamítnutí žádosti o povolení k dlouhodobému nebo tr"
    evidence := .compilerNote "unbalanced parentheses in § 50 odst. 1 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 50 odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_8774680b9b10 : Fault :=
  { id := "f_8774680b9b10"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s50, "5", some 6⟩
    words := "(5) Při ukončení pobytu občanu Evropské unie 1b ) nebo jeho rodinnému příslušníkovi se stanoví doba setrvání na výjezdní příkaz minimálně na 30 dnů. Podmínka stanovení minimální do"
    evidence := .compilerNote "unbalanced parentheses in § 50 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 50 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_0da1d3659648 : Fault :=
  { id := "f_0da1d3659648"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s50a, "1/a", some 1⟩
    words := "a) neoprávněně vstoupil nebo pobýval na území a má být předán podle mezinárodní smlouvy sjednané s jiným členským státem Evropské unie přede dnem 13. ledna 2009; totéž platí i pro cizince , který má být předán podle přímo použitelného předpisu Evropské unie 37 ) a kterému je umožněno dobrovolné vycestování,"
    evidence := .parens (chars! "a) neoprávněně vstoupil nebo pobýval na území a má být předán podle mezinárodní smlouvy sjednané s jiným členským státem Evropské unie přede dnem 13. ledna 2009; totéž platí i pro cizince , který má být předán podle přímo použitelného předpisu Evropské unie 37 ) a kterému je umožněno dobrovolné vycestování,")
    note := "Unbalanced parentheses in § 50a odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_c982f52f5393 : Fault :=
  { id := "f_c982f52f5393"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s51, "4", some 3⟩
    words := "(4) Dlouhodobé vízum nelze udělit občanu Evropské unie 1b ) ."
    evidence := .parens (chars! "(4) Dlouhodobé vízum nelze udělit občanu Evropské unie 1b ) .")
    note := "Unbalanced parentheses in § 51 odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_df7c979219b1 : Fault :=
  { id := "f_df7c979219b1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s6, "1", some 0⟩
    words := "(1) Prvotní prověřování cizince , který je občanem třetí země, (dále jen „občan třetí země“) a který podal žádost o udělení mezinárodní ochrany v tranzitním prostoru mezinárodního "
    evidence := .compilerNote "unbalanced parentheses in § 6 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 6 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_de156f873542 : Fault :=
  { id := "f_de156f873542"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s60, "5", some 4⟩
    words := "(5) Oprávnění k pobytu podle odstavce 4 ministerstvo osvědčí vízovým štítkem vyznačovaným do cestovního dokladu podle jednotného formátu stanoveného přímo použitelným předpisem Evr"
    evidence := .compilerNote "unbalanced parentheses in § 60 odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 60 odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_2ba7907957ed : Fault :=
  { id := "f_2ba7907957ed"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s62, "1", some 0⟩
    words := "(1) Platnost dlouhodobého víza zanikne, jakmile nabyl právní moci rozsudek ukládající trest vyhoštění 10 ) nebo trest za spáchání trestného činu uvedeného v § 80 odst. 1 trestního zákoníku nebo je vykonatelné rozhodnutí o správním vyhoštění."
    evidence := .parens (chars! "(1) Platnost dlouhodobého víza zanikne, jakmile nabyl právní moci rozsudek ukládající trest vyhoštění 10 ) nebo trest za spáchání trestného činu uvedeného v § 80 odst. 1 trestního zákoníku nebo je vykonatelné rozhodnutí o správním vyhoštění.")
    note := "Unbalanced parentheses in § 62 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_9dc01671aba9 : Fault :=
  { id := "f_9dc01671aba9"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s62, "3", some 2⟩
    words := "(3) Platnost víza k pobytu nad 90 dnů za účelem strpění pobytu na území uděleného podle § 33 odst. 3 dále zaniká dnem nabytí právní moci rozhodnutí o udělení azylu nebo doplňkové ochrany podle zvláštního právního předpisu 2 ) ."
    evidence := .parens (chars! "(3) Platnost víza k pobytu nad 90 dnů za účelem strpění pobytu na území uděleného podle § 33 odst. 3 dále zaniká dnem nabytí právní moci rozhodnutí o udělení azylu nebo doplňkové ochrany podle zvláštního právního předpisu 2 ) .")
    note := "Unbalanced parentheses in § 62 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_65835b56fade : Fault :=
  { id := "f_65835b56fade"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s64, "a", some 0⟩
    words := "a) studium v akreditovaných studijních programech na vysoké škole 9k ) ,"
    evidence := .parens (chars! "a) studium v akreditovaných studijních programech na vysoké škole 9k ) ,")
    note := "Unbalanced parentheses in § 64 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_199bdbc8c109 : Fault :=
  { id := "f_199bdbc8c109"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s64, "c", some 2⟩
    words := "c) střední vzdělávání a vyšší odborné vzdělávání v oborech vzdělání ve střední škole, konzervatoři nebo vyšší odborné škole, zapsané do rejstříku škol a školských zařízení 10a ) v rámci výměnného programu uskutečňovaného v tuzemské hostitelské organizaci,"
    evidence := .parens (chars! "c) střední vzdělávání a vyšší odborné vzdělávání v oborech vzdělání ve střední škole, konzervatoři nebo vyšší odborné škole, zapsané do rejstříku škol a školských zařízení 10a ) v rámci výměnného programu uskutečňovaného v tuzemské hostitelské organizaci,")
    note := "Unbalanced parentheses in § 64 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_ee3dae597e68 : Fault :=
  { id := "f_ee3dae597e68"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s65, "1/b", some 2⟩
    words := "b) rozhodnutí příslušného orgánu o svěření tohoto cizince do náhradní výchovy 10c ) , je-li splněna podmínka podle § 87 odst. 1."
    evidence := .parens (chars! "b) rozhodnutí příslušného orgánu o svěření tohoto cizince do náhradní výchovy 10c ) , je-li splněna podmínka podle § 87 odst. 1.")
    note := "Unbalanced parentheses in § 65 odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_9b15e364612c : Fault :=
  { id := "f_9b15e364612c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s65, "2", some 3⟩
    words := "(2) Ustanovení této hlavy se nevztahuje na občana Evropské unie 1b ) a s výjimkou § 83 až 85 na jeho rodinného příslušníka."
    evidence := .parens (chars! "(2) Ustanovení této hlavy se nevztahuje na občana Evropské unie 1b ) a s výjimkou § 83 až 85 na jeho rodinného příslušníka.")
    note := "Unbalanced parentheses in § 65 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_7701866a00b6 : Fault :=
  { id := "f_7701866a00b6"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s68, "3/f", some 18⟩
    words := "f) pobytu cizince na základě povolení k pobytu vydávaného Ministerstvem zahraničních věcí členům zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, v"
    evidence := .compilerNote "unbalanced parentheses in § 68 odst. 3 písm. f) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 68 odst. 3 písm. f) zákona č. 326/1999 Sb." }

noncomputable def f_1a61cdf857a5 : Fault :=
  { id := "f_1a61cdf857a5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s69, "2/a", some 2⟩
    words := "a) pobývá na území v rámci přechodného pobytu a je manželem nebo nezletilým dítětem cizince , jemuž byl udělen azyl z důvodů uvedených ve zvláštním právním předpise 11 ) ,"
    evidence := .parens (chars! "a) pobývá na území v rámci přechodného pobytu a je manželem nebo nezletilým dítětem cizince , jemuž byl udělen azyl z důvodů uvedených ve zvláštním právním předpise 11 ) ,")
    note := "Unbalanced parentheses in § 69 odst. 2 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_4cde6f6e38bf : Fault :=
  { id := "f_4cde6f6e38bf"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s70, "2/c", some 9⟩
    words := "c) doklad potvrzující účel pobytu na území, například matriční doklad nebo jinou listinu dokládající příbuzenský vztah, doklad o tom, že cizinec byl v minulosti státním občanem České republiky 1 ) ; to neplatí, jde-li o cizince , který žádá o povolení k trvalému pobytu podle § 68 ,"
    evidence := .parens (chars! "c) doklad potvrzující účel pobytu na území, například matriční doklad nebo jinou listinu dokládající příbuzenský vztah, doklad o tom, že cizinec byl v minulosti státním občanem České republiky 1 ) ; to neplatí, jde-li o cizince , který žádá o povolení k trvalému pobytu podle § 68 ,")
    note := "Unbalanced parentheses in § 70 odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_25bd3d099808 : Fault :=
  { id := "f_25bd3d099808"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s70, "2/e", some 11⟩
    words := "e) doklad obdobný výpisu z evidence Rejstříku trestů jako podklad k posouzení trestní zachovalosti ( § 174 ) vydaný státem, jehož je cizinec státním občanem nebo v němž má trvalé b"
    evidence := .compilerNote "unbalanced parentheses in § 70 odst. 2 písm. e) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 70 odst. 2 písm. e) zákona č. 326/1999 Sb." }

noncomputable def f_a2eb4afdad8f : Fault :=
  { id := "f_a2eb4afdad8f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s70, "3", some 15⟩
    words := "(3) Cizinec , který je manželem nebo nezletilým dítětem azylanta 2 ) nebo dítětem, které je závislé na péči azylanta, anebo cizinec , který žádá o povolení k trvalému pobytu podle "
    evidence := .compilerNote "unbalanced parentheses in § 70 odst. 3 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 70 odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_6283232175b5 : Fault :=
  { id := "f_6283232175b5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s71, "1", some 0⟩
    words := "(1) Za doklad o zajištění prostředků k trvalému pobytu na území se považuje doklad prokazující, že příjem cizince je pravidelný a úhrnný měsíční příjem cizince a společně s ním pos"
    evidence := .compilerNote "unbalanced parentheses in § 71 odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 71 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_ed2526c00372 : Fault :=
  { id := "f_ed2526c00372"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s71, "2", some 1⟩
    words := "(2) Dokladem o zajištění ubytování podle § 70 odst. 2 písm. f) se rozumí doklad o vlastnictví bytu nebo domu, doklad o oprávněnosti užívání bytu anebo domu nebo písemné potvrzení o"
    evidence := .compilerNote "unbalanced parentheses in § 71 odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 71 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_ecdfd586593e : Fault :=
  { id := "f_ecdfd586593e"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s76, "b", some 1⟩
    words := "b) nabytím právní moci rozsudku ukládajícího cizinci trest vyhoštění 10 ) nebo trest za spáchání trestného činu uvedeného v § 80 odst. 1 trestního zákoníku nebo vykonatelností rozhodnutí o správním vyhoštění,"
    evidence := .parens (chars! "b) nabytím právní moci rozsudku ukládajícího cizinci trest vyhoštění 10 ) nebo trest za spáchání trestného činu uvedeného v § 80 odst. 1 trestního zákoníku nebo vykonatelností rozhodnutí o správním vyhoštění,")
    note := "Unbalanced parentheses in § 76 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_39db9a1c2931 : Fault :=
  { id := "f_39db9a1c2931"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s76, "c", some 2⟩
    words := "c) jestliže jiný členský stát Evropské unie cizinci přiznal právní postavení rezidenta jiného členského státu Evropské unie 7c ) , nebo"
    evidence := .parens (chars! "c) jestliže jiný členský stát Evropské unie cizinci přiznal právní postavení rezidenta jiného členského státu Evropské unie 7c ) , nebo")
    note := "Unbalanced parentheses in § 76 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_f61273c93729 : Fault :=
  { id := "f_f61273c93729"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s77, "2/g", some 17⟩
    words := "g) jiný členský stát Evropské unie nebo smluvní stát uplatňující společný postup ve věci vyhošťování rozhodl o vyhoštění cizince ze svého území 9a ) z důvodu odsouzení cizince k tr"
    evidence := .compilerNote "unbalanced parentheses in § 77 odst. 2 písm. g) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 77 odst. 2 písm. g) zákona č. 326/1999 Sb." }

noncomputable def f_665e21cb7943 : Fault :=
  { id := "f_665e21cb7943"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s83, "1", some 0⟩
    words := "(1) Ministerstvo v rozhodnutí o povolení k trvalému pobytu přizná cizinci právní postavení dlouhodobě pobývajícího rezidenta v Evropském společenství na území 7c ) (dále jen „rezident na území“), jestliže cizinec"
    evidence := .parens (chars! "(1) Ministerstvo v rozhodnutí o povolení k trvalému pobytu přizná cizinci právní postavení dlouhodobě pobývajícího rezidenta v Evropském společenství na území 7c ) (dále jen „rezident na území“), jestliže cizinec")
    note := "Unbalanced parentheses in § 83 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_1749ee7ff7d5 : Fault :=
  { id := "f_1749ee7ff7d5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s84, "1", some 0⟩
    words := "(1) Ministerstvo uvede rezidentu na území do průkazu o povolení k pobytu záznam \"povolení k pobytu pro dlouhodobě pobývajícího rezidenta - EU\" 7c ) ."
    evidence := .parens (chars! "(1) Ministerstvo uvede rezidentu na území do průkazu o povolení k pobytu záznam \"povolení k pobytu pro dlouhodobě pobývajícího rezidenta - EU\" 7c ) .")
    note := "Unbalanced parentheses in § 84 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_69b8692ab833 : Fault :=
  { id := "f_69b8692ab833"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s85, "2", some 3⟩
    words := "(2) Ministerstvo po nabytí právní moci rozhodnutí podle odstavce 1 v průkazu o povolení k pobytu zneplatní záznam „povolení k pobytu pro dlouhodobě pobývajícího rezidenta - ES“ 7c ) ."
    evidence := .parens (chars! "(2) Ministerstvo po nabytí právní moci rozhodnutí podle odstavce 1 v průkazu o povolení k pobytu zneplatní záznam „povolení k pobytu pro dlouhodobě pobývajícího rezidenta - ES“ 7c ) .")
    note := "Unbalanced parentheses in § 85 odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_6719222e5e3f : Fault :=
  { id := "f_6719222e5e3f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87, "1", some 0⟩
    words := "(1) Cizinec mladší 18 let svěřený do náhradní výchovy rozhodnutím příslušného orgánu 10c ) je oprávněn trvale pobývat na území, je-li alespoň jedna fyzická osoba, jíž je cizinec svěřen, přihlášena k trvalému pobytu na území nebo se na území nachází ústav, ve kterém je cizinec umístěn."
    evidence := .parens (chars! "(1) Cizinec mladší 18 let svěřený do náhradní výchovy rozhodnutím příslušného orgánu 10c ) je oprávněn trvale pobývat na území, je-li alespoň jedna fyzická osoba, jíž je cizinec svěřen, přihlášena k trvalému pobytu na území nebo se na území nachází ústav, ve kterém je cizinec umístěn.")
    note := "Unbalanced parentheses in § 87 odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_4acaddbd79b3 : Fault :=
  { id := "f_4acaddbd79b3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87, "6/b", some 7⟩
    words := "b) cizinec nabude státního občanství České republiky podle zvláštního právního předpisu 1a ) ,"
    evidence := .parens (chars! "b) cizinec nabude státního občanství České republiky podle zvláštního právního předpisu 1a ) ,")
    note := "Unbalanced parentheses in § 87 odst. 6 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_37675bf2b76b : Fault :=
  { id := "f_37675bf2b76b"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87, "7/a/3", some 14⟩
    words := "3. nabude státního občanství České republiky podle zvláštního právního předpisu 1a ) , nebo"
    evidence := .parens (chars! "3. nabude státního občanství České republiky podle zvláštního právního předpisu 1a ) , nebo")
    note := "Unbalanced parentheses in § 87 odst. 7 písm. a) bod 3 zákona č. 326/1999 Sb." }

noncomputable def f_8f908c1aff89 : Fault :=
  { id := "f_8f908c1aff89"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87a, "1", some 0⟩
    words := "(1) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost osvědčení o registraci, pokud občan Evropské unie"
    evidence := .parens (chars! "(1) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost osvědčení o registraci, pokud občan Evropské unie")
    note := "Unbalanced parentheses in § 87a odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_c6f41640c728 : Fault :=
  { id := "f_c6f41640c728"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87a, "1/a", some 1⟩
    words := "a) hodlá na území pobývat přechodně po dobu delší než 3 měsíce 13 ) a"
    evidence := .parens (chars! "a) hodlá na území pobývat přechodně po dobu delší než 3 měsíce 13 ) a")
    note := "Unbalanced parentheses in § 87a odst. 1 písm. a) zákona č. 326/1999 Sb." }

noncomputable def f_a626b3fe576c : Fault :=
  { id := "f_a626b3fe576c"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87a, "2/c", some 6⟩
    words := "c) doklad o zdravotním pojištění; to neplatí, je-li účelem pobytu zaměstnání , podnikání nebo jiná výdělečná činnost 13a ) , a"
    evidence := .parens (chars! "c) doklad o zdravotním pojištění; to neplatí, je-li účelem pobytu zaměstnání , podnikání nebo jiná výdělečná činnost 13a ) , a")
    note := "Unbalanced parentheses in § 87a odst. 2 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_ec14ceba361d : Fault :=
  { id := "f_ec14ceba361d"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87a, "3", some 8⟩
    words := "(3) Rodinný příslušník občana Evropské unie , který sám je občanem Evropské unie a hodlá na území pobývat přechodně po dobu delší než 3 měsíce 13 ) společně s občanem Evropské unie, je povinen k žádosti předložit náležitosti podle odstavce 2 a doklad potvrzující, že je rodinným příslušníkem občana Evropské unie ."
    evidence := .parens (chars! "(3) Rodinný příslušník občana Evropské unie , který sám je občanem Evropské unie a hodlá na území pobývat přechodně po dobu delší než 3 měsíce 13 ) společně s občanem Evropské unie, je povinen k žádosti předložit náležitosti podle odstavce 2 a doklad potvrzující, že je rodinným příslušníkem občana Evropské unie .")
    note := "Unbalanced parentheses in § 87a odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_9a5ac3171388 : Fault :=
  { id := "f_9a5ac3171388"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87b, "1", some 0⟩
    words := "(1) Rodinný příslušník občana Evropské unie , který sám není občanem Evropské unie a doprovází občana Evropské unie na území nebo následuje občana Evropské unie, který na území pob"
    evidence := .compilerNote "unbalanced parentheses in § 87b odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87b odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_2f2bd39b1491 : Fault :=
  { id := "f_2f2bd39b1491"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87c, "", none⟩
    words := "§ 87c Přechodný pobyt občana Evropské unie nebo rodinného příslušníka občana Evropské unie, který je členem zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 ) akreditovaných v České republice"
    evidence := .parens (chars! "§ 87c Přechodný pobyt občana Evropské unie nebo rodinného příslušníka občana Evropské unie, který je členem zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 ) akreditovaných v České republice")
    note := "Unbalanced parentheses in § 87c zákona č. 326/1999 Sb." }

noncomputable def f_2bb54b9075b5 : Fault :=
  { id := "f_2bb54b9075b5"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87c, "1", some 0⟩
    words := "(1) Občanu Evropské unie 1b ) , který na území pobývá jako člen zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 )"
    evidence := .compilerNote "unbalanced parentheses in § 87c odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87c odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_9daa65cd26fd : Fault :=
  { id := "f_9daa65cd26fd"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87c, "2", some 1⟩
    words := "(2) Rodinnému příslušníku občana Evropské unie nebo člena zastupitelského úřadu cizího státu nebo zastoupení mezinárodní vládní organizace, veřejné instituce nebo entity 70 ) akred"
    evidence := .compilerNote "unbalanced parentheses in § 87c odst. 2 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87c odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_ce8ed6ba1364 : Fault :=
  { id := "f_ce8ed6ba1364"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87c, "3", some 2⟩
    words := "(3) K žádosti podle odstavců 1 a 2 občan Evropské unie 1b ) nebo jeho rodinný příslušník předloží cestovní doklad a fotografie. Rodinný příslušník občana Evropské unie předloží také doklad potvrzující, že je rodinným příslušníkem občana Evropské unie."
    evidence := .parens (chars! "(3) K žádosti podle odstavců 1 a 2 občan Evropské unie 1b ) nebo jeho rodinný příslušník předloží cestovní doklad a fotografie. Rodinný příslušník občana Evropské unie předloží také doklad potvrzující, že je rodinným příslušníkem občana Evropské unie.")
    note := "Unbalanced parentheses in § 87c odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_7024f021c315 : Fault :=
  { id := "f_7024f021c315"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87d, "2", some 4⟩
    words := "(2) Ministerstvo rozhodnutím zruší přechodný pobyt na území občanu Evropské unie 1b ) , jestliže"
    evidence := .parens (chars! "(2) Ministerstvo rozhodnutím zruší přechodný pobyt na území občanu Evropské unie 1b ) , jestliže")
    note := "Unbalanced parentheses in § 87d odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_3dce572bfa50 : Fault :=
  { id := "f_3dce572bfa50"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87d, "3", some 11⟩
    words := "(3) Ministerstvo v rozhodnutí o zrušení přechodného pobytu občana Evropské unie 1b ) na území stanoví lhůtu k vycestování z území; občan Evropské unie je povinen ve stanovené lhůtě z území vycestovat."
    evidence := .parens (chars! "(3) Ministerstvo v rozhodnutí o zrušení přechodného pobytu občana Evropské unie 1b ) na území stanoví lhůtu k vycestování z území; občan Evropské unie je povinen ve stanovené lhůtě z území vycestovat.")
    note := "Unbalanced parentheses in § 87d odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_d43e281d41b7 : Fault :=
  { id := "f_d43e281d41b7"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87f, "1", some 0⟩
    words := "(1) Ministerstvo ukončí rodinnému příslušníkovi občana Evropské unie 1b ) , který sám není občanem Evropské unie, přechodný pobyt na území, pokud o to rodinný příslušník občana Evr"
    evidence := .compilerNote "unbalanced parentheses in § 87f odst. 1 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87f odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_74919477eed4 : Fault :=
  { id := "f_74919477eed4"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87f, "2/c/1", some 5⟩
    words := "1. rodinnému příslušníku občana Evropské unie bylo rozhodnutím příslušného orgánu 10c ) nebo dohodou manželů svěřeno do péče dítě občana Evropské unie nebo mu bylo přiznáno právo pravidelného osobního styku s dítětem občana Evropské unie pouze na území,"
    evidence := .parens (chars! "1. rodinnému příslušníku občana Evropské unie bylo rozhodnutím příslušného orgánu 10c ) nebo dohodou manželů svěřeno do péče dítě občana Evropské unie nebo mu bylo přiznáno právo pravidelného osobního styku s dítětem občana Evropské unie pouze na území,")
    note := "Unbalanced parentheses in § 87f odst. 2 písm. c) bod 1 zákona č. 326/1999 Sb." }

noncomputable def f_82170e5c2939 : Fault :=
  { id := "f_82170e5c2939"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "1", some 0⟩
    words := "(1) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu 13 )"
    evidence := .parens (chars! "(1) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu 13 )")
    note := "Unbalanced parentheses in § 87g odst. 1 zákona č. 326/1999 Sb." }

noncomputable def f_26b75a0f6f62 : Fault :=
  { id := "f_26b75a0f6f62"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "1/b", some 2⟩
    words := "b) jestliže v době skončení zaměstnání, podnikání nebo jiné výdělečné činnosti 13a ) dosáhl věku stanoveného pro vznik nároku na starobní důchod 13c ) nebo pro vznik nároku na star"
    evidence := .compilerNote "unbalanced parentheses in § 87g odst. 1 písm. b) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87g odst. 1 písm. b) zákona č. 326/1999 Sb." }

noncomputable def f_d3d611696609 : Fault :=
  { id := "f_d3d611696609"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "1/c", some 3⟩
    words := "c) jestliže skončil zaměstnání , podnikání nebo jinou výdělečnou činnost 13a ) z důvodu vzniku invalidity třetího stupně a pobývá na území nepřetržitě po dobu nejméně 2 let; podmín"
    evidence := .compilerNote "unbalanced parentheses in § 87g odst. 1 písm. c) zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87g odst. 1 písm. c) zákona č. 326/1999 Sb." }

noncomputable def f_a96f763bf78f : Fault :=
  { id := "f_a96f763bf78f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "2", some 5⟩
    words := "(2) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu 13 ) , jestliže občan Evropské unie o vydání tohoto povolení žádá z humanitárních důvodů nebo z jiných důvodů hodných zvláštního zřetele."
    evidence := .parens (chars! "(2) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu 13 ) , jestliže občan Evropské unie o vydání tohoto povolení žádá z humanitárních důvodů nebo z jiných důvodů hodných zvláštního zřetele.")
    note := "Unbalanced parentheses in § 87g odst. 2 zákona č. 326/1999 Sb." }

noncomputable def f_ceeacbb8ded1 : Fault :=
  { id := "f_ceeacbb8ded1"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "3", some 6⟩
    words := "(3) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu, pokud je jeho pobyt na území v zájmu České republiky."
    evidence := .parens (chars! "(3) Ministerstvo vydá občanu Evropské unie 1b ) na jeho žádost povolení k trvalému pobytu, pokud je jeho pobyt na území v zájmu České republiky.")
    note := "Unbalanced parentheses in § 87g odst. 3 zákona č. 326/1999 Sb." }

noncomputable def f_23c303fc5d69 : Fault :=
  { id := "f_23c303fc5d69"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "4", some 7⟩
    words := "(4) Pro účely vydání povolení k trvalému pobytu podle odstavce 1 písm. b) nebo c) se doba výkonu zaměstnání, podnikání nebo jiné výdělečné činnosti 13a ) na území jiného členského "
    evidence := .compilerNote "unbalanced parentheses in § 87g odst. 4 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87g odst. 4 zákona č. 326/1999 Sb." }

noncomputable def f_31875e7eb452 : Fault :=
  { id := "f_31875e7eb452"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "5", some 8⟩
    words := "(5) Podmínka doby pobytu na území a podmínka doby trvání zaměstnání, podnikání nebo jiné výdělečné činnosti 13a ) stanovená v odstavci 1 písm. b) nebo c) neplatí, jde-li o občana E"
    evidence := .compilerNote "unbalanced parentheses in § 87g odst. 5 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87g odst. 5 zákona č. 326/1999 Sb." }

noncomputable def f_f60e85d290ff : Fault :=
  { id := "f_f60e85d290ff"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A1999_326.S0.s87g, "6", some 9⟩
    words := "(6) Doba, po kterou je občan Evropské unie 1b ) veden v evidenci uchazečů o zaměstnání Úřadu práce České republiky – krajské pobočky nebo pobočky pro hlavní město Prahu, se započít"
    evidence := .compilerNote "unbalanced parentheses in § 87g odst. 6 zákona č. 326/1999 Sb."
    note := "Unbalanced parentheses in § 87g odst. 6 zákona č. 326/1999 Sb." }

theorem ok0 : [f_81a49b67490d, f_e9a6071451f8, f_49da7ff9b2e2, f_7789997e268a, f_c29acda4270e, f_2bee713d6d74, f_8aa76c6e588d, f_7d3cbc1e11b5, f_db5bb5f29035, f_56308e400ab1].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_e16130206126, f_77c46af05516, f_e3f53f2cabb4, f_a575c9a4d5a1, f_83b398753ef5, f_0ff1b0504f6f, f_c8928dbc6fe8, f_ce95818c39ab, f_afe3f98b3b10, f_ae5cee3fe055].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_d2264acd7f23, f_c56f384f76ae, f_9e167361f827, f_30eca635a3d5, f_239da65ce5a0, f_6ef1e8bf1722, f_36a21582d526, f_6847da985abe, f_1d227e2c4421, f_26a142d61d71].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_6c62450ce5aa, f_cbfe19f9933e, f_0e6a72048c4b, f_61c611c0df1f, f_e66b482f312d, f_bc13e18d08d7, f_0c3e7149ddbc, f_c09257ef863b, f_4d74d01331f9, f_0ead5888d1c2].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_2217cf8e78ba, f_fbbdbd162219, f_2274797c29b1, f_f7d98ad60fd7, f_d8a8014d8145, f_4ef5392a1ba9, f_cd6dda35ea19, f_984f6b2b126c, f_72592168b534, f_fe959d8c46ed].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_404ffd8bd6d3, f_f94c2d1dd594, f_8774680b9b10, f_0da1d3659648, f_c982f52f5393, f_df7c979219b1, f_de156f873542, f_2ba7907957ed, f_9dc01671aba9, f_65835b56fade].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_199bdbc8c109, f_ee3dae597e68, f_9b15e364612c, f_7701866a00b6, f_1a61cdf857a5, f_4cde6f6e38bf, f_25bd3d099808, f_a2eb4afdad8f, f_6283232175b5, f_ed2526c00372].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_ecdfd586593e, f_39db9a1c2931, f_f61273c93729, f_665e21cb7943, f_1749ee7ff7d5, f_69b8692ab833, f_6719222e5e3f, f_4acaddbd79b3, f_37675bf2b76b, f_8f908c1aff89].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_c6f41640c728, f_a626b3fe576c, f_ec14ceba361d, f_9a5ac3171388, f_2f2bd39b1491, f_2bb54b9075b5, f_9daa65cd26fd, f_ce8ed6ba1364, f_7024f021c315, f_3dce572bfa50].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_d43e281d41b7, f_74919477eed4, f_82170e5c2939, f_26b75a0f6f62, f_d3d611696609, f_a96f763bf78f, f_ceeacbb8ded1, f_23c303fc5d69, f_31875e7eb452, f_f60e85d290ff].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_81a49b67490d, f_e9a6071451f8, f_49da7ff9b2e2, f_7789997e268a, f_c29acda4270e, f_2bee713d6d74, f_8aa76c6e588d, f_7d3cbc1e11b5, f_db5bb5f29035, f_56308e400ab1, f_e16130206126, f_77c46af05516, f_e3f53f2cabb4, f_a575c9a4d5a1, f_83b398753ef5, f_0ff1b0504f6f, f_c8928dbc6fe8, f_ce95818c39ab, f_afe3f98b3b10, f_ae5cee3fe055, f_d2264acd7f23, f_c56f384f76ae, f_9e167361f827, f_30eca635a3d5, f_239da65ce5a0, f_6ef1e8bf1722, f_36a21582d526, f_6847da985abe, f_1d227e2c4421, f_26a142d61d71, f_6c62450ce5aa, f_cbfe19f9933e, f_0e6a72048c4b, f_61c611c0df1f, f_e66b482f312d, f_bc13e18d08d7, f_0c3e7149ddbc, f_c09257ef863b, f_4d74d01331f9, f_0ead5888d1c2, f_2217cf8e78ba, f_fbbdbd162219, f_2274797c29b1, f_f7d98ad60fd7, f_d8a8014d8145, f_4ef5392a1ba9, f_cd6dda35ea19, f_984f6b2b126c, f_72592168b534, f_fe959d8c46ed, f_404ffd8bd6d3, f_f94c2d1dd594, f_8774680b9b10, f_0da1d3659648, f_c982f52f5393, f_df7c979219b1, f_de156f873542, f_2ba7907957ed, f_9dc01671aba9, f_65835b56fade, f_199bdbc8c109, f_ee3dae597e68, f_9b15e364612c, f_7701866a00b6, f_1a61cdf857a5, f_4cde6f6e38bf, f_25bd3d099808, f_a2eb4afdad8f, f_6283232175b5, f_ed2526c00372, f_ecdfd586593e, f_39db9a1c2931, f_f61273c93729, f_665e21cb7943, f_1749ee7ff7d5, f_69b8692ab833, f_6719222e5e3f, f_4acaddbd79b3, f_37675bf2b76b, f_8f908c1aff89, f_c6f41640c728, f_a626b3fe576c, f_ec14ceba361d, f_9a5ac3171388, f_2f2bd39b1491, f_2bb54b9075b5, f_9daa65cd26fd, f_ce8ed6ba1364, f_7024f021c315, f_3dce572bfa50, f_d43e281d41b7, f_74919477eed4, f_82170e5c2939, f_26b75a0f6f62, f_d3d611696609, f_a96f763bf78f, f_ceeacbb8ded1, f_23c303fc5d69, f_31875e7eb452, f_f60e85d290ff]

end CzLaw.Faults.Punctuation.F5
