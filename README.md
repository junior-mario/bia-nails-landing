# Bia Nails — landing para EasyPanel (tema branco, pós-P0 da auditoria UI×UX, atualizado 07/12/2026)

## Arquivos
- `index.html` — página completa em tema branco/claro, mesma landing pública pós-P0: CTAs diretos ao Google Forms (hero, após calculadora, após preço) + barra fixa de CTA no mobile, captura real da tela Agenda com o dia cheio (4 clientes, sem banner de dados de exemplo), divergências corrigidas (sem promessa de bloqueio de conflito de horário; foto é referência e o preço sai da tabela; WhatsApp abre com texto pronto para revisar e enviar; calculadora sem "remarcar": ≈12 min/cliente/semana, 17,3h/mês com 20 clientes). Captura embutida em base64; formulário do Google incorporado via iframe (`?embedded=true`) na seção final. Respostas caem na lista privada do Mario no Google Forms.
- `Dockerfile` — nginx na porta 80.

## Configuração no EasyPanel
1. Serviço **App** no projeto.
2. Fonte: upload destes arquivos (ou Git).
3. Build pelo `Dockerfile`, porta interna **80**.
4. **Domains**: domínio/subdomínio + HTTPS (Let's Encrypt).
5. Deploy. Nenhuma variável de ambiente.

## Formulário
- Sem backend/chave: iframe aponta para o Google Forms publicado; CTAs ao longo da página abrem o mesmo formulário direto.
- Trocar formulário: substituir a URL do iframe (mantendo `?embedded=true`) e dos CTAs.
- Altura iframe: 1150px (1250px celular), ajustar em `.form-embed iframe`.

## Rastreamento para Meta Ads (09/12/2026)
- Formulário próprio na seção "Cadastro" grava no mesmo Google Forms (POST em `formResponse`), dispara `fbq('track','Lead')` e mostra "Pronto, você está na lista!".
- A UTM da visita (`utm_source | utm_medium | utm_campaign | utm_content`) vai para a pergunta "De onde você veio?".
- Os botões de cadastro agora rolam até o formulário da página (não abrem nova aba).
- **Configurar** no topo do `index.html`, em `window.BIA_CONFIG`: `PIXEL_ID` e os 6 `ENTRIES` (números de `entry.XXXX` do link pré-preenchido do Google Forms).
- Enquanto os `ENTRIES` estiverem vazios, a página continua mostrando o Google Forms embutido (iframe), como antes.
- Teste: envie um cadastro, confira a resposta no Google Forms (com a UTM) e o evento Lead em Gerenciador de Eventos → Testar eventos.

## Pixel e criativos (v2, 09/12/2026)
- `PIXEL_ID` preenchido com o Pixel "Bia Nails Landing" (1539337274921981), portfólio Achados da Bia, conta CA-02.
- Pasta `criativos/` publicada em `https://SEU-DOMINIO/criativos/` só para a Meta baixar as mídias dos anúncios (pode remover depois que os anúncios forem criados).
