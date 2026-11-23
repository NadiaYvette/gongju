#!/bin/sh
set -e

echo "=== Verifying gongju-dissect ==="
cabal --with-compiler=ghc-9.14.1 v2-build --ghc-options=-Werror gongju-dissect
cabal --with-compiler=ghc-9.14.1 v2-test gongju-dissect
cabal --with-compiler=ghc-9.12.4 v2-test gongju-dissect
(cd packages/gongju-dissect && cabal check)
hlint packages/gongju-dissect/
if [ -x ./bin/gongju-verify ]; then
  ./bin/gongju-verify
fi
echo "=== gongju-dissect verification complete ==="
