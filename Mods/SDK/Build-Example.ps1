$ErrorActionPreference = 'Stop'
$managed = Join-Path $PSScriptRoot '..\..\DesktopMortys_Data\Managed'
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$refs = @('Assembly-CSharp','Assembly-CSharp-firstpass','UnityEngine.CoreModule','netstandard') | ForEach-Object { "/reference:$managed\$_.dll" }
& $compiler /nologo /target:library "/out:$PSScriptRoot\Example.dll" @refs "$PSScriptRoot\Example.cs"
if ($LASTEXITCODE -ne 0) { throw 'Example compile failed' }
