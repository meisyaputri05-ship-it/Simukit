import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_guru_fix_screen.dart';
import 'profil_guru_screen.dart';
import 'buat_tugas_screen.dart';

class DataSiswaMonitoringModel {
  final String nama;
  final int pertemuan;
  final bool asesmenSelesai;
  final String nilai;

  const DataSiswaMonitoringModel({
    required this.nama,
    required this.pertemuan,
    required this.asesmenSelesai,
    required this.nilai,
  });
}

class DataKelasMonitoringModel {
  final String namaKelas;
  final String deskripsi;
  final String kodeKelas;
  final int jumlahSiswa;
  final int persenPertemuan;
  final int persenAsesmen;
  final List<DataSiswaMonitoringModel> daftarSiswa;

  const DataKelasMonitoringModel({
    required this.namaKelas,
    required this.deskripsi,
    required this.kodeKelas,
    required this.jumlahSiswa,
    required this.persenPertemuan,
    required this.persenAsesmen,
    required this.daftarSiswa,
  });
}

class MonitoringKelasScreen extends StatelessWidget {
  const MonitoringKelasScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  static const List<DataKelasMonitoringModel> _daftarKelas = [
    DataKelasMonitoringModel(
      namaKelas: 'Kelas A - Perakitan Komputer',
      deskripsi: 'Dasar-dasar komputer',
      kodeKelas: 'SIM-A240',
      jumlahSiswa: 30,
      persenPertemuan: 75,
      persenAsesmen: 58,
      daftarSiswa: [
        DataSiswaMonitoringModel(
          nama: 'Babaw',
          pertemuan: 1,
          asesmenSelesai: true,
          nilai: '80/100',
        ),
        DataSiswaMonitoringModel(
          nama: 'Dudi',
          pertemuan: 1,
          asesmenSelesai: false,
          nilai: '-',
        ),
        DataSiswaMonitoringModel(
          nama: 'Maung',
          pertemuan: 1,
          asesmenSelesai: true,
          nilai: '100/100',
        ),
      ],
    ),
    DataKelasMonitoringModel(
      namaKelas: 'Kelas B - Multimedia',
      deskripsi: 'Desain Media Digital',
      kodeKelas: 'SIM-B109',
      jumlahSiswa: 26,
      persenPertemuan: 82,
      persenAsesmen: 65,
      daftarSiswa: [
        DataSiswaMonitoringModel(
          nama: 'Raka',
          pertemuan: 2,
          asesmenSelesai: true,
          nilai: '90/100',
        ),
        DataSiswaMonitoringModel(
          nama: 'Sinta',
          pertemuan: 1,
          asesmenSelesai: false,
          nilai: '-',
        ),
        DataSiswaMonitoringModel(
          nama: 'Nadia',
          pertemuan: 2,
          asesmenSelesai: true,
          nilai: '85/100',
        ),
      ],
    ),
    DataKelasMonitoringModel(
      namaKelas: 'Kelas C - Pemrograman',
      deskripsi: 'Pemrograman Dasar',
      kodeKelas: 'SIM-C507',
      jumlahSiswa: 24,
      persenPertemuan: 68,
      persenAsesmen: 50,
      daftarSiswa: [
        DataSiswaMonitoringModel(
          nama: 'Bagas',
          pertemuan: 1,
          asesmenSelesai: true,
          nilai: '88/100',
        ),
        DataSiswaMonitoringModel(
          nama: 'Fajar',
          pertemuan: 1,
          asesmenSelesai: false,
          nilai: '-',
        ),
        DataSiswaMonitoringModel(
          nama: 'Laras',
          pertemuan: 2,
          asesmenSelesai: true,
          nilai: '95/100',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Stack(
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _HeaderMonitoringSimuKitWidget(
                        title: 'Monitoring Kelas',
                      ),
                      const SizedBox(height: 20),

                      // 3 Kartu Statistik Atas
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              labelAtas: 'Total Kelas',
                              angka: '3',
                              labelBawah: 'Aktif',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildStatCard(
                              labelAtas: 'Total Siswa',
                              angka: '80',
                              labelBawah: 'Terdaftar',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildStatCard(
                              labelAtas: 'Perlu Dicek',
                              angka: '20',
                              labelBawah: 'Belum Tuntas',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'Daftar Kelas',
                        style: GoogleFonts.baloo2(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 12),

                      ..._daftarKelas.map((kelas) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _buildKelasCard(context, kelas),
                        );
                      }),
                    ],
                  ),
                ),

                // Floating Bottom Navbar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 18,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: ebonyClay, width: 1.6),
                        boxShadow: const [
                          BoxShadow(
                            color: ebonyClay,
                            offset: Offset(0, 3),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _navIcon(
                            icon: Icons.home_outlined,
                            isActive: false,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const DashboardGuruFilledScreen(),
                                ),
                                (_) => false,
                              );
                            },
                          ),
                          const SizedBox(width: 18),
                          _navIcon(
                            icon: Icons.add_circle_outline_rounded,
                            isActive: false,
                            onTap: () {
                              tampilkanDialogBuatTugasAtauAsesmen(context);
                            },
                          ),
                          const SizedBox(width: 18),
                          _navIcon(
                            icon: Icons.present_to_all_rounded,
                            isActive: true,
                            onTap: () {},
                          ),
                          const SizedBox(width: 18),
                          _navIcon(
                            icon: Icons.account_circle_outlined,
                            isActive: false,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ProfilGuruScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navIcon({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Icon(
        icon,
        size: 30,
        color: isActive ? ebonyClay : tealBlue,
      ),
    );
  }

  Widget _buildStatCard({
    required String labelAtas,
    required String angka,
    required String labelBawah,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
        color: ebonyClay,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            labelAtas,
            textAlign: TextAlign.center,
            style: GoogleFonts.baloo2(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: almond,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            angka,
            style: GoogleFonts.baloo2(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: almond,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            labelBawah,
            textAlign: TextAlign.center,
            style: GoogleFonts.baloo2(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: almond,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKelasCard(
    BuildContext context,
    DataKelasMonitoringModel kelas,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailKelasScreen(dataKelas: kelas),
          ),
        );
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: almond,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    kelas.namaKelas,
                    style: GoogleFonts.baloo2(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  kelas.kodeKelas,
                  style: GoogleFonts.baloo2(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: ebonyClay,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              '${kelas.deskripsi} (${kelas.jumlahSiswa} Siswa)',
              style: GoogleFonts.baloo2(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: ebonyClay.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Lihat Monitoring',
                  style: GoogleFonts.baloo2(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_right_alt_rounded,
                  color: ebonyClay,
                  size: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailKelasScreen extends StatefulWidget {
  final DataKelasMonitoringModel dataKelas;

  const DetailKelasScreen({super.key, required this.dataKelas});

  @override
  State<DetailKelasScreen> createState() => _DetailKelasScreenState();
}

class _DetailKelasScreenState extends State<DetailKelasScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color lightCarminePink = Color(0xFFD96D6D);
  static const Color tealBlue = Color(0xFF145374);

  final TextEditingController _searchController = TextEditingController();
  String _kataKunci = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<DataSiswaMonitoringModel> siswaTersaring = widget
        .dataKelas.daftarSiswa
        .where(
          (s) => s.nama.toLowerCase().contains(_kataKunci.trim().toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _HeaderMonitoringSimuKitWidget(title: 'Detail Kelas'),
                  const SizedBox(height: 18),

                  // Judul Kelas + Tombol Panah Kembali
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.dataKelas.namaKelas
                                  .replaceFirst(' - ', ' — '),
                              style: GoogleFonts.baloo2(
                                fontSize: 18.5,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${widget.dataKelas.deskripsi} · Kode ${widget.dataKelas.kodeKelas}',
                              style: GoogleFonts.baloo2(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: ebonyClay.withOpacity(0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(12),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.arrow_back_rounded,
                            color: tealBlue,
                            size: 34,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // 3 Kartu Ringkasan Detail Kelas
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailStatCard(
                          labelAtas: 'Jumlah Siswa',
                          nilaiUtama: '${widget.dataKelas.jumlahSiswa}',
                          labelBawah: 'Terdaftar',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildDetailStatCard(
                          labelAtas: 'Pertemuan Selesai',
                          nilaiUtama: '${widget.dataKelas.persenPertemuan}%',
                          labelBawah: 'Rata-rata kelas',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildDetailStatCard(
                          labelAtas: 'Asesmen Selesai',
                          nilaiUtama: '${widget.dataKelas.persenAsesmen}%',
                          labelBawah: 'Rata-rata kelas',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  Text(
                    'Progress Siswa',
                    style: GoogleFonts.baloo2(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Search Bar "Cari nama siswa...."
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 220,
                      height: 36,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) => setState(() => _kataKunci = val),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.baloo2(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: ebonyClay,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Cari nama siswa....',
                          hintStyle: GoogleFonts.baloo2(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: ebonyClay.withOpacity(0.65),
                          ),
                          filled: true,
                          fillColor: oldLace,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 12),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide:
                                const BorderSide(color: ebonyClay, width: 1.3),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide:
                                const BorderSide(color: tealBlue, width: 1.8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Tabel Progress Siswa (Almond Container)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: almond,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // Header Kolom Tabel
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                'Nama',
                                style: GoogleFonts.baloo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                'Pertemuan',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.baloo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Text(
                                'Asesmen',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.baloo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                'Nilai',
                                textAlign: TextAlign.right,
                                style: GoogleFonts.baloo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        if (siswaTersaring.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Text(
                              'Nama siswa tidak ditemukan',
                              style: GoogleFonts.baloo2(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: ebonyClay.withOpacity(0.7),
                              ),
                            ),
                          )
                        else
                          ...siswaTersaring.map((siswa) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      siswa.nama,
                                      style: GoogleFonts.baloo2(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: ebonyClay,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${siswa.pertemuan}',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.baloo2(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: ebonyClay,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Center(
                                      child: Container(
                                        width: 86,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: siswa.asesmenSelesai
                                              ? saffronMango
                                              : lightCarminePink,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: Text(
                                          siswa.asesmenSelesai
                                              ? '✓ Selesai'
                                              : 'Belum',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.baloo2(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w800,
                                            color: ebonyClay,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      siswa.nilai,
                                      textAlign: TextAlign.right,
                                      style: GoogleFonts.baloo2(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        color: ebonyClay,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailStatCard({
    required String labelAtas,
    required String nilaiUtama,
    required String labelBawah,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
      decoration: BoxDecoration(
        color: ebonyClay,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            labelAtas,
            textAlign: TextAlign.center,
            style: GoogleFonts.baloo2(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: almond,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            nilaiUtama,
            style: GoogleFonts.baloo2(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: almond,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            labelBawah,
            textAlign: TextAlign.center,
            style: GoogleFonts.baloo2(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: almond,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderMonitoringSimuKitWidget extends StatelessWidget {
  final String title;

  const _HeaderMonitoringSimuKitWidget({required this.title});

  @override
  Widget build(BuildContext context) {
    const Color ebonyClay = Color(0xFF252444);
    const Color saffronMango = Color(0xFFEBC558);
    const Color oldLace = Color(0xFFFEF4EA);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ebonyClay, width: 1.6),
        boxShadow: const [
          BoxShadow(
            color: ebonyClay,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/image/logoutama.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                'assets/simukitlanding.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.build_circle_rounded,
                  color: ebonyClay,
                  size: 34,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.baloo2(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: ebonyClay,
              ),
            ),
          ),
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MonitoringHeaderStrokeText(
                text: 'SimuKit',
                fontSize: 16,
                fillColor: oldLace,
                strokeColor: ebonyClay,
                strokeWidth: 2.6,
              ),
              _MonitoringHeaderStrokeText(
                text: 'Simulasi Merakit',
                fontSize: 7.5,
                fillColor: oldLace,
                strokeColor: ebonyClay,
                strokeWidth: 1.8,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MonitoringHeaderStrokeText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  const _MonitoringHeaderStrokeText({
    required this.text,
    required this.fontSize,
    required this.fillColor,
    required this.strokeColor,
    required this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.baloo2(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      height: 1.05,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.round
              ..color = strokeColor,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: fillColor),
        ),
      ],
    );
  }
}