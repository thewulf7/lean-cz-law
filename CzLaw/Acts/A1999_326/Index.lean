import CzLaw.Kernel.Index
import CzLaw.Acts.A1999_326.S0
import CzLaw.Acts.A1999_326.S1

namespace CzLaw.Acts.A1999_326
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1999/326/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A1999_326
