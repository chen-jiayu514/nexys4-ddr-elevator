$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
$bin='D:\SDK\2018.3\gnu\microblaze\nt\bin'
& "$bin\mb-gcc.exe" -mlittle-endian -mxl-soft-mul -mno-xl-barrel-shift -Os -G 0 -nostdlib '-Wl,-Ttext=0' start.S main.c -o program.elf
if ($LASTEXITCODE) {throw 'gcc'}
} finally {Pop-Location}
