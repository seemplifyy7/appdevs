plugins {
    alias(libs.plugins.android.application)
}

android {
    namespace = "com.example.newapp"
    compileSdk = 37

    defaultConfig {
        applicationId = "com.example.newapp"
        minSdk = 24
        targetSdk = 35
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
}

dependencies {
    implementation(libs.androidx.appcompat)
    implementation(libs.androidx.core.ktx)
    implementation(libs.material)
}