import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'buat_tugas_screen.dart';

class SoalAsesmenGuruModel {
  String pertanyaan;
  Uint8List? gambarSoalBytes;
  bool isPilihanGanda;
  bool isOpsiGambar;
  List<String> opsiJawaban;
  List<Uint8List?> opsiGambarBytes;
  String jawabanBenar;
  String indikatorJawabanUraian;
  String contohJawabanUraian;

  SoalAsesmenGuruModel({
    this.pertanyaan = '',
    this.gambarSoalBytes,
    this.isPilihanGanda = true,
    this.isOpsiGambar = false,
    List<String>? opsiJawaban,
    List<Uint8List?>? opsiGambarBytes,
    this.jawabanBenar = 'A',
    this.indikatorJawabanUraian = '',
    this.contohJawabanUraian = '',
  })  : opsiJawaban = opsiJawaban ?? ['', '', '', ''],
        opsiGambarBytes = opsiGambarBytes ?? [null, null, null, null];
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

  final ImagePicker _picker = ImagePicker();
  final List<SoalAsesmenGuruModel> _daftarSoal = [
    SoalAsesmenGuruModel(),
  ];
  int _activeIndex = 0;
  bool _isAssigned = false;

  late TextEditingController _pertanyaanController;
  late TextEditingController _uraianJawabanController;
  late List<TextEditingController> _opsiControllers;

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

