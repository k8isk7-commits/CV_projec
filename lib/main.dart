import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'السيرة الشخصية',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Arial',

      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('السيرة الشخصية'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // صورة شخصية
            Center(
              child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/salem.jpg'), // ضع الصورة داخل مجلد assets
              ),
            ),
            const SizedBox(height: 15),

            // الاسم
            const Text(
              'سالم مروان محيور',
              style: TextStyle(
                fontSize: 26,

                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),

            // الوظيفة
            const Text(
              'مطور تطبيقات الموبايل',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),

            // بريد إلكتروني
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.email, color: Colors.teal),
                SizedBox(width: 8),
                Text(
                  'salemmarwan255@gmail.com',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // معلومات إضافية
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'معلومات عامة',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.location_on, color: Colors.teal),
                      title: Text('الموقع'),
                      subtitle: Text('تريم _ حضرموت _ اليمن'),
                    ),
                    ListTile(
                      leading: Icon(Icons.work, color: Colors.teal),
                      title: Text('الخبرة'),
                      subtitle: Text('خمس سنوات في تطوير تطبيقات Flutter'),
                    ),
                    ListTile(
                      leading: Icon(Icons.school, color: Colors.teal),
                      title: Text('المؤهل'),
                      subtitle: Text('بكالوريوس في تقنية المعلومات _ تطوير تطبيقات الموبايل'),
                    ),
                  ],
                ),
              ),
            ),

            // نبذة مختصرة
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'نبذة عني',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,

                      ),
                    ),
                    Divider(),
                    Text(
                      'أنا مطور تطبيقات متخصص في فلتر ولدي شغف كبير بتصميم واجهات المستخدم الذكية وتجربة المستخدم البسيطة. أحب التعلم المستمر ومشاركة المعرفة مع الآخرين.',
                      style: TextStyle(fontSize: 16, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}