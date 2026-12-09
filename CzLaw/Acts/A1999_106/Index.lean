import CzLaw.Kernel.Index
import CzLaw.Acts.A1999_106.S0

namespace CzLaw.Acts.A1999_106
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1999/106/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A1999_106
