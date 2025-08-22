#!/bin/bash -x
set -e

echo "Installing dependencies..."

# Build and install yices2
pushd .
echo "  Installing Yices 2 from https://github.com/SRI-CSL/yices2 ..."
git clone https://github.com/SRI-CSL/yices2.git
cd yices2
autoconf
./configure
make -j$(nproc)
cd ..
echo "  Done!"
popd


### Build and install btor2tools
pushd .
echo "  Installing Btor2Tools from https://github.com/Boolector/btor2tools ..."
git clone https://github.com/Boolector/btor2tools.git
cd btor2tools
./configure.sh --static
cd build
make -j$(nproc)
cd ../..
echo "  Done!"
popd


RETURN="$?"
if [ "${RETURN}" != "0" ]; then
    echo "Installing dependencies failed."
    exit 1
fi
