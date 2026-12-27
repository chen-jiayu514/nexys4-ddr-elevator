$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
$bin='D:\SDK\2018.3\gnu\microblaze\nt\bin'
& "$bin\mb-gcc.exe" -mlittle-endian -mxl-barrel-shift -Os -G 0 -nostdlib '-Wl,-Ttext=0' start.S main.c -o program.elf
if ($LASTEXITCODE) {throw 'gcc'}
& "$bin\mb-objcopy.exe" -O binary -j .text -j .rodata -j .data program.elf program.bin
if ($LASTEXITCODE) {throw 'objcopy'}
$b=[IO.File]::ReadAllBytes("$PSScriptRoot\program.bin")
if ($b.Length -gt 4096) {throw 'ROM overflow'}
0..1023 | ForEach-Object {if(4*$_ -lt $b.Length){[BitConverter]::ToUInt32($b,4*$_).ToString('x8')}else{'00000000'}} | Set-Content code.mem -Encoding ascii
} finally {Pop-Location}
