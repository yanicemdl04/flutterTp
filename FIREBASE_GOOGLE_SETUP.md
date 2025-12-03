# 🔥 Configuration Firebase + Google Sign-In - Guide Complet

## ✅ **ÉTAPE 1 : Firebase Console**

### 1.1 Activer Google Sign-In
```
1. https://console.firebase.google.com/
2. Projet "l4fasi"
3. Authentication → Sign-in method
4. Google → Enable → Save
```

## ✅ **ÉTAPE 2 : Obtenir SHA-1 Android**

### Méthode A : Android Studio
```
1. Ouvrir Android Studio
2. File → Open → Sélectionner dossier "android"
3. Gradle → app → Tasks → android → signingReport
4. Copier SHA1 dans la console
```

### Méthode B : Ligne de commande
```bash
# Dans le dossier flutterapp
cd android
gradlew signingReport# créer le keystore debug (si absent)
keytool -genkeypair -alias androiddebugkey -keypass android -storepass android `
 -keystore $env:USERPROFILE\.android\debug.keystore -dname "CN=Android Debug,O=Android,C=US" `
 -keyalg RSA -keysize 2048 -validity 10000

# afficher le SHA-1
keytool -list -v -keystore $env:USERPROFILE\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Méthode C : Keytool (si disponible)
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

## ✅ **ÉTAPE 3 : Ajouter SHA-1 à Firebase**

```
1. Firebase Console → Project Settings (roue dentée)
2. Your apps → Android app (com.example.flutterapp)
3. SHA certificate fingerprints → Add fingerprint
4. Coller votre SHA1 (format: XX:XX:XX:XX...)
5. Save
```

## ✅ **ÉTAPE 4 : Télécharger google-services.json**

```
1. Même page → Download google-services.json
2. Remplacer android/app/google-services.json
3. Le nouveau fichier contient les clés OAuth
```

## ✅ **ÉTAPE 5 : Vérifier la Configuration**

### 5.1 Vérifier pubspec.yaml
```yaml
dependencies:
  firebase_core: ^3.15.2
  firebase_auth: ^5.7.0
  google_sign_in: ^6.3.0
```

### 5.2 Vérifier android/app/build.gradle.kts
```kotlin
plugins {
    id("com.google.gms.google-services") // ✅ Présent
}
```

### 5.3 Vérifier android/build.gradle.kts
```kotlin
buildscript {
    dependencies {
        classpath("com.google.gms:google-services:4.4.0") // ✅ Présent
    }
}
```

## ✅ **ÉTAPE 6 : Test**

```bash
flutter clean
flutter pub get
flutter run
```

### Actions de test :
1. Lancer l'app
2. Écran de connexion
3. Cliquer bouton "Google" (rouge)
4. Sélectionner compte Google
5. Autoriser l'application
6. Vérifier redirection vers accueil

## 🚨 **Dépannage**

### Erreur : `PlatformException(sign_in_failed)`
**Cause** : SHA-1 manquant ou incorrect
**Solution** : Vérifier SHA-1 dans Firebase Console

### Erreur : `ApiException: 10`
**Cause** : google-services.json pas à jour
**Solution** : Re-télécharger après ajout SHA-1

### Erreur : Popup Google ne s'ouvre pas
**Cause** : Google Sign-In pas activé
**Solution** : Vérifier Authentication → Sign-in method

## 📝 **Checklist Final**

- [ ] Google Sign-In activé dans Firebase
- [ ] SHA-1 ajouté dans Firebase Console  
- [ ] google-services.json téléchargé et remplacé
- [ ] Dependencies à jour dans pubspec.yaml
- [ ] Plugins Google Services configurés
- [ ] App testée avec succès

## 🎯 **Résultat Attendu**

Après configuration complète :
✅ Bouton Google fonctionne
✅ Popup d'authentification Google s'ouvre
✅ Redirection vers écran d'accueil après connexion
✅ Informations utilisateur affichées correctement