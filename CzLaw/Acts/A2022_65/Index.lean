import CzLaw.Kernel.Index
import CzLaw.Acts.A2022_65.S0

namespace CzLaw.Acts.A2022_65
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2022/65/", [S0.index], by decide +kernel⟩

end CzLaw.Acts.A2022_65
