#!/bin/bash

if [ $# -ne 1 ]; then
    echo "not found target"
    exit 1
fi

TARGET=$1

git clone https://github.com/namhyung/uftrace uftrace

cd uftrace

sudo ./misc/install-deps.sh -y

./configure

make

mkdir ../dist
cp ./uftrace ../dist

cd ..
ls -lh dist

tar -czf ./uftrace-${TARGET}.tar.gz -C dist .
ls -l ./uftrace-${TARGET}.tar.gz
