import groovy.json.JsonSlurper
import java.util.Base64

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("dev.flutter.flutter-gradle-plugin")
}

val logger = project.logger
var secrets: Map<String, Any?>? = null

val json = System.getenv("LAND_MEASUREMENT_SECRETS")

if (json.isNullOrEmpty()) {
    logger.warn("⚠ env not found. Using local project files if available.")
} else {
    try {
        logger.lifecycle("Parsing env...")

        secrets = JsonSlurper().parseText(json) as? Map<String, Any?>

        val keystoreDir = file("keystore")
        keystoreDir.mkdirs()

        val keystoreBase64 = secrets?.get("RELEASE_KEYSTORE_BASE64") as? String
        if (keystoreBase64 != null) {
            val keystore = file("keystore/releasekey.jks")
            keystore.writeBytes(Base64.getDecoder().decode(keystoreBase64))
            logger.lifecycle("releasekey.jks restored.")
        }
    } catch (e: Exception) {
        logger.error("Failed to restore secrets.", e)
        throw e
    }
}

android {
    namespace = "com.shamim.landmeasurement"
    compileSdk = flutter.compileSdkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.shamim.landmeasurement"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    
    signingConfigs {
        create("release") {
            if (secrets != null) {
                logger.lifecycle("Configuring release signing from env...")

                storeFile = file(secrets!!["STORE_FILE"] as String)
                storePassword = secrets!!["STORE_PASSWORD"] as String
                keyAlias = secrets!!["KEY_ALIAS"] as String
                keyPassword = secrets!!["KEY_PASSWORD"] as String

                logger.lifecycle("Release signing configured.")
            } else {
                logger.warn("⚠ No signing configuration found.")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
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

dependencies {
    implementation("androidx.activity:activity:1.9.3")
    implementation("androidx.appcompat:appcompat:1.7.0")
}
