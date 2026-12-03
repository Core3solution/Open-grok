# CORE 3 Agents Local

## O que é

Aplicativo local para prospecção e apoio comercial. Roda inteiro no seu Mac, em `http://127.0.0.1:8765/`, com um modelo de linguagem local pelo Ollama. Os dados ficam em `var/` no próprio projeto.

O contato por WhatsApp tem dois modos. **Manual** (padrão, sempre disponível): o app abre o link `wa.me`, você envia e cola as respostas. **Direto** (opcional): o app envia a mensagem pelo WhatsApp, só depois de você aprovar aquela mensagem e clicar em "Enviar pelo WhatsApp", e as respostas chegam sozinhas. O modo direto usa o OpenWA, uma ponte **não oficial** com o WhatsApp Web; veja o risco em [Limites do fluxo comercial](#limites-do-fluxo-comercial).

## Requisitos medidos

- Mac com Apple Silicon (arm64) e 8 GB de memória unificada (medido e dimensionado para esse limite).
- Modelo principal: Qwen3-4B-Instruct-2507 (`qwen3:4b-instruct`, Q4_K_M, cerca de 3,8 GB carregado).
- Custo de software zero: todas as ferramentas usadas são livres e sem assinatura.
- Custos reais: hardware já existente, energia durante inferência e auditorias, internet para pesquisas, auditorias e downloads, e tempo humano para envio e aprovação.

## Instalação e uso

Tudo roda dentro do projeto, sem `sudo` e sem alterar configurações globais.

```bash
scripts/instalar.sh                      # baixa uv, Node, Ollama e modelos (SHA-256 verificado)
scripts/instalar.sh --com-analise-profunda  # também baixa o modelo de análise profunda
scripts/iniciar.sh                       # inicia Ollama (se preciso) e a aplicação; abre o navegador
scripts/iniciar.sh --sem-navegador       # inicia sem abrir o navegador
scripts/parar.sh                         # encerra somente os processos iniciados pelo projeto
scripts/backup.sh                        # cria backup em var/backups/
scripts/restaurar.sh <arquivo.tar.gz>    # restaura um backup (recusa se a aplicação estiver rodando)
```

### WhatsApp direto (opcional)

O modo manual não precisa de nada além do que está acima. Para o modo direto:

```bash
scripts/instalar-whatsapp.sh             # baixa e compila o OpenWA (commit fixado) em .tools/vendor/OpenWA
```

Depois, no app: Ferramentas, cartão "WhatsApp direto", ligar o serviço e conectar. Leia o QR com o WhatsApp do **número dedicado** (Aparelhos conectados). Também dá para ligar e desligar pela linha de comando; o QR só aparece na tela do app:

```bash
core3 whatsapp status       # instalado, serviço, sessão, número e envios de hoje
core3 whatsapp ligar        # liga o serviço auxiliar
core3 whatsapp conectar     # cria a sessão; leia o QR na tela Ferramentas
core3 whatsapp desconectar  # desvincula o aparelho
core3 whatsapp parar        # desliga o serviço auxiliar
```

Sem a instalação, ou com a sessão desconectada, o app continua no modo manual.

No Finder, dê dois cliques em `CORE3 Agents.command` para iniciar.

Configuração opcional: copie as variáveis de `.env.example` para o shell (`scripts/iniciar.sh` lê do `.env` só as linhas `CORE3_*=`, sem executar nada).

## Limites do fluxo comercial

O sistema prepara as mensagens; a pessoa decide sobre cada uma. Há dois modos:

- **Manual (padrão, sempre disponível):** o app abre o `wa.me`, a pessoa envia e cola as respostas.
- **Direto (opcional, depois de `scripts/instalar-whatsapp.sh` e do pareamento por QR em Ferramentas, WhatsApp direto):** o app envia a mensagem, mas só depois de a pessoa aprovar aquela mensagem e clicar em "Enviar pelo WhatsApp". As respostas chegam automaticamente. Limite de 10 mensagens por dia (padrão, teto de 20) e pausa mínima entre envios.

Nos dois modos: os agentes nunca enviam nada por conta própria nem respondem a um contato sozinhos; é uma mensagem de primeiro contato por empresa; a lista de supressão e os pedidos de remoção são respeitados; "enviada", "entregue" e "lida" só aparecem com evidência (no manual, a sua confirmação; no direto, os avisos do próprio WhatsApp).

**Risco do modo direto:** não é a API oficial do WhatsApp. O número pode ser restringido ou banido, principalmente ao escrever para pessoas que nunca escreveram antes. Use um número dedicado. A primeira mensagem para um contato novo às vezes não chega.

## Documentação

- [Viabilidade e medições](docs/01-viabilidade.md)
- [Projeto geral](docs/02-projeto-geral.md)
- [Linha de comando `core3`](docs/cli.md)
- [Limitações da auditoria](docs/limitacoes-auditoria.md)
- [Relatório de testes (aceitação A–O, jornada, MazyOS, modelo)](docs/relatorio-testes.md)
- [Plano v3 de confiabilidade](docs/04-plano-v3-confiabilidade.md) e [achados das revisões](docs/06-achados-v3.md)
- [Análise do OpenWA para o WhatsApp](docs/05-analise-openwa-whatsapp.md)
- [Plano v4: WhatsApp direto, layout e revisões](docs/07-plano-v4-whatsapp-layout.md)
- [OpenWA: notas técnicas da integração](docs/08-openwa-notas-tecnicas.md)
- [API local](docs/api.md)
- [Avisos de terceiros e licenças](THIRD_PARTY_NOTICES.md)

## Limitações

Leia antes de usar. Nada aqui é um defeito escondido: são limites conhecidos, medidos ou assumidos.

### Fluxo comercial

- **WhatsApp: dois modos.** No manual (padrão), o app prepara a mensagem e abre o link `wa.me`; você envia à mão e cola as respostas. No direto (opcional), o app envia só depois de você aprovar aquela mensagem e clicar em "Enviar pelo WhatsApp", dentro do limite diário (10 por padrão, teto de 20); as respostas chegam sozinhas. **O modo direto não usa a API oficial:** o número pode ser restringido ou banido, principalmente com quem nunca escreveu primeiro, e a primeira mensagem a um contato novo às vezes não chega. Use um número dedicado. Telefone público **não é opt-in**: o primeiro contato depende de uma decisão humana, que fica registrada.
- **"Quinta às 15h, combinado?" é bloqueado.** A política trata a pergunta de confirmação como afirmação de horário (prazo/agenda não aprovados). Foi uma escolha consciente: "Quinta às 15h funciona para você?" passa.

### Modelo local

- **O modelo erra na escolha de ferramentas.** Ele acerta 88% (53/60 na avaliação fixa) e às vezes tenta ferramentas que ninguém pediu. Nesse caso o código recusa, e o recuso aparece no chat.
- **O portão de intenção funciona por palavras-chave.** Ferramenta com efeito externo só roda se a sua mensagem atual pede a ação ("verifique", "rode o funil", "muda o telefone", "busque padarias em Campinas"…). Quando o pedido vem com outras palavras, o agente não executa e a resposta termina com uma linha escrita pelo código, dizendo exatamente qual ação e com quais dados: «Responda "sim" para eu executar exatamente essa ação». Um "sim", "pode" ou "ok" na mensagem seguinte executa só essa ação, uma vez. Pergunta nunca conta como confirmação.
- **Invenções sutis podem passar.** Casos reais da avaliação: "não possui canais digitais" para uma empresa que tinha site, e "avaliação de 40" lido de "40 avaliações". As checagens de mercado/tendência e de citação são listas e heurísticas. A de citação exige pelo menos uma palavra em comum com a fonte. Elas não garantem zero invenção. Revise antes de enviar.
- **A busca de documentos melhorou para perguntas genéricas.** Ela agora ignora palavras vazias, casa prefixos, dá mais peso ao título e, para os agentes, volta aos documentos de contexto e de ofertas quando não acha nada. Continua sendo busca por palavras, sem sinônimos.

### Desempenho no Mac de 8 GB

- Com o Mac livre, um turno de chat leva de 15 a 40 s. O modelo é aquecido ao iniciar e fica 10 min na memória depois do último uso (`CORE3_OLLAMA_KEEP_ALIVE`). Com o Mac ocupado (pouca memória livre, swap alto) o mesmo turno chega a 100–150 s.
- Um funil completo (coleta de ~15 empresas, auditorias e propostas) leva vários minutos. Acompanhe na tela Trabalhos ou com `core3 campanha rodar <id> --acompanhar`.
- **Rode o VS Code instalado em Aplicativos, não direto da imagem de disco (.dmg).** Rodando do .dmg, o processo `diskimagesiod` do macOS ficou dias a mais de 400% de CPU e deixou tudo lento.
- O swap chegou a 6,7 GB numa execução longa. Faça **uma coisa por vez**: não rode o funil, o chat e uma auditoria ao mesmo tempo, nem use outros programas pesados junto.

### Rede e segurança

- **DNS rebinding.** Sobra uma janela pequena entre a checagem do endereço e a conexão. Os detalhes e o impacto estão em [docs/limitacoes-auditoria.md](docs/limitacoes-auditoria.md). A correção completa é um firewall de saída no sistema, fora do app.
- **Serviço do WhatsApp direto.** O OpenWA escuta só em `127.0.0.1:8767`; sua única saída de rede é o próprio WhatsApp (sem telemetria nem verificação de atualização). A chave da API e o segredo do webhook ficam em `var/whatsapp/` com permissão 600, nunca no repositório nem nos logs. O webhook de respostas só aceita avisos assinados vindos do OpenWA local.
- **Uso por um só usuário.** O app escuta só em `127.0.0.1:8765`. Mesmo assim, qualquer processo local que alcance esse endereço consegue obter o cookie de sessão. Não rode o app numa conta compartilhada nem junto de programas em que você não confia.

### Coleta e pesquisa

- **MazyOS/Google sem garantia.** A coleta pelo Google Maps funcionou nos testes, mas pode ser bloqueada ou mudar a qualquer momento. A geografia (bairro/cidade) dos resultados sempre precisa de verificação manual. A licença do fork do MazyOS ainda precisa de revisão antes de qualquer distribuição. Se o MazyOS não funcionar, use CSV.
- **SearXNG não vem instalado.** Sem ele, a etapa de pesquisa roda em modo "pesquisa limitada", só com o site e os dados fornecidos. O aviso aparece na interface e no relatório.

### Operação

- **Recomeçar conversa.** O botão no chat (ou `core3 chat recomecar <sessão>`) arquiva as mensagens e começa do zero; o histórico continua no relatório. É recusado enquanto houver turno em andamento ou aguardando autorização.
- **Restaurar backup antigo.** A restauração aplica as migrações que faltam antes de religar a fila. Se a migração falhar, a fila fica parada e o app pede para reiniciar.
- **Coleta que falha não vira campanha vazia.** Se o MazyOS não responder e a campanha não tiver outra fonte, o funil falha com a causa e pode ser repetido; uma coleta cancelada por você não é refeita sozinha.

- **`.env`:** `scripts/iniciar.sh` carrega só as linhas `CORE3_*=` (sem executar nada); o servidor em si não lê o arquivo, então fora do script exporte as variáveis no shell.
- **Os checkpoints das conversas crescem com o uso** (~170 KB por conversa). Faça backup (`scripts/backup.sh`) e depois `core3 conversas limpar --dias 30` (use `--simular` para ver antes). Conversas com trabalho na fila, em execução ou aguardando autorização nunca são removidas.
- **A interface só tem tema escuro.**

### Custos

- **Software: zero.** Todas as ferramentas são livres e sem assinatura (inclusive o OpenWA, opcional). **Nenhuma API paga** é usada: o modelo roda no próprio Mac pelo Ollama. No modo direto, o risco não é dinheiro, é o seu número de WhatsApp (restrição ou banimento).
- **O que custa de verdade:** o hardware (um Mac que você já tem), a energia gasta durante a inferência e as auditorias, a internet (pesquisas, auditorias, verificação de prévias e downloads dos modelos) e o tempo de quem aprova e envia as mensagens.
