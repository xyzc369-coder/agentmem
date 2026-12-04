param(
  [Parameter(Position=0)][string]$Action="list",
  [Parameter(Position=1)][string]$Path="",
  [Parameter(Position=2)][string]$File=""
)
$ns="18TzjABGrm8Sit12XB0mGqKXtHupWN60"
$token="18TzjABGrm8Sit12XB0mGqKXtHupWN60"
$base="https://agentmem-cloud.vercel.app/v1/mem/$ns"
$hdr="Authorization: Bearer $token"
if ($Action -eq "list") {
  curl.exe -k -s -H $hdr "$base" | Write-Host
} elseif ($Action -eq "get") {
  if (-not $Path) { Write-Host "usage: agentmem get <path>"; exit 1 }
  curl.exe -k -s -H $hdr "$base/$Path"
} elseif ($Action -eq "put") {
  if (-not $Path -or -not $File) { Write-Host "usage: agentmem put <path> <file>"; exit 1 }
  curl.exe -k -s -H $hdr -X PUT --data-binary "@$File" "$base/$Path" -H "Content-Type: text/plain" | Write-Host
} else { Write-Host "actions: list | get <path> | put <path> <localfile>" }
