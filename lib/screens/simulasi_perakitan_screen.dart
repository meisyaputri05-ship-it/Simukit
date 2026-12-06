import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'asesmen_siswa_screen.dart';

class KomponenPerakitanModel {
  final String nama;
  final String penjelasan;
  final Uint8List? gambarBytes;
  final String? assetPath;
  final List<KomponenPerakitanModel> subVarian;

  const KomponenPerakitanModel({
    required this.nama,
    this.penjelasan = '',
    this.gambarBytes,
    this.assetPath,
    this.subVarian = const [],
  });
}

class SimulasiPerakitanScreen extends StatefulWidget {
  final String judulPertemuan;
  final String subjudulMateri;
  final String? instruksiGuru;
  final Uint8List? gambarBoardBytes;
  final List<KomponenPerakitanModel>? daftarKomponenCustom;
  final List<SoalAsesmenSiswaModel>? daftarSoalAsesmen;

  const SimulasiPerakitanScreen({
    super.key,
    this.judulPertemuan = 'PERTEMUAN 1',
    this.subjudulMateri = 'Pemasangan CPU dan RAM',
    this.instruksiGuru,
    this.gambarBoardBytes,
    this.daftarKomponenCustom,
    this.daftarSoalAsesmen,
  });

  @override
  State<SimulasiPerakitanScreen> createState() =>
      _SimulasiPerakitanScreenState();
}

