# Avisos de terceiros e licenças

Lista de componentes de terceiros usados pelo CORE 3 Agents Local, com versão fixada, origem e licença.
Versões Python vêm de `uv.lock`; licenças das dependências Python vêm dos metadados instalados em `.venv`.

## Runtime (distribuído com o projeto)

| componente | versão/commit | origem | licença | finalidade |
|---|---|---|---|---|
| fastapi | 0.162.4 | PyPI | MIT | API HTTP local |
| uvicorn | 0.54.0 | PyPI | BSD-3-Clause | servidor ASGI em 127.0.0.1 |
| pydantic | 2.14.3 | PyPI | MIT | validação de dados |
| langgraph | 1.2.20 | PyPI | MIT | orquestração dos agentes |
| langgraph-checkpoint-sqlite | 3.1.3 | PyPI | MIT | checkpoints dos agentes em SQLite |
| httpx | 0.28.1 | PyPI | BSD-3-Clause | cliente HTTP (Ollama, MazyOS) |
| playwright (Python) | 1.65.0 | PyPI | Apache-2.0 | auditoria de páginas e controle do Chromium |
| python-multipart | 0.0.33 | PyPI | Apache-2.0 | upload de arquivos na API |
| Ollama | 0.40.17 | github.com/ollama/ollama | MIT | execução local do modelo de linguagem |
| Qwen3-4B-Instruct-2507 (`qwen3:4b-instruct`, Q4_K_M) | Q4_K_M | ollama.com/library/qwen3 (Qwen/Alibaba) | Apache-2.0 | modelo principal de conversa e redação |
| Qwen3-4B-Thinking-2507 (`qwen3:4b`, Q4_K_M) | Q4_K_M | ollama.com/library/qwen3 (Qwen/Alibaba) | Apache-2.0 | análise aprofundada opcional |
| Chromium headless shell | via Playwright 1.65.0 | Microsoft Playwright | licença BSD-style do Chromium | auditoria de páginas (desktop/mobile) |
| SQLite | versão da biblioteca do sistema/Python | sqlite.org | domínio público | banco local de dados |
| MazyOS (fork `vagnermazzeo/mazyos-scraper`) | commit `3babc7bfd12600db5f272d236e0eff461beae551` | github.com/vagnermazzeo/mazyos-scraper | MIT (arquivo `LICENSE`: Copyright 2023 Georgios Komninos; upstream `gosom/google-maps-scraper`) | coleta de estabelecimentos, executada como processo separado via adaptador HTTP; nenhum código copiado |

**MazyOS, contribuições do fork:** as contribuições de Vagner Mazzeo (92 arquivos, 5 contribuições) não têm declaração de licença própria. Status: **pendente de revisão**. O adaptador só se comunica com o binário pela API HTTP local.

## WhatsApp direto (opcional, instalado sob demanda)

Instalado por `scripts/instalar-whatsapp.sh` em `.tools/vendor/OpenWA`; **não é redistribuído neste repositório**. Ponte não oficial com o WhatsApp Web: há risco de restrição ou banimento do número.

| componente | versão/commit | origem | licença | finalidade |
|---|---|---|---|---|
| OpenWA | v0.32.1, commit `9c2d6581c864799ab21d1d36f2e86f4f5704ed38` | github.com/rmyndharis/OpenWA | MIT | serviço local (127.0.0.1:8767) que envia e recebe mensagens do WhatsApp |
| Baileys (`@whiskeysockets/baileys`) | 7.0.0-rc14 (a do OpenWA no commit fixado) | github.com/WhiskeySockets/Baileys (npm) | MIT | motor do OpenWA (WhatsApp Web sem navegador) |

## Build (não distribuído ao usuário final)

| componente | versão/commit | origem | licença | finalidade |
|---|---|---|---|---|
| Node.js | 24.22.3 LTS | nodejs.org | MIT | compilação do frontend (`npm run build`) |
| uv | 0.13.8 | github.com/astral-sh/uv | MIT/Apache-2.0 | gerenciador de Python e dependências |
| Python | 3.12.x (via uv) | python-build-standalone | PSF | interpretador do backend |

## Opcional (não instalado)

| componente | versão/commit | origem | licença | finalidade |
|---|---|---|---|---|
| SearXNG | não fixado | github.com/searxng/searxng | AGPL-3.0 | busca web opcional; instalação separada, fora do escopo desta entrega |

## Desenvolvimento (não distribuído)

| componente | versão/commit | origem | licença | finalidade |
|---|---|---|---|---|
| obra/superpowers | v7.0.2 (somente skills) | github.com/obra/superpowers | MIT | fluxo de desenvolvimento assistido |
| affaan-m/ECC | v2.2.3 | github.com/affaan-m/ECC | MIT | agentes e regras de desenvolvimento |

## Frontend (npm)

Dependências diretas de `frontend/package.json` (versões exatas fixadas em `frontend/package-lock.json`, com data de corte
`before=2026-11-11` em `frontend/.npmrc`). Só as de **execução** entram no bundle `frontend/dist`; as de **build** rodam apenas
ao compilar. Sem CDN, fontes externas, analytics ou requisições externas em tempo de execução. Os componentes de interface no
estilo shadcn/ui (`frontend/src/components/ui/`) foram escritos à mão neste repositório sobre Radix UI.

| componente | versão | origem | licença | uso |
|---|---|---|---|---|
| react | 19.3.1 | npm | MIT | execução |
| react-dom | 19.3.1 | npm | MIT | execução |
| react-markdown | 10.1.0 | npm | MIT | execução (Markdown do assistente, sem HTML bruto) |
| rehype-sanitize | 6.0.0 | npm | MIT | execução (sanitização do Markdown) |
| @radix-ui/react-dialog | 1.3.1 | npm | MIT | execução (diálogos acessíveis) |
| @radix-ui/react-tabs | 1.2.1 | npm | MIT | execução (abas) |
| @radix-ui/react-slot | 1.5.0 | npm | MIT | execução (`asChild` dos botões) |
| class-variance-authority | 0.7.1 | npm | Apache-2.0 | execução (variantes de estilo) |
| clsx | 2.1.1 | npm | MIT | execução |
| tailwind-merge | 3.7.0 | npm | MIT | execução |
| vite | 8.3.7 | npm | MIT | build |
| @vitejs/plugin-react | 6.3.0 | npm | MIT | build |
| tailwindcss | 4.3.5 | npm | MIT | build |
| @tailwindcss/vite | 4.3.5 | npm | MIT | build |
| typescript | 5.9.3 | npm | Apache-2.0 | build (`tsc --noEmit`) |
| @types/react | 19.3.0 | npm | MIT | build |
| @types/react-dom | 19.3.0 | npm | MIT | build |

Transitivas (197 pacotes no lock): MIT na maioria; também ISC, 0BSD, BSD-3-Clause, Apache-2.0 e MPL-2.0
(`lightningcss`, usado só no build pelo Tailwind; não é distribuído no bundle).
