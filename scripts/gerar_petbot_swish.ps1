<#
  Gera uma versao unica do projeto para SWISH juntando
  base de dados, ASCII, fluxo principal e testes.
#>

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

$outputFile = Join-Path $projectRoot 'petbot_swish_unico.pl'

$header = @'
%=========================================================
% PetBot - versao unica para SWISH / SWI-Prolog
% Gerado automaticamente a partir dos arquivos do projeto.
% Cole o conteudo completo deste arquivo em:
% https://swish.swi-prolog.org/
%
% Consultas sugeridas:
%   main.
%   rodar_testes.
%=========================================================

'@

$petbot = Get-Content (Join-Path $projectRoot 'petbot.pl') -Raw
$petbot = $petbot -replace ":- include\('pet_base_dados\.pl'\)\.\r?\n", ''
$petbot = $petbot -replace ":- include\('pet_ascii\.pl'\)\.\r?\n", ''

$testes = Get-Content (Join-Path $projectRoot 'pet_testes.pl') -Raw
$testes = $testes -replace ":- consult\('petbot\.pl'\)\.\r?\n", ''

$parts = @(
    $header.TrimEnd(),
    (Get-Content (Join-Path $projectRoot 'pet_base_dados.pl') -Raw).TrimEnd(),
    (Get-Content (Join-Path $projectRoot 'pet_ascii.pl') -Raw).TrimEnd(),
    $petbot.TrimEnd(),
    $testes.TrimEnd()
)

$content = ($parts -join "`r`n`r`n") + "`r`n"
Set-Content -Path $outputFile -Value $content -Encoding ASCII

Write-Host "Arquivo gerado: $outputFile"
