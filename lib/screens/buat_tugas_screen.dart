import 'package:flutter/material.dart';
import 'buat_asesmen_screen.dart';

// =========================================================================
// 1. DIALOG PILIHAN: BUAT TUGAS ATAU ASESMEN
// =========================================================================
void tampilkanDialogBuatTugasAtauAsesmen(
  BuildContext context, {
  Function(String judulPertemuan, String subJudul)? onTugasDisimpan,
}) {
  const Color ebonyClay = Color(0xFF252444);
  const Color orangeMango = Color(0xFFF7D15F);
  const Color saffronMango = Color(0xFFEBC558);
  const Color almond = Color(0xFFEFDDC8);

  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.45),
    builder: (dialogContext) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
          decoration: BoxDecoration(
            color: almond,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Buat Tugas atau\nAsesmen',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: ebonyClay,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BuatTugasBaruScreen(
                                onSimpanDanAssign: onTugasDisimpan,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ebonyClay,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Tugas',
                          style: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: orangeMango,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(
                            color: ebonyClay,
                            offset: Offset(0, 2.5),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BuatAsesmenBaruScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: saffronMango,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                              color: ebonyClay,
                              width: 1.6,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Asesmen',
                          style: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// =========================================================================
// 2. HALAMAN TUGAS BARU + KONFIRMASI 2 TAHAP (konfirmasi selesai.png & -1.png)
// =========================================================================
class BuatTugasBaruScreen extends StatefulWidget {
  final Function(String judulPertemuan, String subJudul)? onSimpanDanAssign;

  const BuatTugasBaruScreen({super.key, this.onSimpanDanAssign});

  @override
  State<BuatTugasBaruScreen> createState() => _BuatTugasBaruScreenState();
}

class _BuatTugasBaruScreenState extends State<BuatTugasBaruScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final TextEditingController _judulPertemuanController =
      TextEditingController();
  final List<TextEditingController> _instruksiControllers = [
    TextEditingController(),
  ];

  @override
  void dispose() {
    _judulPertemuanController.dispose();
    for (final c in _instruksiControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _tambahInstruksi() {
    setState(() {
      _instruksiControllers.add(TextEditingController());
    });
  }

  // Tahap 1: Popup "Tugas Berhasil Dibuat!" (Sesuai Figma konfirmasi selesai.png)
  void _tampilkanPopupTugasBerhasilDibuat() {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
            decoration: BoxDecoration(
              color: almond,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Tugas Berhasil\nDibuat!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 22),
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 80,
                  color: tealBlue,
                ),
                const SizedBox(height: 24),
                Container(
                  width: 170,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: ebonyClay,
                        offset: Offset(0, 2.5),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      _tampilkanPopupTugasBerhasilDiAssign();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: saffronMango,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: ebonyClay, width: 1.6),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Simpan &\nAssign',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Tahap 2: Popup "Tugas Berhasil Di Assign!" (Sesuai Figma konfirmasi selesai-1.png)
  void _tampilkanPopupTugasBerhasilDiAssign() {
    final judul = _judulPertemuanController.text.trim().isEmpty
        ? 'PERTEMUAN 3'
        : _judulPertemuanController.text.trim().toUpperCase();
    final subJudul = _instruksiControllers.first.text.trim().isEmpty
        ? 'Tugas Perakitan Baru'
        : _instruksiControllers.first.text.trim();

    if (widget.onSimpanDanAssign != null) {
      widget.onSimpanDanAssign!(judul, subJudul);
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 34),
            decoration: BoxDecoration(
              color: almond,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Tugas Berhasil\nDi Assign!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: 215,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pop(context); // Kembali ke Dashboard Guru
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Kembali Ke Dashboard',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: orangeMango,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeaderBuatBaruUniversalWidget(
                title: 'Tugas Baru',
                onSimpanDanAssign: _tampilkanPopupTugasBerhasilDibuat,
              ),
              const SizedBox(height: 22),
              const Center(
                child: Text(
                  'Edit Instruksi Penugasan',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: ebonyClay,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: TextField(
                  controller: _judulPertemuanController,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: oldLace,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Pertemuan Ke....',
                    hintStyle: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: oldLace,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              ...List.generate(_instruksiControllers.length, (index) {
                final bool isEvenCard = index % 2 == 0;
                final Color cardBg = isEvenCard ? ebonyClay : saffronMango;
                final Color textColor = isEvenCard ? oldLace : ebonyClay;
                final String headerLabel = _instruksiControllers.length == 1
                    ? 'Masukkan Intruksi Disini'
                    : 'Instruksi ${index + 1}';

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: isEvenCard
                        ? null
                        : Border.all(color: ebonyClay, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        headerLabel,
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _instruksiControllers[index],
                        maxLines: 5,
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: textColor,
                          height: 1.35,
                        ),
                        decoration: InputDecoration(
                          hintText:
                              'Ketikkan detail instruksi penugasan untuk siswa di sini...',
                          hintStyle: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 13,
                            color: textColor.withOpacity(0.65),
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 6),
              Center(
                child: SizedBox(
                  width: 215,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: _tambahInstruksi,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Tambahkan Instruksi',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: orangeMango,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 3. HEADER UNIVERSAL "TUGAS BARU" & "ASESMEN BARU"
// =========================================================================
class HeaderBuatBaruUniversalWidget extends StatelessWidget {
  final String title;
  final VoidCallback onSimpanDanAssign;

  const HeaderBuatBaruUniversalWidget({
    super.key,
    required this.title,
    required this.onSimpanDanAssign,
  });

  @override
  Widget build(BuildContext context) {
    const Color ebonyClay = Color(0xFF252444);
    const Color saffronMango = Color(0xFFEBC558);
    const Color lightCarminePink = Color(0xFFD96D6D);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ebonyClay, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.replaceFirst(' ', '\n'),
            style: const TextStyle(
              fontFamily: 'Baloo',
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: ebonyClay,
              height: 1.1,
            ),
          ),
          GestureDetector(
            onTap: onSimpanDanAssign,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: lightCarminePink,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ebonyClay, width: 1.6),
                boxShadow: const [
                  BoxShadow(
                    color: ebonyClay,
                    offset: Offset(0, 2.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: const Text(
                'Simpan dan Assign',
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: ebonyClay,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}