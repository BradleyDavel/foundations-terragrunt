#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param([AllowEmptyString()][string]$ProductName)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if ($env:OS -ne 'Windows_NT') {
    throw 'Use setup/scripts/setup-tools.sh on macOS or Linux.'
}

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$terragruntRoot = Join-Path $repoRoot 'terragrunt'
if (-not (Test-Path -LiteralPath $terragruntRoot -PathType Container)) {
    throw "Keep this script inside the repository's setup/scripts directory."
}
$productPatterns = @(
    'aws/accounts/*/*/{0}/product.hcl'
    'azure/subscriptions/*/*/{0}/product.hcl'
    'gcp/projects/*/*/{0}/product.hcl'
    'oracle/tenancies/*/compartments/*/*/{0}/product.hcl'
)
$productConfigs = @($productPatterns | ForEach-Object {
    Get-ChildItem -Path (Join-Path $terragruntRoot ($_ -f 'product')) -File -ErrorAction SilentlyContinue
})
$productNameSupplied = $PSBoundParameters.ContainsKey('ProductName')
if (-not $productNameSupplied -and $productConfigs.Count -gt 0) {
    if ([Console]::IsInputRedirected) { throw 'Pass -ProductName pied-piper when running non-interactively.' }
    $ProductName = Read-Host 'Product name (e.g. pied-piper)'
    $productNameSupplied = $true
}
if ($productNameSupplied) {
    if ($ProductName -cnotmatch '^[a-z0-9]+(-[a-z0-9]+)*$' -or $ProductName -match '\s') {
        throw 'Product names must contain lowercase letters, numbers and hyphens between words, with no whitespace.'
    }
    if ($ProductName.Length -gt 255) { throw 'Product names must fit within a 255-character directory name.' }
    if ($ProductName -match '^(con|prn|aux|nul|com[1-9]|lpt[1-9])$') {
        throw "'$ProductName' is a reserved Windows directory name."
    }
}
if ($productConfigs.Count -gt 0) {
    foreach ($config in $productConfigs) {
        if ([IO.File]::ReadAllText($config.FullName) -notmatch ('(?m)^\s*product_name[\t ]*=[\t ]*"(product|' + $ProductName + ')"[\t ]*\r?$')) {
            throw "Expected product_name = `"product`" or `"$ProductName`" in $($config.FullName)."
        }
        $target = Join-Path $config.Directory.Parent.FullName $ProductName
        if ($ProductName -ne 'product' -and (Test-Path -LiteralPath $target)) {
            throw "Directory already exists: $target. No products were changed."
        }
    }
} elseif ($productNameSupplied) {
    $configured = @($productPatterns | ForEach-Object {
        Get-ChildItem -Path (Join-Path $terragruntRoot ($_ -f $ProductName)) -File -ErrorAction SilentlyContinue
    } | Where-Object { [IO.File]::ReadAllText($_.FullName) -match ('(?m)^\s*product_name[\t ]*=[\t ]*"' + $ProductName + '"[\t ]*\r?$') })
    if ($configured.Count -eq 0) { throw 'No product template folders remain. This setup step cannot rename an existing product.' }
}

