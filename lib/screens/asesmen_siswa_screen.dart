import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_siswa_fix_screen.dart';

class SoalAsesmenSiswaModel {
  final String pertanyaan;
  final Uint8List? gambarSoalBytes;
  final String? gambarSoalAsset;
  final String? namaGambarSoal;
  final bool isPilihanGanda;
  final bool isOpsiGambar;
  final List<String> opsiJawaban;
  final List<Uint8List?> opsiGambarBytes;
  final int indeksJawabanBenar;

  const SoalAsesmenSiswaModel({
    required this.pertanyaan,
    this.gambarSoalBytes,
    this.gambarSoalAsset,
    this.namaGambarSoal,
    required this.isPilihanGanda,
    this.isOpsiGambar = false,
    this.opsiJawaban = const [],
    this.opsiGambarBytes = const [],
    this.indeksJawabanBenar = 0,
  });
}

class AsesmenSiswaScreen extends StatefulWidget {
  final String judulPertemuan;
  final List<SoalAsesmenSiswaModel>? daftarSoalCustom;

  const AsesmenSiswaScreen({
    super.key,
    this.judulPertemuan = 'Pertemuan 1',
    this.daftarSoalCustom,
  });

  @override
  State<AsesmenSiswaScreen> createState() => _AsesmenSiswaScreenState();
}

