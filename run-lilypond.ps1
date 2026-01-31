param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$Args
)

$ErrorActionPreference = 'Stop'

$lilypondExe = 'D:\Computer Data\Lilypond\lilypond-2.24.4\bin\lilypond.exe'
$includeDir = 'D:\Computer Data\Lilypond\lilypond-2.24.4\share\lilypond\2.24.4\ly'

if (-not (Test-Path -LiteralPath $lilypondExe)) {
  throw "LilyPond not found at: $lilypondExe"
}

if (-not (Test-Path -LiteralPath $includeDir)) {
  throw "LilyPond include dir not found at: $includeDir"
}

& $lilypondExe -I $includeDir @Args
