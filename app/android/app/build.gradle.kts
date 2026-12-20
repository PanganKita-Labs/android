plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.pangankitalabs.pangankita"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Keep this application ID stable after the first public release.
        applicationId = "com.pangankitalabs.pangankita"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Release signing is opt-in and reads credentials only from the
    // ephemeral GitHub Actions environment; no signing secrets enter Git.
    // Never fall back to debug signing for a distributable APK.
    val releaseKeystorePath = System.getenv("ANDROID_RELEASE_KEYSTORE_PATH")
    val releaseStorePassword = System.getenv("ANDROID_RELEASE_STORE_PASSWORD")
    val releaseKeyAlias = System.getenv("ANDROID_RELEASE_KEY_ALIAS")
    val releaseKeyPassword = System.getenv("ANDROID_RELEASE_KEY_PASSWORD")
    val hasReleaseSigning = listOf(
        releaseKeystorePath,
        releaseStorePassword,
        releaseKeyAlias,
        releaseKeyPassword,
    ).all { !it.isNullOrBlank() }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                storeFile = file(releaseKeystorePath!!)
                storePassword = releaseStorePassword
                keyAlias = releaseKeyAlias
                keyPassword = releaseKeyPassword
            }
        }
    }

    buildTypes {
        release {
            if (hasReleaseSigning) {
                signingConfig = signingConfigs.getByName("release")
            }
            // Without signing secrets this build type remains unsigned.
            // The manual beta workflow requires valid secrets and verifies
            // the signing certificate before uploading any release asset.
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

androidComponents {
    onVariants(selector().withBuildType("release")) { variant ->
        // The GitHub APK carries every ABI. Extracting one ABI at install still
        // costs less space than storing all three uncompressed. Keep direct
        // loading for single-ABI APKs and Play's bundle-generated splits.
        val targets = providers.gradleProperty("target-platform").orNull
        if (variant.outputs.size == 1 && (targets == null || ',' in targets)) {
            variant.packaging.jniLibs.useLegacyPackaging.set(true)
        }
    }
}

// Compressed Flutter assets include the licensed Satoshi files. Keep them
// out of the Gradle build cache shared with pull request runners.
tasks.configureEach {
    if (name == "compressDebugAssets") {
        outputs.doNotCacheIf("Contains licensed fonts") { true }
    }
}
