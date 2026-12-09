import CzLaw.Kernel.Index
import CzLaw.Acts.A2004_500.S0

namespace CzLaw.Acts.A2004_500
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2004/500/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A2004_500
