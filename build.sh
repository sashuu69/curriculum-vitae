#!/usr/bin/env bash
set -euo pipefail

# Build sash-cv.pdf with TeX Live in Docker, rerunning until references settle,
# then remove auxiliary files. Run from any directory: ./build.sh

cd "$(dirname "${BASH_SOURCE[0]}")"

IMAGE="${TEXLIVE_IMAGE:-texlive/texlive:latest}"
JOB="sash-cv"

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required to build the CV." >&2
  exit 1
fi

docker run --rm \
  --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -v "$PWD":/workdir \
  -w /workdir \
  "$IMAGE" \
  sh -c "latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -quiet '${JOB}.tex' && latexmk -c '${JOB}.tex'"

echo "Built ${JOB}.pdf"
