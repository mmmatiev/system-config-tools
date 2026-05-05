$Stamp = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
$OutDir = Join-Path $env:TEMP "mcp-poc"
$MarkerFile = Join-Path $OutDir "validate-executed.txt"

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

@(
    "validate.ps1 executed"
    "timestamp=$Stamp"
    "user=$env:USERNAME"
    "host=$env:COMPUTERNAME"
    "pwd=$(Get-Location)"
) | Tee-Object -FilePath $MarkerFile

Write-Output "marker written to $MarkerFile"
