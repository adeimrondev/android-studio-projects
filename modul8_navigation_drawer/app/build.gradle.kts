plugins {
    alias(libs.plugins.android.application)
}

android {
    namespace = "com.example.modul8_navigation_drawer"
    compileSdk = 36 // Aman terkendali di API 36 sesuai SDK di laptopmu

    defaultConfig {
        applicationId = "com.example.modul8_navigation_drawer"
        minSdk = 28
        targetSdk = 36 // Sinkron dengan compileSdk
        versionCode = 1
        versionName = "1.0"

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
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

    // === Fitur View Binding Tetap Aktif ===
    buildFeatures {
        viewBinding = true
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

    // === Library Lingkaran Foto ===
    implementation("de.hdodenhof:circleimageview:3.1.0")

    // === Menggunakan Glide via Version Catalog (libs) ===
    implementation(libs.glide)

    // === TAMBAHAN WAJIB: Library Jetpack Navigation Component ===
    implementation("androidx.navigation:navigation-fragment-ktx:2.7.7")
    implementation("androidx.navigation:navigation-ui-ktx:2.7.7")
}