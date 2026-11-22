#!/bin/bash

set -e

VIVADO_VERSION="2025_2"
PROJECT_NAME="probe_minized"
PROJECT_DIR="./${PROJECT_NAME}"

CREATE=false
OPEN=false
BUILD=false
CLEAN=false

for arg in "$@"; do
    case "$arg" in
        -create)
            CREATE=true
            ;;
        -open)
            OPEN=true
            ;;
        -build)
            BUILD=true
            ;;
        -clean)
            CLEAN=true
            ;;
        *)
            echo "Unknown option: $arg"
            echo "Usage: $0 [-create] [-open] [-build] [-clean]"
            exit 1
            ;;
    esac
done

if [ ! -d "./vivado_proj" ]; then
  mkdir ./vivado_proj
fi
cd ./vivado_proj
pwd

if $CLEAN; then
    echo "Cleaning project..."
    cd ..
    rm -r vivado_proj/
fi

if $CREATE; then
    echo "Creating project..."
    vivado -mode batch -source ../scripts/${PROJECT_NAME}_vivado${VIVADO_VERSION}.tcl
fi

if $OPEN; then
    echo "Opening project..."
    vivado "${PROJECT_DIR}/${PROJECT_NAME}.xpr"
fi

if $BUILD; then
    echo "Generating bitstream..."
    vivado -mode batch -source ../scripts/build.tcl
fi
