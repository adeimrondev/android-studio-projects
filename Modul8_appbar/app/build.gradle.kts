plugins {
    alias(libs.plugins.android.application)
}

android {
    // Sudah disesuaikan dengan nama package modul praktikum
    namespace = "com.example.modul8_appbar"

    // PERBAIKAN: Sintaks pemanggilan SDK diganti ke format standar Android Studio
    compileSdk = 36

    defaultConfig {
        // Sudah disesuaikan dengan nama package modul praktikum
        applicationId = "com.example.modul8_appbar"
        minSdk = 28
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
    }

    // PENAMBAHAN: Fitur View Binding diaktifkan sesuai instruksi langkah ke-13
    buildFeatures {
        viewBinding = true
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
}

dependencies {
    implementation(libs.androidx.core.ktx)
    implementation(libs.androidx.appcompat)
    implementation(libs.material)
    implementation(libs.androidx.activity)
    implementation(libs.androidx.constraintlayout)
    testImplementation(libs.junit)
    androidTestImplementation(libs.androidx.junit)
    androidTestImplementation(libs.androidx.espresso.core)
}