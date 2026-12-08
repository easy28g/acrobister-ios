// ═══════════════════════════════════════════════════════════════════
//  ЭТО ФАЙЛ:  android/app/build.gradle.kts   (в папке app)
//  Здесь настройки приложения: applicationId, SDK, подпись релиза.
// ═══════════════════════════════════════════════════════════════════

import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // Flutter Gradle Plugin применяется после Android и Kotlin плагинов
    id("dev.flutter.flutter-gradle-plugin")
}

// ── Ключ подписи из android/key.properties (файл НЕ в git) ──
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.acrobister.app"
    // 36 — требуется свежими плагинами (image_picker, sqflite, androidx).
    // Новее = обратно совместимо, на старых телефонах работает.
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Финальный уникальный ID. После публикации НЕ меняется никогда.
        applicationId = "com.acrobister.app"
        minSdk = flutter.minSdkVersion           // Android 6.0+ — покрывает почти все устройства
        targetSdk = 35        // требование Google Play (было 34, магазин требует ≥35)
        versionCode = 2
        versionName = "1.0.0"
    }

    // ── Подпись релиза ──
    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            // Подписываем собственным ключом (не debug)
            signingConfig = signingConfigs.getByName("release")

            // Уменьшаем размер: убираем неиспользуемый код и ресурсы
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
