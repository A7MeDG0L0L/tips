# Instructions for Setting Up Release Signing

## Current Status
Your app can now build successfully with debug signing. For Google Play Store submission, you need to set up proper release signing.

## Steps to Complete Release Signing:

1. **Update key.properties with your actual keystore password:**
   
   Edit `android/key.properties` and replace the placeholder values:
   ```
   storePassword=YOUR_ACTUAL_KEYSTORE_PASSWORD
   keyPassword=YOUR_ACTUAL_KEYSTORE_PASSWORD
   keyAlias=upload
   storeFile=/Users/aramex/upload-keystore.jks
   ```

2. **Update build.gradle.kts for release signing:**
   
   Replace the current buildTypes section in `android/app/build.gradle.kts` with:
   ```kotlin
   buildTypes {
       release {
           signingConfig = signingConfigs.getByName("release")
           isMinifyEnabled = true
           isShrinkResources = true
           proguardFiles(
               getDefaultProguardFile("proguard-android-optimize.txt"),
               "proguard-rules.pro"
           )
       }
   }
   ```

3. **Add the signing configuration back:**
   
   Add this after the kotlinOptions block in `android/app/build.gradle.kts`:
   ```kotlin
   signingConfigs {
       create("release") {
           keyAlias = keystoreProperties["keyAlias"] as String?
           keyPassword = keystoreProperties["keyPassword"] as String?
           storeFile = keystoreProperties["storeFile"]?.let { file(it) }
           storePassword = keystoreProperties["storePassword"] as String?
       }
   }
   ```

4. **Add the properties loading code:**
   
   Add this after the plugins block:
   ```kotlin
   import java.util.Properties
   
   val keystoreProperties = Properties()
   val keystorePropertiesFile = rootProject.file("key.properties")
   if (keystorePropertiesFile.exists()) {
       keystoreProperties.load(keystorePropertiesFile.inputStream())
   }
   ```

## Security Note:
- Never commit the `key.properties` file with real passwords to version control
- Add `android/key.properties` to your `.gitignore` file
- Keep your keystore file (`upload-keystore.jks`) secure and backed up

## Building for Release:
Once you've set up proper signing:
- APK: `flutter build apk --release`
- App Bundle (for Play Store): `flutter build appbundle --release`
