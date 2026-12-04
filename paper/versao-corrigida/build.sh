#!/usr/bin/env bash
# Compila o rascunho da versão corrigida fora da árvore do Git e copia o PDF
# para paper/versao-corrigida/rascunho.pdf. Uso, na raiz do repositório:
#   bash paper/versao-corrigida/build.sh
# Requer TeX Live (pdflatex, bibtex, abntex2) e Poppler (pdfinfo).
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
work="$root/.runtime/paper-versao-corrigida"
rm -rf "$work" && mkdir -p "$work"
cp -r "$root/paper" "$work/"
cd "$work/paper/versao-corrigida"
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex >/dev/null
bibtex main >/dev/null
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex >/dev/null
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex > build.log
if grep -E -q "Overfull|There were undefined references|Citation .* undefined" main.log; then
  echo "Compilação com avisos a corrigir; veja $work/paper/versao-corrigida/main.log" >&2
fi
cp main.pdf "$root/paper/versao-corrigida/rascunho.pdf"
pdfinfo main.pdf | grep '^Pages:'
