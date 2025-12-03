import 'package:flutter/material.dart';

class AppConstants {
  // Couleurs de l'application
  static const Color primaryColor = Colors.deepPurple;
  static const Color secondaryColor = Colors.purple;
  static const Color errorColor = Colors.red;
  static const Color successColor = Colors.green;

  // Messages d'erreur
  static const String networkError = 'Erreur de connexion réseau';
  static const String unknownError = 'Une erreur inconnue s\'est produite';
  static const String authError = 'Erreur d\'authentification';

  // Messages de succès
  static const String loginSuccess = 'Connexion réussie';
  static const String registerSuccess = 'Inscription réussie';
  static const String logoutSuccess = 'Déconnexion réussie';

  // Textes de l'interface
  static const String appName = 'Flutter Auth App';
  static const String welcomeMessage = 'Bienvenue dans l\'application';
  
  // Durées d'animation
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}