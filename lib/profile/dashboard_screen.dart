import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text(
          'Bảng điều khiển',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF173D70),
        foregroundColor: Colors.white,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              )
            : null,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final soCot = constraints.maxWidth > 600 ? 4 : 2;

                  return GridView.count(
                    crossAxisCount: soCot,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: const [
                      OThongKe(
                        icon: Icons.shopping_bag,
                        soLieu: '119',
                        tieuDe: 'Đơn hàng',
                      ),
                      OThongKe(
                        icon: Icons.account_balance_wallet,
                        soLieu: '42M',
                        tieuDe: 'Doanh thu',
                      ),
                      OThongKe(
                        icon: Icons.people,
                        soLieu: '70',
                        tieuDe: 'Khách hàng',
                      ),
                      OThongKe(
                        icon: Icons.inventory_2,
                        soLieu: '54',
                        tieuDe: 'Sản phẩm',
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Đơn hàng gần đây',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Xem tất cả đơn hàng')),
                      );
                    },
                    child: const Text('Xem tất cả'),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const DonHang(
                  maDon: '#DH001',
                  tenKhach: 'Nguyễn Quốc Bình',
                  sanPham: 'iPhone 15 Pro',
                  hinhAnh: 'https://plus.unsplash.com/premium_photo-1680985551009-05107cd2752c?q=80&w=600',
                  trangThai: 'Đã giao',
                  mauTrangThai: Colors.green,
                ),
                const DonHang(
                  maDon: '#DH002',
                  tenKhach: 'Trần Thị Trang',
                  sanPham: 'Laptop ASUS Gaming',
                  hinhAnh: 'https://images.unsplash.com/photo-1684127987312-43455fd95925?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                  trangThai: 'Đang giao',
                  mauTrangThai: Colors.orange,
                ),
                const DonHang(
                  maDon: '#DH003',
                  tenKhach: 'Nguyễn Hữu Đạt',
                  sanPham: 'AirPod 2',
                  hinhAnh: 'https://images.unsplash.com/photo-1681987971169-2632ef4c11a9?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                  trangThai: 'Chờ xác nhận',
                  mauTrangThai: Colors.blue,
                ),
                const DonHang(
                  maDon: '#DH004',
                  tenKhach: 'Phạm Thị Minh Châu',
                  sanPham: 'Đồng hồ thông minh',
                  hinhAnh: 'https://images.unsplash.com/photo-1731341400851-1a2e0af9842b?q=80&w=1111&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                  trangThai: 'Đã hủy',
                  mauTrangThai: Colors.red,
                ),
              ]),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class OThongKe extends StatelessWidget {
  final IconData icon;
  final String soLieu;
  final String tieuDe;

  const OThongKe({
    super.key,
    required this.icon,
    required this.soLieu,
    required this.tieuDe,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFE8F0FE),
              child: Icon(icon, color: const Color(0xFF2463EB), size: 20),
            ),
            Text(
              soLieu,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              tieuDe,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class DonHang extends StatelessWidget {
  final String maDon;
  final String tenKhach;
  final String sanPham;
  final String hinhAnh;
  final String trangThai;
  final Color mauTrangThai;

  const DonHang({
    super.key,
    required this.maDon,
    required this.tenKhach,
    required this.sanPham,
    required this.hinhAnh,
    required this.trangThai,
    required this.mauTrangThai,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                hinhAnh,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: 60,
                    height: 60,
                    child: Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    maDon,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(tenKhach),
                  Text(
                    sanPham,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: mauTrangThai.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                trangThai,
                style: TextStyle(
                  color: mauTrangThai,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
