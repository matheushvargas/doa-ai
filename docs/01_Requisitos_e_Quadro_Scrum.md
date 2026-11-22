# Planejamento, Requisitos e Quadro Scrum - Doa Aí

## 1. Dados do Projeto

- **Projeto:** Aplicativo Mobile Doa Aí
- **Disciplina:** Hands on Work VIII (Análise e Desenvolvimento de Sistemas - UNIVALI)
- **Integrantes:**
  - Iurilene Sousa dos Santos (Desenvolvimento das telas e documentação)
  - Matheus Vargas (Testes automatizados, TDD e validação com usuários)
- **Tecnologia escolhida:** Flutter (Dart)
- **Repositório:** https://github.com/matheushvargas/doa-ai

---

## 2. Requisitos do Sistema

### Requisitos Funcionais (RF)

| Código | Nome | Descrição |
| :--- | :--- | :--- |
| RF01 | Tela Inicial | Mostrar um resumo do app, quantidade de doações cadastradas, botões de atalho e últimas doações. |
| RF02 | Cadastro de Doação | Permitir cadastrar um item informando título, categoria, região, descrição, nome do doador e telefone/WhatsApp. |
| RF03 | Validação do Formulário | Não deixar salvar uma doação se algum campo obrigatório estiver em branco. |
| RF04 | Listagem de Doações | Exibir as doações cadastradas em formato de lista com os dados principais e status. |
| RF05 | Busca por Texto | Permitir pesquisar doações pelo nome ou descrição do item. |
| RF06 | Filtro por Categoria e Região | Permitir filtrar a lista escolhendo uma categoria (ex: Alimentos) e/ou uma região (ex: Centro). |
| RF07 | Filtro de Disponíveis | Opção para mostrar apenas as doações que ainda estão com status "Disponível". |
| RF08 | Reserva de Doação | Mostrar os detalhes da doação com o contato do doador e botão para marcar como "Reservada". |

### Requisitos Não Funcionais (RNF)

| Código | Nome | Descrição |
| :--- | :--- | :--- |
| RNF01 | Usabilidade | Interface simples com barra de navegação inferior para alternar entre as 3 telas. |
| RNF02 | Desempenho | A busca e os filtros devem atualizar a lista na hora, sem travar a tela. |
| RNF03 | Organização do Código | Separar o código em pastas (`models`, `repositories`, `screens`, `widgets` e `core`). |
| RNF04 | Testes (TDD) | Ter testes automatizados usando `flutter_test` para validar a classe `Doacao` e os filtros. |

---

## 3. Divisão das Sprints (Scrum)

### Semana 1 (03/11 a 08/11) - Planejamento
- [x] Conferir material do professor e definir o Flutter como tecnologia (Ambos)
- [x] Criar repositório no GitHub e configurar o projeto (Matheus e Iurilene)
- [x] Levantar os requisitos funcionais e não funcionais (Matheus)
- [x] Montar a estrutura de pastas do projeto (Iurilene)

### Semana 2 (09/11 a 15/11) - Desenvolvimento das Telas
- [x] Criar a classe `Doacao` e o `DoacaoRepository` (Iurilene)
- [x] Desenvolver a Tela Inicial e o card de doação (Iurilene)
- [x] Desenvolver a tela de Cadastro de Doação com validação (Iurilene)
- [x] Desenvolver a tela de Listagem e a navegação entre as 3 telas (Iurilene e Matheus)

### Semana 3 (16/11 a 22/11) - Filtros, Testes e TDD
- [x] Implementar a busca por texto e filtros por categoria e região (Iurilene)
- [x] Criar e rodar os testes automatizados em `test/` (Matheus)
- [x] Registrar os exemplos do ciclo TDD (vermelho, verde e refatoração) (Ambos)
- [x] Montar o formulário de feedback para avaliação (Matheus)

### Semana 4 (23/11 a 29/11) - Validação e Entrega
- [ ] Coletar respostas do formulário com pelo menos 5 pessoas (Matheus e Iurilene)
- [ ] Preencher os resultados dos feedbacks no relatório (Matheus)
- [ ] Gravar o vídeo mostrando o app e os testes funcionando (Ambos)
- [ ] Revisar o PDF do relatório e enviar na plataforma até 29/11 (Ambos)
