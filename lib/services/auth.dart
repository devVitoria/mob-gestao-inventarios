class Auth {
  static final Map<String, String> _users = {
    'admin': '123456',
    'aluno': '123',
    'teste': '258456',  
  };

  static bool authenticate(String user, String pwd){
    final pass = _users[user.trim()];
    return pass != null && pwd == pass;
  }
}