# Thief VIP Bridge v1.1 (VIP014-E) — guia de instalação

[Baixar a v1.1](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v1.1)

## Instalar ou atualizar

1. Feche o jogo. Na Steam, abra **Gerenciar → Explorar arquivos locais**. É a pasta que contém `base.kpf`.
2. Faça backup dos arquivos existentes em `local/menu`. Extraia o ZIP da Ponte e copie a pasta `local` para a pasta do jogo. Os dois scripts em `local/menu/lua/` devem vir do mesmo pacote. Não misture edições nem instale a Ponte junto com outro gerenciador de prioridade, como o VMM.
3. Em **Propriedades → Geral → Opções de inicialização**, acrescente `-local` e mantenha o parâmetro sempre que usar a Ponte.
4. Instale a campanha e copie o KPF correspondente para `mods`, sem descompactá-lo. No jogo, entre em **Extras → Mods**, habilite a tradução, aplique as alterações e carregue a campanha. Se ela já estiver aberta, troque de campanha e volte.

Não é preciso criar ou editar `dialog_campaigns.rml`, `base.kpf` ou `cam_mod.ini` no cenário homologado.

## Nomes das traduções

A Ponte escolhe, entre as cópias habilitadas da mesma campanha, nesta ordem: **`PT_` → `PTBR_` → `PTBR-CDG_`**. O Conselho distribui seus KPFs com `PTBR_` (por exemplo, `PTBR_3850240513.kpf` para The Black Parade e `PTBR_3849793366.kpf` para Endless Rain). Arquivos legados `PTBR-CDG_` continuam funcionando; mantenha só uma cópia habilitada por campanha. O antigo `CDG_PTBR_` da v1.0 não é reconhecido pela v1.1.

Para o Workshop, use o ID exato da campanha. Para FMs avulsas, o código prevê o nome de arquivo da missão sem a extensão, com pontos internos trocados por underscores. Essa modalidade ainda não foi homologada na v1.1.

## Conferir e desinstalar

Nos dados do jogo, procure `kexengine.log` e os marcadores `[CDG VIP 014E START]` / `[CDG VIP 014E MENU]`. Com a tradução ativa, `TARGET` começa pelo caminho do KPF; sem tradução, o caminho volta a `./res+kpf:/ubermod`.

Para remover a Ponte, feche o jogo e restaure o backup ou retire apenas os dois scripts que ela instalou. Remova `-local` somente se nenhum outro mod precisar dele. Não apague a pasta `local` inteira.

**Homologação:** Windows/Steam, com The Black Parade e Endless Rain do Workshop. GOG e FMs avulsas ainda precisam de validação específica. As prévias internacionais não foram atualizadas.
