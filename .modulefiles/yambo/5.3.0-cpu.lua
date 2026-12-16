local moduleName = myModuleName()
local moduleVersion = myModuleVersion()

conflict(moduleName)
depends_on("2026", "cpu", "openmpi")
depends_on("2026", "cpu", "openblas")
depends_on("2026", "cpu", "fftw")

whatis(moduleName .. moduleVersion)
whatis(moduleName .. "YAMBO is an open-source code released within the GPL licence implementing first-principles methods based on Green's function theory to describe excited-state properties of realistic materials.")

local cpath = "$FFTW_ROOT/include"
prepend_path("CPATH", cpath)

local prefix = "/projects/electronic_structure/yambo_5.3.0_2026/cpu/yambo-5.3.0"
local bin_prefix = pathJoin(prefix, "bin")
local lib_prefix = pathJoin(prefix, "lib")

prepend_path("PATH", bin_prefix)
prepend_path("LD_LIBRARY_PATH", lib_prefix)

setenv("YAMBO_ROOT", prefix)
