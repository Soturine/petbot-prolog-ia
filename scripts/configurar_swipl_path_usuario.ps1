<#
  Tenta adicionar o diretorio do SWI-Prolog ao PATH do usuario
  para que o comando swipl funcione no terminal.
#>

$defaultDir = 'C:\Program Files\swipl\bin'
$defaultExe = Join-Path $defaultDir 'swipl.exe'

if (-not (Test-Path $defaultExe)) {
    Write-Host 'SWI-Prolog nao foi encontrado no caminho padrao.' -ForegroundColor Red
    Write-Host 'Verifique se ele esta instalado em C:\Program Files\swipl\bin\swipl.exe'
    exit 1
}

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries = @()

if ($userPath) {
    $entries = $userPath -split ';' | Where-Object { $_ -and $_.Trim() -ne '' }
}

$alreadyPresent = $entries | Where-Object { $_.TrimEnd('\') -ieq $defaultDir.TrimEnd('\') }

if ($alreadyPresent) {
    Write-Host 'O PATH do usuario ja contem o SWI-Prolog.'
    Write-Host 'Feche e abra novamente o PowerShell ou o VS Code se o comando swipl ainda nao aparecer.'
    exit 0
}

$newPath = if ($userPath -and $userPath.Trim() -ne '') {
    "$userPath;$defaultDir"
} else {
    $defaultDir
}

[Environment]::SetEnvironmentVariable('Path', $newPath, 'User')

Write-Host 'SWI-Prolog adicionado ao PATH do usuario com sucesso.'
Write-Host 'Feche e abra novamente o PowerShell ou o VS Code para o comando swipl ser reconhecido.'
