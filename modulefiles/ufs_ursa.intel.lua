help([[
loads UFS Model prerequisites for Ursa/Intel
]])

prepend_path("MODULEPATH", "/scratch3/NCEPDEV/marine/Raphael.Dussin/spack-stack/spack-stack-2.2.0/envs/fms2026-yaml/modules/Core")
prepend_path("MODULEPATH", "/scratch3/NCEPDEV/marine/Raphael.Dussin/spack-stack/spack-stack-2.2.0/envs/fms2026-yaml/modules/intel-oneapi-mpi/2021.17/intel-oneapi-compilers/2025.3.1")
prepend_path("MODULEPATH", "/scratch3/NCEPDEV/marine/Raphael.Dussin/spack-stack/spack-stack-2.2.0/envs/fms2026-yaml/modules/intel-oneapi-compilers/2025.3.1")


stack_oneapi_ver=os.getenv("stack_oneapi_ver") or "2025.3.1"
load(pathJoin("stack-intel-oneapi-compilers", stack_oneapi_ver))

stack_impi_ver=os.getenv("stack_impi_ver") or "2021.17"
load(pathJoin("stack-intel-oneapi-mpi", stack_impi_ver))

cmake_ver=os.getenv("cmake_ver") or "3.31.11"
load(pathJoin("cmake", cmake_ver))

load("ufs_common")

nccmp_ver=os.getenv("nccmp_ver") or "1.9.1.0"
load(pathJoin("nccmp", nccmp_ver))

setenv("CC", "mpiicx")
setenv("CXX", "mpiicpx")
setenv("FC", "mpiifx")
setenv("I_MPI_CC", "icx")
setenv("I_MPI_CXX", "icpx")
setenv("I_MPI_FC", "ifx")

setenv("CMAKE_Platform", "ursa.intel")

whatis("Description: UFS build environment")
