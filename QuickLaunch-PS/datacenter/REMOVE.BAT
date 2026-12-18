<# :
@echo off
title 
start /min powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText('%~f0'))"
exit
#>


Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Quicklauncher-PS"
$form.ClientSize = New-Object System.Drawing.Size(380, 318)
$form.BackColor = [System.Drawing.Color]::Black
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.TopMost = $true

$lbl = New-Object System.Windows.Forms.Label
$lbl.Text = "CLEAN PC"
$lbl.ForeColor = [System.Drawing.Color]::Magenta
$lbl.Font = New-Object System.Drawing.Font("Consolas", 16, [System.Drawing.FontStyle]::Bold)
$lbl.AutoSize = $false
$lbl.Size = New-Object System.Drawing.Size(380, 32)
$lbl.TextAlign = "MiddleCenter"
$lbl.Location = New-Object System.Drawing.Point(0, 12)
$form.Controls.Add($lbl)

$azioni = [ordered]@{

    "REMOVE TEMP FILE"        = "$($dir)datacenter\Cleanpc\REMOVETFILES.bat"
    "FLUSH DNS"               = "$($dir)datacenter\Cleanpc\FLUSHDNS.bat"
    "FIX CORRUPTED FILES"     = "$($dir)datacenter\Cleanpc\SFCSCANNOW.bat"
    "SCAN VIRUS"              = "$($dir)datacenter\Cleanpc\ANTIVIRUS.bat"
    "BATTERY CHECK"           = "$($dir)datacenter\Cleanpc\BATTERYCK.bat"
    "WIFI CHECK"              = "$($dir)datacenter\Cleanpc\CKWIFI.bat"
    "RAM CHECK"               = "$($dir)datacenter\Cleanpc\RAMCK.bat"
    "DISK CHECK"              = "$($dir)datacenter\Cleanpc\DISKCK.bat"
    "CPU CHECK"               = "$($dir)datacenter\Cleanpc\CPU.bat"
    "MOTHERBOARD CHECK"       = "$($dir)datacenter\Cleanpc\mthbd.bat"
    "GRAPHIC CARD CHECK"      = "$($dir)datacenter\Cleanpc\grcard.bat"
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

# Distribuzione parallela su 2 colonne compatte (6 righe per colonna)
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

[void]$form.ShowDialog()