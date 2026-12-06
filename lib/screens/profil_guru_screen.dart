import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'guru_berhasil_screen.dart';

class ProfilGuruScreen extends StatefulWidget {
  const ProfilGuruScreen({super.key});

  @override
  State<ProfilGuruScreen> createState() => _ProfilGuruScreenState();
}

class _ProfilGuruScreenState extends State<ProfilGuruScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nuptkController = TextEditingController();

  String namaKelas = '';
  String kodeKelas = '';

  @override
  void dispose() {
    _namaController.dispose();
    _nuptkController.dispose();
    super.dispose();
  }

  void _tampilkanDialogBuatKelasBaru() {
    final TextEditingController namaKelasModalController =
        TextEditingController(text: namaKelas);
    final TextEditingController kodeKelasModalController =
        TextEditingController(text: kodeKelas);
    String? pesanError;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
                decoration: BoxDecoration(
                  color: almond,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Buat Kelas Baru',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Input Nama Kelas
                    Text(
                      'Nama Kelas',
                      style: GoogleFonts.baloo2(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: ebonyClay,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 42,
                      child: TextField(
                        controller: namaKelasModalController,
                        style: GoogleFonts.baloo2(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: ebonyClay,
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: almond,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: ebonyClay, width: 1.2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: tealBlue, width: 1.8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Input Kode kelas
                    Text(
                      'Kode kelas',
                      style: GoogleFonts.baloo2(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: ebonyClay,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 42,
                      child: TextField(
                        controller: kodeKelasModalController,
                        textCapitalization: TextCapitalization.characters,
                        style: GoogleFonts.baloo2(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: ebonyClay,
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: almond,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: ebonyClay, width: 1.2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: tealBlue, width: 1.8),
                          ),
                        ),
                      ),
                    ),

                    if (pesanError != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        pesanError!,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.baloo2(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFB3261E),
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // Tombol Simpan (Ebony Clay + Teks Kuning)
                    Center(
                      child: SizedBox(
                        width: 118,
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () {
                            final inputNamaKelas =
                                namaKelasModalController.text.trim();
                            final inputKodeKelas = kodeKelasModalController.text
                                .trim()
                                .toUpperCase();

                            if (inputNamaKelas.isEmpty ||
                                inputKodeKelas.isEmpty) {
                              setDialogState(() {
                                pesanError =
                                    'Nama Kelas dan Kode kelas wajib diisi!';
                              });
                              return;
                            }

                            setState(() {
                              namaKelas = inputNamaKelas;
                              kodeKelas = inputKodeKelas;
                            });
                            Navigator.pop(dialogContext);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ebonyClay,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Simpan',
                            style: GoogleFonts.baloo2(
                              fontSize: 14.5,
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
    ).then((_) {
      namaKelasModalController.dispose();
      kodeKelasModalController.dispose();
    });
  }

  void _simpanProfil() {
    FocusScope.of(context).unfocus();

    if (namaKelas.isNotEmpty && kodeKelas.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => GuruBerhasilScreen(
            namaKelas: namaKelas,
            kodeKelas: kodeKelas,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Profil berhasil disimpan! Klik Manajemen Kelas untuk membuat kelas.',
            style: GoogleFonts.baloo2(
              fontWeight: FontWeight.w700,
              color: oldLace,
            ),
          ),
          backgroundColor: ebonyClay,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool sudahAdaKelas = namaKelas.isNotEmpty && kodeKelas.isNotEmpty;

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
                  // Header Profil Guru
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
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
                        Text(
                          'Profil Guru',
                          style: GoogleFonts.baloo2(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(10),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: tealBlue,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),

                  // Avatar Guru
                  Center(
                    child: Container(
                      width: 128,
                      height: 128,
                      decoration: BoxDecoration(
                        color: almond,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/icon/guru.svg',
                        width: 90,
                        height: 90,
                        placeholderBuilder: (_) => const Icon(
                          Icons.account_circle_outlined,
                          size: 96,
                          color: tealBlue,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Nama Guru
                  _buildLabel('Nama Guru'),
                  const SizedBox(height: 6),
                  _buildInputField(
                    controller: _namaController,
                    hint: 'Nama Masih Kosong',
                    action: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),

                  // NUPTK
                  _buildLabel('NUPTK'),
                  const SizedBox(height: 6),
                  _buildInputField(
                    controller: _nuptkController,
                    hint: 'NUPTK Masih Kosong',
                    action: TextInputAction.done,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 14),

                  // Manajemen Kelas (Trigger Modal Buat Kelas Baru)
                  _buildLabel('Manajemen Kelas'),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _tampilkanDialogBuatKelasBaru,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        sudahAdaKelas
                            ? '$namaKelas ($kodeKelas)'
                            : 'Klik Disini Untuk Menambahkan Kelas',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.baloo2(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Tombol Simpan Profil (Ebony Clay + Teks Orange Mango)
                  Center(
                    child: SizedBox(
                      width: 195,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _simpanProfil,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ebonyClay,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Simpan Profil',
                          style: GoogleFonts.baloo2(
                            fontSize: 16.5,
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
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.baloo2(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: ebonyClay,
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required TextInputAction action,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      textInputAction: action,
      keyboardType: keyboardType,
      textAlign: TextAlign.center,
      style: GoogleFonts.baloo2(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: ebonyClay,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.baloo2(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: ebonyClay,
        ),
        filled: true,
        fillColor: saffronMango,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ebonyClay, width: 1.8),
        ),
      ),
    );
  }
}