import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_siswa_fix_screen.dart';

class ProfilSiswaScreen extends StatefulWidget {
  const ProfilSiswaScreen({super.key});

  @override
  State<ProfilSiswaScreen> createState() => _ProfilSiswaScreenState();
}

class _ProfilSiswaScreenState extends State<ProfilSiswaScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nisnController = TextEditingController();
  final TextEditingController _kodeKelasController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _nisnController.dispose();
    _kodeKelasController.dispose();
    super.dispose();
  }

  void _simpanProfil() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Profil siswa berhasil disimpan!',
          style: GoogleFonts.baloo2(
            fontWeight: FontWeight.w700,
            color: oldLace,
          ),
        ),
        backgroundColor: ebonyClay,
      ),
    );
  }

  void _prosesJoinKelas() {
    FocusScope.of(context).unfocus();
    final String kode = _kodeKelasController.text.trim().toUpperCase();
    if (kode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Masukkan Kode Kelas terlebih dahulu (Contoh: TKJ2026)',
            style: GoogleFonts.baloo2(
              fontWeight: FontWeight.w700,
              color: oldLace,
            ),
          ),
          backgroundColor: const Color(0xFFB3261E),
        ),
      );
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardSiswaFilledScreen(kodeKelas: kode),
      ),
      (route) => false,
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
                          'Profil Siswa',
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
                  const SizedBox(height: 24),
                  Center(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: almond,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ebonyClay, width: 1.6),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/icon/siswa.svg',
                        width: 84,
                        height: 84,
                        placeholderBuilder: (_) => const Icon(
                          Icons.school_rounded,
                          size: 80,
                          color: tealBlue,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  _buildLabel('Nama Lengkap'),
                  const SizedBox(height: 6),
                  _buildInputBox(
                    controller: _namaController,
                    hint: 'Ketikkan Nama Lengkap Anda',
                    action: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),
                  _buildLabel('NISN'),
                  const SizedBox(height: 6),
                  _buildInputBox(
                    controller: _nisnController,
                    hint: 'Ketikkan NISN Anda',
                    action: TextInputAction.next,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 14),
                  _buildLabel('Kode Kelas (Contoh: TKJ2026)'),
                  const SizedBox(height: 6),
                  _buildInputBox(
                    controller: _kodeKelasController,
                    hint: 'Masukkan Kode Kelas dari Guru',
                    action: TextInputAction.done,
                    isUppercase: true,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: ebonyClay,
                                offset: Offset(0, 3.5),
                                blurRadius: 0,
                              ),
                            ],
                          ),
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
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: orangeMango,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: ebonyClay,
                                offset: Offset(0, 3.5),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: _prosesJoinKelas,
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
                              'Join Kelas',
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
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.baloo2(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: ebonyClay,
      ),
    );
  }

  Widget _buildInputBox({
    required TextEditingController controller,
    required String hint,
    required TextInputAction action,
    TextInputType keyboardType = TextInputType.text,
    bool isUppercase = false,
  }) {
    return TextField(
      controller: controller,
      textInputAction: action,
      keyboardType: keyboardType,
      textCapitalization: isUppercase
          ? TextCapitalization.characters
          : TextCapitalization.words,
      textAlign: TextAlign.center,
      style: GoogleFonts.baloo2(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: ebonyClay,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.baloo2(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: ebonyClay.withOpacity(0.55),
        ),
        filled: true,
        fillColor: saffronMango,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ebonyClay, width: 1.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: tealBlue, width: 2.2),
        ),
      ),
    );
  }
}