import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A2009_280.S0
import CzLaw.Acts.A2012_89.S3
import CzLaw.Acts.A2019_110.S0

namespace CzLaw.Faults.Gap.F0
open CzLaw

noncomputable def f_7700de9ef775 : Fault :=
  { id := "f_7700de9ef775"
    kind := .gap
    site := ⟨CzLaw.Acts.A2009_280.S0.s59a, "1/b", some 2⟩
    words := "vy daní, nejde-li o vydávání rozhodnutí, výhradně na základě automatizovaného zpracování osobních údajů; popis počítačových algoritmů a výběrová kr"
    evidence := .reading "vy daní, nejde-li o vydávání rozhodnutí, výhradně na základě automatizovaného zpracování osobních údajů; popis počítačových algoritmů a výběrová kr" "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR (§ 59a odst. 1 písm. b) zákona č. 280/2009 Sb.)"
    note := "Ustanovení § 59a odst. 1 písm. b) zákona č. 280/2009 Sb. upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR." }

noncomputable def f_a9ede06a0117 : Fault :=
  { id := "f_a9ede06a0117"
    kind := .gap
    site := ⟨CzLaw.Acts.A2012_89.S3.s1820, "1/f", some 6⟩
    words := "f) údaj o přizpůsobení ceny osobě spotřebitele na základě automatizovaného rozhodování, byla-li cena takto přizpůsobena,"
    evidence := .reading "f) údaj o přizpůsobení ceny osobě spotřebitele na základě automatizovaného rozhodování, byla-li cena takto přizpůsobena," "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR (§ 1820 odst. 1 písm. f) zákona č. 89/2012 Sb.)"
    note := "Ustanovení § 1820 odst. 1 písm. f) zákona č. 89/2012 Sb. upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR." }

noncomputable def f_a19983f98388 : Fault :=
  { id := "f_a19983f98388"
    kind := .gap
    site := ⟨CzLaw.Acts.A2019_110.S0.s36, "1", some 0⟩
    words := "(1) Provádí-li spravující orgán automatizované zpracování osobních údajů, pořizuje záznamy alespoň o operacích shromáž"
    evidence := .reading "(1) Provádí-li spravující orgán automatizované zpracování osobních údajů, pořizuje záznamy alespoň o operacích shromáž" "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR (§ 36 odst. 1 zákona č. 110/2019 Sb.)"
    note := "Ustanovení § 36 odst. 1 zákona č. 110/2019 Sb. upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR." }

noncomputable def f_7775a0f8cc27 : Fault :=
  { id := "f_7775a0f8cc27"
    kind := .gap
    site := ⟨CzLaw.Acts.A2019_110.S0.s39, "", none⟩
    words := "§ 39 Zásah na základě automatizovaného zpracování Spravující orgán může na základě výhradně automatizovaného"
    evidence := .reading "§ 39 Zásah na základě automatizovaného zpracování Spravující orgán může na základě výhradně automatizovaného" "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR (§ 39 zákona č. 110/2019 Sb.)"
    note := "Ustanovení § 39 zákona č. 110/2019 Sb. upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR." }

noncomputable def f_2300b99b1b3c : Fault :=
  { id := "f_2300b99b1b3c"
    kind := .gap
    site := ⟨CzLaw.Acts.A2019_110.S0.s46, "4/a", some 8⟩
    words := "a) zajistit, aby systém pro automatizované zpracování osobních údajů používala pouze oprávněná fyzická osoba,"
    evidence := .reading "a) zajistit, aby systém pro automatizované zpracování osobních údajů používala pouze oprávněná fyzická osoba," "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR (§ 46 odst. 4 písm. a) zákona č. 110/2019 Sb.)"
    note := "Ustanovení § 46 odst. 4 písm. a) zákona č. 110/2019 Sb. upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR." }

theorem ok0 : [f_7700de9ef775, f_a9ede06a0117, f_a19983f98388, f_7775a0f8cc27, f_2300b99b1b3c].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_7700de9ef775, f_a9ede06a0117, f_a19983f98388, f_7775a0f8cc27, f_2300b99b1b3c]

end CzLaw.Faults.Gap.F0
