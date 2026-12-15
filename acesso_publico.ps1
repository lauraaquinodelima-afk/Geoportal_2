$ErrorActionPreference = 'Continue'
$BaseDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $BaseDir

# 1. Garantir servidor local na porta 8090
$listening = Get-NetTCPConnection -LocalPort 8090 -State Listen -ErrorAction SilentlyContinue
if (-not $listening) {
    Write-Host "[1/2] Iniciando servidor local na porta 8090..." -ForegroundColor Cyan
    Start-Process -FilePath "cmd.exe" -ArgumentList "/c cd /d `"$BaseDir`" && set PORT=8090 && python server.py" -WindowStyle Minimized
    Start-Sleep -Seconds 2
} else {
    Write-Host "[1/2] Servidor local ja esta rodando na porta 8090." -ForegroundColor Green
}

# 2. Preparar chave SSH se existir
$KeyPath = Join-Path $env:USERPROFILE ".ssh\id_ed25519"
$KeyArg = ""
if (Test-Path $KeyPath) {
    $KeyArg = "-i `"$KeyPath`" "
}

Write-Host "[2/2] Abrindo tunel publico HTTPS (porta 443)..." -ForegroundColor Cyan
Write-Host "      Mantenha esta janela aberta enquanto o link estiver em uso." -ForegroundColor Gray
Write-Host ""

while ($true) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "ssh"
    $psi.Arguments = "$KeyArg-T -o StrictHostKeyChecking=no -o ServerAliveInterval=20 -o ServerAliveCountMax=3 -o ExitOnForwardFailure=yes -p 443 -R 80:127.0.0.1:8090 serveo.net"
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.UseShellExecute = $false

    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $psi

    $state = [hashtable]::Synchronized(@{ Url = $null; LinkFile = (Join-Path $BaseDir "link_publico_atual.txt") })
    $outAction = {
        $line = $EventArgs.Data
        if ($line) {
            Write-Host $line
            if ($line -match 'Forwarding HTTP traffic from (https://[a-zA-Z0-9\.-]+)') {
                $url = $matches[1]
                $Event.MessageData.Url = $url
                Set-Content -Path $Event.MessageData.LinkFile -Value $url -Encoding UTF8
                Write-Host ""
                Write-Host ">>> LINK PUBLICO ATIVO: $url" -ForegroundColor Green
                Write-Host ">>> (Salvo em link_publico_atual.txt)" -ForegroundColor DarkGreen
                Write-Host ""
            }
        }
    }
    $errAction = {
        $line = $EventArgs.Data
        if ($line) { Write-Host $line -ForegroundColor Yellow }
    }

    $evOut = Register-ObjectEvent -InputObject $p -EventName OutputDataReceived -MessageData $state -Action $outAction
    $evErr = Register-ObjectEvent -InputObject $p -EventName ErrorDataReceived -Action $errAction

    $p.Start() | Out-Null
    $p.BeginOutputReadLine()
    $p.BeginErrorReadLine()

    $lastPing = [DateTime]::UtcNow
    while (-not $p.HasExited) {
        if ($state.Url -and (([DateTime]::UtcNow - $lastPing).TotalSeconds -ge 45)) {
            try {
                Invoke-WebRequest -UseBasicParsing -Uri ($state.Url + "/health") -TimeoutSec 8 | Out-Null
            } catch {}
            $lastPing = [DateTime]::UtcNow
        }
        Start-Sleep -Seconds 1
    }

    Unregister-Event -SourceIdentifier $evOut.Name -ErrorAction SilentlyContinue
    Unregister-Event -SourceIdentifier $evErr.Name -ErrorAction SilentlyContinue

    Write-Host ""
    Write-Host "Tunel desconectado. Reconectando automaticamente em 5 segundos..." -ForegroundColor Yellow
    Start-Sleep -Seconds 5
}
