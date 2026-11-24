# Evidências e guia técnico da Pessoa 1

Iurilene Sousa dos Santos · Projeto Doa Aí · Etapa 2 · Entrega em 29/11/2026

A descrição da aplicação, da arquitetura e das telas está na [seção 5.1.1 do relatório](04_Relatorio_Etapa_2_Completo.md#511-elaboração-da-aplicação-mobile).

## Verificação local em 24/11/2026

| Verificação | Resultado |
| --- | --- |
| Flutter e Dart | Flutter 3.50.1 e Dart 3.14.0 |
| flutter analyze --no-pub --no-fatal-infos | Oito diagnósticos informativos de depreciação de package:flutter/material.dart, sem erros nem alertas. |
| flutter test --no-pub --reporter expanded | 12 testes aprovados. A suíte cobre o modelo, o cadastro, filtros e reserva no repositório, além de três verificações de interface. |
| Microsoft Edge | Roteiro automatizado cadastrou uma doação de exemplo, encontrou outra doação pela busca e pelo filtro de disponibilidade e confirmou que a reserva a retirou do resultado filtrado. As quatro capturas estão na seção 5.1.1. |

## Executar no Edge

Execute o comando abaixo na raiz do projeto.

```powershell
& C:/src/flutter/bin/flutter.bat run -d edge
```

Os dados de demonstração, os cadastros e as reservas ficam em memória durante a sessão.

## APK de demonstração

O workflow [Build Android APK](../.github/workflows/build-apk.yml) usa Java 17 e Flutter 3.50.1, executa os testes e gera app-release.apk. O projeto Android usa a chave de depuração para assinar o APK de demonstração.

O primeiro push da branch desenvolvimento-luna dispara o workflow. A publicação aguarda a confirmação, pelo proprietário do repositório, de que há minutos incluídos disponíveis e que a cobrança excedente está bloqueada. Após uma execução aprovada e bem-sucedida, o ZIP com o APK estará no artefato **doa-ai-release-apk** na aba **Actions** do repositório privado.

## Atividades compartilhadas da etapa

A dupla ainda precisa confirmar a revisão do relatório completo, a gravação e revisão do vídeo, a conferência dos arquivos e links e a entrega na plataforma. A validação com participantes e a documentação de feedbacks são coordenadas por Matheus.
