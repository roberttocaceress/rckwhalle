# ProGuard / R8 Rules for RCKSISTEMAS-APP

# 1. Ignorar avisos de bibliotecas utilitarias que possuem referencias opcionais
-dontwarn com.ibm.icu.text.Normalizer$Mode
-dontwarn com.ibm.icu.text.Normalizer
-dontwarn java.awt.Color
-dontwarn org.conscrypt.Conscrypt
-dontwarn org.conscrypt.OpenSSLProvider

# 2. Preservar atributos de Generics, Signatures e Annotations (Essencial para o Retrofit e Gson)
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod

# 3. Preservar modelos POJO para desserializacao do Gson
-keep class com.example.rcksuporte05.rcksistemas.model.** { *; }
-keepclassmembers class com.example.rcksuporte05.rcksistemas.model.** { *; }

# 4. Preservar classes e anotacoes do Gson
-keep class com.google.gson.** { *; }
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# 5. Preservar interfaces do Retrofit e rotas da API
-keep class com.example.rcksuporte05.rcksistemas.api.** { *; }
-keepclassmembers class com.example.rcksuporte05.rcksistemas.api.** { *; }

# 6. Preservar o nucleo do Retrofit 2, OkHttp e Okio (Evita o erro de CallAdapter)
-keep class retrofit2.** { *; }
-keepclasseswithmembers class * {
    @retrofit2.http.* <methods>;
}
-dontwarn retrofit2.**
-dontwarn okhttp3.**
-dontwarn okio.**
-dontwarn javax.annotation.**

# 7. Preservar ButterKnife / ViewBinding se util
-keep class com.jakewharton.butterknife.** { *; }
-dontwarn com.jakewharton.butterknife.internal.**
-keep class **_ViewBinding { *; }
-keepclasseswithmembernames class * {
    @com.jakewharton.butterknife.* <fields>;
}
-keepclasseswithmembernames class * {
    @com.jakewharton.butterknife.* <methods>;
}
