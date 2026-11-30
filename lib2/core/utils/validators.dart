class Validators {
  Validators._();

  static final _emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$');

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'L\'adresse e-mail est obligatoire.';
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return 'Adresse e-mail invalide.';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le mot de passe est obligatoire.';
    }
    if (value.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères.';
    }
    return null;
  }

  static String? notEmpty(String? value, {String field = 'Ce champ'}) {
    if (value == null || value.trim().isEmpty) {
      return '$field est obligatoire.';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return null; // optionnel
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 9) {
      return 'Numéro de téléphone invalide.';
    }
    return null;
  }
}
