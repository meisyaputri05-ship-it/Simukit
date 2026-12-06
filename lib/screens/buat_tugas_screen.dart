import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'buat_asesmen_screen.dart';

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
            border: Border.all(color: ebonyClay, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Buat Tugas atau\nAsesmen',
                textAlign: TextAlign.center,
                style: GoogleFonts.baloo2(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: ebonyClay,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 28),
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
                        child: Text(
                          'Tugas',
                          style: GoogleFonts.baloo2(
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
                        child: Text(
                          'Asesmen',
                          style: GoogleFonts.baloo2(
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

  final ImagePicker _picker = ImagePicker();
  final TextEditingController _judulPertemuanController =
      TextEditingController();
  final List<TextEditingController> _instruksiControllers = [
    TextEditingController(),
  ];
  final List<Uint8List?> _gambarInstruksiBytes = [null];
  bool _isAssigned = false;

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
      _gambarInstruksiBytes.add(null);
    });
  }

  Future<void> _uploadGambarInstruksi(int index) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _gambarInstruksiBytes[index] = bytes);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal membuka galeri: $e',
            style: GoogleFonts.baloo2(fontWeight: FontWeight.w700),
          ),
          backgroundColor: ebonyClay,
        ),
      );
    }
  }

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
              border: Border.all(color: ebonyClay, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Tugas Berhasil\nDibuat!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.baloo2(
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
                    child: Text(
                      'Simpan &\nAssign',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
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

    setState(() {
      _isAssigned = true;
    });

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
              border: Border.all(color: ebonyClay, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Tugas Berhasil\nDi Assign!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.baloo2(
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
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Tutup',
                      style: GoogleFonts.baloo2(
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
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HeaderBuatBaruUniversalWidget(
                    title: 'Tugas Baru',
                    isAssigned: _isAssigned,
                    onSimpanDanAssign: _tampilkanPopupTugasBerhasilDibuat,
                  ),
                  const SizedBox(height: 22),
                  Center(
                    child: Text(
                      'Edit Instruksi Penugasan',
                      style: GoogleFonts.baloo2(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: ebonyClay,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: _judulPertemuanController,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: oldLace,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Pertemuan Ke.... (Contoh: Pertemuan 3)',
                        hintStyle: GoogleFonts.baloo2(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: oldLace.withOpacity(0.75),
                        ),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  ...List.generate(_instruksiControllers.length, (index) {
                    final bool isEvenCard = index % 2 == 0;
                    final Color cardBg = isEvenCard ? ebonyClay : saffronMango;
                    final Color textColor = isEvenCard ? oldLace : ebonyClay;
                    final String headerLabel =
                        _instruksiControllers.length == 1
                            ? 'Masukkan Instruksi Disini'
                            : 'Instruksi ${index + 1}';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 18),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: BorderRadius.circular(14),
                        border: isEvenCard
                            ? null
                            : Border.all(color: ebonyClay, width: 1.6),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                headerLabel,
                                style: GoogleFonts.baloo2(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: textColor,
                                ),
                              ),
                              InkWell(
                                onTap: () => _uploadGambarInstruksi(index),
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        isEvenCard ? saffronMango : ebonyClay,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.upload_file_rounded,
                                        size: 16,
                                        color: isEvenCard
                                            ? ebonyClay
                                            : orangeMango,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _gambarInstruksiBytes[index] == null
                                            ? '+ Upload Gambar'
                                            : 'Ganti Gambar',
                                        style: GoogleFonts.baloo2(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: isEvenCard
                                              ? ebonyClay
                                              : orangeMango,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_gambarInstruksiBytes[index] != null) ...[
                            const SizedBox(height: 10),
                            Stack(
                              children: [
                                Container(
                                  height: 120,
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: oldLace,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: ebonyClay,
                                      width: 1.4,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.memory(
                                      _gambarInstruksiBytes[index]!,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: GestureDetector(
                                    onTap: () => setState(
                                      () => _gambarInstruksiBytes[index] = null,
                                    ),
                                    child: const CircleAvatar(
                                      radius: 13,
                                      backgroundColor: ebonyClay,
                                      child: Icon(
                                        Icons.close,
                                        size: 15,
                                        color: orangeMango,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 8),
                          TextField(
                            controller: _instruksiControllers[index],
                            minLines: 4,
                            maxLines: 8,
                            keyboardType: TextInputType.multiline,
                            style: GoogleFonts.baloo2(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                              height: 1.35,
                            ),
                            decoration: InputDecoration(
                              hintText:
                                  'Ketikkan detail instruksi penugasan untuk siswa di sini...',
                              hintStyle: GoogleFonts.baloo2(
                                fontSize: 13.5,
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
                        child: Text(
                          'Tambahkan Instruksi',
                          style: GoogleFonts.baloo2(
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
        ),
      ),
    );
  }
}

class HeaderBuatBaruUniversalWidget extends StatelessWidget {
  final String title;
  final VoidCallback onSimpanDanAssign;
  final bool isAssigned;

  const HeaderBuatBaruUniversalWidget({
    super.key,
    required this.title,
    required this.onSimpanDanAssign,
    this.isAssigned = false,
  });

  @override
  Widget build(BuildContext context) {
    const Color ebonyClay = Color(0xFF252444);
    const Color saffronMango = Color(0xFFEBC558);
    const Color lightCarminePink = Color(0xFFD96D6D);
    const Color greenSuccess = Color(0xFF4CAF50);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(12),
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
          Row(
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: ebonyClay,
                  size: 26,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title.replaceFirst(' ', '\n'),
                style: GoogleFonts.baloo2(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: ebonyClay,
                  height: 1.05,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap:
                isAssigned ? () => Navigator.pop(context) : onSimpanDanAssign,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: isAssigned ? greenSuccess : lightCarminePink,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: ebonyClay, width: 1.6),
                boxShadow: const [
                  BoxShadow(
                    color: ebonyClay,
                    offset: Offset(0, 2.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Text(
                isAssigned ? 'Selesai' : 'Simpan dan Assign',
                style: GoogleFonts.baloo2(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: isAssigned ? Colors.white : ebonyClay,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}