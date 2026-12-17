#!/bin/bash

#%Module######################################################################
##
##    UFS prerequisites: macOS with gcc/gfortran or clang/gfortran compilers

echo "Setting environment variables for UFS Model on macOS with gcc/gfortran or clang/gfortran"

##
## load programming environment: compiler, flags, paths
##
export CC=${MPICC:-mpicc}
export CXX=${MPICXX:-mpicxx}
export F77=${MPIF77:-mpif77}
export F90=${MPIF90:-mpif90}
export FC=${MPIFORT:-mpifort}
export CPP=${CPP:-"${F90} -E -x f95-cpp-input"}
export MPICC=${MPICC:-mpicc}
export MPIF90=${MPIF90:-mpif90}

##
## load cmake
##
export CMAKE_Platform=macosx.gnu

##
## If running inside an activated conda environment (e.g. `conda activate ufs`),
## point CMake and UFS dependency finders at CONDA_PREFIX unless already set.
##
if [[ -n "${CONDA_PREFIX:-}" ]]; then
  export ESMF_ROOT="${ESMF_ROOT:-${CONDA_PREFIX}}"
  export ESMFMKFILE="${ESMFMKFILE:-${CONDA_PREFIX}/lib/esmf.mk}"
  export NetCDF_ROOT="${NetCDF_ROOT:-${CONDA_PREFIX}}"
  export PIO_ROOT="${PIO_ROOT:-${CONDA_PREFIX}}"
  export FMS_ROOT="${FMS_ROOT:-${CONDA_PREFIX}}"
  export CMAKE_PREFIX_PATH="${CONDA_PREFIX}${CMAKE_PREFIX_PATH:+:${CMAKE_PREFIX_PATH}}"
  export PKG_CONFIG_PATH="${CONDA_PREFIX}/lib/pkgconfig${PKG_CONFIG_PATH:+:${PKG_CONFIG_PATH}}"
fi
