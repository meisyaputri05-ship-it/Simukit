import 'package:flutter/material.dart';
import 'buat_tugas_screen.dart';

class SoalAsesmenGuruModel {
  String pertanyaan;
  bool isPilihanGanda; // true: Pilihan Ganda, false: Uraian/Essai
  bool isOpsiGambar; // true: opsi gambar 2x2
  List<String> opsiJawaban;
  String jawabanBenar; // 'A', 'B', 'C', atau 'D'
  String indikatorJawabanUraian;
  String contohJawabanUraian;

  SoalAsesmenGuruModel({
    this.pertanyaan = '',
    this.isPilihanGanda = true,
    this.isOpsiGambar = false,
    List<String>? opsiJawaban,
    this.jawabanBenar = 'A',
    this.indikatorJawabanUraian = '',
    this.contohJawabanUraian = '',
  }) : opsiJawaban = opsiJawaban ?? ['', '', '', ''];
}

class BuatAsesmenBaruScreen extends StatefulWidget {
  const BuatAsesmenBaruScreen({super.key});

  @override
  State<BuatAsesmenBaruScreen> createState() => _BuatAsesmenBaruScreenState();
}

class _BuatAsesmenBaruScreenState extends State<BuatAsesmenBaruScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final List<SoalAsesmenGuruModel> _daftarSoal = [
    SoalAsesmenGuruModel(),
  ];
  int _activeIndex = 0;

  late TextEditingController _pertanyaanController;
  late TextEditingController _uraianJawabanController;
  late List<TextEditingController> _opsiControllers;

  final List<String> _asetGambarKomponen = [
    'assets/image/cpu.png',
    'assets/image/storage.png',
    'assets/image/ram.png',
    'assets/image/motherboard.png',
  ];

  @override
  void initState() {
    super.initState();
    _pertanyaanController = TextEditingController();
    _uraianJawabanController = TextEditingController();
    _opsiControllers = List.generate(4, (_) => TextEditingController());
    _muatSoalKeController(0);
  }

  @override
  void dispose() {
    _pertanyaanController.dispose();
    _uraianJawabanController.dispose();
    for (final c in _opsiControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _simpanStateSoalAktif() {
    final soal = _daftarSoal[_activeIndex];
    soal.pertanyaan = _pertanyaanController.text;
    soal.contohJawabanUraian = _uraianJawabanController.text;
    for (int i = 0; i < 4; i++) {
      soal.opsiJawaban[i] = _opsiControllers[i].text;
    }
  }

  void _muatSoalKeController(int index) {
    final soal = _daftarSoal[index];
    _pertanyaanController.text = soal.pertanyaan;
    _uraianJawabanController.text = soal.contohJawabanUraian;
    for (int i = 0; i < 4; i++) {
      _opsiControllers[i].text = soal.opsiJawaban[i];
    }
  }

  void _pindahKeSoal(int targetIndex) {
    _simpanStateSoalAktif();
    setState(() {
      _activeIndex = targetIndex;
      _muatSoalKeController(targetIndex);
    });
  }

  void _tambahSoalBaru() {
    _simpanStateSoalAktif();
    setState(() {
      final bool jadiOpsiGambar = _daftarSoal.length == 2;
      _daftarSoal.add(SoalAsesmenGuruModel(isOpsiGambar: jadiOpsiGambar));
      _activeIndex = _daftarSoal.length - 1;
      _muatSoalKeController(_activeIndex);
    });
  }

  // =========================================================================
  // DIALOG PENGATURAN SOAL (PILIHAN GANDA & URAIAN/ESSAI SESUAI FIGMA)
  // =========================================================================
  void _bukaPengaturanSoal() {
    _simpanStateSoalAktif();
    final soalAktif = _daftarSoal[_activeIndex];
    bool tempPG = soalAktif.isPilihanGanda;
    String tempJawaban = soalAktif.jawabanBenar;
    final TextEditingController indikatorController =
        TextEditingController(text: soalAktif.indikatorJawabanUraian);

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 26),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: BoxDecoration(
                  color: almond,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        'Pengaturan Soal',
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Bentuk Soal',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: ebonyClay,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: _buildBentukSoalBox(
                            label: 'Pilihan Ganda',
                            checked: tempPG,
                            onTap: () => setDialogState(() => tempPG = true),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildBentukSoalBox(
                            label: 'Uraian/Essai',
                            checked: !tempPG,
                            onTap: () => setDialogState(() => tempPG = false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Tampilan dinamis sesuai Bentuk Soal (Pilihan Ganda vs Uraian/Essai)
                    if (tempPG) ...[
                      const Text(
                        'Jawaban Benar',
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: ebonyClay, width: 1.3),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: ['A', 'B', 'C', 'D'].map((huruf) {
                            final bool isChecked = tempJawaban == huruf;
                            return GestureDetector(
                              onTap: () =>
                                  setDialogState(() => tempJawaban = huruf),
                              child: Column(
                                children: [
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: const BoxDecoration(
                                      color: ebonyClay,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      huruf,
                                      style: const TextStyle(
                                        fontFamily: 'Baloo',
                                        fontSize: 21,
                                        fontWeight: FontWeight.w800,
                                        color: orangeMango,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Icon(
                                    isChecked
                                        ? Icons.check_box_outlined
                                        : Icons.check_box_outline_blank_rounded,
                                    color: tealBlue,
                                    size: 26,
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ] else ...[
                      // Sesuai Figma pembuatan kuis uraian-1.png
                      const Text(
                        'Masukkan indikator jawaban',
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 105,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: ebonyClay, width: 1.3),
                        ),
                        child: TextField(
                          controller: indikatorController,
                          maxLines: 4,
                          style: const TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ebonyClay,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 22),
                    Center(
                      child: SizedBox(
                        width: 130,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              soalAktif.isPilihanGanda = tempPG;
                              soalAktif.jawabanBenar = tempJawaban;
                              soalAktif.indikatorJawabanUraian =
                                  indikatorController.text;
                            });
                            Navigator.pop(dialogContext);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ebonyClay,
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
                              color: orangeMango,
                            ),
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
      },
    );
  }

  Widget _buildBentukSoalBox({
    required String label,
    required bool checked,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: almond,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: ebonyClay, width: 1.3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: ebonyClay,
                ),
              ),
            ),
            Icon(
              checked
                  ? Icons.check_box_outlined
                  : Icons.check_box_outline_blank_rounded,
              color: tealBlue,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // DIALOG KONFIRMASI SIMPAN & ASSIGN ASESMEN (konfirmasi pembuatan kuisl.png s/d 2.png)
  // =========================================================================
  void _tampilkanDialogKonfirmasiAssignAsesmen() {
    _simpanStateSoalAktif();
    final List<String> daftarPertemuan = [
      'Pertemuan 1',
      'Pertemuan 2',
      'Pertemuan 3',
    ];
    final Set<String> pertemuanTerpilih = {'Pertemuan 3'};
    bool isDropdownOpen = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 28),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
                decoration: BoxDecoration(
                  color: almond,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Asesmen Berhasil\nDibuat!',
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
                    const Text(
                      'Assign Untuk Pertemuan\nKe...',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        color: ebonyClay,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Tombol Dropdown "Pertemuan Ke"
                    GestureDetector(
                      onTap: () => setDialogState(
                        () => isDropdownOpen = !isDropdownOpen,
                      ),
                      child: Container(
                        width: 175,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: ebonyClay, width: 1.3),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Pertemuan Ke',
                              style: TextStyle(
                                fontFamily: 'Baloo',
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: ebonyClay,
                              ),
                            ),
                            Icon(
                              isDropdownOpen
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: tealBlue,
                              size: 24,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // List Dropdown Pertemuan 1, 2, 3 dengan Checkbox
                    if (isDropdownOpen) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: 190,
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: ebonyClay, width: 1.5),
                        ),
                        child: Column(
                          children: List.generate(daftarPertemuan.length, (i) {
                            final namaPertemuan = daftarPertemuan[i];
                            final isChecked =
                                pertemuanTerpilih.contains(namaPertemuan);
                            return InkWell(
                              onTap: () {
                                setDialogState(() {
                                  if (isChecked) {
                                    pertemuanTerpilih.remove(namaPertemuan);
                                  } else {
                                    pertemuanTerpilih.add(namaPertemuan);
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  border: i < daftarPertemuan.length - 1
                                      ? const Border(
                                          bottom: BorderSide(
                                            color: ebonyClay,
                                            width: 1.2,
                                          ),
                                        )
                                      : null,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      namaPertemuan,
                                      style: const TextStyle(
                                        fontFamily: 'Baloo',
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w700,
                                        color: ebonyClay,
                                      ),
                                    ),
                                    Icon(
                                      isChecked
                                          ? Icons.check_box_outlined
                                          : Icons
                                              .check_box_outline_blank_rounded,
                                      color: tealBlue,
                                      size: 24,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],

                    const SizedBox(height: 22),
                    SizedBox(
                      width: 130,
                      height: 42,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          _tampilkanPopupAsesmenBerhasilDiAssign();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ebonyClay,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Simpan',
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
      },
    );
  }

  // Dialog Akhir: "Asesmen Berhasil Di Assign!" (berhasil assign dan save kuis.png)
  void _tampilkanPopupAsesmenBerhasilDiAssign() {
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
                  'Asesmen Berhasil\nDi Assign!',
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
    final soalAktif = _daftarSoal[_activeIndex];
    final String judulKartu = (_daftarSoal.length == 1 &&
            _pertanyaanController.text.trim().isEmpty)
        ? 'Pertanyaan Ke ...'
        : 'Pertanyaan ${_activeIndex + 1}';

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
                title: 'Asesmen Baru',
                onSimpanDanAssign: _tampilkanDialogKonfirmasiAssignAsesmen,
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Edit soal asesmen',
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                    ),
                  ),
                  PopupMenuButton<int>(
                    onSelected: _pindahKeSoal,
                    color: almond,
                    offset: const Offset(0, 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: ebonyClay, width: 1.5),
                    ),
                    itemBuilder: (context) {
                      return List.generate(_daftarSoal.length, (i) {
                        return PopupMenuItem<int>(
                          value: i,
                          child: Text(
                            'Soal ${i + 1}',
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
              const SizedBox(height: 16),
              Container(
                height: 225,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: ebonyClay,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Text(
                      judulKartu,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: almond,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: TextField(
                        controller: _pertanyaanController,
                        onChanged: (_) => setState(() {}),
                        maxLines: 5,
                        style: const TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: almond,
                          height: 1.35,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Masukkan Pertanyaan Disini.......',
                          hintStyle: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 14,
                            color: almond.withOpacity(0.85),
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

              // ===============================================================
              // AREA INPUT JAWABAN (URAIAN BERGARIS / PG GAMBAR / PG TEKS)
              // ===============================================================
              if (!soalAktif.isPilihanGanda)
                Container(
                  height: 215,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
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
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: CustomPaint(
                          painter: _DottedLinesPainterGuru(lineColor: ebonyClay),
                          child: TextField(
                            controller: _uraianJawabanController,
                            maxLines: 6,
                            keyboardType: TextInputType.multiline,
                            style: const TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: ebonyClay,
                              height: 1.75,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else if (soalAktif.isOpsiGambar)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.55,
                  ),
                  itemBuilder: (context, idx) {
                    const letters = ['A', 'C', 'B', 'D'];
                    const assetIdx = [0, 2, 1, 3];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: ebonyClay,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            letters[idx],
                            style: const TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            height: 82,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: saffronMango,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Image.asset(
                              _asetGambarKomponen[assetIdx[idx]],
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.developer_board_rounded,
                                size: 38,
                                color: ebonyClay,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                )
              else
                ...List.generate(4, (idx) {
                  const letters = ['A', 'B', 'C', 'D'];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14.0),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: ebonyClay,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            letters[idx],
                            style: const TextStyle(
                              fontFamily: 'Baloo',
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: saffronMango,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: TextField(
                              controller: _opsiControllers[idx],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'Baloo',
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Masukkan jawaban',
                                hintStyle: TextStyle(
                                  fontFamily: 'Baloo',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

              const SizedBox(height: 16),

              // ===============================================================
              // BARIS TOMBOL BAWAH: "Pengaturan Soal" & "Tambahkan Soal / Pertanyaan selanjutnya"
              // ===============================================================
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _bukaPengaturanSoal,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ebonyClay,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text(
                          'Pengaturan Soal',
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
                  const SizedBox(width: 18),
                  Expanded(
                    child: Container(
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
                        onPressed: _tambahSoalBaru,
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
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                        ),
                        child: Text(
                          soalAktif.isPilihanGanda
                              ? 'Tambahkan Soal'
                              : 'Pertanyaan selanjutnya',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

// --- PAINTER GARIS TITIK-TITIK LEMBAR URAIAN ---
class _DottedLinesPainterGuru extends CustomPainter {
  final Color lineColor;
  _DottedLinesPainterGuru({required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor.withOpacity(0.75)
      ..strokeWidth = 1.4;

    const double lineHeight = 25.0;
    const double dashWidth = 2.0;
    const double dashSpace = 3.0;

    for (double y = lineHeight - 2; y <= size.height; y += lineHeight) {
      double startX = 0;
      while (startX < size.width) {
        canvas.drawLine(
          Offset(startX, y),
          Offset(startX + dashWidth, y),
          paint,
        );
        startX += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}