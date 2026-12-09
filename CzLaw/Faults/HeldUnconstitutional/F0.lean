import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index
import CzLaw.Kernel.Fault
import CzLaw.Kernel.Chars
import CzLaw.Acts.A1961_141.S1

namespace CzLaw.Faults.HeldUnconstitutional.F0
open CzLaw

noncomputable def f_1a1ee123c6d6 : Fault :=
  { id := "f_1a1ee123c6d6"
    kind := .heldUnconstitutional
    site := ⟨CzLaw.Acts.A1961_141.S1.s314i, "", none⟩
    words := "§ 314i Bylo-li nálezem Ústavního soudu zrušeno rozhodnutí orgánu činného v trestním řízení pouze ve prospěch"
    evidence := .held ⟨CzLaw.Acts.A1961_141.S1.s314i, "", none⟩ "Nález Ústavního soudu ČR (e-Sbírka)" "Text účinného ustanovení výslovně odkazuje na zrušení nebo derogaci nálezem Ústavního soudu."
    note := "Účinné ustanovení § 314i zákona č. 141/1961 Sb. výslovně zmiňuje derogaci nálezem Ústavního soudu (Nález Ústavního soudu ČR (e-Sbírka))." }

noncomputable def f_2d1cb4c9659e : Fault :=
  { id := "f_2d1cb4c9659e"
    kind := .heldUnconstitutional
    site := ⟨CzLaw.Acts.A1961_141.S1.s314k, "2", some 1⟩
    words := "(2) Vykonává-li se jiné rozhodnutí zrušené nálezem Ústavního soudu , rozhodne příslušný orgán činný v trestním řízení po doručení ná"
    evidence := .held ⟨CzLaw.Acts.A1961_141.S1.s314k, "2", some 1⟩ "Nález Ústavního soudu ČR (e-Sbírka)" "Text účinného ustanovení výslovně odkazuje na zrušení nebo derogaci nálezem Ústavního soudu."
    note := "Účinné ustanovení § 314k odst. 2 zákona č. 141/1961 Sb. výslovně zmiňuje derogaci nálezem Ústavního soudu (Nález Ústavního soudu ČR (e-Sbírka))." }

noncomputable def f_4273cf55bc19 : Fault :=
  { id := "f_4273cf55bc19"
    kind := .heldUnconstitutional
    site := ⟨CzLaw.Acts.A1961_141.S1.s72a, "5", some 8⟩
    words := "ní obnovy řízení ( § 282 odst. 2 a § 287 ), po zrušení výroku o trestu nálezem Ústavního soudu ( § 314k odst. 1 ) nebo v řízení o výkonu trestu vyhoštění ( § 350c od"
    evidence := .held ⟨CzLaw.Acts.A1961_141.S1.s72a, "5", some 8⟩ "Nález Ústavního soudu ČR (e-Sbírka)" "Text účinného ustanovení výslovně odkazuje na zrušení nebo derogaci nálezem Ústavního soudu."
    note := "Účinné ustanovení § 72a odst. 5 zákona č. 141/1961 Sb. výslovně zmiňuje derogaci nálezem Ústavního soudu (Nález Ústavního soudu ČR (e-Sbírka))." }

theorem ok0 : [f_1a1ee123c6d6, f_2d1cb4c9659e, f_4273cf55bc19].all Fault.ok = true := by decide +kernel

noncomputable def all : List Fault := [f_1a1ee123c6d6, f_2d1cb4c9659e, f_4273cf55bc19]

end CzLaw.Faults.HeldUnconstitutional.F0
