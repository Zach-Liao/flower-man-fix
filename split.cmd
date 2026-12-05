@echo off
setlocal

cd /d "%~dp0"

for %%C in (1 2 3 4 5) do (
    if exist "chapter%%C.unx" (
        echo Splitting chapter%%C.unx into 30 MB parts...
        powershell -NoProfile -Command "$f='chapter%%C.unx'; $s=30MB; $i=1; Get-ChildItem -LiteralPath . -Filter ($f+'.part*') | Remove-Item -Force; $b=[IO.File]::OpenRead($f); try { while($b.Position -lt $b.Length) { $n=[int][Math]::Min($s,$b.Length-$b.Position); $d=New-Object byte[] $n; $r=0; while($r -lt $n) { $k=$b.Read($d,$r,$n-$r); if($k -eq 0){throw 'Unexpected end of file'}; $r+=$k }; [IO.File]::WriteAllBytes(($f+'.part'+('{0:D3}' -f $i++)),$d) } } finally { $b.Dispose() }"
        if errorlevel 1 echo ERROR splitting chapter%%C.unx
    ) else (
        echo Skipping chapter%%C.unx - file not found.
    )
)

echo.
echo Finished.
pause
