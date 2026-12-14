import CzLaw.Kernel.Index
import CzLaw.Acts.A2013_186.S0

namespace CzLaw.Acts.A2013_186
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2013/186/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A2013_186
