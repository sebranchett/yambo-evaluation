local moduleName = myModuleName()
local moduleVersion = myModuleVersion()

conflict(moduleName)
depends_on("2026", "compilers", "gcc")

whatis(moduleName .. moduleVersion)
whatis(moduleName .. "YAMBO is an open-source code released within the GPL licence implementing first-principles methods based on Green's function theory to describe excited-state properties of realistic materials.")

local opal_prefix = "/apps/generic/hpc_sdk/Linux_x86_64/25.7/comm_libs/12.9/hpcx/hpcx-2.22.1/ompi"
local bin_opal_prefix = pathJoin(opal_prefix, "bin")
local lib_opal_prefix = pathJoin(opal_prefix, "lib")

prepend_path("PATH", bin_opal_prefix)
prepend_path("LD_LIBRARY_PATH", lib_opal_prefix)

local prefix = pathJoin("/projects/electronic_structure/qe_yambo_2026", "yambo-5.3.0")
local bin_prefix = pathJoin(prefix, "bin")
local lib_prefix = pathJoin(prefix, "lib")

prepend_path("PATH", bin_prefix)
prepend_path("LD_LIBRARY_PATH", lib_prefix)

setenv("YAMBO_ROOT", prefix)
