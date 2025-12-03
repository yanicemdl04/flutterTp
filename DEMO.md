# Démonstration de l'Application Flutter Auth

## Structure de l'Application

L'application comprend 3 écrans principaux :

### 1. 📱 Écran d'Inscription (`RegisterScreen`)
- **Localisation** : `lib/screens/register_screen.dart`
- **Fonctionnalités** :
  - Formulaire avec validation (Nom, Email, Mot de passe)
  - Inscription par email/mot de passe
  - Boutons d'inscription sociale : Google, Facebook, Twitter, Apple
  - Navigation vers l'écran de connexion
  - Gestion d'erreurs avec messages en français

### 2. 🔐 Écran de Connexion (`LoginScreen`)
- **Localisation** : `lib/screens/login_screen.dart`
- **Fonctionnalités** :
  - Formulaire de connexion (Email, Mot de passe)
  - Connexion par email/mot de passe
  - Boutons de connexion sociale : Google, Facebook, Twitter, Apple
  - Navigation vers l'écran d'inscription
  - Validation côté client et gestion d'erreurs

### 3. 🏠 Écran d'Accueil (`HomeScreen`)
- **Localisation** : `lib/screens/home_screen.dart`
- **Fonctionnalités** :
  - Page protégée (accessible uniquement après authentification)
  - Affichage du message de bienvenue avec nom/email
  - Informations détaillées du compte utilisateur
  - Bouton de déconnexion
  - Redirection automatique vers la connexion après déconnexion

## Services et Utilitaires

### 🔧 Service d'Authentification (`AuthService`)
- **Localisation** : `lib/services/auth_service.dart`
- **Méthodes** :
  - `signUpWithEmail()` - Inscription email/mot de passe
  - `signInWithEmail()` - Connexion email/mot de passe
  - `signInWithGoogle()` - Connexion Google
  - `signInWithFacebook()` - Connexion Facebook
  - `signInWithTwitter()` - Connexion Twitter
  - `signInWithApple()` - Connexion Apple
  - `signOut()` - Déconnexion complète
  - Gestion centralisée des erreurs Firebase

### 🛡️ Wrapper d'Authentification (`AuthWrapper`)
- **Localisation** : `lib/widgets/auth_wrapper.dart`
- **Fonctionnalité** : Navigation sécurisée basée sur l'état d'authentification

### ✅ Validateurs (`Validators`)
- **Localisation** : `lib/utils/validators.dart`
- **Validations** : Email, mot de passe, nom, champs requis

## Navigation et Sécurité

### Routes Définies
- `/login` → `LoginScreen`
- `/register` → `RegisterScreen`
- `/home` → `HomeScreen` (protégée)

### Protection des Routes
- L'`AuthWrapper` écoute les changements d'état d'authentification
- Redirection automatique selon l'état de connexion
- Écran de chargement pendant la vérification

## Gestion des Erreurs

### Erreurs Firebase Auth Gérées
- `weak-password` → "Le mot de passe est trop faible."
- `email-already-in-use` → "Un compte existe déjà avec cette adresse email."
- `user-not-found` → "Aucun utilisateur trouvé avec cette adresse email."
- `wrong-password` → "Mot de passe incorrect."
- `invalid-email` → "Adresse email invalide."
- `user-disabled` → "Ce compte utilisateur a été désactivé."
- `too-many-requests` → "Trop de tentatives. Réessayez plus tard."

### Validation Côté Client
- Email : Format valide requis
- Mot de passe : Minimum 6 caractères
- Nom : Minimum 2 caractères
- Champs obligatoires : Vérification de saisie

## Test de l'Application

### Étapes de Test
1. **Lancer l'application** : `flutter run`
2. **Tester l'inscription** :
   - Saisir des données invalides → Voir les messages d'erreur
   - Créer un compte avec email/mot de passe
   - Tester les boutons sociaux (nécessite configuration)
3. **Tester la connexion** :
   - Se connecter avec les identifiants créés
   - Tester la validation des champs
4. **Tester l'écran d'accueil** :
   - Vérifier l'affichage des informations utilisateur
   - Tester la déconnexion

### Fonctionnalités Démontrées
✅ Inscription complète avec validation
✅ Connexion sécurisée
✅ Navigation protégée
✅ Gestion d'erreurs en français
✅ Interface utilisateur intuitive
✅ Intégration Firebase complète
✅ Support multi-fournisseurs d'authentification

## Configuration Requise

Avant de tester les fournisseurs sociaux, consultez `CONFIGURATION.md` pour :
- Configuration Firebase
- Clés API des fournisseurs sociaux
- Configuration Android/iOS spécifique