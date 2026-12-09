import CzLaw.Kernel.Index
import CzLaw.Acts.A2006_262.S0
import CzLaw.Acts.A2006_262.S1

namespace CzLaw.Acts.A2006_262
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2006/262/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A2006_262
