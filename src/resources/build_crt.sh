#!/usr/bin/env bash
set -euo pipefail

CLANG='..\..\build\bin\clang.exe'
LLVMLINK='..\..\build\bin\llvm-link.exe'
OPT='..\..\build\bin\opt.exe'
LLC='..\..\build\bin\llc.exe'

rm -rf out_lto_bc
mkdir -p out_lto_bc

while IFS= read -r f; do
  out="out_lto_bc/${f}.bc"
  mkdir -p "$(dirname "$out")"
  "$CLANG" -c -emit-llvm "$f" \
    -nostdinc -fno-builtin -ffreestanding \
    -I./libc/include \
    -target mcasm \
    -o "$out" \
    -O3 -flto -fdeclspec -fmcasm-anonymize-static-data
done < <(find crt -name "*.c")

"$LLVMLINK" $(find out_lto_bc -name "*.bc") -o crt.merged.bc

"$OPT" -O3 crt.merged.bc -o crt.opt.bc

"$LLC" -verify-machineinstrs -O3 -mtriple=mcasm -filetype=asm crt.opt.bc -o include/_ll_crt.mch
sed -i '1i #once\n' include/_ll_crt.mch

if [ -d ../../build/include ]; then
  cp include/_ll_crt.mch ../../build/include/_ll_crt.mch
fi

rm -rf out_lto_bc
rm -rf crt.merged.bc
rm -rf crt.opt.bc
