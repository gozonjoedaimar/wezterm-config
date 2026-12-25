param(
  [string]$ProfilePath = $PROFILE.CurrentUserCurrentHost
)

$ErrorActionPreference = 'Stop'
$promptPath = Join-Path $PSScriptRoot 'wezterm-prompt.ps1'
if (-not (Test-Path -LiteralPath $promptPath -PathType Leaf)) {
  throw "Portable prompt not found: $promptPath"
}

$ProfilePath = [IO.Path]::GetFullPath($ProfilePath)
$loadingLine = ". '" + $promptPath.Replace("'", "''") + "'"
$existing = ''
if (Test-Path -LiteralPath $ProfilePath) {
  $existing = [IO.File]::ReadAllText($ProfilePath)
}

if (($existing -split '\r?\n') -contains $loadingLine) {
  Write-Output 'The WezTerm prompt is already installed.'
} else {
  $parentPath = Split-Path -Parent $ProfilePath
  [void][IO.Directory]::CreateDirectory($parentPath)
  if (Test-Path -LiteralPath $ProfilePath) {
    $backupPath = $ProfilePath + '.wt-backup-' + [Guid]::NewGuid().ToString('N')
    Copy-Item -LiteralPath $ProfilePath -Destination $backupPath
    Write-Output "Profile backup: $backupPath"
  }

  $addition = "`r`n# Load the portable WezTerm prompt.`r`n" + $loadingLine + "`r`n"
  # Preserve existing profile content and encoding, including Windows PowerShell files.
  if (Test-Path -LiteralPath $ProfilePath) {
    $reader = [IO.StreamReader]::new($ProfilePath, [Text.Encoding]::Default, $true)
    try {
      [void]$reader.ReadToEnd()
      $encoding = $reader.CurrentEncoding
    } finally {
      $reader.Dispose()
    }
    [IO.File]::AppendAllText($ProfilePath, $addition, $encoding)
  } else {
    [IO.File]::WriteAllText($ProfilePath, $addition, [Text.UTF8Encoding]::new($true))
  }
  Write-Output "WezTerm prompt installed in: $ProfilePath"
}

Write-Output 'Open a new PowerShell tab, or run: . $PROFILE'