  Future<Uint8List?> _ambilGambarDariPerangkat() async {
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file == null) return null;
      return await file.readAsBytes();
    } catch (e) {
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal membuka galeri: $e',
            style: GoogleFonts.baloo2(fontWeight: FontWeight.w700),
          ),
          backgroundColor: ebonyClay,
        ),
      );
      return null;
    }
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
      _daftarSoal.add(SoalAsesmenGuruModel());
      _activeIndex = _daftarSoal.length - 1;
      _muatSoalKeController(_activeIndex);
    });
  }

  void _bukaPengaturanSoal() {
    _simpanStateSoalAktif();
    final soalAktif = _daftarSoal[_activeIndex];
    bool tempPG = soalAktif.isPilihanGanda;
    bool tempOpsiGambar = soalAktif.isOpsiGambar;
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
              insetPadding: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                  decoration: BoxDecoration(
                    color: almond,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: ebonyClay, width: 2),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'Pengaturan Soal',
                          style: GoogleFonts.baloo2(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Bentuk Soal',
                        style: GoogleFonts.baloo2(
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
                      if (tempPG) ...[
                        const SizedBox(height: 14),
                        Text(
                          'Tipe Opsi Jawaban',
                          style: GoogleFonts.baloo2(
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
                                label: 'Opsi Teks',
                                checked: !tempOpsiGambar,
                                onTap: () => setDialogState(
                                    () => tempOpsiGambar = false),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildBentukSoalBox(
                                label: 'Opsi Gambar',
                                checked: tempOpsiGambar,
                                onTap: () =>
                                    setDialogState(() => tempOpsiGambar = true),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Jawaban Benar',
                          style: GoogleFonts.baloo2(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: ebonyClay,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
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
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: const BoxDecoration(
                                        color: ebonyClay,
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        huruf,
                                        style: GoogleFonts.baloo2(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800,
                                          color: orangeMango,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Icon(
                                      isChecked
                                          ? Icons.check_box_outlined
                                          : Icons
                                              .check_box_outline_blank_rounded,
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
                        const SizedBox(height: 14),
                        Text(
                          'Masukkan indikator jawaban',
                          style: GoogleFonts.baloo2(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: ebonyClay,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 96,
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
                            style: GoogleFonts.baloo2(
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
                      const SizedBox(height: 20),
                      Center(
                        child: SizedBox(
                          width: 130,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                soalAktif.isPilihanGanda = tempPG;
                                soalAktif.isOpsiGambar = tempOpsiGambar;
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
                            child: Text(
                              'Simpan',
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
                ),
              ),
            );
          },
        );
      },
    ).then((_) => indikatorController.dispose());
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
                style: GoogleFonts.baloo2(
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
                  border: Border.all(color: ebonyClay, width: 2),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Asesmen Berhasil\nDibuat!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Assign Untuk Pertemuan\nKe...',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: ebonyClay,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 18),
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
                            Text(
                              'Pertemuan Ke',
                              style: GoogleFonts.baloo2(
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
                          mainAxisSize: MainAxisSize.min,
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
                                      style: GoogleFonts.baloo2(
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
                        child: Text(
                          'Simpan',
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
      },
    );
  }

  void _tampilkanPopupAsesmenBerhasilDiAssign() {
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
                  'Asesmen Berhasil\nDi Assign!',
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
    final soalAktif = _daftarSoal[_activeIndex];
    final String judulKartu = (_daftarSoal.length == 1 &&
            _pertanyaanController.text.trim().isEmpty)
        ? 'Pertanyaan Ke ...'
        : 'Pertanyaan ${_activeIndex + 1}';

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
                    title: 'Asesmen Baru',
                    isAssigned: _isAssigned,
                    onSimpanDanAssign: _tampilkanDialogKonfirmasiAssignAsesmen,
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Edit soal asesmen',
                        style: GoogleFonts.baloo2(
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
                                style: GoogleFonts.baloo2(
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
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Navigasi Soal',
                                style: GoogleFonts.baloo2(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: ebonyClay,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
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
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: ebonyClay,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              judulKartu,
                              style: GoogleFonts.baloo2(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: almond,
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                final bytes = await _ambilGambarDariPerangkat();
                                if (bytes != null) {
                                  setState(
                                    () => soalAktif.gambarSoalBytes = bytes,
                                  );
                                }
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: saffronMango,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.upload_file_rounded,
                                      size: 16,
                                      color: ebonyClay,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      soalAktif.gambarSoalBytes == null
                                          ? 'Upload Gambar'
                                          : 'Ganti Gambar',
                                      style: GoogleFonts.baloo2(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: ebonyClay,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (soalAktif.gambarSoalBytes != null) ...[
                          const SizedBox(height: 12),
                          Stack(
                            children: [
                              Container(
                                height: 130,
                                width: double.infinity,
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: oldLace,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.memory(
                                    soalAktif.gambarSoalBytes!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: GestureDetector(
                                  onTap: () => setState(
                                    () => soalAktif.gambarSoalBytes = null,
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
                        const SizedBox(height: 12),
                        TextField(
                          controller: _pertanyaanController,
                          onChanged: (_) => setState(() {}),
                          minLines: 4,
                          maxLines: 7,
                          style: GoogleFonts.baloo2(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: almond,
                            height: 1.35,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Masukkan Pertanyaan Disini.......',
                            hintStyle: GoogleFonts.baloo2(
                              fontSize: 14.5,
                              color: almond.withOpacity(0.75),
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (!soalAktif.isPilihanGanda)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: ebonyClay, width: 1.5),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Contoh / Kunci Jawaban Uraian',
                            style: GoogleFonts.baloo2(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: ebonyClay,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _uraianJawabanController,
                            minLines: 4,
                            maxLines: 7,
                            keyboardType: TextInputType.multiline,
                            style: GoogleFonts.baloo2(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: ebonyClay,
                              height: 1.4,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Ketikkan kunci jawaban uraian...',
                              hintStyle: GoogleFonts.baloo2(
                                fontSize: 14,
                                color: ebonyClay.withOpacity(0.6),
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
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
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio: 1.35,
                      ),
                      itemBuilder: (context, idx) {
                        const letters = ['A', 'B', 'C', 'D'];
                        final Uint8List? gambarOpsi =
                            soalAktif.opsiGambarBytes[idx];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: ebonyClay,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                letters[idx],
                                style: GoogleFonts.baloo2(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: orangeMango,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  final bytes =
                                      await _ambilGambarDariPerangkat();
                                  if (bytes != null) {
                                    setState(() {
                                      soalAktif.opsiGambarBytes[idx] = bytes;
                                    });
                                  }
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  height: 92,
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: saffronMango,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: ebonyClay,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: gambarOpsi != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.memory(
                                            gambarOpsi,
                                            fit: BoxFit.contain,
                                          ),
                                        )
                                      : Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.add_photo_alternate_rounded,
                                              size: 30,
                                              color: ebonyClay,
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Upload ${letters[idx]}',
                                              style: GoogleFonts.baloo2(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w800,
                                                color: ebonyClay,
                                              ),
                                            ),
                                          ],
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
                        padding: const EdgeInsets.only(bottom: 12.0),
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
                                style: GoogleFonts.baloo2(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                  color: orangeMango,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                height: 46,
                                decoration: BoxDecoration(
                                  color: saffronMango,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: ebonyClay,
                                    width: 1.5,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: TextField(
                                  controller: _opsiControllers[idx],
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.baloo2(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: ebonyClay,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Masukkan jawaban ${letters[idx]}',
                                    hintStyle: GoogleFonts.baloo2(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: ebonyClay.withOpacity(0.6),
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  const SizedBox(height: 16),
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
                            child: Text(
                              'Pengaturan Soal',
                              style: GoogleFonts.baloo2(
                                fontSize: 15,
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
                          height: 46,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: ebonyClay,
                                offset: Offset(0, 3),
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                            ),
                            child: Text(
                              'Tambahkan Soal',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 15,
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
        ),
      ),
    );
  }
}