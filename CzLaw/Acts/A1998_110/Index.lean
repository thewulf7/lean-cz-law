import CzLaw.Kernel.Index
import CzLaw.Acts.A1998_110.S0

namespace CzLaw.Acts.A1998_110
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/1998/110/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A1998_110
