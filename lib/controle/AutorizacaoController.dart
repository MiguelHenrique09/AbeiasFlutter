import 'package:trailer_dm/modelo/Autorizacao.dart';
import 'package:trailer_dm/modelo/Usuario.dart';
import 'package:trailer_dm/controle/LocalStorageService.dart';

class AutorizacaoController {
  static final LocalStorageService _storage = LocalStorageService();

  // Verifica usuário/senha contra os cadastrados localmente (simula uma API)
  static Future<bool> verificaAutorizacaoOnline(Autorizacao auth) async {
    await Future.delayed(const Duration(seconds: 1)); // simula latência de rede

    final usuarios = await _storage.carregarUsuarios();
    final encontrado = usuarios.any(
      (u) => u.usuario == auth.usuario && u.senha == auth.senha,
    );

    if (encontrado) {
      final authRetorno = Autorizacao(
        usuario: auth.usuario,
        senha: '',
        tokenAutorizacao: 'token-simulado-${auth.usuario}',
      );
      await _storage.salvarAutorizacao(authRetorno);
      return true;
    }
    return false;
  }

  // Cadastra um novo usuário; retorna false se o usuário já existir
  static Future<bool> cadastrarUsuario(Usuario usuario) async {
    final existe = await _storage.usuarioExiste(usuario.usuario);
    if (existe) return false;
    await _storage.cadastrarUsuario(usuario);
    return true;
  }

  static Future<void> desgravaAutorizacao() async {
    await _storage.desgravarAutorizacao();
  }

  static Future<bool> verificaAutorizacaoOffline() async {
    return await _storage.verificaLogado();
  }
}
