#!/bin/bash

sudo apt-get install build-essential libgmp-dev libmpfr-dev libmpc-dev libisl-dev
git clone "https://mirrors.cernet.edu.cn/gcc.git"
cd gcc
mkdir build
cd build
../configure --prefix=/usr --enable-languages=c,c++,lto,objc,rust --disable-multilib
make
sudo make install
cd ../..
