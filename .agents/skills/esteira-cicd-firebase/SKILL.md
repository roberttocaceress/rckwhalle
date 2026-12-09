---
name: esteira-cicd-firebase
description: Cria a esteira do GitHub Actions para compilação em Self-Hosted Windows e deploy automático do APK no Firebase Storage com e-mail.
---

# Diretrizes para CI/CD de Aplicativos Android (GitHub Actions + Firebase Storage)

## 1. Estrutura de Branches
- **Branch de Dev (`rckwhalle` ou `dev`)**: Compila o APK para validar o código, sem realizar o upload.
- **Branch Principal (`main` ou `master`)**: Compila o APK e executa o deploy automático no Firebase Storage.

## 2. Passos Obrigatórios do Workflow (`.github/workflows/deploy_app.yml`)
1. **Self-Hosted Runner no Windows**: `runs-on: [self-hosted, pc-windows-rckwhalle]` executando `.\gradlew.bat app:assembleDebug`.
2. **Geração Dinâmica de `local.properties`**: Cria o arquivo apontando para o SDK do Android no Windows antes da compilação.
3. **Extração de Versão**: Lê o `versionName` do `app/build.gradle` para nomear o APK gerado (`rckwhalle-2.7.3.apk`).
4. **Deploy para o Firebase**: Envia o APK para `gs://<bucket>.appspot.com` via `gcloud storage cp` com acesso público de leitura.
5. **E-mail de Notificação**: Notifica via SMTP (Gmail) se a secret `MAIL_TO` estiver configurada (`if: always() && env.MAIL_TO != ''`).
