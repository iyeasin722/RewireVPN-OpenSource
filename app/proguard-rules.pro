# Keep OpenVPN 3 JNI bridges and native callbacks intact under R8/ProGuard.
-keepclasseswithmembernames class * {
    native <methods>;
}
-keep class com.tahmidx.vpn.nativebridge.** { *; }
-keep class * implements com.tahmidx.vpn.nativebridge.OpenVpn3TunnelBridge { *; }

# Keep kotlinx.serialization serializers and generated companions.
-keepattributes *Annotation*, InnerClasses
-dontnote kotlinx.serialization.AnnotationsKt
-keepclassmembers class kotlinx.serialization.json.** {
    *** Companion;
}
-keepclasseswithmembers class kotlinx.serialization.json.** {
    kotlinx.serialization.KSerializer serializer(...);
}
-keep,includedescriptorclasses class com.tahmidx.vpn.**$$serializer { *; }
-keepclassmembers class com.tahmidx.vpn.** {
    *** Companion;
}
-keepclasseswithmembers class com.tahmidx.vpn.** {
    kotlinx.serialization.KSerializer serializer(...);
}
