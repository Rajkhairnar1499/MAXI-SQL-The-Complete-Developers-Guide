
# ============================================================
# SQL - The Complete Developer's Guide
# Academind Course Section Folder Generator
# ============================================================

$ErrorActionPreference = "Stop"

# Repository configuration
$RepoUrl = "https://github.com/academind/sql-complete-guide-code.git"

# Main course directory
$CourseRoot = "D:\DEV_LAB_(D)\💻_MAXI-SQL-The_Complete_Developers_Guide"

# Section directory
$SectionsRoot = Join-Path $CourseRoot "Course Sections"

Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host " SQL COURSE FOLDER GENERATOR" -ForegroundColor Cyan
Write-Host "==========================================`n" -ForegroundColor Cyan

# Check Git installation
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed or not available in PATH."
}

# Create root directories
New-Item -ItemType Directory -Path $SectionsRoot -Force |
    Out-Null

Write-Host "[1/3] Fetching remote branches..." -ForegroundColor Yellow

# Retrieve all remote branches
$RemoteBranches = git ls-remote --heads $RepoUrl

if ($LASTEXITCODE -ne 0 -or -not $RemoteBranches) {
    throw "Unable to retrieve repository branches."
}

$Branches = foreach ($Line in $RemoteBranches) {

    $Parts = $Line -split '\s+'

    if ($Parts.Count -ge 2) {
        $Ref = $Parts[1]

        if ($Ref.StartsWith("refs/heads/")) {
            $Ref -replace '^refs/heads/', ''
        }
    }
}

$Branches = @($Branches | Sort-Object -Unique)

Write-Host "Found $($Branches.Count) branches.`n" -ForegroundColor Green

# Initialize section counter
$Created = 0
$Skipped = 0
$Failed = 0

Write-Host "[2/3] Creating course section folders...`n" -ForegroundColor Yellow

foreach ($Branch in $Branches) {

    # Convert branch name into a readable folder name
    if ($Branch -match '^(\d+)-(.+)$') {

        $Number = $Matches[1]
        $Slug = $Matches[2]

        $TextInfo = [System.Globalization.CultureInfo]::InvariantCulture.TextInfo

        $Title = $TextInfo.ToTitleCase($Slug.Replace("-", " "))

        # Preserve common SQL terminology
        $Title = $Title -replace '\bSql\b', 'SQL'
        $Title = $Title -replace '\bCrud\b', 'CRUD'

        $FolderName = "$Number - $Title"
    }
    else {
        $FolderName = $Branch
    }

    $Destination = Join-Path $SectionsRoot $FolderName

    Write-Host "Processing: $FolderName" -ForegroundColor Cyan

    # Skip existing directories
    if (Test-Path $Destination) {

        Write-Host "  [SKIPPED] Folder already exists." -ForegroundColor DarkYellow

        $Skipped++
        continue
    }

    # Clone only the respective branch
    git clone --single-branch --branch $Branch $RepoUrl $Destination

    if ($LASTEXITCODE -eq 0) {

        Write-Host "  [SUCCESS] Section cloned successfully." -ForegroundColor Green

        $Created++
    }
    else {

        Write-Host "  [FAILED] Unable to clone branch: $Branch" -ForegroundColor Red

        $Failed++
    }
}

Write-Host "`n[3/3] Course folder generation completed." -ForegroundColor Yellow

Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host " SUMMARY" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

Write-Host "Total branches : $($Branches.Count)"
Write-Host "Created        : $Created" -ForegroundColor Green
Write-Host "Skipped        : $Skipped" -ForegroundColor Yellow
Write-Host "Failed         : $Failed" -ForegroundColor Red

Write-Host "`nCourse Location:" -ForegroundColor Cyan
Write-Host $CourseRoot

Write-Host "`n==========================================`n" -ForegroundColor Cyan
