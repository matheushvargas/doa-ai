# Evidências e Guia Técnico — Pessoa 1 (Iurilene Sousa dos Santos)

Este documento reúne as evidências técnicas e o texto base ampliado para a **Seção 5.1.1 — Elaboração da Aplicação Mobile** do Relatório da Etapa 2, além do checklist prático para conclusão até **26/11/2026**.

---

## 1. Texto Base Ampliado — Seção 5.1.1 (Aplicação Mobile)

> *(Você pode usar este texto diretamente no relatório final em PDF, complementando com os prints reais das telas.)*

### 5.1.1 Elaboração da Aplicação Mobile

O **Doa Aí** é um aplicativo mobile desenvolvido em **Flutter** (linguagem **Dart**), com interface baseada em **Material Design**, criado para conectar pessoas que desejam doar itens (alimentos, roupas e calçados, livros e material escolar, móveis, eletrônicos e outros) a pessoas que precisam recebê-los na mesma região.

#### Arquitetura e Organização do Projeto
Para manter o código limpo, modular e fácil de testar, o projeto foi estruturado na pasta `lib/` da seguinte forma:
- **`lib/main.dart`**: ponto de entrada do aplicativo (`DoaAiApp`), configuração de tema, rotas e adaptação de layout mobile.
- **`lib/core/`**: constantes (`app_constants.dart`), tema visual (`app_theme.dart`) e rotas/navegação (`app_routes.dart`).
- **`lib/models/doacao.dart`**: modelo de dados `Doacao` e enum `StatusDoacao` (`disponivel`, `reservada`, `concluida`), incluindo validação de campos obrigatórios (`isValida`) e serialização (`toMap` / `fromMap`).
- **`lib/repositories/doacao_repository.dart`**: gerenciamento de estado em memória (`ChangeNotifier`), cadastro de novas doações, atualização de status e lógica de busca/filtros combinados (`filtrar`).
- **`lib/screens/`**:
  1. **Tela Inicial (`HomeScreen`)**: apresenta o banner de boas-vindas, contador em tempo real de doações cadastradas, botões de atalho ("Quero Doar" e "Buscar Doações") e a lista das 3 doações mais recentes.
  2. **Cadastro de Doação (`CadastroDoacaoScreen`)**: formulário com validação obrigatória para título, categoria, região/bairro, descrição, nome do doador e contato (telefone/WhatsApp). Após salvar, exibe confirmação e direciona para a listagem.
  3. **Listagem, Busca e Reserva (`ListagemDoacoesScreen`)**: permite pesquisa por palavra-chave (título ou descrição), filtros por categoria, região e chave "Apenas disponíveis", além de modal de detalhes com contato do doador e botão para reservar o item.
- **`lib/widgets/doacao_card.dart`**: componente reutilizável de cartão para exibição resumida de cada doação.

#### Evidências Visuais (Capturas de Tela a Inserir)
1. **Figura 1 — Tela Inicial (`HomeScreen`)**: `[Inserir print da Tela Inicial]`
2. **Figura 2 — Cadastro de Doação (`CadastroDoacaoScreen`)**: `[Inserir print do formulário preenchido e/ou validação]`
3. **Figura 3 — Listagem e Filtros (`ListagemDoacoesScreen`)**: `[Inserir print da busca/filtros aplicados]`
4. **Figura 4 — Detalhes e Reserva da Doação**: `[Inserir print do modal "Reservar e Entrar em Contato"]`

---

## 2. Evidência dos Testes Automatizados (`flutter test`)

Execução realizada na branch `desenvolvimento-luna` em **24/11/2026** (Flutter 3.50.1 / Dart 3.14.0):

- **Comando executado:** `flutter test`
- **Resultado:** `00:39 +12: All tests passed!` (**12/12 testes aprovados**, 0 falhas)
- **Arquivos testados:**
  - `test/doacao_test.dart` (testes unitários do modelo `Doacao` e do `DoacaoRepository`)
  - `test/widget_test.dart` (testes de interface das telas Inicial, Cadastro e Listagem)

---

## 3. Como Visualizar o App e Tirar os Prints no Seu Notebook

Para rodar o app no navegador Microsoft Edge (leve, sem precisar de emulador Android):

```powershell
cd C:\Users\Luna\.gemini\antigravity\scratch\doa-ai
flutter run -d edge
```

*(Dica: quando abrir no Edge, pressione `F12` e clique no ícone de celular/tablet ou redimensione a janela — o app já está ajustado para formato mobile!)*

---

## 4. Como Baixar o APK Gerado pelo GitHub Actions

1. Após autorizar o `git commit` e `git push` da branch `desenvolvimento-luna`, acesse o repositório no GitHub: `https://github.com/matheushvargas/doa-ai`
2. Clique na aba **Actions** → selecione o workflow **Build Android APK**.
3. Quando concluir (ícone verde ✅), role até **Artifacts** e clique em **`doa-ai-release-apk`** para baixar o arquivo `.apk`.