class _AsesmenSiswaScreenState extends State<AsesmenSiswaScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  late final List<SoalAsesmenSiswaModel> _daftarSoal;

  static const List<SoalAsesmenSiswaModel> _defaultSoal = [
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Komponen apakah yang merupakan papan circuit utama yang menghubungkan seluruh komponen PC agar dapat saling berkomunikasi satu sama lain??',
      isPilihanGanda: true,
      opsiJawaban: [
        'Motherboard',
        'CPU',
        'RAM',
        'Sound Card',
      ],
      indeksJawabanBenar: 0,
    ),
    SoalAsesmenSiswaModel(
      pertanyaan: 'Yang manakah komponen CPU?',
      isPilihanGanda: true,
      isOpsiGambar: true,
      opsiJawaban: [
        'Gambar Processor (CPU)',
        'Gambar Storage (HDD/SSD)',
        'Gambar Memori (RAM)',
        'Gambar Motherboard',
      ],
      indeksJawabanBenar: 0,
    ),
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Jelaskan komponen CPU mengenai kegunaan dan fungsi utama serta informasi - informasi penting lainnya yang perlu diketahui terkait komponen CPU ini!',
      isPilihanGanda: false,
    ),
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Berdasarkan gambar di bawah ini sebutkan komponen dan fungsinya!',
      namaGambarSoal: 'Gambar Perangkat Keras (Diunggah Guru)',
      isPilihanGanda: false,
    ),
  ];

  int _currentIndex = 0;
  final Map<int, int> _jawabanPilihanGanda = {};
  final Map<int, String> _jawabanUraian = {};
  late TextEditingController _uraianController;

  @override
  void initState() {
    super.initState();
    _daftarSoal = (widget.daftarSoalCustom != null &&
            widget.daftarSoalCustom!.isNotEmpty)
        ? widget.daftarSoalCustom!
        : _defaultSoal;
    _uraianController = TextEditingController();
  }

  @override
  void dispose() {
    _uraianController.dispose();
    super.dispose();
  }

  void _simpanUraianAktif() {
    if (!_daftarSoal[_currentIndex].isPilihanGanda) {
      _jawabanUraian[_currentIndex] = _uraianController.text;
    }
  }

  void _pindahKeSoal(int targetIndex) {
    _simpanUraianAktif();
    setState(() {
      _currentIndex = targetIndex;
      _uraianController.text = _jawabanUraian[_currentIndex] ?? '';
    });
  }

  int _hitungSkor() {
    int jumlahBenar = 0;
    for (int i = 0; i < _daftarSoal.length; i++) {
      final soal = _daftarSoal[i];
      if (soal.isPilihanGanda) {
        if (_jawabanPilihanGanda[i] == soal.indeksJawabanBenar) {
          jumlahBenar++;
        }
      } else {
        if ((_jawabanUraian[i] ?? '').trim().isNotEmpty) {
          jumlahBenar++;
        }
      }
    }
    return ((jumlahBenar / _daftarSoal.length) * 100).round();
  }

  void _konfirmasiSelesaiAsesmen() {
    _simpanUraianAktif();
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
            decoration: BoxDecoration(
              color: almond,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ebonyClay, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: ebonyClay,
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Selesaikan\nAsesmen Sekarang?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.baloo2(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 18),
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 72,
                  color: tealBlue,
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: saffronMango,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: ebonyClay,
                                width: 1.6,
                              ),
                            ),
                          ),
                          child: Text(
                            'Batal',
                            style: GoogleFonts.baloo2(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: ebonyClay,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            final int skorAkhir = _hitungSkor();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    _AsesmenSelesaiSimuKitScreen(skor: skorAkhir),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ebonyClay,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Kumpulkan',
                            style: GoogleFonts.baloo2(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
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

  @override
  Widget build(BuildContext context) {
    final SoalAsesmenSiswaModel soalAktif = _daftarSoal[_currentIndex];
    final bool isLastSoal = _currentIndex == _daftarSoal.length - 1;
    final bool hasMediaSoal = soalAktif.gambarSoalBytes != null ||
        (soalAktif.gambarSoalAsset != null &&
            soalAktif.gambarSoalAsset!.isNotEmpty) ||
        (soalAktif.namaGambarSoal != null &&
            soalAktif.namaGambarSoal!.isNotEmpty);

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
                  // Header sesuai mockup: "Asesmen Pertemuan 1" + Panah Kembali Teal Blue
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: saffronMango,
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Asesmen',
                              style: GoogleFonts.baloo2(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.05,
                              ),
                            ),
                            Text(
                              widget.judulPertemuan,
                              style: GoogleFonts.baloo2(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(12),
                          child: const Padding(
                            padding: EdgeInsets.all(6.0),
                            child: Icon(
                              Icons.arrow_back_rounded,
                              size: 32,
                              color: tealBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Kartu Pertanyaan Besar Ebony Clay sesuai Figma
                  Container(
                    constraints: const BoxConstraints(minHeight: 230),
                    padding: const EdgeInsets.fromLTRB(22, 22, 22, 24),
                    decoration: BoxDecoration(
                      color: ebonyClay,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Pertanyaan ${_currentIndex + 1}',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.baloo2(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: almond,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          soalAktif.pertanyaan,
                          textAlign: TextAlign.left,
                          style: GoogleFonts.baloo2(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: oldLace,
                            height: 1.45,
                          ),
                        ),
                        if (hasMediaSoal) ...[
                          const SizedBox(height: 18),
                          Center(
                            child: Container(
                              width: 170,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: oldLace,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: saffronMango,
                                  width: 1.6,
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (soalAktif.gambarSoalBytes != null)
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.memory(
                                        soalAktif.gambarSoalBytes!,
                                        height: 95,
                                        fit: BoxFit.contain,
                                      ),
                                    )
                                  else if (soalAktif.gambarSoalAsset != null &&
                                      soalAktif.gambarSoalAsset!.isNotEmpty)
                                    Image.asset(
                                      soalAktif.gambarSoalAsset!,
                                      height: 95,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, __, ___) =>
                                          const SizedBox.shrink(),
                                    )
                                  else
                                    const Icon(
                                      Icons.image_outlined,
                                      size: 42,
                                      color: tealBlue,
                                    ),
                                  if (soalAktif.namaGambarSoal != null &&
                                      soalAktif.namaGambarSoal!.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      soalAktif.namaGambarSoal!,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.baloo2(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: ebonyClay,
                                        height: 1.15,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 1. Pilihan Ganda Gambar 2x2 (Kotak Kuning + Keterangan Nama Gambar)
                  if (soalAktif.isPilihanGanda && soalAktif.isOpsiGambar)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 14,
                        childAspectRatio: 1.25,
                      ),
                      itemBuilder: (context, idx) {
                        const List<String> hurufOpsi = ['A', 'B', 'C', 'D'];
                        final bool isSelected =
                            _jawabanPilihanGanda[_currentIndex] == idx;
                        final Uint8List? bytesOpsi =
                            idx < soalAktif.opsiGambarBytes.length
                                ? soalAktif.opsiGambarBytes[idx]
                                : null;
                        final String labelGambar =
                            idx < soalAktif.opsiJawaban.length &&
                                    soalAktif.opsiJawaban[idx].trim().isNotEmpty
                                ? soalAktif.opsiJawaban[idx]
                                : 'Gambar Opsi ${hurufOpsi[idx]}';

                        return InkWell(
                          onTap: () {
                            setState(() {
                              _jawabanPilihanGanda[_currentIndex] = idx;
                            });
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isSelected ? tealBlue : ebonyClay,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  hurufOpsi[idx],
                                  style: GoogleFonts.baloo2(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: orangeMango,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Container(
                                  height: 102,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isSelected ? almond : saffronMango,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: ebonyClay,
                                      width: isSelected ? 2.4 : 1.5,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: ebonyClay,
                                        offset: Offset(0, 2.5),
                                        blurRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: bytesOpsi != null
                                      ? Column(
                                          children: [
                                            Expanded(
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: Image.memory(
                                                  bytesOpsi,
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              labelGambar,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.baloo2(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                                color: ebonyClay,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.image_outlined,
                                              size: 26,
                                              color: ebonyClay,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              labelGambar,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.baloo2(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w800,
                                                color: ebonyClay,
                                                height: 1.15,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  // 2. Pilihan Ganda Teks
                  else if (soalAktif.isPilihanGanda)
                    Column(
                      children:
                          List.generate(soalAktif.opsiJawaban.length, (idx) {
                        const List<String> hurufOpsi = ['A', 'B', 'C', 'D'];
                        final bool isSelected =
                            _jawabanPilihanGanda[_currentIndex] == idx;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14.0),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _jawabanPilihanGanda[_currentIndex] = idx;
                              });
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: isSelected ? tealBlue : ebonyClay,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    hurufOpsi[idx],
                                    style: GoogleFonts.baloo2(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w800,
                                      color: orangeMango,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 11,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected ? almond : saffronMango,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: ebonyClay,
                                        width: isSelected ? 2.2 : 1.4,
                                      ),
                                    ),
                                    child: Text(
                                      soalAktif.opsiJawaban[idx],
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.baloo2(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                        color: ebonyClay,
                                        height: 1.15,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    )
                  // 3. Uraian dengan garis titik-titik sesuai mockup
                  else
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Ketikkan jawaban disini',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.baloo2(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: ebonyClay,
                            ),
                          ),
                          const SizedBox(height: 10),
                          CustomPaint(
                            painter: _DottedAnswerLinesPainter(
                              lineColor: ebonyClay,
                            ),
                            child: TextField(
                              controller: _uraianController,
                              minLines: 6,
                              maxLines: 8,
                              style: GoogleFonts.baloo2(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: ebonyClay,
                                height: 1.75,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Tulis jawaban uraian Anda...',
                                hintStyle: GoogleFonts.baloo2(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: ebonyClay.withOpacity(0.55),
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 22),

                  // Tombol Bawah Ebony Clay sesuai Figma
                  SizedBox(
                    height: 62,
                    child: ElevatedButton(
                      onPressed: () {
                        if (isLastSoal) {
                          _konfirmasiSelesaiAsesmen();
                        } else {
                          _pindahKeSoal(_currentIndex + 1);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ebonyClay,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        isLastSoal
                            ? 'Selesaikan Asesmen'
                            : 'Lanjutkan ke Pertanyaan\nSelanjutnya',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.baloo2(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: orangeMango,
                          height: 1.15,
                        ),
                      ),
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
}

class _DottedAnswerLinesPainter extends CustomPainter {
  final Color lineColor;

  _DottedAnswerLinesPainter({required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 1.4;

    const double lineHeight = 26.2;
    const double dashWidth = 2.2;
    const double dashSpace = 2.8;

    for (double y = lineHeight; y <= size.height; y += lineHeight) {
      double startX = 0;
      while (startX < size.width) {
        canvas.drawLine(
          Offset(startX, y),
          Offset((startX + dashWidth).clamp(0, size.width), y),
          paint,
        );
        startX += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AsesmenSelesaiSimuKitScreen extends StatelessWidget {
  final int skor;

  const _AsesmenSelesaiSimuKitScreen({required this.skor});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: almond,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/image/patternbg.png',
              fit: BoxFit.cover,
              repeat: ImageRepeat.repeat,
              errorBuilder: (_, __, ___) => const ColoredBox(color: almond),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/image/logoutama.png',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.build_circle_rounded,
                            size: 80,
                            color: ebonyClay,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _AsesmenStrokeText(
                        text: 'SimuKit',
                        fontSize: 30,
                        fillColor: oldLace,
                        strokeColor: ebonyClay,
                        strokeWidth: 4.0,
                      ),
                      const _AsesmenStrokeText(
                        text: 'Simulasi Merakit',
                        fontSize: 13,
                        fillColor: oldLace,
                        strokeColor: ebonyClay,
                        strokeWidth: 2.5,
                      ),
                      const SizedBox(height: 22),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: ebonyClay, width: 2.0),
                          boxShadow: const [
                            BoxShadow(
                              color: ebonyClay,
                              offset: Offset(0, 4),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'ASESMEN SELESAI !!',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                              ),
                            ),
                            const SizedBox(height: 14),
                            const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 72,
                              color: tealBlue,
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: saffronMango,
                                borderRadius: BorderRadius.circular(12),
                                border:
                                    Border.all(color: ebonyClay, width: 1.6),
                              ),
                              child: Text(
                                'Nilai Anda: $skor/100',
                                style: GoogleFonts.baloo2(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: saffronMango,
                                borderRadius: BorderRadius.circular(12),
                                border:
                                    Border.all(color: ebonyClay, width: 1.8),
                                boxShadow: const [
                                  BoxShadow(
                                    color: ebonyClay,
                                    offset: Offset(0, 3.5),
                                    blurRadius: 0,
                                  ),
                                ],
                              ),
                              child: InkWell(
                                onTap: () {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const DashboardSiswaFilledScreen(),
                                    ),
                                    (_) => false,
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 11),
                                  child: Text(
                                    'Kembali ke Dashboard',
                                    textAlign: TextAlign.center,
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AsesmenStrokeText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  const _AsesmenStrokeText({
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
      height: 1.08,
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