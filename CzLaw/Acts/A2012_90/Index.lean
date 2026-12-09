import CzLaw.Kernel.Index
import CzLaw.Acts.A2012_90.S0
import CzLaw.Acts.A2012_90.S1
import CzLaw.Acts.A2012_90.S2

namespace CzLaw.Acts.A2012_90
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2012/90/", [S0.index, S1.index, S2.index], by decide +kernel⟩

end CzLaw.Acts.A2012_90
