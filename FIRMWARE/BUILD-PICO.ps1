param(
 [ValidateSet(9600,19200,38400,57600,115200)][int]$Baud=115200,
 [switch]$Clean
)
$ErrorActionPreference='Stop'
. "$env:USERPROFILE\.pico-sdk\picorc.ps1"
$env:PICO_SDK_PATH="$env:USERPROFILE\.pico-sdk\sdk\2.3.0"
$Firmware=Join-Path $PSScriptRoot 'SRC'
$Build=Join-Path $PSScriptRoot "build-$Baud"
if($Clean -and (Test-Path $Build)){Remove-Item $Build -Recurse -Force}
cmake -S $Firmware -B $Build -G Ninja -DPICO_BOARD=pico2 -DCMAKE_BUILD_TYPE=Release "-DPICO_SDK_PATH=$env:PICO_SDK_PATH" "-DSERIAL_BAUD=$Baud"
if($LASTEXITCODE -ne 0){throw 'Configure failed'}
cmake --build $Build --target PICOOTGV --parallel
if($LASTEXITCODE -ne 0){throw 'Build failed'}
$Out=Join-Path $Build "PICO-VMS-$Baud.uf2"
Copy-Item (Join-Path $Build 'PICOOTGV.uf2') $Out -Force
Get-FileHash $Out
