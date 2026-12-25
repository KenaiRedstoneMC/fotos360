```bat
@echo off
setlocal

set "CARPETA=G:\Carpeta GitHub\fotos360\fotos"

if not exist "%CARPETA%\" (
    echo ERROR: No existe la carpeta "%CARPETA%"
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$dir = '%CARPETA%';" ^
  "$ext = @('.jpg','.jpeg','.png','.webp','.tif','.tiff','.bmp','.gif');" ^
  "$files = @(Get-ChildItem -LiteralPath $dir -File | Where-Object { $_.Extension.ToLowerInvariant() -in $ext } | Sort-Object Name | ForEach-Object { $_.Name });" ^
  "$json = ConvertTo-Json -InputObject $files;" ^
  "$out = Join-Path $dir 'lista.json';" ^
  "$json | Set-Content -LiteralPath $out -Encoding UTF8;" ^
  "Write-Host ('Fotos encontradas: ' + $files.Count);" ^
  "Write-Host ('Lista guardada en: ' + $out)"

if errorlevel 1 (
    echo ERROR al generar la lista.
    pause
    exit /b 1
)

echo.
echo LISTA.JSON ACTUALIZADA CORRECTAMENTE
pause
```