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

cat >Cargo.toml <<'EOF'
[workspace]
resolver = "3"
members = []

[workspace.package]
version = "0.1.0"
edition = "2024"

[workspace.dependencies]

[profile.dev]
opt-level = 1

[profile.dev.package."*"]
opt-level = 3

[profile.release]
codegen-units = 1
lto = "thin"

[profile.ci]
inherits = "dev"
opt-level = 0
debug = "line-tables-only"
codegen-units = 4

[profile.ci.package."*"]
opt-level = 0
EOF
