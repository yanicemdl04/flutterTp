@echo off
echo Obtention du SHA-1 pour Firebase...
echo.

REM Méthode 1: Via keytool (si disponible)
echo === Méthode 1: keytool ===
keytool -list -v -keystore %USERPROFILE%\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android 2>nul
if %errorlevel% neq 0 (
    echo keytool non disponible ou keystore introuvable
)

echo.
echo === Méthode 2: Gradle signingReport ===
cd android
gradlew signingReport 2>nul
if %errorlevel% neq 0 (
    echo Gradle signingReport échoué
)

echo.
echo === Instructions ===
echo 1. Copier le SHA1 qui commence par: SHA1: XX:XX:XX...
echo 2. Aller sur Firebase Console
echo 3. Project Settings ^> Your apps ^> Android app
echo 4. Add fingerprint ^> Coller le SHA1
echo 5. Télécharger le nouveau google-services.json

pause