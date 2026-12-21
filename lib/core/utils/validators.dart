class Validators {
  Validators._();

  // Validate full name
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }

    if (value.trim().length < 3) {
      return 'Name must contain at least 3 characters';
    }

    if (!RegExp(r"^[a-zA-Z\s.'-]+$").hasMatch(value.trim())) {
      return 'Please enter a valid name';
    }

    return null;
  }

  // Validate email
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email address';
    }

    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  // Validate password
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Include at least one uppercase letter';
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Include at least one lowercase letter';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Include at least one number';
    }

    return null;
  }

  // Validate password confirmation
  static String? validateConfirmPassword(
    String? value,
    String originalPassword,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != originalPassword) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Validate phone number
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }

    final phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');

    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  // Validate required fields
  static String? validateRequired(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  // Validate vehicle registration number
  static String? validateVehicleNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your vehicle registration number';
    }

    final trimmed = value.trim();

    final validCharsRegex = RegExp(r'^[a-zA-Z0-9\s-]+$');
    if (!validCharsRegex.hasMatch(trimmed)) {
      return 'Vehicle number should only contain letters, numbers, hyphens, and spaces';
    }

    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(trimmed);
    final hasDigit = RegExp(r'[0-9]').hasMatch(trimmed);

    if (!hasLetter || !hasDigit) {
      return 'Vehicle number must contain both letters and numbers (e.g. ABC-123)';
    }

    if (trimmed.length < 3 || trimmed.length > 15) {
      return 'Please enter a valid vehicle registration number (3 to 15 characters)';
    }

    return null;
  }
}
