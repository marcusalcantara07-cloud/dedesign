<#
.SYNOPSIS
  Instala (global, uma vez por maquina) os pre-requisitos da skill dedesign.
.DESCRIPTION
  Itens GLOBAIS apenas: UI/UX Pro Max, Hallmark, Impeccable, skill do Motion e CLI do Chrome DevTools MCP.
  Awesome DESIGN.md, React Bits, Motion(lib) e React Three Fiber sao por projeto - ver REFERENCIAS.md.
  Open Design e um app a parte (od mcp install <agent>).
.PARAMETER SkipChromeDevTools
  Nao instala o pacote chrome-devtools-mcp globalmente (o MCP via npx continua funcionando).
.EXAMPLE
  .\install.ps1 -WhatIf   # dry-run: mostra os comandos sem executar
.EXAMPLE
  .\install.ps1
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [switch]$SkipChromeDevTools
)

$ErrorActionPreference = 'Stop'

function Invoke-Step {
    param([string]$Name, [string[]]$Command)
    $line = ($Command | ForEach-Object { if ($_ -match '\s') { "`"$_`"" } else { $_ } }) -join ' '
    if ($PSCmdlet.ShouldProcess($Name, $line)) {
        Write-Host "`n==> $Name" -ForegroundColor Cyan
        & $Command[0] $Command[1..($Command.Count - 1)]
        if ($LASTEXITCODE -ne 0) { Write-Warning "${Name} saiu com codigo $LASTEXITCODE (seguindo)" }
    }
}

# Pre-requisitos
foreach ($tool in 'node', 'npm') {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool nao encontrado no PATH. Instale o Node.js LTS (https://nodejs.org) e rode de novo."
    }
}

# 1. UI/UX Pro Max -> ~/.agents/skills/ui-ux-pro-max (universal)
Invoke-Step 'UI/UX Pro Max (CLI)' @('npm', 'install', '-g', 'ui-ux-pro-max-cli')
Invoke-Step 'UI/UX Pro Max (skill universal)' @('uipro', 'init', '--ai', 'universal', '--global')

# 4. Hallmark (npx skills, global)
Invoke-Step 'Hallmark' @('npx', '-y', 'skills', 'add', 'nutlope/hallmark', '-g')

# 3. Impeccable (instalador interativo: detecta agentes, pergunta escopo - aceite o design hook)
Invoke-Step 'Impeccable (interativo)' @('npx', '-y', 'impeccable', 'install')

# 7. Skill + MCP do Motion
Invoke-Step 'Motion (skill/MCP)' @('npx', '-y', 'motion-ai')

# 9. Chrome DevTools MCP (CLI global; o servidor MCP em si roda via npx, ver REFERENCIAS.md)
if (-not $SkipChromeDevTools) {
    Invoke-Step 'Chrome DevTools MCP (CLI)' @('npm', 'install', '-g', 'chrome-devtools-mcp@latest')
}

Write-Host "`nPronto. Recarregue/abra uma nova sessao do seu agente para ele enxergar as skills novas." -ForegroundColor Green
Write-Host "Por projeto (quando for criar um site): DESIGN.md do Awesome DESIGN.md, libs React Bits/Motion/React Three Fiber - ver REFERENCIAS.md."
