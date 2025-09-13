plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") // ✅ Firebase
}

android {
    namespace = "com.example.driverapp"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.driverapp"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // ✅ Required for Firebase phone auth (Play Services)
        multiDexEnabled = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        release {
            // TODO: replace with your own signing config for production
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // ✅ Google Maps
    implementation("com.google.android.gms:play-services-maps:19.2.0")

    // ✅ Firebase BOM (Bill of Materials) → keeps versions aligned
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))  // Use the latest compatible version

    // ✅ Firebase dependencies (versions auto-managed by BOM)
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-firestore")

    // ✅ Optional: Play Services for phone number verification
    implementation("com.google.android.gms:play-services-auth:21.2.0")

    // ✅ Support for multiDex (in case of 64K methods limit)
    implementation("androidx.multidex:multidex:2.0.1")
}

