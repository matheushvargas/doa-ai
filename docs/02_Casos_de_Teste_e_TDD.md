# Casos de Teste e Exemplos de TDD (Seções 5.1.2 e 5.1.4)

## 1. Casos de Teste Executados (Seção 5.1.2)

Os testes foram criados usando o pacote `flutter_test` nos arquivos `test/doacao_test.dart` e `test/widget_test.dart`.

| Caso | Objetivo | Procedimento | Resultado Esperado | Resultado Obtido | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| CT01 | Validar doação preenchida | Criar um objeto `Doacao` com todos os campos preenchidos e checar `isValida`. | Retornar `true` e status inicial `disponivel`. | Retornou `true` e status `disponivel`. | Passou |
| CT02 | Validar doação com campos vazios | Criar uma `Doacao` com título só com espaços (`'   '`) e contato vazio. | `isValida` deve retornar `false`. | Retornou `false`. | Passou |
| CT03 | Testar conversão `toMap` e `fromMap` | Converter uma doação para `Map` e criar outra a partir desse `Map`. | Manter o mesmo id, título e status. | Dados mantidos corretamente. | Passou |
| CT04 | Cadastrar nova doação na lista | Chamar `repository.adicionarDoacao(nova)` com uma doação válida. | Aumentar o tamanho da lista em 1 e colocar a nova no início. | Lista aumentou de 3 para 4 itens. | Passou |
| CT05 | Impedir cadastro inválido | Chamar `repository.adicionarDoacao()` passando uma doação com campos vazios. | Lançar erro (`ArgumentError`). | Erro lançado como esperado. | Passou |
| CT06 | Filtrar por categoria | Chamar `repository.filtrar(categoria: 'Alimentos')`. | Retornar apenas doações da categoria Alimentos. | Retornou apenas a "Cesta Básica Completa". | Passou |
| CT07 | Filtrar por região | Chamar `repository.filtrar(regiao: 'Zona Norte')`. | Retornar apenas doações da Zona Norte. | Retornou apenas "Agasalhos Infantis". | Passou |
| CT08 | Busca combinada (texto + categoria + região) | Filtrar buscando por `'Cesta'`, categoria `'Alimentos'` e região `'Centro'`. | Retornar 1 resultado correspondente. | Retornou 1 item ("Cesta Básica Completa"). | Passou |
| CT09 | Reservar doação e filtrar disponíveis | Mudar status para `reservada` e chamar `filtrar(apenasDisponiveis: true)`. | A doação reservada não deve aparecer no filtro. | Item reservado ficou oculto no filtro. | Passou |
| CT10 | Carregar Tela Inicial | Abrir o app no teste de widget e verificar textos principais. | Mostrar título de boas-vindas e botões "Quero Doar" e "Buscar Doações". | Elementos encontrados na tela. | Passou |
| CT11 | Validar formulário de cadastro vazio | Ir para a tela de cadastro e clicar em "Publicar Doação" sem digitar nada. | Mostrar aviso "Informe o título da doação". | Mensagem de erro exibida no campo. | Passou |
| CT12 | Buscar item na tela de listagem | Ir na aba Buscar e digitar `'Livros'` na barra de pesquisa. | Mostrar apenas o card "Livros Didáticos Ensino Médio". | Lista filtrada corretamente na tela. | Passou |

---

## 2. Exemplos do Ciclo TDD (Seção 5.1.4)

No desenvolvimento usamos o ciclo TDD (Vermelho -> Verde -> Refatoração): primeiro criamos o teste vendo ele falhar, depois fizemos o código para passar e por último melhoramos o código.

### Exemplo 1: Validação de campos em branco na classe `Doacao`

- **1. Vermelho (Teste falha):**
  Criamos o teste passando o título apenas com espaços (`titulo: '   '`). No começo, a validação fazia só `titulo.isNotEmpty`. Como espaço não é vazio para o Dart, o teste falhou porque retornou `true` quando esperávamos `false`.

  ```dart
  test('invalida doacao quando titulo ou contato estao vazios', () {
    final doacaoInvalida = Doacao(
      id: '11',
      titulo: '   ',
      descricao: 'Item sem título',
      categoria: 'Outros',
      regiao: 'Centro',
      nomeDoador: 'João',
      contatoDoador: '',
      dataCriacao: DateTime(2026, 11, 21),
    );

    expect(doacaoInvalida.isValida, isFalse);
  });
  ```

- **2. Verde (Teste passa):**
  Adicionamos o `.trim()` na validação do título e do contato para remover espaços antes de checar se está vazio. Ao rodar `flutter test`, o teste passou.

- **3. Refatoração:**
  Ampliamos o getter `isValida` em `lib/models/doacao.dart` para aplicar `.trim().isNotEmpty` em todos os campos obrigatórios (título, descrição, categoria, região, nome do doador e contato) e colocamos uma trava no `adicionarDoacao` do repositório para impedir salvar objetos inválidos.

---

### Exemplo 2: Filtro por Categoria e Região no `DoacaoRepository`

- **1. Vermelho (Teste falha):**
  Escrevemos os testes `filtra doacoes por categoria` e `filtra combinando busca, categoria e regiao` antes de terminar o método `filtrar()`. Como o método retornava a lista inteira sem filtrar, o teste falhou (esperava 1 item e recebia 3).

- **2. Verde (Teste passa):**
  Implementamos o `where` no método `filtrar()` comparando `doacao.categoria == categoria` e `doacao.regiao == regiao`. Com isso os testes passaram.

- **3. Refatoração:**
  Melhoramos o método `filtrar()` para ignorar o filtro quando o valor selecionado no dropdown for `'Todas'`, convertemos o texto da busca para minúsculas (`toLowerCase()`) e passamos a procurar o termo digitado tanto no título quanto na descrição da doação.
