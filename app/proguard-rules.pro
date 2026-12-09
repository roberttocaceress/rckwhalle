# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in C:\Users\RCKSUPORTE05\AppData\Local\Android\Sdk/tools/proguard/proguard-android.txt
# You can edit the include path and order by changing the proguardFiles
# directive in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Add any project specific keep options here:

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}
-dontwarn com.ibm.icu.text.Normalizer$Mode -dontwarn com.ibm.icu.text.Normalizer -dontwarn java.awt.Color -dontwarn org.conscrypt.Conscrypt -dontwarn org.conscrypt.OpenSSLProvider
-keepattributes Annotation,Signature,InnerClasses -keepclassmembers class * { @com.google.gson.annotations.SerializedName <fields>; } -keep class com.example.rcksuporte05.rcksistemas.model.** { *; }