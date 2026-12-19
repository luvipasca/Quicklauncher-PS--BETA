<# :
@echo off
title Quicklauncher-PS
start /min powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$dir='%~dp0'; Invoke-Expression ([System.IO.File]::ReadAllText('%~f0'))"
exit
#>


Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Quicklauncher-PS"
$form.ClientSize = New-Object System.Drawing.Size(380, 358)
$form.BackColor = [System.Drawing.Color]::Black
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.TopMost = $true

$lbl = New-Object System.Windows.Forms.Label
$lbl.Text = "Quicklauncher-PS"
$lbl.ForeColor = [System.Drawing.Color]::Magenta
$lbl.Font = New-Object System.Drawing.Font("Consolas", 16, [System.Drawing.FontStyle]::Bold)
$lbl.AutoSize = $false
$lbl.Size = New-Object System.Drawing.Size(380, 32)
$lbl.TextAlign = "MiddleCenter"
$lbl.Location = New-Object System.Drawing.Point(0, 12)
$form.Controls.Add($lbl)

$azioni = [ordered]@{

    "YOUTUBE"          = "$($dir)datacenter\youtube.bat"
    "TASK MANAGER"     = "taskmgr.exe"
    "TIKTOK"           = "$($dir)datacenter\tiktok.bat"
    "CLEAN PC"         = "$($dir)datacenter\REMOVE.bat"
    "SPOTIFY"          = "$($dir)datacenter\spotify.bat"
    "BIOS"             = "$($dir)datacenter\bios.bat"
    "STEAM"            = "steam://open/main"
    "ADVANCED BOOTING" = "$($dir)datacenter\adbooting.bat"
    "OPEN AI"          = "$($dir)datacenter\gemini.bat" 
    "WI-FI RESET"      = "$($dir)datacenter\wireset.bat"
    "WEATHER CHECK"    = "$($dir)datacenter\wt.bat"
    "SPEED TEST"       = "https://www.speedtest.net/it"
    "WHATSAPP WEB"     = "$($dir)datacenter\whatsapp.bat"
    "SYSTEM RESTORE"   = "rstrui.exe"

  }

$script:ClickAction = {
    try {
        Start-Process $this.Tag
    } catch {
        [System.Windows.Forms.MessageBox]::Show(
            "Impossibile aprire:`n$($this.Tag)`n`nErrore: $($_.Exception.Message)",
            "Errore L.A.R.P.I.S."
        )
    }
}

function New-LarpisButton {
    param (
        [string]$Text,
        [string]$Target,
        [int]$X,
        [int]$Y,
        [System.Drawing.Color]$ForeColor = [System.Drawing.Color]::Lime,
        [System.Drawing.Color]$BackColor = [System.Drawing.Color]::FromArgb(20, 20, 20)
    )

    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = $Text
    $btn.Tag = $Target
    $btn.Location = New-Object System.Drawing.Point($X, $Y)
    $btn.Size = New-Object System.Drawing.Size(160, 28)
    $btn.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
    $btn.ForeColor = $ForeColor
    $btn.BackColor = $BackColor
    $btn.FlatStyle = "Flat"
    $btn.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btn.Add_Click($script:ClickAction)
    return $btn
}

# Distribuzione parallela su 2 colonne (7 righe per 13 tasti)
$chiavi = @($azioni.Keys)
$righe = [Math]::Ceiling($chiavi.Count / 2)
$startY = 52
$stepY = 34

for ($i = 0; $i -lt $chiavi.Count; $i++) {
    $col = $i % 2
    $row = [Math]::Floor($i / 2)
    $x = if ($col -eq 0) { 20 } else { 200 }
    $y = $startY + ($row * $stepY)
    $nome = $chiavi[$i]

    $form.Controls.Add((New-LarpisButton -Text $nome -Target $azioni[$nome] -X $x -Y $y))
}

# Tasto ESCI centrato orizzontalmente sotto le due colonne
$exitY = $startY + ($righe * $stepY) + 4
$btnEsci = New-Object System.Windows.Forms.Button
$btnEsci.Text = "ESCI"
$btnEsci.Location = New-Object System.Drawing.Point(110, $exitY)
$btnEsci.Size = New-Object System.Drawing.Size(160, 28)
$btnEsci.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
$btnEsci.ForeColor = [System.Drawing.Color]::Red
$btnEsci.BackColor = [System.Drawing.Color]::FromArgb(30, 0, 0)
$btnEsci.FlatStyle = "Flat"
$btnEsci.Cursor = [System.Windows.Forms.Cursors]::Hand
$btnEsci.Add_Click({ $form.Close() })
$form.Controls.Add($btnEsci)

$form.ClientSize = New-Object System.Drawing.Size(380, ($exitY + 42))

[void]$form.ShowDialog()