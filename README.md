# 🦠 Body Invaders

Jogo arcade estilo *Space Invaders* desenvolvido na **Godot Engine 4.7**, onde o jogador defende o organismo contra ondas de invasores microscópicos (Amebas, Bactérias e Vírus).

---

### Executando o Projeto
1. Clone este repositório ou baixe os arquivos do projeto.
2. Abra a Godot Engine, clique em **Importar** e selecione o arquivo `project.godot`.
3. Execute o projeto pressionando **`F5`** (a cena principal `main.tscn` iniciará automaticamente).

### Controles
* **Mover:** Setas direcionais (`←` / `→`) 
* **Atirar:** `Space`
* **Pausar:** `Esc` (ação `sair`)

---
s
## 🧬 Conteúdo do Jogo

* **5 Níveis Progressivos:** Cada fase conta com múltiplas ondas e formações estratégicas de inimigos.
* **Tipos de Inimigos:**
  * **Amebas**
  * **Bactérias**
  * **Vírus**
  * **Inimigo Bônus:** Aparece periodicamente no topo da tela garantindo pontuação extra.
* **Barreiras Defensivas:** Escudos posicionados para proteger o jogador contra os disparos inimigos.

---

## 🛠️ Estrutura do Projeto

* `niveis/` — Cenas das fases (`nivel1.tscn` até `nivel5.tscn`) e lógica base (`nivel.gd`).
* `entidades/` — Scripts e cenas do jogador, inimigos, projéteis, barreiras e layouts de ondas (`.tres`).
* `global/` — Gerenciamento de pontuação, recordes e controlador de áudio.

---

## 👥 Equipe de Desenvolvimento

* **Karlos Danyel (`Danyel-S2`)** — criação da Fisica e movimentação do jogador, implementação de layouts,Barreiras/escudos, balanceamento dos níveis 2 a 5 e documentação.
* **Ryan José Aragão Costa** - Decisões criativas em geral, desenvolvimento dos layouts das fases, balanceamento dos inimigos e escrita do GDD.
* **Thiago Pereira Guimarães** - Responsável pela criação de músicas e efeitos sonoros (SFX) originais. Com o objetivo de reforçar a atmosfera, ambientação, o feedback das ações e a narrativa do jogo.
* **Vitor** - Criação das classes de inimigos, ondas, nível e projéteis, adição de menus e controladores globais, conexão entre menus e gameplay
* **Sophia Arruda Nunes** — Criação de arte do jogo, incluindo player, inimigos, background, UI, logo, textos, animações e entre outros. Elaboração do conceito principal e ideia do jogo.
* **Alexandre Teixeira Leão** - Auxilioi na criação dos inimigos, botões, balas, barreira, os sprites dos powerups (apesar de nao terem sido usados), alem de ter ajudado no processo criativo e de ideias para mecanicas do jogo

