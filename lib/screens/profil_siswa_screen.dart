import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  bool isEditMode = false;
  String namaSiswa = "Nama Masih Kosong";
  String nisn = "NISN Masih Kosong";
  String kelasDiikuti = "Anda Belum Masuk Kelas";

  late TextEditingController _namaController;
  late TextEditingController _nisnController;
  late TextEditingController _kodeKelasController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController();
    _nisnController = TextEditingController();
    _kodeKelasController = TextEditingController();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nisnController.dispose();
    _kodeKelasController.dispose();
    super.dispose();
  }

  void _bukaDialogJoinKelas() {
    _kodeKelasController.clear();
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
            decoration: BoxDecoration(
              color: almond,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Masukkan Kode Kelas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _kodeKelasController,
                  textAlign: TextAlign.center,
                  textCapitalization: TextCapitalization.characters,
                  style: const TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: TKJ2026',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: ebonyClay,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: ebonyClay,
                        width: 2.0,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 140,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: () {
                      final kode =
                          _kodeKelasController.text.trim().toUpperCase();
                      Navigator.pop(dialogContext);
                      if (kode == 'TKJ2026') {
                        setState(() {
                          kelasDiikuti = 'Kelas XI TKJ 1';
                        });
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DashboardSiswaFilledScreen(),
                          ),
                          (route) => false,
                        );
                      } else {
                        showDialog(
                          context: context,
                          builder: (_) => const DialogGagalJoinWidget(),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Join Kelas',
                      style: TextStyle(
                        fontFamily: 'Baloo',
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

  void _toggleEditOrSave() {
    if (!isEditMode) {
      setState(() {
        _namaController.text =
            (namaSiswa == "Nama Masih Kosong") ? "" : namaSiswa;
        _nisnController.text = (nisn == "NISN Masih Kosong") ? "" : nisn;
        isEditMode = true;
      });
    } else {
      setState(() {
        if (_namaController.text.trim().isNotEmpty) {
          namaSiswa = _namaController.text.trim();
        }
        if (_nisnController.text.trim().isNotEmpty) {
          nisn = _nisnController.text.trim();
        }
        isEditMode = false;
      });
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
                      'Profil Siswa',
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
                    'assets/icon/siswa.svg',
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
              _buildLabel('Nama Siswa'),
              const SizedBox(height: 6),
              isEditMode
                  ? _buildTextField(_namaController, 'Ketikkan Nama Anda Disini')
                  : _buildYellowDisplay(namaSiswa),
              const SizedBox(height: 14),
              _buildLabel('NISN'),
              const SizedBox(height: 6),
              isEditMode
                  ? _buildTextField(_nisnController, 'Ketikkan NISN Anda Disini')
                  : _buildYellowDisplay(nisn),
              const SizedBox(height: 14),
              _buildLabel('Kelas'),
              const SizedBox(height: 6),
              _buildYellowDisplay(kelasDiikuti),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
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
                          isEditMode ? 'Simpan' : 'Edit Profil',
                          style: const TextStyle(
                            fontFamily: 'Baloo',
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
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _bukaDialogJoinKelas,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: saffronMango,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: ebonyClay, width: 1.5),
                          ),
                        ),
                        child: const Text(
                          'Join Kelas',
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

class DialogGagalJoinWidget extends StatelessWidget {
  const DialogGagalJoinWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
        decoration: BoxDecoration(
          color: _ProfilSiswaScreenState.almond,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'KODE KELAS\nTIDAK DITEMUKAN!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: _ProfilSiswaScreenState.ebonyClay,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            const Icon(
              Icons.cancel_outlined,
              size: 72,
              color: Color(0xFFD96D6D),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 140,
              height: 40,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _ProfilSiswaScreenState.ebonyClay,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Coba Lagi',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _ProfilSiswaScreenState.orangeMango,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}