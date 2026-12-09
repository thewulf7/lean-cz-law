import CzLaw.Kernel.Index
import CzLaw.Acts.A2012_89.S0
import CzLaw.Acts.A2012_89.S1
import CzLaw.Acts.A2012_89.S2
import CzLaw.Acts.A2012_89.S3
import CzLaw.Acts.A2012_89.S4
import CzLaw.Acts.A2012_89.S5
import CzLaw.Acts.A2012_89.S6
import CzLaw.Acts.A2012_89.S7
import CzLaw.Acts.A2012_89.S8
import CzLaw.Acts.A2012_89.S9
import CzLaw.Acts.A2012_89.S10

namespace CzLaw.Acts.A2012_89
open CzLaw

noncomputable def index : Index :=
  ⟨"/cz/sb/2012/89/", [S0.index, S1.index, S2.index, S3.index, S4.index, S5.index, S6.index, S7.index, S8.index, S9.index, S10.index], by decide +kernel⟩

end CzLaw.Acts.A2012_89
