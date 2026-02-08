# build.ps1
Write-Host "Ejecutando JavaCC..." -ForegroundColor Cyan
java -cp "javacc.jar" javacc SimpleLang.jj

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en JavaCC" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "Compilando archivos Java..." -ForegroundColor Cyan
javac *.java

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en la compilacion de Java" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "Compilacion exitosa." -ForegroundColor Green
