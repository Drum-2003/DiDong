import 'package:flutter/material.dart';

import '../api_client.dart';
import '../auth/login_screen.dart';
import '../profile/profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _CaiDatState();
}

class _CaiDatState extends State<SettingsScreen> {
  bool nhanThongBao = true;
  bool cheDoToi = false;
  bool thongBaoDangNhap = true;
  String ngonNgu = 'Tiếng Việt';
  String coChu = 'Vừa';

  void hienLuaChon(String tieuDe, List<String> danhSach) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  tieuDe,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(height: 1),
              ...danhSach.map((luaChon) {
                final isSelected =
                    (tieuDe == 'Ngôn ngữ' ? ngonNgu : coChu) == luaChon;
                return ListTile(
                  title: Text(luaChon),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Color(0xFF173D70))
                      : null,
                  onTap: () {
                    setState(() {
                      if (tieuDe == 'Ngôn ngữ') {
                        ngonNgu = luaChon;
                      } else {
                        coChu = luaChon;
                      }
                    });
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void xacNhanDangXuat() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Đăng xuất'),
          content: const Text('Bạn có chắc chắn muốn đăng xuất không?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                ApiClient.clearToken();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text('Đăng xuất'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text(
          'Cài đặt',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF173D70),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          // Nhóm cài đặt thông báo & giao diện
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              'TÙY CHỌN HỆ THỐNG',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.notifications_outlined,
                    color: Color(0xFF173D70),
                  ),
                  title: const Text('Nhận thông báo đơn hàng'),
                  subtitle: const Text('Cập nhật trạng thái đơn và khuyến mãi'),
                  value: nhanThongBao,
                  onChanged: (value) {
                    setState(() {
                      nhanThongBao = value;
                    });
                  },
                ),
                const Divider(height: 1, indent: 56),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.dark_mode_outlined,
                    color: Color(0xFF173D70),
                  ),
                  title: const Text('Chế độ tối'),
                  subtitle: const Text('Giao diện tối giúp dịu mắt ban đêm'),
                  value: cheDoToi,
                  onChanged: (value) {
                    setState(() {
                      cheDoToi = value;
                    });
                  },
                ),
                const Divider(height: 1, indent: 56),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.security_outlined,
                    color: Color(0xFF173D70),
                  ),
                  title: const Text('Nhớ phiên đăng nhập'),
                  subtitle: const Text('Lưu token đăng nhập trên thiết bị'),
                  value: thongBaoDangNhap,
                  onChanged: (value) {
                    setState(() {
                      thongBaoDangNhap = value;
                    });
                  },
                ),
              ],
            ),
          ),

          // Nhóm ứng dụng
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'ỨNG DỤNG & NGÔN NGỮ',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language, color: Color(0xFF173D70)),
                  title: const Text('Ngôn ngữ'),
                  subtitle: Text(ngonNgu),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    hienLuaChon('Ngôn ngữ', ['Tiếng Việt', 'English']);
                  },
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(
                    Icons.text_fields,
                    color: Color(0xFF173D70),
                  ),
                  title: const Text('Cỡ chữ hiển thị'),
                  subtitle: Text(coChu),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    hienLuaChon('Cỡ chữ', ['Nhỏ', 'Vừa', 'Lớn']);
                  },
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: Color(0xFF173D70),
                  ),
                  title: const Text('Về ứng dụng ShopEasy'),
                  subtitle: const Text('Phiên bản 1.0.0 • DummyJSON Store'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) {
                        return Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Center(
                                child: Text(
                                  'Thông tin ứng dụng',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text('Ứng dụng: ShopEasy Flutter Store'),
                              const SizedBox(height: 6),
                              const Text('Nguồn dữ liệu: DummyJSON REST API'),
                              const SizedBox(height: 6),
                              const Text(
                                'Sinh viên thực hiện: Nguyễn Đại Anh Đạt',
                              ),
                              const SizedBox(height: 6),
                              const Text('Mã sinh viên: 23T1020097'),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF173D70),
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Đóng'),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),

          // Nhóm tài khoản
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'TÀI KHOẢN',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: Color(0xFF173D70),
              ),
              title: const Text('Hồ sơ cá nhân'),
              subtitle: const Text('Xem và quản lý thông tin DummyJSON'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton.icon(
              onPressed: xacNhanDangXuat,
              icon: const Icon(Icons.logout, color: Colors.redAccent),
              label: const Text(
                'Đăng xuất',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.redAccent),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
