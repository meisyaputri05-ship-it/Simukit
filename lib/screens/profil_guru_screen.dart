import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  bool isEditMode = false;
  String namaGuru = "Nama Masih Kosong";
  String nuptk = "NUPTK Masih Kosong";
  String kelasAmpuan = "Kelas Ampuan Masih Kosong";
  String kodeKelas = "";

  late TextEditingController _namaController;
  late TextEditingController _nuptkController;
  late TextEditingController _kelasController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController();
    _nuptkController = TextEditingController();
    _kelasController = TextEditingController();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nuptkController.dispose();
    _kelasController.dispose();
    super.dispose();
  }

  void _toggleEditOrSave() {
    if (!isEditMode) {
      setState(() {
        _namaController.text =
            (namaGuru == "Nama Masih Kosong") ? "" : namaGuru;
        _nuptkController.text = (nuptk == "NUPTK Masih Kosong") ? "" : nuptk;
        _kelasController.text =
            (kelasAmpuan == "Kelas Ampuan Masih Kosong") ? "" : kelasAmpuan;
        isEditMode = true;
      });
    } else {
      setState(() {
        if (_namaController.text.trim().isNotEmpty) {
          namaGuru = _namaController.text.trim();
        }
        if (_nuptkController.text.trim().isNotEmpty) {
          nuptk = _nuptkController.text.trim();
        }
        if (_kelasController.text.trim().isNotEmpty) {
          kelasAmpuan = _kelasController.text.trim();
          kodeKelas = "TKJ2026";
        }
        isEditMode = false;
      });

      if (kodeKelas.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GuruBerhasilScreen(
              namaKelas: kelasAmpuan,
              kodeKelas: kodeKelas,
            ),
          ),
        );
      }
    }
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
              // Header Profil Guru
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: saffronMango,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ebonyClay, width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Profil Guru',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: tealBlue,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Avatar Guru
              Center(
                child: Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    color: almond,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    'assets/icon/guru.svg',
                    width: 96,
                    height: 96,
                    placeholderBuilder: (_) => const Icon(
                      Icons.account_circle_outlined,
                      size: 105,
                      color: tealBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              _buildLabel('Nama Guru'),
              const SizedBox(height: 6),
              isEditMode
                  ? _buildTextField(_namaController, 'Ketikkan Nama Anda Disini')
                  : _buildYellowDisplay(namaGuru),
              const SizedBox(height: 14),

              _buildLabel('NUPTK'),
              const SizedBox(height: 6),
              isEditMode
                  ? _buildTextField(
                      _nuptkController, 'Ketikkan NUPTK Anda Disini')
                  : _buildYellowDisplay(nuptk),
              const SizedBox(height: 14),

              _buildLabel('Kelas Ampuan'),
              const SizedBox(height: 6),
              isEditMode
                  ? _buildTextField(
                      _kelasController, 'Contoh: Kelas XI TKJ 1')
                  : _buildYellowDisplay(kelasAmpuan),

              if (kodeKelas.isNotEmpty) ...[
                const SizedBox(height: 14),
                _buildLabel('Kode Kelas'),
                const SizedBox(height: 6),
                _buildYellowDisplay(kodeKelas),
              ],

              const SizedBox(height: 30),
              Center(
                child: SizedBox(
                  width: 210,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _toggleEditOrSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      isEditMode ? 'Simpan Profil' : 'Edit Profil',
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 17,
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
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Baloo',
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: ebonyClay,
      ),
    );
  }

  Widget _buildYellowDisplay(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontFamily: 'Baloo',
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: ebonyClay,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: 'Baloo',
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: ebonyClay,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'Baloo',
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: ebonyClay,
        ),
        filled: true,
        fillColor: saffronMango,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}