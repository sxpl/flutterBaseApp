// 1. 插件声明 - Kotlin DSL 使用 id() 函数
plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.my_app"
    // 2. SDK 配置 - 从 flutter 对象获取版本
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion
    // 3. 编译选项
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
    // 4. Kotlin 选项
    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.my_app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    // 5. 构建变体维度
    flavorDimensions += "app"
    // 6. 签名配置
    signingConfigs {
        create("dev") {
            keyAlias = "myApp"
            keyPassword = "myApp@2026"
            storeFile = file("./key/myApp.jks")
            storePassword = "myApp@2026"
            enableV2Signing = true// 启用 V2 签名
        }
        create("prod") {
            keyAlias = "myApp"
            keyPassword = "myApp@2026"
            storeFile = file("./key/myApp.jks")
            storePassword = "myApp@2026"
            enableV2Signing = true// 启用 V2 签名
        }
    }
    // 7. 构建类型
    buildTypes {
        debug {
            signingConfig = signingConfigs.getByName("dev")
        }
        release {
            signingConfig = signingConfigs.getByName("prod")
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
    // 8. 产品变体（多渠道打包）
    productFlavors {
        create("dev") {
            applicationId = "com.example.my_app.dev"
            signingConfig = signingConfigs.getByName("dev")
            dimension = "app"
        }
        create("prod") {
            applicationId = "com.example.my_app"
            signingConfig = signingConfigs.getByName("prod")
            dimension = "app"
        }
    }
}

// 9. Flutter 配置
flutter {
    source = "../.."
}