<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-sme-ma-legal-structuring.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-sme-ma-legal-structuring'
)

$ErrorActionPreference = 'Stop'
$SkillId = '024'
$SkillSlug = 'ent-sme-ma-legal-structuring'
$RepoUrl = 'https://github.com/vbc-official/ent-sme-ma-legal-structuring.git'

$RequiredInputs = @(
    @{ Field = 'Mục tiêu giao dịch'; Detail = 'Mua đứt 100%, mua cổ phần chi phối (> 51% hoặc >= 65%), sáp nhập pháp nhân hay chỉ mua tài sản/thương hiệu/khách hàng.' },
    @{ Field = 'Thông tin Bên mua và Công ty mục tiêu'; Detail = 'Loại hình doanh nghiệp, ngành nghề kinh doanh, có yếu tố nhà đầu tư nước ngoài tham gia mua hay không.' },
    @{ Field = 'Giá trị giao dịch & Tài sản chính'; Detail = 'Giá trị thương vụ dự kiến, doanh thu/tổng tài sản của hai bên (để kiểm tra ngưỡng tập trung kinh tế) và tài sản cốt lõi.' },
    @{ Field = 'Rủi ro đã nhận diện sơ bộ'; Detail = 'Tình trạng nợ thuế, tranh chấp lao động, giấy phép con hoặc hợp đồng thuê mặt bằng của công ty mục tiêu.' }
)
$Checklist = @(
    'Báo cáo đề xuất cấu trúc giao dịch M&A tối ưu (Share Deal vs Asset Deal vs Merger).',
    'Danh mục yêu cầu tài liệu thẩm định pháp lý (Legal DD Checklist) cho SME.',
    'Khung Bản điều khoản chính (Term Sheet) và danh mục Điều kiện tiên quyết (CP) mẫu.',
    'Checklist thủ tục hành chính (M&A Approval, thông báo tập trung kinh tế, thuế chuyển nhượng, ĐKKD).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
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
