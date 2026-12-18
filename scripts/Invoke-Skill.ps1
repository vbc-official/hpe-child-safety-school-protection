<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-child-safety-school-protection.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-child-safety-school-protection'
)

$ErrorActionPreference = 'Stop'
$SkillId = '369'
$SkillSlug = 'hpe-child-safety-school-protection'
$RepoUrl = 'https://github.com/vbc-official/hpe-child-safety-school-protection.git'

$RequiredInputs = @(
    @{ Field = 'Đặc điểm cơ sở giáo dục'; Detail = 'Độ tuổi học sinh (mầm non, tiểu học, THCS/THPT), quy mô học sinh, có bán trú hay xe đưa đón không.' },
    @{ Field = 'Sơ đồ khuôn viên & Điểm rủi ro'; Detail = 'Cổng ra vào, cầu thang, ban công, bếp ăn, hồ bơi/sân chơi, hệ thống camera giám sát và trang thiết bị PCCC.' },
    @{ Field = 'Cơ cấu nhân sự phụ trách'; Detail = 'Ban Giám hiệu, giáo viên, bảo vệ, nhân viên y tế học đường, lái xe và giám sát xe buýt.' },
    @{ Field = 'Đầu mối liên hệ khẩn cấp'; Detail = 'Số điện thoại công an khu vực, PCCC (114), cấp cứu (115), tổng đài bảo vệ trẻ em (111) và bệnh viện gần nhất.' }
)
$Checklist = @(
    'Bộ Quy chế An toàn học đường & Chính sách Bảo vệ trẻ em (Child Safeguarding Policy) kèm Bản cam kết nhân sự.',
    'Checklist kiểm tra an toàn cơ sở vật chất hàng tuần/tháng theo Thông tư 18/2023/TT-BGDĐT.',
    'Quy trình chuẩn Giao nhận trẻ tại cổng trường và Quy trình kiểm soát xe đưa đón 2+1.',
    'Sổ tay Kịch bản ứng phó 5 tình huống khẩn cấp kèm danh bạ liên hệ khẩn (111, 113, 114, 115).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy chế an toàn học đường, bảo vệ trẻ em và xử lý tình huống khẩn cấp'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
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
