#!/usr/bin/env bash

set -euo pipefail

git init
shskf gitignore/rust.sh

shskf editorconfig/rust.sh
shskf justfile/rust/setup.sh
shskf rustfmt/setup.sh
shskf githooks/setup.sh pre_commit=rust/pre-commit

skf env/rust >.env
skf direnv/dotenv >.envrc
direnv allow

cat >Cargo.toml <<EOF
$(skf rust/workspace/base)

$(skf rust/workspace/package)

$(skf rust/workspace/dependencies)

$(skf rust/profile/dev)

$(skf rust/profile/release)

$(skf rust/profile/ci)
EOF
