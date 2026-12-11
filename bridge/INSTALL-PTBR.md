# Thief VIP Bridge — Guia de instalação PT-BR (VIP014-C)

**Versão 1.0 | Conselho dos Guardiões**

[Baixar a edição brasileira](https://github.com/ricviper/Thief-VIP-Bridge/releases/download/v1.0/Thief_VIP_Bridge_PTBR-CDG.zip)

A preparação é feita uma vez para utilizar traduções compatíveis de Fan Missions pelo menu nativo do Thief Remastered. A ponte reconhece a campanha selecionada, verifica a tradução habilitada e atribui prioridade aos seus recursos. Não converte traduções antigas automaticamente.

> **Atenção — compatibilidade de prefixos (11/12/2026):** a VIP Bridge v1.0 brasileira reconhece PTBR-CDG_ como padrão e CDG_PTBR_ como alternativa legada. PT_ ainda não é reconhecido. Se recebeu um KPF compatível com PT_, feche o jogo, renomeie apenas o prefixo para PTBR-CDG_ e preserve o identificador e a extensão .kpf. Não descompacte nem mantenha duplicatas.

## 1. Preparação

Feche o jogo. Na Steam, clique com o botão direito em Thief Remastered > Gerenciar > Explorar arquivos locais. Essa é a pasta que contém base.kpf.

Faça backup dos arquivos existentes em local/menu e das configurações do jogo. Se houver outros mods que alterem os mesmos arquivos, verifique a compatibilidade antes de prosseguir. Instale somente uma edição da ponte por vez. O pacote é de instalação manual, não um instalador automático.

## 2. Copie os arquivos da ponte

Extraia o ZIP da edição brasileira e copie a pasta local fornecida para a pasta do jogo, preservando os caminhos:

```text
local/menu/lua/modscript.lua
local/menu/lua/cdg_bridge.lua
```

Não misture arquivos Lua de versões ou idiomas diferentes. Não sobrescreva arquivos de outros mods sem backup e avaliação de conflitos.

## 3. Nenhuma alteração manual do RML

Na edição brasileira v1.0 (VIP014-C), a instalação mínima foi confirmada em 11/12/2026 no Windows/Steam, com The Black Parade e Endless Rain do Workshop. Extraia a pasta local fornecida e mantenha os dois Lua juntos. Não extraia, crie ou edite dialog_campaigns.rml; não altere base.kpf nem cam_mod.ini manualmente. O modscript.lua consulta os mods habilitados dinamicamente.

Um crash inicial não teve causa esclarecida; a sessão seguinte e uma repetição com configurações e saves zerados concluíram a troca entre as duas campanhas com prioridade VIP correta e sem novo crash. GOG, outras edições, FMs avulsas nesta instalação mínima e regressões completas ainda precisam de validação. A instrução antiga de editar o RML pertence ao procedimento experimental anterior.


## 4. Configuração obrigatória: -local

Na biblioteca Steam, abra Propriedades do jogo > Geral > Opções de inicialização e acrescente -local, preservando outras opções necessárias. Mantenha esse parâmetro enquanto utilizar a ponte. Sem ele, os arquivos locais necessários não serão carregados. Confira os marcadores no log para verificar a instalação.

## 5. Instale e ative a tradução

Coloque o KPF de tradução compatível na pasta mods, sem descompactá-lo. No jogo, abra Extras > Mods, habilite a tradução, aplique as alterações e selecione a campanha correspondente. Se ela já estiver carregada, troque de campanha e retorne.

O padrão brasileiro da VIP014-C é PTBR-CDG_, seguido do ID exato do Workshop ou do nome do arquivo da FM avulsa sem extensão, substituindo pontos intermediários por underscores.

| Campanha | Tradução |
| --- | --- |
| The Black Parade (Workshop) | `PTBR-CDG_3850240513.kpf` |
| Endless Rain (Workshop) | `PTBR-CDG_3849793366.kpf` |
| `fms/endless_rain_1.01.zip` | `PTBR-CDG_endless_rain_1_01.kpf` |
| `fms/1MIL_Alcazar_v1.kpf` | `PTBR-CDG_1MIL_Alcazar_v1.kpf` |

Os exemplos ilustram nomenclatura, não disponibilidade de traduções. O código também aceita o prefixo antigo CDG_PTBR_ como alternativa, preferindo PTBR-CDG_ quando ambos correspondem à campanha e estão habilitados. Evite habilitar duplicatas. Nomes de FMs avulsas atualmente aceitam caracteres ASCII alfanuméricos, underscore, hífen e ponto; a normalização pode gerar colisões. Traduções de outras equipes precisam ser compatíveis com os recursos do Remastered e seguir o mesmo padrão.

## 6. Confira a instalação

No Windows, procure kexengine.log na pasta de dados do jogo (normalmente Saved Games/Nightdive Studios/Thief Remastered). Confira os marcadores [CDG VIP 014C START] e [CDG VIP 014C MENU]. O campo TARGET deve começar pelo caminho virtual do KPF correspondente quando a tradução estiver habilitada.

Exemplo esperado para The Black Parade:
```text
TARGET=kpf:/mods/PTBR-CDG_3850240513+./res+kpf:/ubermod
```

Verifique também os livros, objetivos, mapas e legendas dentro da campanha. Se não funcionar, confira -local, os dois arquivos Lua, a nomenclatura do KPF, o estado do mod e o recarregamento da campanha.

## 7. Desinstalação

Feche o jogo. Restaure os arquivos e configurações do backup. Se não havia arquivos anteriores nos caminhos instalados, remova somente os arquivos adicionados pela ponte. Remova -local apenas se tiver sido acrescentado exclusivamente para ela. Restaure a prioridade anterior se necessário. Não apague toda a pasta local nem arquivos de outros mods.

## Estado dos testes

A VIP014-B foi testada no Windows com MCM presente, no Remastered 1.1.7314/Kex 4.9. A VIP014-C foi aprovada pelo mantenedor em ambiente limpo, sem MCM, e também em conjunto com MCM. A versão GOG, outros idiomas e regressões completas permanecem pendentes.

O protótipo pressupõe uber_mod_path padrão (./res+kpf:/ubermod) e não preserva caminhos personalizados de prioridade. Outros mods habilitados podem continuar contribuindo recursos pelos caminhos normais. Não há garantia de compatibilidade com futuras atualizações do jogo. Não são redistribuídos arquivos proprietários, campanhas ou traduções neste pacote.

**Bom saque, Taffer!**