class _SimulasiPerakitanScreenState extends State<SimulasiPerakitanScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final Set<String> komponenTerpasang = {};
  int _selectedKomponenIndex = 4; // Default penjelasan Motherboard
  int? _expandedVarianIndex;

  static const List<KomponenPerakitanModel> _defaultKomponen = [
    KomponenPerakitanModel(
      nama: 'PSU',
      penjelasan:
          'Power Supply Unit (PSU) berfungsi mengubah arus listrik AC menjadi DC dan menyalurkannya ke seluruh komponen komputer.',
    ),
    KomponenPerakitanModel(
      nama: 'CPU',
      penjelasan:
          'Central Processing Unit (CPU) adalah otak komputer yang memproses seluruh instruksi dan perhitungan logika.',
    ),
    KomponenPerakitanModel(
      nama: 'Storage',
      penjelasan:
          'Storage (SSD/HDD) berfungsi sebagai media penyimpanan data dan sistem operasi secara permanen.',
    ),
    KomponenPerakitanModel(
      nama: 'RAM',
      penjelasan:
          'Random Access Memory (RAM) menyimpan data sementara dari aplikasi yang sedang berjalan agar dapat diakses cepat oleh CPU.',
      subVarian: [
        KomponenPerakitanModel(nama: 'DDR4 8GB\n2400'),
        KomponenPerakitanModel(nama: 'DDR4 8GB\n3200'),
        KomponenPerakitanModel(nama: 'DDR4 16GB\n3200'),
        KomponenPerakitanModel(nama: 'DDR5 16GB\n5600'),
      ],
    ),
    KomponenPerakitanModel(
      nama: 'Motherboard',
      penjelasan:
          'Motherboard adalah Printed Circuit Board (PCB) berukuran besar di dalam komputer yang menghubungkan berbagai komponen agar komponen-komponen tersebut dapat saling berkomunikasi.',
    ),
    KomponenPerakitanModel(
      nama: 'Case',
      penjelasan:
          'Casing PC berfungsi melindungi seluruh perangkat keras di dalam komputer dari debu dan benturan fisik.',
    ),
    KomponenPerakitanModel(
      nama: 'VGA',
      penjelasan:
          'Video Graphics Array (VGA/GPU) mengolah data grafis untuk ditampilkan ke layar monitor.',
    ),
  ];

  List<KomponenPerakitanModel> get _daftarKomponen =>
      (widget.daftarKomponenCustom != null &&
              widget.daftarKomponenCustom!.isNotEmpty)
          ? widget.daftarKomponenCustom!
          : _defaultKomponen;

  Widget _buildSlotGambarKomponen(KomponenPerakitanModel item) {
    if (item.gambarBytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Image.memory(
          item.gambarBytes!,
          height: 30,
          fit: BoxFit.contain,
        ),
      );
    }
    if (item.assetPath != null && item.assetPath!.isNotEmpty) {
      return Image.asset(
        item.assetPath!,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Text(
          'Gambar\n${item.nama}',
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.baloo2(
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
            color: ebonyClay.withOpacity(0.75),
            height: 1.05,
          ),
        ),
      );
    }
    // Tanpa ikon CPU hardcode: tampilkan keterangan gambar komponen
    return Text(
      'Gambar\n${item.nama}',
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.baloo2(
        fontSize: 9.5,
        fontWeight: FontWeight.w700,
        color: ebonyClay.withOpacity(0.75),
        height: 1.05,
      ),
    );
  }

  Widget _buildKartuKomponenKuning(
    KomponenPerakitanModel item, {
    bool isDimmed = false,
    double width = 62,
    double height = 62,
  }) {
    return Opacity(
      opacity: isDimmed ? 0.55 : 1.0,
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          color: saffronMango,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Center(child: _buildSlotGambarKomponen(item)),
            ),
            Text(
              item.nama.replaceAll('\n', ' '),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.baloo2(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                color: ebonyClay,
                height: 1.05,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _tampilkanPopupSelesaiMerakit() {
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
                  'PERAKITAN\nBERHASIL!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.baloo2(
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
                const SizedBox(height: 12),
                Text(
                  'Komponen Terpasang: ${komponenTerpasang.length}/${_daftarKomponen.length}',
                  style: GoogleFonts.baloo2(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ebonyClay,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 215,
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
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AsesmenSiswaScreen(
                            judulPertemuan: widget.judulPertemuan,
                            daftarSoalCustom: widget.daftarSoalAsesmen,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: saffronMango,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: ebonyClay, width: 1.6),
                      ),
                    ),
                    child: Text(
                      'Lanjut ke Asesmen',
                      style: GoogleFonts.baloo2(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 215,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Kembali Ke Dashboard',
                      style: GoogleFonts.baloo2(
                        fontSize: 15,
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
    final String teksInstruksi = (widget.instruksiGuru != null &&
            widget.instruksiGuru!.trim().isNotEmpty)
        ? widget.instruksiGuru!
        : 'Masukkan komponen\nMotherboard ke area workspace';

    final int safeIndex =
        _selectedKomponenIndex.clamp(0, _daftarKomponen.length - 1);
    final KomponenPerakitanModel komponenAktif = _daftarKomponen[safeIndex];

    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding:
                  const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header Kuning sesuai mockup Figma
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: saffronMango,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ebonyClay, width: 1.6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.judulPertemuan,
                                style: GoogleFonts.baloo2(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                  height: 1.1,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.subjudulMateri,
                                style: GoogleFonts.baloo2(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                  color: ebonyClay,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(12),
                          child: const Padding(
                            padding: EdgeInsets.all(6.0),
                            child: Icon(
                              Icons.arrow_back_rounded,
                              size: 34,
                              color: tealBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Area Utama: Sidebar Komponen Kiri + Tab Instruksi & Workspace Perakitan
                  SizedBox(
                    height: 495,
                    child: Stack(
                      children: [
                        // Area Target Perakitan (Tengah - Kanan)
                        Positioned(
                          left: 92,
                          right: 0,
                          top: 120,
                          bottom: 12,
                          child: DragTarget<String>(
                            onAcceptWithDetails: (details) {
                              setState(() {
                                komponenTerpasang.add(details.data);
                              });
                            },
                            builder: (context, candidateData, rejectedData) {
                              return Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: candidateData.isNotEmpty
                                      ? almond.withOpacity(0.55)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(16),
                                  border: candidateData.isNotEmpty
                                      ? Border.all(color: tealBlue, width: 1.8)
                                      : null,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (widget.gambarBoardBytes != null)
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Image.memory(
                                            widget.gambarBoardBytes!,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      )
                                    else
                                      Text(
                                        'Workspace Perakitan',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.baloo2(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                          color: ebonyClay,
                                        ),
                                      ),
                                    if (komponenTerpasang.isNotEmpty) ...[
                                      const SizedBox(height: 12),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        alignment: WrapAlignment.center,
                                        children: komponenTerpasang.map((nama) {
                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: ebonyClay,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              '$nama ✓',
                                              style: GoogleFonts.baloo2(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w800,
                                                color: orangeMango,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                      const SizedBox(height: 14),
                                      ElevatedButton(
                                        onPressed:
                                            _tampilkanPopupSelesaiMerakit,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: saffronMango,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            side: const BorderSide(
                                              color: ebonyClay,
                                              width: 1.5,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Selesai Merakit',
                                          style: GoogleFonts.baloo2(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w800,
                                            color: ebonyClay,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        // Tab Instruksi (Kanan Atas)
                        Positioned(
                          right: 0,
                          top: 4,
                          child: Container(
                            width: 195,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: ebonyClay,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tab Instruksi',
                                  style: GoogleFonts.baloo2(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: orangeMango,
                                    height: 1.15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  teksInstruksi,
                                  style: GoogleFonts.baloo2(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: orangeMango,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Sidebar Panel Komponen Kiri (Ebony Clay)
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: 82,
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: ebonyClay,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                children: List.generate(
                                  _daftarKomponen.length,
                                  (idx) {
                                    final item = _daftarKomponen[idx];
                                    final bool isExpanded =
                                        _expandedVarianIndex == idx;

                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _selectedKomponenIndex = idx;
                                            if (item.subVarian.isNotEmpty) {
                                              _expandedVarianIndex =
                                                  isExpanded ? null : idx;
                                            } else {
                                              _expandedVarianIndex = null;
                                            }
                                          });
                                        },
                                        child: Draggable<String>(
                                          data: item.nama,
                                          feedback: Material(
                                            color: Colors.transparent,
                                            child: _buildKartuKomponenKuning(
                                              item,
                                              width: 66,
                                              height: 66,
                                            ),
                                          ),
                                          child: _buildKartuKomponenKuning(
                                            item,
                                            isDimmed: isExpanded,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Popup Sub-Varian Horizontal saat komponen dengan varian diklik (misal RAM)
                        if (_expandedVarianIndex != null &&
                            _expandedVarianIndex! < _daftarKomponen.length &&
                            _daftarKomponen[_expandedVarianIndex!]
                                .subVarian
                                .isNotEmpty)
                          Positioned(
                            left: 90,
                            top: 215,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ebonyClay,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children:
                                      _daftarKomponen[_expandedVarianIndex!]
                                          .subVarian
                                          .map((varian) {
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: Draggable<String>(
                                        data: varian.nama.replaceAll('\n', ' '),
                                        feedback: Material(
                                          color: Colors.transparent,
                                          child: _buildKartuKomponenKuning(
                                            varian,
                                            width: 64,
                                            height: 64,
                                          ),
                                        ),
                                        child: _buildKartuKomponenKuning(
                                          varian,
                                          width: 58,
                                          height: 58,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tab Penjelasan Komponen (Almond) di bagian bawah sesuai Figma
                  Container(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    decoration: BoxDecoration(
                      color: almond,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Tab Penjelasan Komponen',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.baloo2(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          komponenAktif.penjelasan.isNotEmpty
                              ? komponenAktif.penjelasan
                              : 'Komponen ${komponenAktif.nama} siap dipasang pada area workspace perakitan sesuai instruksi guru.',
                          style: GoogleFonts.baloo2(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: ebonyClay,
                            height: 1.45,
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
    );
  }
}