#!/bin/bash
module purge

export SETUP_BUILD_ENV=$(pwd)/../setup-build-env.sh
setup_build_environment() {
    if [ -f $SETUP_BUILD_ENV ]; then
        source $SETUP_BUILD_ENV
    else
        export ROCM_VERSION=6.4.1
        module load libfabric/1.22.0 perftools-base/24.11.0 PrgEnv-amd/8.6.0 cray-mpich/8.1.31 amd/$ROCM_VERSION rocm/$ROCM_VERSION
        export MPICH_GPU_SUPPORT_ENABLED=1
        export CRAY_MPICH_PREFIX=$(dirname $(dirname $(which mpicc)))
    fi
}
setup_build_environment
export ROCHPL_ROOT=$(pwd)
export PREFIX=$ROCHPL_ROOT/install

rm -rf $ROCHPL_ROOT/build $ROCHPL_ROOT/CMakeCache.txt $ROCHPL_ROOT/CMakeFiles

./install-helper.sh \
   --with-rocm=${ROCM_PATH} \
   --with-rocblas=${ROCM_PATH} \
   --with-mpi=${CRAY_MPICH_PREFIX} \
   --with-mpi-gtl=${CRAY_MPICH_PREFIX} \
   --prefix=$PREFIX