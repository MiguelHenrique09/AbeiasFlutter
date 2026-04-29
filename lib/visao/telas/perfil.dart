import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(360, 690));

    String nome = "Miguel Henrique";
    String email = "miguel@email.com";
    String telefone = "(37) 99999-9999";
    String endereco = "Rua das Abelhas, 123";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Perfil"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: EdgeInsets.all(15.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),

            CircleAvatar(
              radius: 40.r,
              backgroundColor: Colors.orange.shade100,
              child: Icon(Icons.person, size: 40.sp, color: Colors.orange),
            ),

            SizedBox(height: 10.h),

            Text(
              nome,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),

            Text(
              email,
              style: TextStyle(fontSize: 12.sp, color: Colors.black54),
            ),

            SizedBox(height: 20.h),

            _item("Telefone: $telefone"),
            _item("Endereço: $endereco"),

            SizedBox(height: 25.h),

            SizedBox(
              width: double.infinity,
              height: 45.h,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                ),
                onPressed: () {},
                child: Text(
                  "Sair da Conta",
                  style: TextStyle(fontSize: 14.sp, color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(String texto) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Text(texto, style: TextStyle(fontSize: 13.sp)),
          ),
        ],
      ),
    );
  }
}
