import CzLaw.Kernel.Basic
import CzLaw.Acts.A1993_1.S0

namespace CzLaw.Acts.A1993_1.R0
open CzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨CzLaw.Acts.A1993_1.S0.c10a, "2", some 1⟩, ⟨CzLaw.Acts.A1993_1.S0.c10a, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c10b, "1", some 0⟩, ⟨CzLaw.Acts.A1993_1.S0.c10a, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c10b, "3", some 2⟩, ⟨CzLaw.Acts.A1993_1.S0.c10b, "2", some 1⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c25, "f", some 5⟩, ⟨CzLaw.Acts.A1993_1.S0.c22, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c33, "2", some 1⟩, ⟨CzLaw.Acts.A1993_1.S0.c10, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c39, "4", some 3⟩, ⟨CzLaw.Acts.A1993_1.S0.c10a, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c43, "6", some 13⟩, ⟨CzLaw.Acts.A1993_1.S0.c43, "4", some 6⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c43, "6", some 13⟩, ⟨CzLaw.Acts.A1993_1.S0.c43, "5", some 10⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c46, "3", some 2⟩, ⟨CzLaw.Acts.A1993_1.S0.c46, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c63, "3", some 13⟩, ⟨CzLaw.Acts.A1993_1.S0.c63, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c63, "3", some 13⟩, ⟨CzLaw.Acts.A1993_1.S0.c63, "2", some 12⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩, ⟨CzLaw.Acts.A1993_1.S0.c63, "2", some 12⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩, ⟨CzLaw.Acts.A1993_1.S0.c63, "1/f", some 6⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩, ⟨CzLaw.Acts.A1993_1.S0.c63, "1/f", some 6⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩, ⟨CzLaw.Acts.A1993_1.S0.c62, "k", some 10⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c68, "4", some 3⟩, ⟨CzLaw.Acts.A1993_1.S0.c68, "2", some 1⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c68, "4", some 3⟩, ⟨CzLaw.Acts.A1993_1.S0.c68, "3", some 2⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c73, "3", some 2⟩, ⟨CzLaw.Acts.A1993_1.S0.c73, "2", some 1⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c87, "1/f", some 6⟩, ⟨CzLaw.Acts.A1993_1.S0.c25, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c87, "1/g", some 7⟩, ⟨CzLaw.Acts.A1993_1.S0.c65, "2", some 1⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c87, "1/h", some 8⟩, ⟨CzLaw.Acts.A1993_1.S0.c66, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c87, "2", some 12⟩, ⟨CzLaw.Acts.A1993_1.S0.c10a, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c87, "2", some 12⟩, ⟨CzLaw.Acts.A1993_1.S0.c49, "", none⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c88, "2", some 1⟩, ⟨CzLaw.Acts.A1993_1.S0.c88, "1", some 0⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c89, "3", some 2⟩, ⟨CzLaw.Acts.A1993_1.S0.c87, "2", some 12⟩⟩,
  ⟨⟨CzLaw.Acts.A1993_1.S0.c106, "3", some 2⟩, ⟨CzLaw.Acts.A1993_1.S0.c106, "2", some 1⟩⟩,
]

theorem ok0 : r0.all Ref.ok = true := by decide +kernel

end CzLaw.Acts.A1993_1.R0
