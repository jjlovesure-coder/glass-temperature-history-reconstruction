#!/usr/bin/env bash
# ============================================================
# Build script for Kovacs-PS PRL manuscript (revtex4-2)
# Uses pdflatex (NO xelatex, NO fontspec)
# Usage:  bash build.sh          (full compile)
#         bash build.sh quick    (single pdflatex)
#         bash build.sh clean    (remove aux files)
# ============================================================
set -e

MAIN="main"
OUTDIR="build"

check_deps() {
    echo "=== Checking LaTeX dependencies ==="
    MISSING=""

    for PKG in revtex4-2 xcolor graphicx hyperref amsmath booktabs multirow array enumitem float; do
        if ! kpsewhich "${PKG}.sty" > /dev/null 2>&1 && ! kpsewhich "${PKG}.cls" > /dev/null 2>&1; then
            echo "  MISSING: ${PKG}"
            MISSING="yes"
        fi
    done

    if [ -n "$MISSING" ]; then
        echo ""
        echo "=== FIX: Install missing TeX packages ==="
        echo "  sudo apt update"
        echo "  sudo apt install texlive-publishers texlive-latex-extra"
        echo "  sudo texhash"
        exit 1
    fi
    echo "  All required packages found."
}

mkdir -p "${OUTDIR}"

if [ "$1" = "clean" ]; then
    echo "Cleaning auxiliary files..."
    rm -f *.aux *.bbl *.blg *.log *.out *.toc *.synctex.gz *.fls *.fdb_latexmk
    rm -rf "${OUTDIR}"
    echo "Done."
    exit 0
fi

check_deps

if [ "$1" = "quick" ]; then
    echo "Quick compile (single pass)..."
    pdflatex -interaction=nonstopmode -output-directory="${OUTDIR}" "${MAIN}.tex"
    echo "Done. PDF: ${OUTDIR}/${MAIN}.pdf"
    exit 0
fi

# Full compile
echo "=== Pass 1: pdflatex ==="
pdflatex -interaction=nonstopmode -output-directory="${OUTDIR}" "${MAIN}.tex"

echo "=== Pass 2: bibtex ==="
cp refs.bib "${OUTDIR}/"
cd "${OUTDIR}"
bibtex "${MAIN}"
cd ..

echo "=== Pass 3: pdflatex ==="
pdflatex -interaction=nonstopmode -output-directory="${OUTDIR}" "${MAIN}.tex"

echo "=== Pass 4: pdflatex (resolve refs) ==="
pdflatex -interaction=nonstopmode -output-directory="${OUTDIR}" "${MAIN}.tex"

echo ""
echo "=== Build complete ==="
echo "PDF: ${OUTDIR}/${MAIN}.pdf"
ls -lh "${OUTDIR}/${MAIN}.pdf"
