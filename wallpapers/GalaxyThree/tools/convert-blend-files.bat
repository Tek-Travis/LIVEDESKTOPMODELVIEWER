@echo off
rem Converts every .blend in the models folder to .glb (needs Blender installed).
rem Edit the next line if Blender is installed somewhere else:
set BLENDER="C:\Program Files\Blender Foundation\Blender 4.2\blender.exe"
for %%F in ("%~dp0..\models\*.blend") do (
  echo Converting %%~nxF
  %BLENDER% -b "%%F" --python "%~dp0blend_to_glb.py" -- "%~dp0..\models\%%~nF.glb"
)
pause
