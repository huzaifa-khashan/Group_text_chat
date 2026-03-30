import 'package:flutter/material.dart';


class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Text(
                "قائمتي",
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),

          // 🌓 Dark Mode
        

          Divider(),

          // ℹ️ About
          ListTile(
            leading: Icon(Icons.info),
            title: Text("حول التطبيق"),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "تطبيق دردشة نصية جماعية ",
                applicationVersion: "1.0.0",
                children: [Text("تطبيق دردشة جماعية يتيح للمستخدمين إرسال واستقبال الرسائل النصية بشكل فوري والتواصل مع الآخرين بسهولة. باستخدام لغة فلاتر ")],
              );
            },
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.people),
            title: Text("من نحن"),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("من نحن"),
                    content: Text(
                      "أنا مطور فلاتر وأقوم بتصميم تطبيقات الهواتف \n"
                      "رابط صفحتي على الغيب هب \n"
                      "https://github.com/huzaifa-khashan",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("إغلاق"),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.contact_mail),
            title: Text("تواصل معنا"),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("تواصل معنا"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("يمكنك التواصل معنا عبر:"),
                        SizedBox(height: 10),
                        Text(":📧 البريد الإلكتروني "),
                        Text("Huzaifa.Khashan@gmail.com"),
                        Text(":📱 الهاتف "),
                        Text("+963981787496")
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("إغلاق"),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
