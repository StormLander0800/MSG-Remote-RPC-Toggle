' desabilitar-msg-remoto.vbs
' Desabilita o recebimento de mensagens remotas via utilitário MSG no Windows
' Versão: 1.1
' Autor: Washington Meireles
' LinkedIn: linkedin.com/in/washington-meireles/
' ------------------------------------------------------------

Option Explicit

Dim objShell
Dim chaveRegistro
Dim valorRegistro
Dim tipoRegistro

On Error Resume Next

chaveRegistro = "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server\AllowRemoteRPC"
valorRegistro = 0
tipoRegistro = "REG_DWORD"

Set objShell = CreateObject("WScript.Shell")
objShell.RegWrite chaveRegistro, valorRegistro, tipoRegistro

If Err.Number = 0 Then
    WScript.Echo "Sucesso: o recebimento de mensagens remotas foi desabilitado."
Else
    WScript.Echo "Erro: não foi possível alterar o Registro do Windows."
    WScript.Echo "Execute este script como Administrador."
    WScript.Echo "Detalhes: " & Err.Description
End If

Set objShell = Nothing
