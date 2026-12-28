# DopeHub demo module: a standalone WinForms clock & uptime window.
# Launched by DopeHub as a separate process. ASCII-only source for Windows PowerShell 5.1.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$accent = [System.Drawing.Color]::FromArgb(125, 211, 252)
$muted = [System.Drawing.Color]::FromArgb(142, 151, 168)
$text = [System.Drawing.Color]::FromArgb(243, 245, 250)
$panel = [System.Drawing.Color]::FromArgb(20, 24, 34)
$ru = [System.Globalization.CultureInfo]::GetCultureInfo('ru-RU')

$form = New-Object System.Windows.Forms.Form
$form.Text = 'DopeHub: Clock & Uptime'
$form.ClientSize = New-Object System.Drawing.Size(360, 200)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedSingle'
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(14, 17, 24)
$form.ForeColor = $text
$form.Font = New-Object System.Drawing.Font('Segoe UI', 10)

$brand = New-Object System.Windows.Forms.Label
$brand.Text = 'DOPE HUB  /  CLOCK & UPTIME'
$brand.ForeColor = $accent
$brand.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Bold)
$brand.Location = New-Object System.Drawing.Point(22, 16)
$brand.AutoSize = $true
$form.Controls.Add($brand)

$timeLabel = New-Object System.Windows.Forms.Label
$timeLabel.ForeColor = $text
$timeLabel.Font = New-Object System.Drawing.Font('Segoe UI', 38, [System.Drawing.FontStyle]::Bold)
$timeLabel.Location = New-Object System.Drawing.Point(18, 38)
$timeLabel.AutoSize = $true
$form.Controls.Add($timeLabel)

$dateLabel = New-Object System.Windows.Forms.Label
$dateLabel.ForeColor = $muted
$dateLabel.Font = New-Object System.Drawing.Font('Segoe UI', 10)
$dateLabel.Location = New-Object System.Drawing.Point(24, 108)
$dateLabel.AutoSize = $true
$form.Controls.Add($dateLabel)

$bar = New-Object System.Windows.Forms.Panel
$bar.BackColor = $panel
$bar.Location = New-Object System.Drawing.Point(22, 140)
$bar.Size = New-Object System.Drawing.Size(316, 1)
$form.Controls.Add($bar)

$uptimeLabel = New-Object System.Windows.Forms.Label
$uptimeLabel.ForeColor = $accent
$uptimeLabel.Font = New-Object System.Drawing.Font('Consolas', 10)
$uptimeLabel.Location = New-Object System.Drawing.Point(24, 152)
$uptimeLabel.AutoSize = $true
$form.Controls.Add($uptimeLabel)

$hint = New-Object System.Windows.Forms.Label
$hint.Text = 'Independent window - close it like any other app'
$hint.ForeColor = [System.Drawing.Color]::FromArgb(96, 106, 128)
$hint.Font = New-Object System.Drawing.Font('Segoe UI', 8)
$hint.Location = New-Object System.Drawing.Point(24, 174)
$hint.AutoSize = $true
$form.Controls.Add($hint)

$update = {
    $now = Get-Date
    $timeLabel.Text = $now.ToString('HH:mm:ss')
    $dateLabel.Text = $now.ToString('dddd, d MMMM yyyy', $ru)
    $seconds = [int64]([Environment]::TickCount64 / 1000)
    $days = [int64]($seconds / 86400)
    $hours = [int64](($seconds % 86400) / 3600)
    $minutes = [int64](($seconds % 3600) / 60)
    $uptimeLabel.Text = ('UPTIME  {0}d {1:00}h {2:00}m' -f $days, $hours, $minutes)
}

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 1000
$timer.Add_Tick($update)
$form.Add_Shown({ & $update; $timer.Start() })
$form.Add_FormClosed({ $timer.Stop() })
[void]$form.ShowDialog()
