import 'package:flutter/material.dart';
import 'dashboard_guru_temp_screen.dart';
import 'monitoring_kelas_screen.dart';
import 'profil_guru_screen.dart';
import 'buat_tugas_screen.dart';

class PertemuanModel {
  String judul;
  String subJudul;
  String deadline;
  bool isAssigned;
  bool aksesSiswa;
  String imageAssetPath;

  PertemuanModel({
    required this.judul,
    required this.subJudul,
    required this.deadline,
    required this.isAssigned,
    required this.aksesSiswa,
    required this.imageAssetPath,
  });
}

class DashboardGuruFilledScreen extends StatefulWidget {
  const DashboardGuruFilledScreen({super.key});

  @override
  State<DashboardGuruFilledScreen> createState() =>
      _DashboardGuruFilledScreenState();
}

class _DashboardGuruFilledScreenState extends State<DashboardGuruFilledScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final List<PertemuanModel> _daftarPertemuan = [
    PertemuanModel(
      judul: 'PERTEMUAN 1',
      subJudul: 'Pengenalan Komponen Dasar',
      deadline: '12/09/2026',
      isAssigned: true,
      aksesSiswa: true,
      imageAssetPath: 'assets/image/pertemuan1.png',
    ),
    PertemuanModel(
      judul: 'PERTEMUAN 2',
      subJudul: 'Cara Pemasangan Komponen RAM',
      deadline: '12/09/2026',
      isAssigned: false,
      aksesSiswa: false,
      imageAssetPath: 'assets/image/pertemuan2.png',
    ),
  ];

  void _bukaPengaturanTugas(int index) {
    final item = _daftarPertemuan[index];
    showDialog(
      context: context,
      builder: (dialogContext) {
        return DialogPengaturanTugasWidget(
          initialAssigned: item.isAssigned,
          initialAksesSiswa: item.aksesSiswa,
          initialDeadline: item.deadline,
          onSimpan: (bool assigned, bool aksesSiswa, String newDeadline) {
            setState(() {
              _daftarPertemuan[index].isAssigned = assigned;
              _daftarPertemuan[index].aksesSiswa = aksesSiswa;
              if (newDeadline.isNotEmpty) {
                _daftarPertemuan[index].deadline = newDeadline;
              }
            });
            Navigator.pop(dialogContext);
          },
        );
      },
    );
  }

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
                children: [
                  const HeaderGuruUniversalWidget(title: 'Dashboard Guru'),
                  const SizedBox(height: 18),
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 90),
                      itemCount: _daftarPertemuan.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 18),
                      itemBuilder: (context, index) {
                        final item = _daftarPertemuan[index];
                        return _SectionCardPertemuanWidget(
                          pertemuan: item,
                          onPressedPengaturan: () =>
                              _bukaPengaturanTugas(index),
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
                  activeIndex: 0,
                  onTapHome: () {},
                  onTapAdd: () {
                    tampilkanDialogBuatTugasAtauAsesmen(
                      context,
                      onTugasDisimpan: (String judulPertemuan, String subJudul) {
                        setState(() {
                          _daftarPertemuan.add(
                            PertemuanModel(
                              judul: judulPertemuan,
                              subJudul: subJudul,
                              deadline: '19/09/2026',
                              isAssigned: true,
                              aksesSiswa: true,
                              imageAssetPath: 'assets/image/pertemuan1.png',
                            ),
                          );
                        });
                      },
                    );
                  },
                  onTapPresentasi: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MonitoringKelasScreen(),
                      ),
                    );
                  },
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

class _SectionCardPertemuanWidget extends StatelessWidget {
  final PertemuanModel pertemuan;
  final VoidCallback onPressedPengaturan;

