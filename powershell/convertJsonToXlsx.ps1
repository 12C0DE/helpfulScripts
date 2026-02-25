<#
.SYNOPSIS
  Extract specific fields from a JSON array and export to Excel .xlsx

.PARAMETER InputJson
  Path to the JSON file.

.PARAMETER OutputXlsx
  Path for the resulting Excel file. Even if it doesn't exist

.EXAMPLE
  .\Convert-HRJsonToXlsx.ps1 -InputJson "C:\HR\data.json" -OutputXlsx "C:\HR\filtered.xlsx"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$InputJson,

    [Parameter(Mandatory = $true)]
    [string]$OutputXlsx
)

# Fields to keep
$Fields = @(
    'employeeid',
    'legalfirstname',
    'legallastname',
    'upn',
    'relationshiptoorganization',
    'hrlocationdescription',
    'legalestablishment',
    'legalestablishmentdescription',
    'accountingunit',
    'accountingunitdescription',
    'jobcode',
    'jobshortdescription',
    'legalentity',
    'legalentitydescription', 
    'hrorganizationunit',
    'orgunit',
    'financeenterprisegroup'
)

# Read JSON
Write-Host "Reading JSON file: $InputJson"
$data = Get-Content -Raw -Path $InputJson | ConvertFrom-Json

# Ensure it's an array
if ($data -isnot [System.Collections.IEnumerable]) {
    $data = @($data)
}

# Select only required fields
$filtered = $data | Select-Object $Fields

# Check if ImportExcel module exists
if (-not (Get-Module -ListAvailable -Name ImportExcel)) {
    Write-Host "ImportExcel module not found. Installing..."
    Install-Module -Name ImportExcel -Scope CurrentUser -Force
}


if (-not (Test-Path -Path $OutputXlsx -PathType Leaf)) {
    New-Item -Path $OutputXlsx -ItemType File -Force | Out-Null
}

# Export to Excel
Write-Host "Exporting to Excel: $OutputXlsx"
$filtered | Export-Excel -Path $OutputXlsx -WorksheetName "ConvertedData" -AutoSize -FreezeTopRow -BoldTopRow

Write-Host "Done! File saved at: $OutputXlsx"