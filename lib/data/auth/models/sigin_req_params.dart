class SigninReqParams {
  final String? id; // nullable
  final String email;
  final String password;

  SigninReqParams({
    this.id, // opsional
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id, // hanya dikirim kalau ada
      'email': email,
      'password': password,
    };
  }
}
