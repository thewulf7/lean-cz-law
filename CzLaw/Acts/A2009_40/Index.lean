import CzLaw.Kernel.Index
import CzLaw.Acts.A2009_40.S0
import CzLaw.Acts.A2009_40.S1

namespace CzLaw.Acts.A2009_40
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2009/40/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A2009_40
