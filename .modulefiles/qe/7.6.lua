local moduleName = myModuleName()
local moduleVersion = myModuleVersion()

conflict(moduleName)
depends_on("2026", "cpu", "openmpi")
depends_on("2026", "cpu", "openblas")
depends_on("2026", "cpu", "fftw")

whatis(moduleName .. moduleVersion)
whatis(moduleName .. "Quantum ESPRESSO (Quantum Open-Source Package for Research in Electronic Structure, Simulation, and Optimization; QE) is a suite for first-principles electronic-structure calculations and materials modeling, distributed for free and as free software under the GNU General Public License.")

local cpath = "$FFTW_ROOT/include"
prepend_path("CPATH", cpath)

local prefix = pathJoin("/projects/electronic_structure/qe_yambo_2026", "q-e-qe-7.6/bin")

prepend_path("PATH", prefix)

setenv("QE_ROOT", prefix)
