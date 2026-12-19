
param(
    [string]$Root = ".",
    [string]$Output = "tree.txt"
)

$ExcludedDirectories = @(
    ".venv",
    "__pycache__",
    ".git",
    "frames"
)

$Root = (Resolve-Path $Root).Path

function Write-DirectoryTree {
    param(
        [string]$Path,
        [string]$Prefix = ""
    )

    $Items = @(Get-ChildItem -LiteralPath $Path |
        Sort-Object @{ Expression = { -not $_.PSIsContainer } }, Name)

    for ($i = 0; $i -lt $Items.Count; $i++) {
        $Item = $Items[$i]
        $IsLast = ($i -eq $Items.Count - 1)

        $Connector = if ($IsLast) { "\--- " } else { "+--- " }
        $NextPrefix = if ($IsLast) { "    " } else { "|   " }

        if ($Item.PSIsContainer -and
            $ExcludedDirectories -contains $Item.Name) {

            "$Prefix$Connector$($Item.Name) [CONTENTS EXCLUDED]"
            continue
        }

        "$Prefix$Connector$($Item.Name)"

        if ($Item.PSIsContainer) {
            Write-DirectoryTree `
                -Path $Item.FullName `
                -Prefix "$Prefix$NextPrefix"
        }
    }
}

$Result = @(
    Split-Path $Root -Leaf
    Write-DirectoryTree -Path $Root
)

$Result | Set-Content -Path $Output -Encoding UTF8

Write-Host "Tree exported to $Output"
