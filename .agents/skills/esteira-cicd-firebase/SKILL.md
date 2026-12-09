---
name: esteira-cicd-firebase
description: Cria a esteira do GitHub Actions de alta velocidade em Self-Hosted Windows com build Release otimizado, upload direto no Firebase Storage e e-mail.
---

# Diretrizes para CI/CD de Aplicativos Android (GitHub Actions + Firebase Storage)

## 1. Arquitetura da Esteira (Job Unificado de Alta Performance)
- **Execução Unificada (Single Job)**: Todo o fluxo (Checkout -> Build -> Upload -> Notificação) executa no mesmo runner Windows local (`[self-hosted, pc-windows-rckwhalle]`). Isso elimina a necessidade de trocar de máquina ou fazer uploads/downloads intermediários com a nuvem do GitHub.
- **Estrutura de Branches**:
  - `rckwhalle` / `dev`: Compila o APK no modo de validação sem executar o upload.
  - `main` / `master`: Compila a versão oficial de Release e faz o upload automático para o Firebase Storage.

## 2. Otimizações de Desempenho no Gradle (`gradle.properties`)
- Alocar memória suficiente para o compilador R8/ProGuard: `org.gradle.jvmargs=-Xmx4096m -XX:+HeapDumpOnOutOfMemoryError -Dfile.encoding=UTF-8`.
- Ativar compilacao paralela e cache local:
  ```properties
  org.gradle.parallel=true
  org.gradle.caching=true
  org.gradle.configuration-cache=true
  ```

## 3. Passos Obrigatórios do Workflow (`.github/workflows/deploy_app.yml`)

1. **Configuração Dinâmica de `local.properties`**:
   Gera o arquivo com o caminho do Android SDK no Windows antes do build.

2. **Compilação de Release Assinada**:
   Executa `.\gradlew.bat app:assembleRelease --parallel --build-cache` utilizando a chave de assinatura configurada (`signingConfigs.release`).

3. **Upload Direto no Firebase Storage sem Erro de BOM**:
   Autentica a chave da conta de serviço salvando o arquivo JSON em UTF-8 puro (sem marcas d'água BOM que quebram o parser do `gcloud`):
   ```powershell
   $KeyFile = "gcp-key.json"
   [System.IO.File]::WriteAllText($KeyFile, $env:GCP_SA_KEY, (New-Object System.Text.UTF8Encoding($false)))
   gcloud auth activate-service-account --key-file=$KeyFile
   gcloud storage cp apk-package/rckwhalle-*.apk gs://rckwhalle.appspot.com/
   gcloud storage objects update gs://rckwhalle.appspot.com/rckwhalle-*.apk --add-acl-grant=entity=AllUsers,role=READER
   Remove-Item -Path $KeyFile -Force -ErrorAction SilentlyContinue
   ```

4. **Notificação por E-mail Condicional**:
   Dispara o envio SMTP apenas quando a variável `MAIL_TO` estiver configurada (`if: always() && env.MAIL_TO != ''`).

## 4. Regras Obrigatórias do ProGuard/R8 (`app/proguard-rules.pro`)
Para evitar erros de `ClassCastException` e `CallAdapter` em builds de Release:
- Preservar POJOs do pacote model (`-keep class com.example.rcksuporte05.rcksistemas.model.** { *; }`).
- Preservar anotações do Gson e Retrofit (`-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod`).
- Preservar núcleo do Retrofit, OkHttp e Okio (`-keep class retrofit2.** { *; }`, `-dontwarn retrofit2.**`, `-dontwarn okhttp3.**`).
