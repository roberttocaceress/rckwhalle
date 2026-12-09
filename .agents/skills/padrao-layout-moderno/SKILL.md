---
name: padrao-layout-moderno
description: Padroniza o layout XML de Activities e Fragments seguindo o visual do BI Hub (Toolbar roxa/azul, fundo #F8FAFC e Cards arredondados).
---

# Padrão de Layout de Telas Android (Java/XML)

Sempre que criar ou reformular telas de interface no projeto, siga estritamente estas diretrizes visuais:

## 1. Estrutura do Layout XML
- **Raiz**: `ConstraintLayout` com `android:fitsSystemWindows="true"` e `android:background="@color/colorPrimary"`.
- **Toolbar**: 
  - `android:background="@color/colorPrimary"`
  - `android:theme="@style/ThemeOverlay.AppCompat.Dark.ActionBar"`
  - Título secundário/subtítulo descritivo.
- **Área de Conteúdo**: `ScrollView` preenchendo a tela com `android:background="#F8FAFC"`.

## 2. Cartões de Conteúdo e Módulos
- Utilize `androidx.cardview.widget.CardView` para garantir compatibilidade com qualquer tema (AppCompat ou Material).
- **Propriedades Padrão**:
  - `app:cardCornerRadius="14dp"`
  - `app:cardElevation="3dp"`
  - Margem inferior de `16dp` entre os cards.

## 3. Tipografia e Cores Padrão
- **Títulos de Seção / Saudação**: `22sp`, `textStyle="bold"`, `textColor="@color/preto"`.
- **Legendas Explicativas**: `14sp`, `textColor="@color/colorText"`.
- **Rótulos de Cards**: `11sp`, `textStyle="bold"`, `textColor="@color/colorPrimary"`.
