import CzLaw.Kernel.Index
import CzLaw.Acts.A1993_1.S0

namespace CzLaw.Acts.A1993_1
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1993/1/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A1993_1
