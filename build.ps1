New-Item -ItemType Directory -Force -Path build, dist | Out-Null
latexmk -pdf -outdir=build src/main.tex
if ($LASTEXITCODE -eq 0) {
    Copy-Item -Path "build/main.pdf" -Destination "dist/curriculo-jose-vitor.pdf" -Force
    Write-Host "Build concluido: dist/curriculo-jose-vitor.pdf" -ForegroundColor Green
} else {
    Write-Error "Erro na compilacao do LaTeX. Verifique build/main.log."
    exit 1
}
