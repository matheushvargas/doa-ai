# Texto Base para o Relatório da Etapa 2 - Projeto Doa Aí

**Curso:** Análise e Desenvolvimento de Sistemas - UNIVALI  
**Disciplina:** Hands on Work VIII  
**Alunos:** Iurilene Sousa dos Santos e Matheus Vargas  
**Link do GitHub:** https://github.com/matheushvargas/doa-ai

---

## 5.1.1 Aplicação Mobile

O **Doa Aí** é um aplicativo mobile desenvolvido em **Flutter** (linguagem Dart) pensado para aproximar pessoas que têm itens para doar (como alimentos, roupas, móveis, livros e brinquedos) de pessoas que estão precisando dessas doações na mesma região.

Escolhemos o Flutter por permitir criar uma interface limpa com Material Design e facilitar a criação de testes automatizados com o pacote `flutter_test`. O código foi dividido em pastas dentro de `lib/` (`models`, `repositories`, `screens`, `widgets` e `core`) para separar os dados da parte visual.

O aplicativo possui três telas principais integradas por uma barra de navegação inferior:
1. **Tela Inicial (`HomeScreen`):** Mostra um banner explicando o app, a contagem de doações cadastradas, botões de atalho ("Quero Doar" e "Buscar Doações") e as últimas doações publicadas.
2. **Cadastro de Doação (`CadastroDoacaoScreen`):** Formulário onde o doador preenche o título do item, escolhe a categoria e a região, descreve o estado de conservação e informa seu nome e telefone/WhatsApp. Todos os campos possuem validação para evitar cadastros em branco.
3. **Listagem e Busca (`ListagemDoacoesScreen`):** Exibe todas as doações cadastradas e permite pesquisar por palavra-chave, além de filtrar por categoria, por região e por status ("Apenas disponíveis"). Ao clicar em "Quero Receber", o usuário vê os dados de contato do doador e pode reservar o item.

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
