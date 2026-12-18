<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-local-gbp-map-pack-ranking.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-local-gbp-map-pack-ranking'
)

$ErrorActionPreference = 'Stop'
$SkillId = '309'
$SkillSlug = 'seo-local-gbp-map-pack-ranking'
$RepoUrl = 'https://github.com/vbc-official/seo-local-gbp-map-pack-ranking.git'

$RequiredInputs = @(
    @{ Field = 'Business Locations & Service Areas'; Detail = 'Physical street addresses (or service-area boundaries), local phone numbers, hours, and storefront vs. SAB status.' },
    @{ Field = 'Core Services & Primary Category'; Detail = 'Main revenue services and current Google Business Profile primary and secondary categories.' },
    @{ Field = 'Existing Citations & Website Pages'; Detail = 'Current directory listings (Yelp, Apple Maps, Bing, industry directories) and local website URLs.' },
    @{ Field = 'Review Profile'; Detail = 'Current Google review count, average rating, review velocity, and response habits.' }
)
$Checklist = @(
    'Completed Google Business Profile optimization sheet (categories, services, description, UTM URL, photo checklist).',
    'Local landing page blueprint with `LocalBusiness` JSON-LD schema and unique local-proof modules.',
    'NAP citation audit log with duplicate suppression and correction targets.',
    'Compliant review generation workflow and owner response playbook.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Local SEO, Google Business Profile, and Map Pack Optimization'
            Category = 'SEO, Content & Copywriting'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
