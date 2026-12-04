# Compila o rascunho da versão corrigida fora da árvore do Git e copia o PDF
# para paper\versao-corrigida\rascunho.pdf. Uso, na raiz do repositório:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\paper\versao-corrigida\build.ps1
# Requer MiKTeX ou TeX Live com pdflatex, bibtex e abntex2.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$work = Join-Path $root '.runtime\paper-versao-corrigida'
if (Test-Path $work) { Remove-Item -Recurse -Force $work }
New-Item -ItemType Directory -Force -Path $work | Out-Null
Copy-Item -Recurse (Join-Path $root 'paper') $work
Push-Location (Join-Path $work 'paper\versao-corrigida')
try {
    foreach ($step in @('pdflatex', 'bibtex', 'pdflatex', 'pdflatex')) {
        if ($step -eq 'bibtex') { & bibtex main | Out-Null }
        else { & pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex | Out-Null }
        if ($LASTEXITCODE -ne 0) { throw "$step falhou; veja main.log em $work" }
    }
    Copy-Item main.pdf (Join-Path $root 'paper\versao-corrigida\rascunho.pdf') -Force
    Write-Output "PDF: paper\versao-corrigida\rascunho.pdf"
}
finally { Pop-Location }
