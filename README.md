# 🇧🇷 Tradução PT-BR — The Quintessential Quintuplets: Five Memories Spent With You

Tradução completa em **Português do Brasil (PT-BR)** para a visual novel **The Quintessential Quintuplets: Five Memories Spent With You** (*Eiga Gotoubun no Hanayome: Kimi to Sugoshita Itsutsu no Omoide*).

Compatível com **Steam Oficial** e **SteamRIP (Tenoke)**.

---

## ✨ O que está traduzido?

- **Todos os diálogos do jogo:** 346 arquivos de roteiro (~21.548 falas), com revisão de concordância de gênero por personagem (1ª, 2ª e 3ª pessoa) e adaptação para *"quíntuplas"*.
- **Todas as perguntas e escolhas:** 136 perguntas exibidas na caixa de diálogo (`selectInfo`) + 511 opções únicas de escolha (`selects`).
- **Nomes de personagens:** 47 nomes e papéis secundários traduzidos/padronizados.
- **Menus gráficos em português** (renderizados com a fonte oficial do jogo `TT_Humming-D.ttf`):
  - **Selecionar Modo** (`INICIAR`, `CONTINUAR`, `CARREG. RÁPIDO`, `OPÇÕES`, `GALERIA DE CG`, `GALERIA DE CENAS`, `GALERIA DE VÍDEOS`, `GALERIA DE SOM`, `MANUAL` e descrições)
  - **Opções** (`OPÇÕES`, `CONFIG. DE JOGO`, `CONFIG. DE SOM`, `CONFIG. DE VOZ`, `IDIOMA: Português (BR)`, etc.)
  - **Salvar / Carregar** (`SALVAR`, `CARREGAR`, `CARREG. RÁPIDO`, `Nº do Save`, `Data`, `Hora`, `Página`, finais completos)
  - **Menu do Sistema** (`Menu do Sistema`, botões e descrições das rotas)
  - **Caixas de confirmação** (`SIM`, `NÃO`, `OK`)
- **Sistema e legendas:** Avisos de salvamento/sistema e legendas dos 14 vídeos de turismo de Okinawa (`oki01` a `oki14`).

---

## 📥 Como Baixar

1. Clique no botão verde **`<> Code`** no topo desta página e depois em **`Download ZIP`** (ou baixe pela aba **Releases**, se disponível).
2. Extraia o arquivo `.zip` em qualquer pasta do seu computador.
   > ⚠️ **Importante:** mantenha a pasta `windata` junto do arquivo `Instalar_Traducao_PTBR.bat`.

---

## 🪟 Tutorial de Instalação (1 Clique — Windows)

1. Na pasta extraída, dê **dois cliques** em:
   ```text
   Instalar_Traducao_PTBR.bat
   ```
2. **Detecção automática:**
   - Se você usa **Steam Oficial**, o instalador procura o jogo automaticamente em todas as suas bibliotecas da Steam (inclusive outros discos como `D:\`, `E:\`).
   - Se você usa **SteamRIP**, o instalador também procura em `Downloads` e na pasta pai.
   - Se não encontrar sozinho, abrirá uma **janela do Windows** para você apenas selecionar a pasta principal do jogo (a pasta onde fica o `.exe` e a subpasta `windata`).
3. O instalador fará um **backup automático** dos seus arquivos originais na pasta `winbackup_ptbr` dentro do jogo e copiará os 6 arquivos traduzidos para `windata\`.
4. **Abra o jogo** e, nas opções de idioma, certifique-se de que está selecionado **`English`**.

> 💡 **Por que selecionar "English"?**  
> O motor do jogo não permite adicionar um novo idioma no menu sem alterar o executável, então a tradução substitui o slot de inglês pelo português.

---

## 🛠️ Instalação Manual (Alternativa)

Se preferir instalar manualmente sem usar o `.bat`:

1. Abra a pasta onde o jogo está instalado (na Steam: clique com o botão direito no jogo → *Gerenciar* → *Explorar arquivos locais*; no SteamRIP: a pasta onde você extraiu o jogo).
2. Faça uma cópia de segurança da pasta `windata` (ou dos 6 arquivos abaixo).
3. Copie os 6 arquivos da pasta `windata` deste repositório para dentro da pasta `windata` do jogo, **substituindo os existentes**:
   - `config_body.bin`
   - `config_info.psb.m`
   - `motion_body.bin`
   - `motion_info.psb.m`
   - `scenario_body.bin`
   - `scenario_info.psb.m`
4. Abra o jogo e selecione o idioma **English**.

---

## ↩️ Como Desinstalar / Restaurar o Jogo Original

- **Pelo desinstalador:** dê dois cliques em `Desinstalar_Traducao_PTBR.bat` — ele restaura automaticamente os arquivos salvos na pasta `winbackup_ptbr`.
- **Pela Steam:** clique com o botão direito no jogo → *Propriedades* → *Arquivos Instalados* → *Verificar integridade dos arquivos*.

---

## ❓ Perguntas Frequentes (FAQ)

- **Funciona na versão original da Steam e no SteamRIP?**  
  Sim, os arquivos de `windata/` são compatíveis com ambas as versões.
- **Preciso baixar os 5 GB de imagens e áudios do jogo?**  
  Não. Este pacote contém apenas os 6 arquivos modificados (~74 MB no total).
- **Meus saves antigos continuam funcionando?**  
  Sim, o formato dos saves não é alterado.
- **Posso usar acentos e `ç` normalmente?**  
  Sim, a fonte oficial do jogo (`TT_Humming-D.ttf`) possui suporte completo a toda a acentuação do português.
