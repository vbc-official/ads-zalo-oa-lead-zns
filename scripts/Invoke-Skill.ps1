<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-zalo-oa-lead-zns.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-zalo-oa-lead-zns'
)

$ErrorActionPreference = 'Stop'
$SkillId = '135'
$SkillSlug = 'ads-zalo-oa-lead-zns'
$RepoUrl = 'https://github.com/vbc-official/ads-zalo-oa-lead-zns.git'

$RequiredInputs = @(
    @{ Field = 'Tài sản Zalo Business'; Detail = 'Zalo Official Account (OA) đã xác thực tích vàng, Zalo Ads Account và Zalo Cloud Account (ZCA) nếu dùng ZNS.' },
    @{ Field = 'Chân dung đối tượng & Địa bàn'; Detail = 'Độ tuổi, giới tính, hệ điều hành (iOS/Android), vị trí (Tỉnh/Thành/Quận/Huyện hoặc bán kính km).' },
    @{ Field = 'Mục tiêu & Phễu chuyển đổi'; Detail = 'Thu Lead qua Zalo Form (tải trực tiếp trong Zalo), kéo traffic về Website, hoặc tăng lượt Quan tâm OA.' },
    @{ Field = 'Mẫu nội dung ZNS dự kiến'; Detail = 'Kịch bản tin nhắn sau khi khách điền form (xác nhận đăng ký, gửi mã voucher, nhắc lịch tư vấn).' }
)
$Checklist = @(
    'Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học.',
    'Bộ mẫu nội dung Zalo Ads (Banner 1024x533, Tiêu đề, Mô tả, Câu hỏi phụ lọc Lead).',
    'Mẫu Template ZNS xác nhận đăng ký/nhắc lịch đạt chuẩn duyệt của Zalo.',
    'Checklist kiểm tra điều kiện OA tích vàng, giấy phép ngành và kết nối Webhook về CRM.'
)

$WorkflowSteps = @(
    @{ Step = 'Chuẩn bị Zalo OA xác thực và kiểm tra điều kiện ngành hàng'; Actions = @('Đảm bảo Zalo OA đã xác thực doanh nghiệp/hộ kinh doanh (tích vàng) để mở khóa đầy đủ tính năng Zalo Form Ads và ZNS.', 'Chuẩn bị sẵn giấy phép kinh doanh, giấy xác nhận nội dung quảng cáo (nếu thuộc nhóm Y tế, Mỹ phẩm, Thực phẩm chức năng, Giáo dục).') },
    @{ Step = 'Thiết lập chiến dịch Zalo Ads (Form Ads / Website Ads)'; Actions = @('Chọn loại hình Zalo Form Ads nếu muốn tối đa hóa tỷ lệ điền SĐT (hệ thống tự động điền sẵn Tên và SĐT tài khoản Zalo của người dùng); chọn Website Ads nếu cần lọc kỹ qua Landing Page.', 'Thiết lập Targeting: tách nhóm theo Tỉnh/Thành hoặc bán kính quanh cửa hàng, chọn nhóm tuổi và thiết bị phù hợp với phân khúc giá sản phẩm.') },
    @{ Step = 'Thiết kế Banner và Copywriting chuẩn duyệt Zalo Ads'; Actions = @('Thiết kế ảnh kích thước chuẩn 1024x533px (tỷ lệ 16:9 ngang), giữ tỷ lệ chữ trên ảnh dưới 20%, màu sắc rõ ràng, không chèn nút bấm giả (fake CTA button).', 'Viết tiêu đề (tối đa 90 ký tự) và mô tả (tối đa 90 ký tự) đi thẳng vào lợi ích địa phương hoặc ưu đãi cụ thể.') },
    @{ Step = 'Kết nối Webhook Zalo Form -> CRM -> Gửi tin ZNS tự động'; Actions = @('Đồng bộ Lead từ Zalo Form về CRM/Google Sheet theo thời gian thực qua API/Webhook để Sale gọi chốt trong 5 phút.', 'Đăng ký duyệt mẫu Template ZNS (dạng Xác nhận đăng ký/Cập nhật lịch hẹn) và kích hoạt gửi ZNS tự động ngay khi khách bấm gửi Form thành công.') },
    @{ Step = 'Tối ưu giá thầu CPC/CPM và lọc chất lượng Lead'; Actions = @('Đặt giá thầu khởi điểm ở mức gợi ý trung bình của Zalo, theo dõi CTR (>= 0.8%) và tỷ lệ nghe máy/hẹn thành công (Qualified Lead Rate).', 'Bổ sung 1-2 câu hỏi trắc nghiệm tùy chỉnh trong Zalo Form để giảm tình trạng khách bấm nhầm nút gửi SĐT.') }
)
$Rules = @(
    'CPL (Cost per Lead) thực tế Zalo = Chi phí Ads / Số Lead hợp lệ (nghe máy và đúng nhu cầu).',
    'Kích thước ảnh chuẩn Zalo Ads: 1024x533 px (< 2MB), text trên ảnh <= 20% diện tích.',
    'Quy tắc gửi ZNS hợp lệ: Phải có Template ID được Zalo duyệt trước và phát sinh từ hành động đăng ký/giao dịch hợp pháp của người dùng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
