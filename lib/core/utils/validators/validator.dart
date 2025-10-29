
class Validator {
  static  String? isValidEmail(String email){
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if(email.isEmpty) return "El correo no puede estar vacío";
    
    if(!regex.hasMatch(email)) return "Formato no válido";
    
    return null;
  }

  static String? isValidName(String name) {
  final regex = RegExp(r"^[A-Za-zÁÉÍÓÚáéíóúÑñÜü' -]{2,50}$");
  if(name.isEmpty) return "El nombre no puede estar vacío";
    
    if(!regex.hasMatch(name)) return "Formato no válido";
    
    return null;
  }
  static String? isValidLastname(String lastname) {
  final regex = RegExp(r"^[A-Za-zÁÉÍÓÚáéíóúÑñÜü' -]{2,50}$");
  if(lastname.isEmpty) return "El apellido no puede estar vacío";
    
    if(!regex.hasMatch(lastname)) return "Formato no válido";
    
    return null;
  }

  static String? isValidCuil(String cuil) {
  final regex = RegExp(r'^\d{11}$');
   if(cuil.isEmpty) return "El cuil no puede estar vacío";
    
    if(!regex.hasMatch(cuil)) return "Formato no válido";
    
    return null;
}

 static String? isValidPassword(String password){
   final regex = RegExp(r'^.{8,}$');
    if(password.isEmpty) return "La contraseña no puede estar vacía";
    
    if(!regex.hasMatch(password)) return "La contraseña requiere al menos 8 carácteres";
    
    return null;
 }

 
}


