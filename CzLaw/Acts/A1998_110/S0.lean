import CzLaw.Kernel.Basic
import CzLaw.Kernel.Index

namespace CzLaw.Acts.A1998_110.S0
open CzLaw

noncomputable def c1 : Sec :=
  ⟨"/cz/sb/1998/110/c1", .inForce, []⟩

noncomputable def c10 : Sec :=
  ⟨"/cz/sb/1998/110/c10", .inForce, [("1", .inForce), ("2", .inForce)]⟩

noncomputable def c11 : Sec :=
  ⟨"/cz/sb/1998/110/c11", .inForce, [("a", .inForce), ("b", .inForce)]⟩

noncomputable def c12 : Sec :=
  ⟨"/cz/sb/1998/110/c12", .inForce, []⟩

noncomputable def c13 : Sec :=
  ⟨"/cz/sb/1998/110/c13", .inForce, []⟩

noncomputable def c2 : Sec :=
  ⟨"/cz/sb/1998/110/c2", .inForce, [("1", .inForce), ("2", .inForce)]⟩

noncomputable def c3 : Sec :=
  ⟨"/cz/sb/1998/110/c3", .inForce, [("1", .inForce), ("2", .inForce)]⟩

noncomputable def c4 : Sec :=
  ⟨"/cz/sb/1998/110/c4", .inForce, [("1", .inForce), ("2", .inForce)]⟩

noncomputable def c5 : Sec :=
  ⟨"/cz/sb/1998/110/c5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

noncomputable def c6 : Sec :=
  ⟨"/cz/sb/1998/110/c6", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩

noncomputable def c7 : Sec :=
  ⟨"/cz/sb/1998/110/c7", .inForce, [("1", .inForce), ("2", .inForce)]⟩

noncomputable def c8 : Sec :=
  ⟨"/cz/sb/1998/110/c8", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

noncomputable def c9 : Sec :=
  ⟨"/cz/sb/1998/110/c9", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩

noncomputable def index : IndexPart :=
  ⟨"/cz/sb/1998/110/", "", "", [c1, c10, c11, c12, c13, c2, c3, c4, c5, c6, c7, c8, c9], [⟨"c1", ["c1"]⟩, ⟨"c10", ["c10"]⟩, ⟨"c11", ["c11"]⟩, ⟨"c12", ["c12"]⟩, ⟨"c13", ["c13"]⟩, ⟨"c2", ["c2"]⟩, ⟨"c3", ["c3"]⟩, ⟨"c4", ["c4"]⟩, ⟨"c5", ["c5"]⟩, ⟨"c6", ["c6"]⟩, ⟨"c7", ["c7"]⟩, ⟨"c8", ["c8"]⟩, ⟨"c9", ["c9"]⟩], by decide +kernel⟩

end CzLaw.Acts.A1998_110.S0
