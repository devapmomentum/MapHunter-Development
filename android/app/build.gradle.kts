import java.util.Base64
import java.util.Properties
import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(keystorePropertiesFile.inputStream())
}

// Lee las variables inyectadas por Flutter mediante --dart-define / --dart-define-from-file.
// Flutter las entrega a Gradle en la propiedad "dart-defines" como una lista separada por
// comas de pares "CLAVE=VALOR" codificados en Base64.
val dartEnvironmentVariables = mutableMapOf(
    "APP_NAME" to "MapHunter"
)
if (project.hasProperty("dart-defines")) {
    (project.property("dart-defines") as String)
        .split(",")
        .filter { it.isNotBlank() }
        .forEach { encoded ->
            val decoded = String(Base64.getDecoder().decode(encoded), Charsets.UTF_8)
            val pair = decoded.split("=", limit = 2)
            if (pair.size == 2) {
                dartEnvironmentVariables[pair[0]] = pair[1]
            }
        }
}

android {
    namespace = "com.morna.maphunter"
    compileSdk = 36

    ndkVersion = "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlin {
        compilerOptions {
            jvmTarget.set(JvmTarget.JVM_17)
        }
    }

    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.morna.maphunter"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // Nombre visible de la app, inyectado dinámicamente desde env/*.json.
        manifestPlaceholders["appName"] = dartEnvironmentVariables["APP_NAME"] ?: "MapHunter"
    }

    packaging {
        jniLibs {
            useLegacyPackaging = false
        }
    }




    signingConfigs {
        create("release") {
            // Usamos .toString() para asegurar el tipo sin hacer "cast"
            keyAlias = keystoreProperties["keyAlias"].toString()
            keyPassword = keystoreProperties["keyPassword"].toString()
            storePassword = keystoreProperties["storePassword"].toString()
            
            // Corregimos el error del 'it' siendo más explícitos
            val path = keystoreProperties["storeFile"]?.toString()
            if (path != null) {
                storeFile = file(path)
            }
        }
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }
    
}

flutter {
    source = "../.."
}

dependencies {
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("com.google.android.material:material:1.9.0")
}