function Set-ProductName {
    if ($productConfigs.Count -eq 0 -or $ProductName -eq 'product') {
        Write-Host 'Product naming is already configured; keeping existing names.'
        return
    }
    $updates = @{}
    foreach ($file in (Get-ChildItem -LiteralPath $terragruntRoot -Filter '*.hcl' -Recurse -File)) {
        if ($file.FullName -match '[\\/](\.terragrunt-cache|\.terraform)[\\/]' -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
        $original = [IO.File]::ReadAllText($file.FullName)
        $updated = $original
        foreach ($config in $productConfigs) {
            $relative = $config.DirectoryName.Substring($terragruntRoot.Length + 1).Replace('\', '/')
            $oldPath = '/' + $relative.Substring($relative.IndexOf('/') + 1) + '/'
            $newPath = $oldPath.Substring(0, $oldPath.Length - 'product/'.Length) + $ProductName + '/'
            $updated = $updated.Replace($oldPath, $newPath)
            if ($file.FullName -eq $config.FullName) {
                $updated = [regex]::Replace($updated, '(?m)^([\t ]*product_name[\t ]*=[\t ]*)"product"', ('${1}"' + $ProductName + '"'))
            }
        }
        if ($updated -ne $original) { $updates[$file.FullName] = $updated }
    }
    Write-Host "Product '$ProductName': $($productConfigs.Count) directories, $($updates.Count) HCL files."
    if ($WhatIfPreference) {
        foreach ($file in $updates.Keys) { Write-Host "Update $file" }
        foreach ($config in $productConfigs) { Write-Host "Rename $($config.DirectoryName) -> $(Join-Path $config.Directory.Parent.FullName $ProductName)" }
    }
    if ($PSCmdlet.ShouldProcess($terragruntRoot, "Configure product '$ProductName' and update its dependency paths")) {
        foreach ($file in $updates.Keys) { [IO.File]::WriteAllText($file, $updates[$file], [Text.UTF8Encoding]::new($false)) }
        foreach ($config in $productConfigs) { Rename-Item -LiteralPath $config.DirectoryName -NewName $ProductName -Confirm:$false }
    }
}

function Assert-CompatibleTools {
    if (Get-Command terraform -ErrorAction SilentlyContinue) {
        $versionText = (& terraform --version | Out-String)
        if ($LASTEXITCODE -ne 0 -or $versionText -notmatch 'Terraform v(\d+\.\d+\.\d+)') {
            throw 'Cannot read the Terraform version.'
        }
        $version = [version]$Matches[1]
        if ($version -lt [version]'1.12.2' -or $version -ge [version]'2.0.0') {
            throw 'This repo requires Terraform >= 1.12.2 and < 2.0. Upgrade your existing installation, then rerun.'
        }
    }
    if (Get-Command aws -ErrorAction SilentlyContinue) {
        $versionText = (& aws --version | Out-String)
        if ($LASTEXITCODE -ne 0 -or $versionText -notmatch '^aws-cli/2\.') {
            throw 'AWS CLI v2 is required. Upgrade your existing installation, then rerun.'
        }
    }
}
Assert-CompatibleTools

$packages = [ordered]@{
    terraform  = 'Hashicorp.Terraform'
    terragrunt = 'Gruntwork.Terragrunt'
    aws        = 'Amazon.AWSCLI'
    gcloud     = 'Google.CloudSDK'
    az         = 'Microsoft.AzureCLI'
    oci        = 'Oracle.OCI-CLI'
}
$missing = @($packages.Keys | Where-Object { -not (Get-Command $_ -ErrorAction SilentlyContinue) })
if ($missing.Count -gt 0 -and -not $WhatIfPreference -and -not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'WinGet is required. Install or update App Installer: https://learn.microsoft.com/windows/package-manager/winget/'
}

foreach ($tool in $packages.Keys) {
    if (Get-Command $tool -ErrorAction SilentlyContinue) {
        Write-Host "$tool is already installed; skipping installation."
        continue
    }
    $package = $packages[$tool]
    if ($PSCmdlet.ShouldProcess($package, 'Install using WinGet')) {
        & winget install --id $package --exact --source winget --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
        if ($LASTEXITCODE -ne 0) {
            throw "WinGet failed for $package (exit $LASTEXITCODE). Resolve the installer error and rerun."
        }
        $env:Path = @(
            $env:Path
            [Environment]::GetEnvironmentVariable('Path', 'Machine')
            [Environment]::GetEnvironmentVariable('Path', 'User')
        ) -join ';'
    }
}

if ($WhatIfPreference) { Set-ProductName; return }
Assert-CompatibleTools
foreach ($tool in $packages.Keys) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool is missing from PATH. Open a new terminal and rerun; if it is still missing, check the installer output."
    }
    $versionText = (& $tool --version | Out-String)
    if ($LASTEXITCODE -ne 0) { throw "$tool failed its version check (exit $LASTEXITCODE)." }
    Write-Host ("{0}: {1}" -f $tool, ($versionText.Trim() -split '\r?\n')[0])
}
Set-ProductName
Write-Host 'Tools are ready. Open a new terminal to load PATH changes. Configure cloud authentication separately.'
