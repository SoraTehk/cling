https://github.com/root-project/root/blob/master/interpreter/cling/README.md

git clone https://github.com/root-project/llvm-project.git
cd llvm-project
git checkout cling-latest
cd ..
git clone https://github.com/root-project/cling.git

mkdir cling-build && cd cling-build
cmake -G Ninja -DLLVM_ENABLE_DIA_SDK=OFF -DCMAKE_BUILD_TYPE=Release -DLLVM_EXTERNAL_PROJECTS=cling -DLLVM_EXTERNAL_CLING_SOURCE_DIR=../cling/ -DLLVM_ENABLE_PROJECTS="clang" -DLLVM_TARGETS_TO_BUILD="host;NVPTX" -DCMAKE_BUILD_TYPE=Release ../llvm-project/llvm
cmake --build . --config Release --target cling --parallel
