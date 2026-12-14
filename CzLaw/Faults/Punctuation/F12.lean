import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2021_283.S1
import CzLaw.Acts.A2022_65.S0

namespace CzLaw.Faults.Punctuation.F12
open CzLaw

noncomputable def f_522a284b40e3 : Fault :=
  { id := "f_522a284b40e3"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s86, "6", some 5⟩
    words := "(6) Regulační plán může stanovit pořadí provádění změn v území nebo architektonicky nebo urbanisticky významné stavby 19 ) ."
    evidence := .parens (chars! "(6) Regulační plán může stanovit pořadí provádění změn v území nebo architektonicky nebo urbanisticky významné stavby 19 ) .")
    note := "Unbalanced parentheses in § 86 odst. 6 zákona č. 283/2021 Sb." }

noncomputable def f_e953fff8e67f : Fault :=
  { id := "f_e953fff8e67f"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s89, "1", some 0⟩
    words := "(1) Pořizovatel zašle bezodkladně návrh zadání územního rozvojového plánu, zpracovává-li se, zásad územního rozvoje a územního plánu příslušnému úřadu 20 ) a současně orgánu ochrany přírody."
    evidence := .parens (chars! "(1) Pořizovatel zašle bezodkladně návrh zadání územního rozvojového plánu, zpracovává-li se, zásad územního rozvoje a územního plánu příslušnému úřadu 20 ) a současně orgánu ochrany přírody.")
    note := "Unbalanced parentheses in § 89 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_03aac270b52a : Fault :=
  { id := "f_03aac270b52a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s89, "3/a", some 3⟩
    words := "a) územního rozvojového plánu a zásad územního rozvoje podrobnější požadavky podle jiného právního předpisu 21 ) ,"
    evidence := .parens (chars! "a) územního rozvojového plánu a zásad územního rozvoje podrobnější požadavky podle jiného právního předpisu 21 ) ,")
    note := "Unbalanced parentheses in § 89 odst. 3 písm. a) zákona č. 283/2021 Sb." }

noncomputable def f_34e1f251bc28 : Fault :=
  { id := "f_34e1f251bc28"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s89, "3/b", some 4⟩
    words := "b) změny územního rozvojového plánu, změny zásad územního rozvoje a územního plánu a jeho změny, zda má být jejich návrh posuzován z hlediska vlivů na životní prostředí, popřípadě stanoví podrobnější požadavky podle jiného právního předpisu 21 ) ."
    evidence := .parens (chars! "b) změny územního rozvojového plánu, změny zásad územního rozvoje a územního plánu a jeho změny, zda má být jejich návrh posuzován z hlediska vlivů na životní prostředí, popřípadě stanoví podrobnější požadavky podle jiného právního předpisu 21 ) .")
    note := "Unbalanced parentheses in § 89 odst. 3 písm. b) zákona č. 283/2021 Sb." }

noncomputable def f_38c2404bd916 : Fault :=
  { id := "f_38c2404bd916"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2021_283.S1.s95, "1", some 0⟩
    words := "(1) Je-li ve vyhodnocení vlivů zjištěn významný negativní vliv na území sousedního státu, pořizovatel prostřednictvím Ministerstva životního prostředí a Ministerstva zahraničních v"
    evidence := .compilerNote "unbalanced parentheses in § 95 odst. 1 zákona č. 283/2021 Sb."
    note := "Unbalanced parentheses in § 95 odst. 1 zákona č. 283/2021 Sb." }

noncomputable def f_14a88ba391ca : Fault :=
  { id := "f_14a88ba391ca"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2022_65.S0.s1, "1", some 0⟩
    words := "(1) Tento zákon zapracovává příslušný předpis Evropské unie 1 ) a v souvislosti s ozbrojeným konfliktem na území Ukrajiny vyvolaným invazí vojsk Ruské federace dne 24. února 2022 upravuje"
    evidence := .parens (chars! "(1) Tento zákon zapracovává příslušný předpis Evropské unie 1 ) a v souvislosti s ozbrojeným konfliktem na území Ukrajiny vyvolaným invazí vojsk Ruské federace dne 24. února 2022 upravuje")
    note := "Unbalanced parentheses in § 1 odst. 1 zákona č. 65/2022 Sb." }

noncomputable def f_be763c3c0e69 : Fault :=
  { id := "f_be763c3c0e69"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2022_65.S0.s5, "1/e", some 5⟩
    words := "e) je podána cizincem, který je občanem Evropské unie, státu, který je vázán mezinárodní smlouvou sjednanou s Evropskou unií 2 ) , z níž mu vyplývá právo na volný pohyb rovnocenné takovému právu občanů Evropské unie, nebo státu, který je vázán Dohodou o Evropském hospodářském prostoru 3 ) , nebo"
    evidence := .parens (chars! "e) je podána cizincem, který je občanem Evropské unie, státu, který je vázán mezinárodní smlouvou sjednanou s Evropskou unií 2 ) , z níž mu vyplývá právo na volný pohyb rovnocenné takovému právu občanů Evropské unie, nebo státu, který je vázán Dohodou o Evropském hospodářském prostoru 3 ) , nebo")
    note := "Unbalanced parentheses in § 5 odst. 1 písm. e) zákona č. 65/2022 Sb." }

noncomputable def f_9817574f4a1a : Fault :=
  { id := "f_9817574f4a1a"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2022_65.S0.s5, "1/f", some 6⟩
    words := "f) je podána cizincem, který je nebo byl držitelem dočasné ochrany v jiném členském státě Evropské unie nebo státě uplatňujícím Schengenský hraniční kodex 5 ) v plném rozsahu, poté, co Ministerstvo vnitra Evropské komisi zaslalo oznámení podle § 3 odst. 3."
    evidence := .parens (chars! "f) je podána cizincem, který je nebo byl držitelem dočasné ochrany v jiném členském státě Evropské unie nebo státě uplatňujícím Schengenský hraniční kodex 5 ) v plném rozsahu, poté, co Ministerstvo vnitra Evropské komisi zaslalo oznámení podle § 3 odst. 3.")
    note := "Unbalanced parentheses in § 5 odst. 1 písm. f) zákona č. 65/2022 Sb." }

noncomputable def f_77e726279c71 : Fault :=
  { id := "f_77e726279c71"
    kind := .punctuation
    site := ⟨CzLaw.Acts.A2022_65.S0.s5, "8/c", some 16⟩
    words := "c) podáním žádosti o udělení mezinárodní ochrany v jiném členském státě Evropské unie vázaném nařízením Evropského parlamentu a Rady (EU) č. 604/2013 4 ) ,"
    evidence := .parens (chars! "c) podáním žádosti o udělení mezinárodní ochrany v jiném členském státě Evropské unie vázaném nařízením Evropského parlamentu a Rady (EU) č. 604/2013 4 ) ,")
    note := "Unbalanced parentheses in § 5 odst. 8 písm. c) zákona č. 65/2022 Sb." }

theorem ok0 : [f_522a284b40e3, f_e953fff8e67f, f_03aac270b52a, f_34e1f251bc28, f_38c2404bd916, f_14a88ba391ca, f_be763c3c0e69, f_9817574f4a1a, f_77e726279c71].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_522a284b40e3, f_e953fff8e67f, f_03aac270b52a, f_34e1f251bc28, f_38c2404bd916, f_14a88ba391ca, f_be763c3c0e69, f_9817574f4a1a, f_77e726279c71]

end CzLaw.Faults.Punctuation.F12
