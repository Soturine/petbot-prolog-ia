<# 
  Script auxiliar principal: localiza o SWI-Prolog e executa
  o projeto no modo chatbot, testes ou REPL.
#>

param(
    [ValidateSet('petbot', 'testes', 'repl')]
    [string]$Modo = 'petbot'
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$parentDir = Split-Path -Parent $scriptDir

if (Test-Path (Join-Path $scriptDir 'petbot.pl')) {
    $projectRoot = $scriptDir
} elseif (Test-Path (Join-Path $parentDir 'petbot.pl')) {
    $projectRoot = $parentDir
} else {
    Write-Host 'Raiz do projeto PetBot nao foi encontrada.' -ForegroundColor Red
    exit 1
}

Set-Location $projectRoot

function Get-SwiplPath {
    if ($env:SWIPL_EXE -and (Test-Path $env:SWIPL_EXE)) {
        return (Resolve-Path $env:SWIPL_EXE).Path
    }

    $command = Get-Command swipl -ErrorAction SilentlyContinue
    if ($command) {
        return $command.Source
    }

    $candidates = @(
        'C:\Program Files\swipl\bin\swipl.exe',
        'C:\Program Files (x86)\swipl\bin\swipl.exe'
    )

    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) {
            return $candidate
        }
    }

    return $null
}

$swipl = Get-SwiplPath

if (-not $swipl) {
    Write-Host 'SWI-Prolog nao foi encontrado.' -ForegroundColor Red
    Write-Host 'Instale o SWI-Prolog ou ajuste o PATH do Windows.' -ForegroundColor Yellow
    Write-Host 'Caminho esperado mais comum: C:\Program Files\swipl\bin\swipl.exe'
    Write-Host 'Voce tambem pode definir a variavel SWIPL_EXE com o caminho completo do executavel.'
    exit 1
}

switch ($Modo) {
    'petbot' {
        $arguments = @('-q', '-s', 'petbot.pl', '-g', 'main', '-t', 'halt')
    }
    'testes' {
        $arguments = @('-q', '-s', 'pet_testes.pl', '-g', 'rodar_testes', '-t', 'halt')
    }
    'repl' {
        $arguments = @('-s', 'petbot.pl')
    }
}

Write-Host "Usando SWI-Prolog: $swipl"
& $swipl @arguments
exit $LASTEXITCODE
