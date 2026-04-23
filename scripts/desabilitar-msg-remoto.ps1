# desabilitar-msg-remoto..ps1
# Desabilita o recebimento de mensagens remotas via utilitário MSG no Windows
# Versão: 1.2
# Autor: Washington Meireles
# ------------------------------------------------------------

$chaveRegistro = "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server"
$nomeValor = "AllowRemoteRPC"
$valorRegistro = 0

try {
    if (-not (Test-Path $chaveRegistro)) {
        throw "A chave de registro não foi encontrada: $chaveRegistro"
    }

    Set-ItemProperty -Path $chaveRegistro -Name $nomeValor -Value $valorRegistro -Type DWord -ErrorAction Stop

    $valorAtual = (Get-ItemProperty -Path $chaveRegistro -Name $nomeValor -ErrorAction Stop).$nomeValor

    if ($valorAtual -eq $valorRegistro) {
        Write-Host "Sucesso: o recebimento de mensagens remotas foi habilitado."
        exit 0
    }
    else {
        Write-Host "Aviso: a alteração foi realizada, mas a validação do valor falhou."
        exit 1
    }
}
catch {
    Write-Host "Erro: não foi possível alterar o Registro do Windows."
    Write-Host "Execute este script como Administrador."
    Write-Host "Detalhes: $($_.Exception.Message)"
    exit 1
}