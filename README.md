## 🛸 Funcionalidades por Tela

### Splash Screen
- Animação de fade-in + escala elástica do logo
- `CircularProgressIndicator` com tema
- Navegação automática após 3 segundos para Onboarding

### Onboarding (4 slides)
- `PageView` com 4 temas: Visão Geral, Mineração, Satélites, Missões
- Ícones coloridos por tema com glow effect
- Dots indicator animado
- Botões "AVANÇAR" e "VOLTAR" funcionais
- Botão "PULAR" para ir direto ao app

### Dashboard
- KPIs: missões ativas, agendadas, satélites em alerta, críticos
- Lista de missões em progresso
- Lista de satélites que precisam de atenção

### Missões
- `ListView.builder` com 6+ missões mock
- Filtro por status (chips animados)
- FAB "AGENDAR MISSÃO" adiciona nova missão com `setState`
- Tap no card abre `BottomSheet` com detalhes completos

### Asteroides
- `ListView.builder` com 5 asteroides
- Ordenação por valor estimado / distância / tamanho
- Botão de targetar/destargetar altera cor e estado do card
- Composição mineral detalhada por asteroide

### Satélites
- Cards com barras de progresso de bateria e combustível
- Cores dinâmicas baseadas em saúde (verde/amarelo/vermelho)
- Botão "DESPACHAR EQUIPE DE MANUTENÇÃO" restaura estado e muda saúde para Nominal

## 🗺️ Fluxo do Aplicativo (User Flow)

A navegação da OrbitX foi desenhada para ser fluida e intuitiva, guiando o usuário desde a introdução aos conceitos da plataforma até o controle total das operações orbitais através de uma *Bottom Navigation Bar*.

### 1. Inicialização e Onboarding
Ao abrir o app, após a animação inicial, o usuário é apresentado ao **Onboarding**. São 4 telas deslizantes que explicam o propósito da OrbitX: visão geral, mineração de asteroides, manutenção de satélites e missões integradas. O usuário pode avançar passo a passo para entender as funcionalidades ou usar o botão "PULAR" para ir direto ao sistema.

<img width="1282" height="870" alt="Screenshot 2026-06-08 212922" src="https://github.com/user-attachments/assets/aa546df9-2715-4440-8e94-44d13b642827" />
<img width="1289" height="858" alt="Screenshot 2026-06-08 213049" src="https://github.com/user-attachments/assets/bb698441-c23d-4442-83e8-9c8aed8faff8" />




### 2. Visão Geral (Centro de Controle)
Ao finalizar o onboarding, o usuário acessa a aba **Dashboard**. Esta é a tela principal, que fornece um panorama imediato da operação: KPIs com quantidade de missões ativas e agendadas, além de contadores de satélites em alerta ou estado crítico. Logo abaixo, listas resumidas destacam as operações em andamento e os satélites que exigem atenção imediata.

<img width="1885" height="765" alt="Screenshot 2026-06-08 213110" src="https://github.com/user-attachments/assets/00a1ec49-c682-4a7d-a74c-ac65798187db" />
<img width="1903" height="682" alt="Screenshot 2026-06-08 213119" src="https://github.com/user-attachments/assets/32974b9b-e797-4cd6-84ca-665b1f7c3411" />



### 3. Gestão de Missões
Acessando a aba **Missões** pelo menu inferior, o usuário encontra o histórico e o planejamento das operações. É possível filtrar as missões por status (Todas, Agendadas, Em Progresso, Concluídas, Abortadas) utilizando os *chips* no topo. A tela exibe detalhes como tripulação, duração, local e valor estimado. O botão flutuante "AGENDAR MISSÃO" permite a inserção de novas operações no fluxo.

<img width="1919" height="898" alt="Screenshot 2026-06-08 213134" src="https://github.com/user-attachments/assets/03396ccf-2fa4-437c-90fa-00bf19e907a4" />


### 4. Exploração de Asteroides
Na aba **Asteroides**, o usuário tem acesso ao catálogo de corpos celestes mapeados. A interface permite ordenar os dados por Valor, Distância ou Tamanho. Cada card fornece informações vitais para a mineração, como diâmetro, distância em Unidades Astronômicas (UA), valor estimado em trilhões e a composição mineral detalhada (Ferro, Níquel, Ouro, etc.). O ícone lateral permite "targetar" o asteroide para futuras operações.

<img width="1914" height="899" alt="Screenshot 2026-06-08 213147" src="https://github.com/user-attachments/assets/dcb5e6b5-98b4-4f2a-954f-96f3d8fd1ee5" />


### 5. Monitoramento de Satélites
Por fim, na aba **Satélites**, o usuário realiza a telemetria da frota. O painel superior resume a saúde geral (Nominal, Alerta, Crítico). Cada satélite possui barras de progresso que indicam os níveis de Bateria e Combustível. Se um satélite entra em estado de Alerta ou Crítico (com a interface mudando de cor para refletir a urgência), o operador pode utilizar o botão "DESPACHAR EQUIPE DE MANUTENÇÃO" para estabilizar a unidade e retornar seu status para Nominal.
<img width="1904" height="900" alt="Screenshot 2026-06-08 213305" src="https://github.com/user-attachments/assets/24981f09-c377-4c23-8067-03e5d7145911" />



