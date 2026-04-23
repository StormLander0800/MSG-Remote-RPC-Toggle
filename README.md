# MSG Remote RPC Toggle

<p align="center">
  <img alt="Versão" src="https://img.shields.io/badge/vers%C3%A3o-1.1-blue">
  <img alt="Plataforma" src="https://img.shields.io/badge/plataforma-Windows-0078D6">
  <img alt="Linguagem" src="https://img.shields.io/badge/linguagem-VBScript-5C2D91">
  <img alt="Status" src="https://img.shields.io/badge/status-est%C3%A1vel-brightgreen">
  <img alt="Licença" src="https://img.shields.io/badge/licen%C3%A7a-MIT-black">
</p>

## Visão geral

Projeto simples e direto para **habilitar** ou **desabilitar** a chave de Registro `AllowRemoteRPC`, usada em cenários de administração do utilitário **MSG** no Windows para recebimento de mensagens remotas.

Este pacote foi organizado em padrão **GitHub premium**, com estrutura clara, documentação profissional e foco em uso interno, laboratório ou apoio operacional de TI.

---

## Features

- Habilita o recebimento remoto via `MSG`
- Desabilita o recebimento remoto via `MSG`
- Mensagens de retorno claras para o operador
- Estrutura leve, portátil e fácil de distribuir
- Documentação pronta para GitHub

---

## Estrutura do projeto

```text
msg-remote-rpc-ptbr/
├── assets/
│   └── screenshot-placeholder.txt
├── docs/
│   └── analise-tecnica.md
├── scripts/
│   ├── habilitar-msg-remoto.vbs
│   └── desabilitar-msg-remoto.vbs
├── .gitignore
├── CHANGELOG.md
├── LICENSE
├── README.md
└── VERSIONLOG.md
```

---

## Como usar

### 1. Executar como Administrador

Clique com o botão direito no script desejado e execute com privilégios administrativos.

### 2. Scripts disponíveis

- `scripts/habilitar-msg-remoto.vbs`
- `scripts/desabilitar-msg-remoto.vbs`
- `scripts/habilitar-msg-remoto.ps1`
- `scripts/desabilitar-msg-remoto.ps1`

### 3. Chave alterada

```registry
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server\AllowRemoteRPC
```

Valores utilizados:

- `1` = habilitado
- `0` = desabilitado

---

## Screenshots

No momento, o projeto inclui um placeholder para screenshots em `assets/`.

Sugestões de imagens para futura publicação:

- Execução do script via prompt
- Confirmação da chave no Editor do Registro
- Teste operacional do `msg.exe`

---

## Roadmap

- [x] Traduzir scripts para português
- [x] Organizar pacote padrão GitHub
- [x] Incluir documentação técnica
- [x] Adicionar versão PowerShell equivalente
- [ ] Criar modo com validação pós-escrita no Registro
- [ ] Adicionar log local em arquivo `.txt`

---

## Known Issues

- O script depende de privilégios administrativos
- `On Error Resume Next` simplifica a execução, mas reduz granularidade do tratamento de erros
- O comportamento do `MSG` pode variar conforme políticas locais, firewall e serviços do Windows
- A alteração da chave não garante, sozinha, o funcionamento completo em todos os ambientes

---

## Boas práticas recomendadas

- Testar primeiro em máquina de homologação
- Criar ponto de restauração antes de alterações em Registro
- Validar GPOs e regras de firewall, caso o `MSG` ainda não funcione
- Manter documentação de rollback para uso em ambiente corporativo

---

## Autor

**Washington Meireles**  
LinkedIn: `linkedin.com/in/washington-meireles/`

---

## Licença

Este projeto está licenciado sob a **MIT License**.
