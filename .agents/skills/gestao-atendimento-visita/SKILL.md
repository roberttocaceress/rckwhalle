---
name: gestao-atendimento-visita
description: Implementa as regras de negócio de Check-In, reutilização de visitas ativas, gravação única do Check-Out e suporte seguro a PendingIntents (Android 12+).
---

# Regras de Negócio de Atendimento, Visitas e Notificações

## 1. Reutilização de Atendimento Ativo
- Antes de forçar um novo Check-In, consulte se existe um Check-In com `STATUS_VISITA = 'A'` para o cliente na data atual via `getWebVisitaPorIdVisitaApp` / `getVisitasAtivasCliente`.
- Se existir, reutilize o `idVisitaApp` existente para evitar multiplicidade de visitas abertas.

## 2. Gravação do Check-Out (Gravação Única)
- A data e hora de encerramento (`DATA_HORA_CHECKOUT`) NUNCA deve ser gravada na abertura do pedido ou rascunho (`salvaPedidoParcial`).
- Ela deve ser gravada SOMENTE quando o usuário clicar no botão final de salvar pedido (`salvaPedido`).
- Antes de gravar o Checkout, verifique se o campo `DATA_HORA_CHECKOUT` já está preenchido. Se já estiver (edição de pedido), MANTENHA o horário original sem sobrescrever (`finalizarVisitaComVenda`).

## 3. Registro de Encerramento por Não Venda
- Em caso de saída sem pedido, acione o diálogo `showRegistroNaoVendaDialog` solicitando a seleção do motivo em `TBL_CADASTRO_MOTIVO` e observação.
- Atualize a visita registrando o motivo, a observação e a `DATA_HORA_CHECKOUT`, definindo `STATUS_VISITA = 'N'`.

## 4. PendingIntents Seguros para Android 12+ (API 31+)
- Ao criar `PendingIntent` para notificações do sistema em `MyNotificationManager` ou Services, declare obrigatoriamente a flag de imutabilidade:
  ```java
  int flags = PendingIntent.FLAG_ONE_SHOT | PendingIntent.FLAG_IMMUTABLE;
  PendingIntent pendingIntent = PendingIntent.getActivity(mCtx, 0, resultIntent, flags);
  ```
