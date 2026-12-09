import CzLaw.Kernel.Index
import CzLaw.Acts.A1963_99.S0
import CzLaw.Acts.A1963_99.S1

namespace CzLaw.Acts.A1963_99
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1963/99/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A1963_99
