# Texto Base para o Relatório da Etapa 2 - Projeto Doa Aí

**Curso:** Análise e Desenvolvimento de Sistemas - UNIVALI  
**Disciplina:** Hands on Work VIII  
**Alunos:** Iurilene Sousa dos Santos e Matheus Vargas  
**Link do GitHub:** https://github.com/matheushvargas/doa-ai

---

## 5.1.1 Elaboração da Aplicação Mobile

O **Doa Aí** é um protótipo de aplicativo de doações desenvolvido em Flutter e Dart, com componentes do Material Design. O aplicativo reúne ofertas de itens como alimentos, roupas e livros e permite localizar doações por categoria e região.

O ponto de entrada em lib/main.dart configura o tema e a navegação. A interface fica em screens/ e widgets/, as configurações em core/, e os dados e as regras de cadastro, filtragem e reserva em models/ e repositories/. O repositório mantém as doações em memória durante a sessão e inicia com três exemplos. Os cadastros e as reservas da sessão são descartados ao fechar ou recarregar o aplicativo.

Uma barra inferior dá acesso às três telas principais.

1. **Início.** Apresenta o objetivo do aplicativo, a quantidade de doações cadastradas e até três doações recentes. Os atalhos **Quero Doar** e **Buscar Doações** levam ao cadastro e à listagem.
2. **Cadastro.** O doador informa título, categoria, região, descrição, nome e telefone ou WhatsApp. Categoria e região têm opções iniciais. O formulário bloqueia o envio de campos de texto obrigatórios vazios. Após um cadastro válido, o aplicativo exibe uma confirmação e abre a listagem.
3. **Listagem e reserva.** A pesquisa consulta título e descrição. Os filtros por categoria, região e disponibilidade podem ser combinados. Em **Quero Receber**, o usuário consulta os detalhes e o contato do doador. A confirmação altera o status para **Reservada** e o item deixa de aparecer quando o filtro **Apenas disponíveis** está ativo.

### Evidências da aplicação

As capturas foram feitas no Microsoft Edge, com dimensões de tela de celular e dados de demonstração.

1. [Tela inicial com os atalhos e as doações recentes](evidencias/01-tela-inicial.png)
2. [Formulário preenchido para cadastrar uma doação](evidencias/02-cadastro.png)
3. [Listagem com a busca por «Cesta» e o filtro «Apenas disponíveis»](evidencias/03-listagem-filtros.png)
4. [Detalhes da doação com a opção de confirmar a reserva](evidencias/04-reserva.png)

---

## 5.1.2 Testes

Para garantir que o cadastro e os filtros funcionam sem erros, criamos 12 casos de teste automatizados divididos em dois arquivos:
- `test/doacao_test.dart`: Testes unitários que verificam a validação da classe `Doacao`, o cadastro no `DoacaoRepository`, a busca por texto e os filtros por categoria, região e status.
- `test/widget_test.dart`: Testes de interface que verificam se a Tela Inicial carrega, se o formulário de cadastro bloqueia envio vazio e se a barra de pesquisa filtra os cards na tela.

*(Inserir aqui a tabela de casos de teste do arquivo `docs/02_Casos_de_Teste_e_TDD.md` e o print do comando `flutter test` passando)*

---

## 5.1.3 Validação

*(Inserir aqui os dados coletados no formulário do arquivo `docs/03_Formulario_Feedback_e_Validacao.md` após as 5 pessoas responderem)*

---

## 5.1.4 TDD (Desenvolvimento Orientado a Testes)

Durante o desenvolvimento aplicamos o ciclo TDD (Vermelho, Verde e Refatoração). Primeiro escrevemos o teste automatizado vendo ele falhar (Vermelho), depois implementamos a regra para o teste passar (Verde) e por fim organizamos o código (Refatoração).

*(Inserir aqui os 2 exemplos práticos de TDD descritos em `docs/02_Casos_de_Teste_e_TDD.md`)*

---

## Roteiro Simples para o Vídeo (3 a 4 minutos)

1. **Introdução (30s):** Apresentar a dupla (Iurilene e Matheus), falar rapidamente o objetivo do app Doa Aí e mostrar o repositório no GitHub.
2. **Mostrando o App (1m30s):**
   - Passar pela **Tela Inicial**;
   - Ir na tela de **Cadastro**, clicar em salvar vazio para mostrar a validação e depois cadastrar um item novo;
   - Na tela de **Listagem**, testar a barra de busca, filtrar por categoria e região e clicar em "Quero Receber" para reservar uma doação.
3. **Testes, TDD e Feedbacks (1m30s):**
   - Mostrar o arquivo `test/doacao_test.dart` e rodar os testes;
   - Explicar rapidinho como foi feito o ciclo TDD na validação e nos filtros;
   - Comentar os feedbacks recebidos no formulário com os participantes.
