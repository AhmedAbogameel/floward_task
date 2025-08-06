class Validator {
  static bool get _isAR => false;

  static String? empty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "حقل فارغ" : "Empty field";
    }
    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "ادخل الاسم" : "Enter name";
    } else if (value.length < 2) {
      return _isAR
          ? "يجب ان يتكون الاسم علي حرفين عالاقل"
          : "Name must be at least 2 characters";
    } else if (value.length > 30) {
      return _isAR
          ? "يجب ان يتكون الاسم علي ٣٠ حرف عالاكثر"
          : "Name must be at most 30 characters";
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "ادخل كلمة المرور" : "Enter password";
    } else if (value.length < 6) {
      return _isAR
          ? "كلمة المرور يجب ان تكون 6 احرف عالاقل"
          : "Password must be at least 6 characters";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "ادخل البريد الالكتروني" : "Enter email";
    } else if (!RegExp(
      r"""
^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+""",
    ).hasMatch(value)) {
      return _isAR ? "البريد االالكتروني غير صحيح" : "Invalid email";
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "ادخل رقم الجوال" : "Enter phone number";
    } else if (value.length < 8 || value.length > 12) {
      return _isAR ? "الرقم غير صحيح" : 'Invalid phone number';
    }
    return null;
  }

  static String? passwordConfirmation({
    required String? password,
    required String? value,
  }) {
    if (value == null || value.trim().isEmpty) {
      return _isAR ? "ادخل كلمة المرور" : "Enter password";
    } else if (value != password) {
      return _isAR ? "كلمتا المرور غير متطابقتان" : "Passwords do not match";
    }
    return null;
  }
  //
  // static String? iban(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return tr("empty_field");
  //   }
  //   final RegExp ibanPattern = RegExp(r'^[A-Z]{2}\d{2}[A-Z0-9]{1,30}$');
  //   if (!ibanPattern.hasMatch(value)) {
  //     return 'invalid_iban'.tr();
  //   }
  //   return null;
  // }

  // static String? bankAccountNumber(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return tr("empty_field");
  //   }
  //   final RegExp accountNumberPattern = RegExp(r'^[0-9]{9,20}$');
  //   if (!accountNumberPattern.hasMatch(value)) {
  //     return 'invalid_bank_account_number'.tr();
  //   }
  //   return null;
  // }
}
