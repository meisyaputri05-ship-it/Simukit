import 'package:flutter/material.dart';
import 'dashboard_guru_temp_screen.dart';
import 'dashboard_guru_fix_screen.dart';
import 'profil_guru_screen.dart';
import 'buat_tugas_screen.dart';

class SiswaMonitoringModel {
  final String nama;
  final String nisn;
  final String nilai;
  final String status;

  const SiswaMonitoringModel({
    required this.nama,
    required this.nisn,
    required this.nilai,
    required this.status,
  });
}

class KelasMonitoringModel {
  final String namaKelas;
  final String kodeKelas;
  final List<SiswaMonitoringModel> daftarSiswa;

  const KelasMonitoringModel({
    required this.namaKelas,
    required this.kodeKelas,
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

  static const List<KelasMonitoringModel> daftarKelas = [
    KelasMonitoringModel(
      namaKelas: 'Kelas XI TKJ 1',
      kodeKelas: 'TKJ2026',
      daftarSiswa: [
        SiswaMonitoringModel(
          nama: 'Ahmad Fauzi',
          nisn: '0081234561',
          nilai: '100/100',
          status: 'Selesai',
        ),
        SiswaMonitoringModel(
          nama: 'Budi Santoso',
          nisn: '0081234562',
          nilai: '95/100',
          status: 'Selesai',
        ),
        SiswaMonitoringModel(
          nama: 'Citra Lestari',
          nisn: '0081234563',
          nilai: '90/100',
          status: 'Selesai',
        ),
        SiswaMonitoringModel(
          nama: 'Dewi Anggraini',
          nisn: '0081234564',
          nilai: '-',
          status: 'Belum',
        ),
      ],
    ),
    KelasMonitoringModel(
      namaKelas: 'Kelas XI TKJ 2',
      kodeKelas: 'TKJ2027',
      daftarSiswa: [
        SiswaMonitoringModel(
          nama: 'Eko Prasetyo',
          nisn: '0081234565',
          nilai: '88/100',
          status: 'Selesai',
        ),
        SiswaMonitoringModel(
          nama: 'Fajar Nugroho',
          nisn: '0081234566',
          nilai: '-',
          status: 'Belum',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const HeaderGuruUniversalWidget(title: 'Monitoring Kelas'),
                  const SizedBox(height: 18),
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 90),
                      itemCount: daftarKelas.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final kelas = daftarKelas[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    DetailKelasScreen(dataKelas: kelas),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: ebonyClay,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      kelas.namaKelas,
                                      style: const TextStyle(
                                        fontFamily: 'Baloo',
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: orangeMango,
                                      ),
                                    ),
                                    Text(
                                      'Kode Kelas: ${kelas.kodeKelas}',
                                      style: const TextStyle(
                                        fontFamily: 'Baloo',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: almond,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '${kelas.daftarSiswa.length} Siswa',
                                      style: const TextStyle(
                                        fontFamily: 'Baloo',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: almond,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: orangeMango,
                                      size: 28,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 18,
              child: Center(
                child: FloatingNavbarGuruWidget(
                  activeIndex: 2,
                  onTapHome: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardGuruFilledScreen(),
                      ),
                    );
                  },
                  onTapAdd: () {
                    tampilkanDialogBuatTugasAtauAsesmen(context);
                  },
                  onTapPresentasi: () {},
                  onTapProfil: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfilGuruScreen(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailKelasScreen extends StatelessWidget {
  final KelasMonitoringModel dataKelas;

  const DetailKelasScreen({super.key, required this.dataKelas});

  @override
  Widget build(BuildContext context) {
    final daftarSiswa = dataKelas.daftarSiswa;

    return Scaffold(
      backgroundColor: MonitoringKelasScreen.oldLace,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: MonitoringKelasScreen.saffronMango,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: MonitoringKelasScreen.ebonyClay,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dataKelas.namaKelas,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: MonitoringKelasScreen.ebonyClay,
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: MonitoringKelasScreen.tealBlue,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: daftarSiswa.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final siswa = daftarSiswa[index];
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: MonitoringKelasScreen.almond,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: MonitoringKelasScreen.ebonyClay,
                          width: 1.4,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                siswa.nama,
                                style: const TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: MonitoringKelasScreen.ebonyClay,
                                ),
                              ),
                              Text(
                                'NISN: ${siswa.nisn}',
                                style: const TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: MonitoringKelasScreen.ebonyClay,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                siswa.nilai,
                                style: const TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: MonitoringKelasScreen.tealBlue,
                                ),
                              ),
                              Text(
                                siswa.status,
                                style: const TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: MonitoringKelasScreen.ebonyClay,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}