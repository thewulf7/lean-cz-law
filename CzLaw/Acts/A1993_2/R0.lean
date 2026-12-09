import CzLaw.Kernel.Basic
import CzLaw.Acts.A1993_2.S0

namespace CzLaw.Acts.A1993_2.R0
open CzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨CzLaw.Acts.A1993_2.S0.c9, "2", some 1⟩, ⟨CzLaw.Acts.A1993_2.S0.c9, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c26, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c27, "4", some 3⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c32, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c32, "3", some 2⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c33, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c41, "1", some 0⟩, ⟨CzLaw.Acts.A1993_2.S0.c35, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c44, "", none⟩, ⟨CzLaw.Acts.A1993_2.S0.c20, "2", some 1⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c44, "", none⟩, ⟨CzLaw.Acts.A1993_2.S0.c27, "4", some 3⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c44, "", none⟩, ⟨CzLaw.Acts.A1993_2.S0.c18, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_2.S0.c44, "", none⟩, ⟨CzLaw.Acts.A1993_2.S0.c19, "", none⟩⟩,
]

theorem ok0 : r0.all Ref.ok = true := by decide +kernel

end CzLaw.Acts.A1993_2.R0
