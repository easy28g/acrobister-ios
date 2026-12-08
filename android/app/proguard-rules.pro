# ═══════════════════════════════════════════════════════════
#  ProGuard-правила ACROBISTER.
#  minify включён (isMinifyEnabled=true) — эти правила защищают
#  классы, которые нельзя обфусцировать/удалять.
# ═══════════════════════════════════════════════════════════

# ── Flutter (главное — не трогать движок и точку входа) ──
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**
# Главная активность — точка входа приложения
-keep class com.acrobister.app.MainActivity { *; }

# ── Dio / OkHttp (сетевые запросы к acrobister.com) ──
-dontwarn okhttp3.**
-dontwarn okio.**

# ── image_picker (фото находки) ──
-keep class androidx.lifecycle.** { *; }

# ── flutter_secure_storage (хранение device_id) ──
-keep class androidx.security.crypto.** { *; }

# ── Общие правила для рефлексии ──
-keepattributes *Annotation*
-keepattributes Signature