  const _SectionCardPertemuanWidget({
    required this.pertemuan,
    required this.onPressedPengaturan,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _DashboardGuruFilledScreenState.almond,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pertemuan.isAssigned ? 'Assigned' : 'Not Assigned',
            style: const TextStyle(
              fontFamily: 'Baloo',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _DashboardGuruFilledScreenState.ebonyClay,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _DashboardGuruFilledScreenState.ebonyClay,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 96,
                  height: 112,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _DashboardGuruFilledScreenState.oldLace,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    pertemuan.imageAssetPath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.developer_board_rounded,
                      size: 48,
                      color: _DashboardGuruFilledScreenState.ebonyClay,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pertemuan.judul,
                        style: const TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: _DashboardGuruFilledScreenState.orangeMango,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        pertemuan.subJudul,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _DashboardGuruFilledScreenState.almond,
                        ),
                      ),
                      Text(
                        'Deadline: ${pertemuan.deadline}',
                        style: const TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _DashboardGuruFilledScreenState.almond,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 36,
                        child: ElevatedButton(
                          onPressed: onPressedPengaturan,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                _DashboardGuruFilledScreenState.saffronMango,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            'Pengaturan',
                            style: TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: _DashboardGuruFilledScreenState.ebonyClay,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DialogPengaturanTugasWidget extends StatefulWidget {
  final bool initialAssigned;
  final bool initialAksesSiswa;
  final String initialDeadline;
  final Function(bool, bool, String) onSimpan;

  const DialogPengaturanTugasWidget({
    super.key,
    required this.initialAssigned,
    required this.initialAksesSiswa,
    required this.initialDeadline,
    required this.onSimpan,
  });

  @override
  State<DialogPengaturanTugasWidget> createState() =>
      _DialogPengaturanTugasWidgetState();
}

class _DialogPengaturanTugasWidgetState
    extends State<DialogPengaturanTugasWidget> {
  late bool isAssigned;
  late bool aksesSiswa;
  late TextEditingController _deadlineController;

  @override
  void initState() {
    super.initState();
    isAssigned = widget.initialAssigned;
    aksesSiswa = widget.initialAksesSiswa;
    _deadlineController = TextEditingController(text: widget.initialDeadline);
  }

  @override
  void dispose() {
    _deadlineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        decoration: BoxDecoration(
          color: _DashboardGuruFilledScreenState.almond,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Pengaturan Tugas',
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _DashboardGuruFilledScreenState.ebonyClay,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Status Penugasan',
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _DashboardGuruFilledScreenState.ebonyClay,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: _buildCheckTile(
                    label: 'Assign',
                    checked: isAssigned,
                    onTap: () => setState(() => isAssigned = true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildCheckTile(
                    label: 'Unassign',
                    checked: !isAssigned,
                    onTap: () => setState(() => isAssigned = false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Akses Siswa',
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _DashboardGuruFilledScreenState.ebonyClay,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: _buildCheckTile(
                    label: 'Buka',
                    checked: aksesSiswa,
                    onTap: () => setState(() => aksesSiswa = true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildCheckTile(
                    label: 'Tutup',
                    checked: !aksesSiswa,
                    onTap: () => setState(() => aksesSiswa = false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Deadline Penugasan',
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _DashboardGuruFilledScreenState.ebonyClay,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _deadlineController,
              style: const TextStyle(
                fontFamily: 'Baloo',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _DashboardGuruFilledScreenState.ebonyClay,
              ),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: _DashboardGuruFilledScreenState.ebonyClay,
                    width: 1.4,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: _DashboardGuruFilledScreenState.ebonyClay,
                    width: 2.0,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Center(
              child: SizedBox(
                width: 130,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onSimpan(
                      isAssigned,
                      aksesSiswa,
                      _deadlineController.text.trim(),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _DashboardGuruFilledScreenState.ebonyClay,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Simpan',
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _DashboardGuruFilledScreenState.orangeMango,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckTile({
    required String label,
    required bool checked,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _DashboardGuruFilledScreenState.ebonyClay,
            width: 1.3,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Baloo',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _DashboardGuruFilledScreenState.ebonyClay,
              ),
            ),
            Icon(
              checked
                  ? Icons.check_box_outlined
                  : Icons.check_box_outline_blank_rounded,
              color: _DashboardGuruFilledScreenState.tealBlue,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}