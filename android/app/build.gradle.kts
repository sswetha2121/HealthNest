plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // ✅ Firebase Google Services plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.healthnest"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true  // ✅ Enable Java 8+ API support
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.healthnest"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ✅ Signing configuration for release builds
    signingConfigs {
        create("release") {
            storeFile = file("healthnest-key.jks")
            storePassword = "swetha"
            keyAlias = "healthnest"
            keyPassword = "swetha"
        }
    }

    buildTypes {
        getByName("debug") {
            signingConfig = signingConfigs.getByName("release")
        }
        getByName("release") {
            isMinifyEnabled = true
            isShrinkResources = true

            signingConfig = signingConfigs.getByName("release")

            // ✅ Link the ProGuard rules
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }

    }
}

// ✅ Flutter source directory (must be outside android {})
flutter {
    source = "../.."
}

// ✅ Apply Google Services plugin AFTER android block
apply(plugin = "com.google.gms.google-services")

// ✅ Add dependencies block for desugaring support
dependencies {
    // Required for flutter_local_notifications and modern Java APIs
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}
