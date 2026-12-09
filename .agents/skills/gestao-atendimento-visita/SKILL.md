---
name: gestao-atendimento-visita
description: Implementa as regras de negócio de Check-In, reutilização de visitas ativas e gravação única do Check-Out no salvamento do pedido.
---

# Regras de Negócio de Atendimento e Visitas (Check-In / Check-Out)

## 1. Reutilização de Atendimento Ativo
- Antes de forçar um novo Check-In, consulte se existe um Check-In com `STATUS_VISITA = 'A'` para o cliente na data atual via `getVisitasAtivasCliente`.
- Se existir, reutilize o `idVisitaApp` existente.

## 2. Gravação do Check-Out (Gravação Única)
- A data e hora de encerramento (`DATA_HORA_CHECKOUT`) NUNCA deve ser gravada na abertura do pedido ou rascunho (`salvaPedidoParcial`).
- Ela deve ser gravada SOMENTE quando o usuário clicar no botão final de salvar pedido (`salvaPedido`).
- Antes de gravar o Checkout, verifique se o campo `DATA_HORA_CHECKOUT` já está preenchido. Se já estiver (edição de pedido), MANTENHA o horário original sem sobrescrever (`finalizarVisitaComVenda`).
