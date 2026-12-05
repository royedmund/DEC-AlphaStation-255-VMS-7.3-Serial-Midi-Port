param(
 [ValidateSet(9600,19200,38400,57600,115200)][int]$Baud=115200,
 [switch]$Clean
)
$ErrorActionPreference='Stop'
$Rev='6779b30ee947b61c3238c7cd1d9640c177464752'
$Root=$PSScriptRoot
$Source=Join-Path $Root 'upstream'
if(!(Test-Path $Source)){
 git clone https://github.com/royedmund/TRS-80-Model-III-Workstation-Midi.git $Source
 if($LASTEXITCODE -ne 0){throw 'Clone failed'}
}
git -C $Source checkout --detach $Rev
if($LASTEXITCODE -ne 0){throw 'Checkout failed'}
$Firmware=Join-Path $Source 'Pico2/OTG/firmware'
$Cmake=Join-Path $Firmware 'CMakeLists.txt'
$Text=git -C $Source show "$($Rev):Pico2/OTG/firmware/CMakeLists.txt" | Out-String
if($LASTEXITCODE -ne 0 -or !$Text.Contains('^(9600|19200)$')){throw 'Unexpected upstream source'}
$Text.Replace('^(9600|19200)$','^(9600|19200|38400|57600|115200)$') | Set-Content -Encoding ascii $Cmake
. "$env:USERPROFILE\.pico-sdk\picorc.ps1"
$env:PICO_SDK_PATH="$env:USERPROFILE\.pico-sdk\sdk\2.3.0"
$Build=Join-Path $Root "build-$Baud"
if($Clean -and (Test-Path $Build)){Remove-Item $Build -Recurse -Force}
cmake -S $Firmware -B $Build -G Ninja -DPICO_BOARD=pico2 -DCMAKE_BUILD_TYPE=Release "-DPICO_SDK_PATH=$env:PICO_SDK_PATH" "-DSERIAL_BAUD=$Baud"
if($LASTEXITCODE -ne 0){throw 'Configure failed'}
cmake --build $Build --target PICOOTGV --parallel
if($LASTEXITCODE -ne 0){throw 'Build failed'}
$Out=Join-Path $Build "PICOOTGV-$Baud.uf2"
Copy-Item (Join-Path $Build 'PICOOTGV.uf2') $Out -Force
Get-FileHash $Out
