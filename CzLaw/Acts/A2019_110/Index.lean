import CzLaw.Kernel.Index
import CzLaw.Acts.A2019_110.S0

namespace CzLaw.Acts.A2019_110
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2019/110/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A2019_110
