import CzLaw.Kernel.Index
import CzLaw.Acts.A1993_2.S0

namespace CzLaw.Acts.A1993_2
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1993/2/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A1993_2
