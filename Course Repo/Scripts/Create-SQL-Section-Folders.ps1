
# ============================================================
# SQL - THE COMPLETE DEVELOPER'S GUIDE
# Course Folder Generator
# ============================================================

# Main course directory
$CourseRoot = "D:\DEV_LAB_(D)\💻_MAXI-SQL-The_Complete_Developers_Guide"

# Course section folder names
$CourseSections = @(
    "01 - Getting Started"
    "02 - SQL Base Syntax"
    "03 - Setup"
    "04 - Data Definition"
    "05 - Data Manipulation CRUD"
    "06 - Data Normalization Relationships"
    "07 - More On Primary Foreign Keys"
    "08 - Grouping Aggregate Functions"
    "09 - Built In Query Functions"
    "10 - Database Transactions"
    "11 - Using Indexes"
    "12 - Summary Practice"
    "Main"
)

Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host " SQL COURSE FOLDER GENERATOR" -ForegroundColor Cyan
Write-Host "============================================`n" -ForegroundColor Cyan

# Create main directory if it doesn't exist
if (-not (Test-Path -LiteralPath $CourseRoot)) {

    New-Item -ItemType Directory -Path $CourseRoot -Force |
        Out-Null

    Write-Host "[CREATED] Main course directory" -ForegroundColor Green
}

# Create course section folders
$Created = 0
$Skipped = 0

foreach ($Section in $CourseSections) {

    $FolderPath = Join-Path $CourseRoot $Section

    if (-not (Test-Path -LiteralPath $FolderPath)) {

        New-Item -ItemType Directory -Path $FolderPath |
            Out-Null

        Write-Host "[CREATED] $Section" -ForegroundColor Green

        $Created++
    }
    else {

        Write-Host "[EXISTS]  $Section" -ForegroundColor Yellow

        $Skipped++
    }
}

# Summary
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host " EXECUTION SUMMARY" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Write-Host "Total Folders : $($CourseSections.Count)"
Write-Host "Created       : $Created" -ForegroundColor Green
Write-Host "Already Exist : $Skipped" -ForegroundColor Yellow

Write-Host "`nCourse Directory:" -ForegroundColor Cyan
Write-Host $CourseRoot

Write-Host "`nFolder generation completed successfully!`n" -ForegroundColor Green
