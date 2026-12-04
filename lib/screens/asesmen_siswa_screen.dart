import 'package:flutter/material.dart';
import 'dashboard_siswa_fix_screen.dart';

class SoalAsesmenSiswaModel {
  final String pertanyaan;
  final bool isPilihanGanda;
  final List<String> opsiJawaban;
  final int indeksJawabanBenar;

  const SoalAsesmenSiswaModel({
    required this.pertanyaan,
    required this.isPilihanGanda,
    this.opsiJawaban = const [],
    this.indeksJawabanBenar = 0,
  });
}

class AsesmenSiswaScreen extends StatefulWidget {
  const AsesmenSiswaScreen({super.key});

  @override
  State<AsesmenSiswaScreen> createState() => _AsesmenSiswaScreenState();
}

class _AsesmenSiswaScreenState extends State<AsesmenSiswaScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color lightCarminePink = Color(0xFFD96D6D);
  static const Color tealBlue = Color(0xFF145374);

  final List<SoalAsesmenSiswaModel> _daftarSoal = const [
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Komponen utama komputer yang berfungsi sebagai otak pemroses instruksi dan perhitungan aritmatika adalah...',
      isPilihanGanda: true,
      opsiJawaban: [
        'CPU (Processor)',
        'RAM (Random Access Memory)',
        'Hard Disk Drive (HDD)',
        'Power Supply Unit (PSU)',
      ],
      indeksJawabanBenar: 0,
    ),
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Jelaskan komponen CPU mengenai kegunaan dan fungsi utama serta informasi-informasi penting lainnya yang perlu diketahui terkait komponen CPU ini!',
      isPilihanGanda: false,
    ),
    SoalAsesmenSiswaModel(
      pertanyaan:
          'Memori sementara yang digunakan untuk menyimpan data aplikasi yang sedang berjalan saat komputer menyala adalah...',
      isPilihanGanda: true,
      opsiJawaban: [
        'Motherboard',
        'Solid State Drive (SSD)',
        'RAM (Random Access Memory)',
        'Heatsink & Fan',
      ],
      indeksJawabanBenar: 2,
    ),
  ];

  int _currentIndex = 0;
  final Map<int, int> _jawabanPilihanGanda = {};
  final Map<int, String> _jawabanUraian = {};
  late TextEditingController _uraianController;

  @override
  void initState() {
    super.initState();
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
    int totalSoalPG = 0;

    for (int i = 0; i < _daftarSoal.length; i++) {
      final soal = _daftarSoal[i];
      if (soal.isPilihanGanda) {
        totalSoalPG++;
        if (_jawabanPilihanGanda[i] == soal.indeksJawabanBenar) {
          jumlahBenar++;
        }
      } else {
        final teks = (_jawabanUraian[i] ?? '').trim();
        if (teks.isNotEmpty) {
          jumlahBenar++;
        }
      }
    }

    final int pembagi = totalSoalPG + 1;
    return ((jumlahBenar / pembagi) * 100).round();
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
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Kumpulkan\nAsesmen Sekarang?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 42,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: saffronMango,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(
                                color: ebonyClay,
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: const Text(
                            'Batal',
                            style: TextStyle(
                              fontFamily: 'Baloo',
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
                        height: 42,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            _tampilkanHasilAsesmen();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ebonyClay,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Kumpulkan',
                            style: TextStyle(
                              fontFamily: 'Baloo',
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

  void _tampilkanHasilAsesmen() {
    final int skorAkhir = _hitungSkor();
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
                  'ASESMEN\nSELESAI!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 76,
                  color: tealBlue,
                ),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: saffronMango,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ebonyClay, width: 1.5),
                  ),
                  child: Text(
                    'Nilai Anda: $skorAkhir/100',
                    style: const TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 210,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardSiswaFilledScreen(),
                        ),
                        (route) => false,
                      );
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
                        fontSize: 15.5,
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
    final SoalAsesmenSiswaModel soalAktif = _daftarSoal[_currentIndex];
    final List<String> options = soalAktif.opsiJawaban;
    final bool isLastSoal = _currentIndex == _daftarSoal.length - 1;

    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Asesmen Siswa
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: saffronMango,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ebonyClay, width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Asesmen\nPertemuan 1',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                        height: 1.1,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _konfirmasiSelesaiAsesmen,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: lightCarminePink,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: const BorderSide(color: ebonyClay, width: 1.5),
                        ),
                      ),
                      child: const Text(
                        'Selesai',
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Navigasi Nomor Soal
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Soal ${_currentIndex + 1} dari ${_daftarSoal.length}',
                    style: const TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                    ),
                  ),
                  PopupMenuButton<int>(
                    onSelected: _pindahKeSoal,
                    color: almond,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: ebonyClay, width: 1.5),
                    ),
                    itemBuilder: (context) {
                      return List.generate(_daftarSoal.length, (idx) {
                        return PopupMenuItem<int>(
                          value: idx,
                          child: Text(
                            'Pertanyaan ${idx + 1}',
                            style: const TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: ebonyClay,
                            ),
                          ),
                        );
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: oldLace,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: ebonyClay, width: 1.4),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Navigasi Soal',
                            style: TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: ebonyClay,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: tealBlue,
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Kartu Pertanyaan
              Container(
                constraints: const BoxConstraints(minHeight: 200),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: ebonyClay,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Text(
                      'Pertanyaan ${_currentIndex + 1}',
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: almond,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      soalAktif.pertanyaan,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        color: almond,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Area Jawaban (Pilihan Ganda atau Uraian)
              if (soalAktif.isPilihanGanda)
                Column(
                  children: List.generate(options.length, (idx) {
                    const List<String> hurufOpsi = ['A', 'B', 'C', 'D'];
                    final bool isSelected =
                        _jawabanPilihanGanda[_currentIndex] == idx;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _jawabanPilihanGanda[_currentIndex] = idx;
                          });
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: isSelected ? tealBlue : ebonyClay,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                hurufOpsi[idx],
                                style: const TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                  color: orangeMango,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 11,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected ? almond : saffronMango,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: ebonyClay,
                                    width: isSelected ? 2.0 : 1.4,
                                  ),
                                ),
                                child: Text(
                                  options[idx],
                                  style: const TextStyle(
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
                      ),
                    );
                  }),
                )
              else
                Container(
                  height: 200,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: saffronMango,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Ketikkan jawaban disini',
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: TextField(
                          controller: _uraianController,
                          maxLines: 5,
                          style: const TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: ebonyClay,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Tulis jawaban uraian Anda...',
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 18),

              // Tombol Navigasi Bawah
              Row(
                children: [
                  if (_currentIndex > 0)
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () => _pindahKeSoal(_currentIndex - 1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ebonyClay,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Sebelumnya',
                            style: TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (_currentIndex > 0) const SizedBox(width: 14),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          if (isLastSoal) {
                            _konfirmasiSelesaiAsesmen();
                          } else {
                            _pindahKeSoal(_currentIndex + 1);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              isLastSoal ? lightCarminePink : saffronMango,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: ebonyClay, width: 1.5),
                          ),
                        ),
                        child: Text(
                          isLastSoal
                              ? 'Selesai & Kumpulkan'
                              : 'Pertanyaan Selanjutnya',
                          style: const TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 14.5,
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
      ),
    );
  }
}