# Configuration Twitter (X) Sign-In

## 1. Créer une App Twitter

1. **Aller sur** : https://developer.twitter.com/en/portal/dashboard
2. **Créer un compte développeur** si nécessaire
3. **Create Project** → **Create App**
4. **Nom de l'app** : `Flutter Auth App`
5. **Description** : Application d'authentification Flutter

## 2. Configuration de l'App

### Paramètres OAuth 1.0a :
- **Callback URL** : `flutterapp://twitter`
- **Website URL** : `https://yourwebsite.com` (ou placeholder)

### Récupérer les clés :
1. **Keys and tokens** tab
2. Copier **API Key** et **API Secret Key**

## 3. Mise à jour du code

Dans `lib/config/social_auth_config.dart` :
```dart
static const String twitterApiKey = 'VOTRE_API_KEY';
static const String twitterApiSecret = 'VOTRE_API_SECRET';
```

## 4. Configuration Firebase

1. **Firebase Console** → **Authentication** → **Sign-in method**
2. **Twitter** → **Enable**
3. Ajouter **API Key** et **API Secret** de Twitter
4. Copier **Callback URL** de Firebase vers Twitter App

## 5. Configuration Android

Dans `android/app/src/main/AndroidManifest.xml` :
```xml
<activity
    android:name="com.example.flutterapp.MainActivity"
    android:exported="true"
    android:launchMode="singleTop"
    android:theme="@style/LaunchTheme">
    
    <!-- Intent filter existant -->
    
    <!-- Ajouter pour Twitter -->
    <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        <data android:scheme="flutterapp" android:host="twitter" />
    </intent-filter>
</activity>
```

## 6. Configuration iOS

Dans `ios/Runner/Info.plist` :
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>twitter</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>flutterapp</string>
        </array>
    </dict>
</array>
```

## 7. Test

```bash
flutter clean
flutter pub get
flutter run
```

**Actions de test :**
1. Cliquer sur "Twitter (X)" (bouton noir)
2. Autoriser l'application Twitter
3. Vérifier la redirection vers l'écran d'accueil

## Erreurs communes

**Erreur** : `TwitterLoginStatus.error`
**Solution** : Vérifier les clés API et callback URL

**Erreur** : Redirection échoue
**Solution** : Vérifier la configuration des intent-filters Android/iOS