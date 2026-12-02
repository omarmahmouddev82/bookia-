class AppValidator {
  // email
  static bool isEmailValid(String email) {
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }
  
  // full name
  static String? fullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter full name';
    }

    if (value.trim().length < 3) {
      return 'Full name must be at least 3 characters';
    }

    return null;
  }

  // address
  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your address';
    }

    if (value.trim().length < 5) {
      return 'Address must be at least 5 characters';
    }

    return null;
  }

  // phone
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }

    final phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');

    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Please enter a valid Egyptian phone number';
    }

    return null;
  }
}