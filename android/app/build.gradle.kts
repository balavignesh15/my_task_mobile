import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}


val localProperties = Properties()
val propertiesFile = project.rootDir.resolve("key.properties")
if (propertiesFile.exists()) {
    propertiesFile.inputStream().use { localProperties.load(it) }
}


android {
    namespace = "com.test.my_mobile_task"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

  
    signingConfigs {
     
        create("release") {
            storeFile = file(localProperties.getProperty("storeFile"))
            storePassword = localProperties.getProperty("storePassword")
            keyAlias = localProperties.getProperty("keyAlias")
            keyPassword = localProperties.getProperty("keyPassword")
        }
    }


    defaultConfig {
       
        applicationId = "com.test.my_mobile_task"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
          
            signingConfig = signingConfigs.getByName("release") 
            isMinifyEnabled = true
          
        }
        
      
        // debug {
        //     signingConfig = signingConfigs.getByName("debug")
        // }
    }
}

flutter {
    source = "../.."
}