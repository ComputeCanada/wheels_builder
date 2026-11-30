PACKAGE_DOWNLOAD_ARGUMENT="git+https://github.com/Qiskit/qiskit-aer.git@${VERSION:?version required}"

MODULE_BUILD_DEPS='flexiblas openmpi spdlog muparserx cuda/13 cuquantum cutensor'
MODULE_RUNTIME_DEPS="openmpi symengine"
PRE_BUILD_COMMANDS='
    rm -f pyproject.toml;
    export QISKIT_AER_PACKAGE_NAME='"$PACKAGE"';
    export QISKIT_AER_CUDA_MAJOR=13;
    export QISKIT_ADD_CUDA_REQUIREMENTS=false;
    export CUQUANTUM_ROOT=$EBROOTCUQUANTUM;
'
PATCHES='qiskit-aer-cuda13.patch'
BDIST_WHEEL_ARGS='
    -DBLA_VENDOR=FlexiBLAS
    -DDISABLE_CONAN=ON
    -DAER_MPI=ON
    -DBUILD_TESTS=OFF
    -DAER_CUDA_ARCH="8.0;9.0"
    -DAER_THRUST_BACKEND=CUDA
    -DAER_ENABLE_CUQUANTUM=ON
    -DCMAKE_CXX_STANDARD=17
    -DCMAKE_CUDA_STANDARD=17
'
PYTHON_IMPORT_NAME='qiskit_aer'
