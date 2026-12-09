import CzLaw.Kernel.Index
import CzLaw.Acts.A2000_129.S0

namespace CzLaw.Acts.A2000_129
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2000/129/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A2000_129
