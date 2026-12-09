import CzLaw.Kernel.Index
import CzLaw.Acts.A2021_283.S0
import CzLaw.Acts.A2021_283.S1

namespace CzLaw.Acts.A2021_283
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2021/283/", [S0.index, S1.index], by decide +kernel⟩

end CzLaw.Acts.A2021_283
