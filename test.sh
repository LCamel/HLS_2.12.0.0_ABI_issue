#!/bin/sh
docker build -t hls_2.12.0.0_abi_issue .
docker run --rm hls_2.12.0.0_abi_issue bash -c '. "$HOME/.ghcup/env"; mkdir /tmp/foo; cd /tmp/foo; haskell-language-server-wrapper --probe-tools; haskell-language-server-wrapper --lsp'
