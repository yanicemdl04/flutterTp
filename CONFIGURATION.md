# Configuration Firebase Authentication

## 1. Configuration Firebase

### Étapes de base :
1. Créer un projet Firebase sur https://console.firebase.google.com/
2. Ajouter votre application Android/iOS au projet
3. Télécharger les fichiers de configuration :
   - `google-services.json` pour Android (dans `android/app/`)
   - `GoogleService-Info.plist` pour iOS (dans `ios/Runner/`)

### Activer les méthodes d'authentification :
Dans la console Firebase > Authentication > Sign-in method, activez :
- Email/Password
- Google
- Facebook
- Twitter
- Apple

## 2. Configuration des fournisseurs sociaux

### Google Sign-In
- Automatiquement configuré via Firebase
- Aucune configuration supplémentaire requise

### Facebook Login
1. Créer une app Facebook sur https://developers.facebook.com/
2. Obtenir l'App ID Facebook
3. Mettre à jour `lib/config/social_auth_config.dart` :
   ```dart
   static const String facebookAppId = 'VOTRE_FACEBOOK_APP_ID';
   ```
4. Configurer Facebook dans Firebase Authentication

### Twitter Login
1. Créer une app Twitter sur https://developer.twitter.com/
2. Obtenir API Key et API Secret
3. Mettre à jour `lib/config/social_auth_config.dart` :
   ```dart
   static const String twitterApiKey = 'VOTRE_TWITTER_API_KEY';
   static const String twitterApiSecret = 'VOTRE_TWITTER_API_SECRET';
   ```
4. Configurer Twitter dans Firebase Authentication

### Apple Sign-In
- Automatiquement configuré via Firebase pour iOS
- Nécessite un compte développeur Apple payant
- Configurer Apple dans Firebase Authentication

## 3. Configuration Android

### Fichier `android/app/build.gradle` :
Ajouter au bas du fichier :
```gradle
apply plugin: 'com.google.gms.google-services'
```

### Fichier `android/build.gradle` :
Ajouter dans dependencies :
```gradle
classpath 'com.google.gms:google-services:4.3.15'
```

### Pour Facebook (Android) :
Ajouter dans `android/app/src/main/res/values/strings.xml` :
```xml
<string name="facebook_app_id">VOTRE_FACEBOOK_APP_ID</string>
<string name="fb_login_protocol_scheme">fbVOTRE_FACEBOOK_APP_ID</string>
```

## 4. Configuration iOS

### Fichier `ios/Runner/Info.plist` :
Ajouter pour Facebook :
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>facebook</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>fbVOTRE_FACEBOOK_APP_ID</string>
        </array>
    </dict>
</array>
<key>FacebookAppID</key>
<string>VOTRE_FACEBOOK_APP_ID</string>
<key>FacebookDisplayName</key>
<string>Nom de votre app</string>
```

## 5. Installation des dépendances

Exécuter dans le terminal :
```bash
flutter pub get
```

## 6. Test de l'application

```bash
flutter run
```

## Notes importantes

- Remplacez tous les placeholders (YOUR_*) par vos vraies clés API
- Testez chaque méthode d'authentification individuellement
- Vérifiez que Firebase est correctement configuré avant de tester
- Les clés de production doivent être sécurisées et ne pas être commitées dans le code source