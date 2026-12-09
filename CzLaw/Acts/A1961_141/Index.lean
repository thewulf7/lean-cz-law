import CzLaw.Kernel.Index
import CzLaw.Acts.A1961_141.S0
import CzLaw.Acts.A1961_141.S1

namespace CzLaw.Acts.A1961_141
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1961/141/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A1961_141
