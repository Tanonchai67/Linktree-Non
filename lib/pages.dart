// 📦 โหลดชุดเครื่องมือหลักของ Flutter (Material Design) สำหรับสร้างหน้าตาแอป
import 'package:flutter/material.dart';
// 📦 โหลด Package เสริมที่เราติดตั้งไว้ สำหรับใช้คำสั่งเปิดลิงก์ไปยังแอปอื่น
import 'package:url_launcher/url_launcher.dart';

// สร้างคลาสหลักของแอป ใช้ StatelessWidget เพราะหน้านี้แค่แสดงข้อมูล ไม่มีการคำนวณหรือเปลี่ยนค่าใดๆ
class MyLinkTreeApp extends StatelessWidget {
  const MyLinkTreeApp({super.key});

  // ฟังก์ชัน build คือจุดที่ Flutter จะเข้ามาอ่านเพื่อวาดหน้าจอ
  @override
  Widget build(BuildContext context) {
    // MaterialApp คือ โครงสร้างพื้นฐานที่สุดของแอป Flutter
    return MaterialApp(
      debugShowCheckedModeBanner: false, // (แถม) ปิดป้ายคำว่า DEBUG มุมขวาบน
      // Scaffold เปรียบเสมือนกระดาษวาดเขียน 1 หน้า
      home: Scaffold(
        backgroundColor: Colors
            .pink[50], // 🎨 กำหนดสีพื้นหลังของแอป (เลข 50 คือความอ่อนของสี)
        // SingleChildScrollView สำคัญมาก! ช่วยให้หน้าจอใช้นิ้วเลื่อนขึ้น-ลงได้ ป้องกันปัญหาเนื้อหาล้นจอตอนจอเล็ก
        body: SingleChildScrollView(
          // Column คือการนำ Widget (สิ่งของ) มาเรียงต่อกันจาก "บนลงล่าง"
          child: Column(
            // จัดให้เนื้อหาทั้งหมดอยู่ในระดับ "กึ่งกลาง" ของหน้าจอ
            mainAxisAlignment: MainAxisAlignment.center,

            // children คือลิสต์ของสิ่งของที่เราจะเอามาเรียงใน Column
            children: [
              // SizedBox ใช้สำหรับดันช่องว่างให้ห่างกัน (เหมือนการเคาะ Enter ใน Word)
              const SizedBox(height: 40),

              // 1. ส่วนรูปโปรไฟล์
              const CircleAvatar(
                radius: 100.0, // กำหนดขนาดความใหญ่ของวงกลม
                backgroundImage: AssetImage('assets/images/doraemon.webp'),
              ),
              const SizedBox(height: 15), // เว้นระยะห่างใต้รูป
              // 2. ส่วนชื่อและคำอธิบาย (Bio)
              const Text(
                'ธนนชัย กาญจนกิตติวัฒน์', // ✏️ ข้อความที่จะแสดง
                style: TextStyle(
                  // 🎨 การตกแต่งข้อความ
                  fontSize: 24.0, // ขนาดตัวอักษร
                  fontWeight: FontWeight.bold, // ทำตัวหนา
                  color: Colors.black87, // สีตัวอักษร
                ),
              ),
              const SizedBox(height: 5), // เว้นระยะห่างนิดนึงระหว่างชื่อกับ Bio
              Text(
                'สุดหล่อในโลกและจักรวาล',
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey[700],
                ), // ปรับตัวอักษรให้เล็กลงและสีอ่อนลง
              ),
              const SizedBox(height: 30), // เว้นระยะห่างก่อนเริ่มปุ่มกด
              // 3. ส่วนปุ่มกดไปยังช่องทางต่างๆ
              // ตรงนี้เราไม่ได้เขียนโค้ดสร้างปุ่มยาวๆ ซ้ำกัน แต่เราใช้วิธี "เรียกใช้ฟังก์ชัน" _buildLinkButton ที่เราสร้างไว้ด้านล่างแทน
              _buildLinkButton(
                title: 'Facebook', // ส่งชื่อปุ่มไป
                url: 'https://www.facebook.com/Ta.Non46/', // ส่งลิงก์ไป
                icon: Icons.facebook, // ส่งรูปไอคอนไป
                color: Colors.blue[800]!, // ส่งสีพื้นหลังปุ่มไป
              ),
              _buildLinkButton(
                title: 'Instagram',
                url: 'https://www.instagram.com',
                icon: Icons.camera_alt, // ไอคอนกล้อง
                color: Colors.pink[600]!,
              ),
              _buildLinkButton(
                title: 'YouTube',
                url: 'https://www.youtube.com/@leadern-k3493',
                icon: Icons.play_arrow,
                color: Colors.red[700]!,
              ),
              _buildLinkButton(
                title: 'GitHub',
                url: 'https://github.com/Tanonchai67',
                icon: Icons.code, // ไอคอนปีกกาโค้ด
                color: Colors.black,
              ),

              const SizedBox(height: 40), // เว้นช่องว่างด้านล่างสุดนิดนึง
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // 🛠️ ส่วนฟังก์ชันสร้างปุ่ม (Custom Function)
  // หน้าที่ของมันคือ รับค่าต่างๆ (ชื่อ, ลิงก์, ไอคอน, สี) เข้ามา แล้วประกอบร่างเป็นปุ่มส่งกลับไปแสดงผล
  // ---------------------------------------------------------
  Widget _buildLinkButton({
    required String
    title, // ตัวแปรรับชื่อปุ่ม (required คือ บังคับว่าต้องใส่ค่านี้มาด้วย)
    required String url, // ตัวแปรรับลิงก์เป้าหมาย
    required IconData icon, // ตัวแปรรับรูปไอคอน
    required Color color, // ตัวแปรรับสีปุ่ม
  }) {
    // Padding ช่วยสร้างกรอบระยะห่างรอบๆ ตัวปุ่ม ไม่ให้ปุ่มไปชิดขอบจอเกินไป
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30.0, // ห่างจากขอบซ้าย-ขวา 30
        vertical: 8.0, // ห่างจากด้านบน-ล่าง 8
      ),
      // SizedBox ตรงนี้ใช้เพื่อบังคับขนาดของปุ่ม
      child: SizedBox(
        width: double
            .infinity, // double.infinity คือบังคับให้ปุ่มกว้างยืดเต็มพื้นที่ที่เหลืออยู่
        height: 55.0, // บังคับความสูงของปุ่มให้เท่ากันทุกปุ่ม
        // ElevatedButton คือปุ่มแบบมีสีพื้นหลัง (.icon คือบอกว่าปุ่มนี้จะมีไอคอนด้วยนะ)
        child: ElevatedButton.icon(
          icon: Icon(
            icon,
            color: Colors.white,
            size: 28,
          ), // นำไอคอนที่รับค่ามาแสดง
          label: Text(
            // นำชื่อที่รับค่ามาแสดง
            title,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color, // 🎨 นำสีที่รับค่ามาตั้งเป็นสีพื้นหลังปุ่ม
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                20.0,
              ), // 🔵 ทำให้ขอบปุ่มมีความโค้งมน
            ),
          ),

          // 🚀 onPressed คือ เหตุการณ์ที่จะเกิดขึ้นเมื่อผู้ใช้ "เอานิ้วกดที่ปุ่ม"
          onPressed: () async {
            final Uri uri = Uri.parse(
              url,
            ); // แปลงข้อความ url ธรรมดา ให้กลายเป็นรูปแบบ Uri ที่ระบบอ่านออก

            // ใช้คำสั่ง launchUrl เพื่อเปิดลิงก์
            // LaunchMode.externalApplication คือการสั่งให้เด้งออกไปเปิดแอปนั้นๆ ในเครื่องเลย (เช่น เปิดแอป FB, Youtube)
            if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
              // ถ้าเปิดไม่ได้ ให้แสดงข้อความแจ้งเตือน (เอาไว้เช็ก Error สำหรับนักพัฒนา)
              debugPrint('ไม่สามารถเปิดลิงก์ได้: $url');
            }
          },
        ),
      ),
    );
  }
}
