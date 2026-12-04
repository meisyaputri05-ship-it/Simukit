import 'package:flutter/material.dart';

class KomponenPerakitanModel {
  final String nama;
  final String assetPath;

  const KomponenPerakitanModel({
    required this.nama,
    required this.assetPath,
  });
}

class SimulasiPerakitanScreen extends StatefulWidget {
  const SimulasiPerakitanScreen({super.key});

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
  static const Color lightCarminePink = Color(0xFFD96D6D);
  static const Color tealBlue = Color(0xFF145374);

  bool isSidebarOpen = true;
  bool isInstruksiOpen = false;
  final Set<String> komponenTerpasang = {};

  static const List<KomponenPerakitanModel> daftarKomponen = [
    KomponenPerakitanModel(nama: 'CPU', assetPath: 'assets/image/cpu.png'),
    KomponenPerakitanModel(nama: 'RAM', assetPath: 'assets/image/ram.png'),
    KomponenPerakitanModel(
      nama: 'Storage',
      assetPath: 'assets/image/storage.png',
    ),
    KomponenPerakitanModel(nama: 'PSU', assetPath: 'assets/image/psu.png'),
  ];

  void _tampilkanPopupSelesaiMerakit() {
    showDialog(
      context: context,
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
                  'PERAKITAN\nBERHASIL!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 18),
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 78,
                  color: tealBlue,
                ),
                const SizedBox(height: 14),
                Text(
                  'Komponen Terpasang: ${komponenTerpasang.length}/${daftarKomponen.length}',
                  style: const TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ebonyClay,
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: 195,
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
                    child: const Text(
                      'Kembali Ke Dashboard',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          child: Column(
            children: [
              HeaderWorkspaceWidget(
                onSelesai: _tampilkanPopupSelesaiMerakit,
                onBack: () => Navigator.pop(context),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: Stack(
                  children: [
                    Center(
                      child: DragTarget<String>(
                        onAcceptWithDetails: (details) {
                          setState(() {
                            komponenTerpasang.add(details.data);
                          });
                        },
                        builder: (context, candidateData, rejectedData) {
                          return Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: almond,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: candidateData.isNotEmpty
                                    ? tealBlue
                                    : ebonyClay,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    'assets/image/motherboard.png',
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.developer_board_rounded,
                                      size: 140,
                                      color: ebonyClay,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  alignment: WrapAlignment.center,
                                  children: daftarKomponen.map((item) {
                                    final bool terpasang =
                                        komponenTerpasang.contains(item.nama);
                                    return Chip(
                                      backgroundColor:
                                          terpasang ? ebonyClay : oldLace,
                                      label: Text(
                                        '${item.nama} ${terpasang ? "✓" : ""}',
                                        style: TextStyle(
                                          fontFamily: 'Baloo',
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                          color: terpasang
                                              ? orangeMango
                                              : ebonyClay,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    if (isSidebarOpen)
                      Positioned(
                        left: 0,
                        top: 16,
                        bottom: 16,
                        child: SidebarKomponenWidget(
                          daftarKomponen: daftarKomponen,
                          onClose: () => setState(() => isSidebarOpen = false),
                        ),
                      )
                    else
                      Positioned(
                        left: 0,
                        top: 24,
                        child: GestureDetector(
                          onTap: () => setState(() => isSidebarOpen = true),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: ebonyClay,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            child: const Icon(
                              Icons.chevron_right_rounded,
                              color: orangeMango,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      right: 0,
                      top: 24,
                      child: TabInstruksiWidget(
                        isOpen: isInstruksiOpen,
                        onToggle: () => setState(
                          () => isInstruksiOpen = !isInstruksiOpen,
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
    );
  }
}

class HeaderWorkspaceWidget extends StatelessWidget {
  final VoidCallback onSelesai;
  final VoidCallback onBack;

  const HeaderWorkspaceWidget({
    super.key,
    required this.onSelesai,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: _SimulasiPerakitanScreenState.saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _SimulasiPerakitanScreenState.ebonyClay,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onBack,
            child: const Icon(
              Icons.arrow_back_rounded,
              color: _SimulasiPerakitanScreenState.ebonyClay,
              size: 28,
            ),
          ),
          const Text(
            'Simulasi Merakit',
            style: TextStyle(
              fontFamily: 'Baloo',
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: _SimulasiPerakitanScreenState.ebonyClay,
            ),
          ),
          ElevatedButton(
            onPressed: onSelesai,
            style: ElevatedButton.styleFrom(
              backgroundColor: _SimulasiPerakitanScreenState.lightCarminePink,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(
                  color: _SimulasiPerakitanScreenState.ebonyClay,
                  width: 1.4,
                ),
              ),
            ),
            child: const Text(
              'Selesai',
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: _SimulasiPerakitanScreenState.ebonyClay,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SidebarKomponenWidget extends StatelessWidget {
  final List<KomponenPerakitanModel> daftarKomponen;
  final VoidCallback onClose;

  const SidebarKomponenWidget({
    super.key,
    required this.daftarKomponen,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: _SimulasiPerakitanScreenState.ebonyClay,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onClose,
            child: const Icon(
              Icons.chevron_left_rounded,
              color: _SimulasiPerakitanScreenState.orangeMango,
              size: 26,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: daftarKomponen.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Draggable<String>(
                      data: item.nama,
                      feedback: Material(
                        color: Colors.transparent,
                        child: Container(
                          width: 68,
                          height: 68,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: _SimulasiPerakitanScreenState.saffronMango,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Image.asset(
                            item.assetPath,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.memory_rounded,
                              color: _SimulasiPerakitanScreenState.ebonyClay,
                            ),
                          ),
                        ),
                      ),
                      child: Container(
                        width: 72,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: _SimulasiPerakitanScreenState.oldLace,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 40,
                              child: Image.asset(
                                item.assetPath,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.memory_rounded,
                                  color:
                                      _SimulasiPerakitanScreenState.ebonyClay,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.nama,
                              style: const TextStyle(
                                fontFamily: 'Baloo',
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: _SimulasiPerakitanScreenState.ebonyClay,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TabInstruksiWidget extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onToggle;

  const TabInstruksiWidget({
    super.key,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onToggle,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: const BoxDecoration(
              color: _SimulasiPerakitanScreenState.saffronMango,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: const RotatedBox(
              quarterTurns: 3,
              child: Text(
                'Instruksi',
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: _SimulasiPerakitanScreenState.ebonyClay,
                ),
              ),
            ),
          ),
        ),
        if (isOpen)
          Container(
            width: 195,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: _SimulasiPerakitanScreenState.ebonyClay,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(14),
              ),
            ),
            child: const Text(
              '1. Tarik (drag) komponen CPU, RAM, Storage, dan PSU dari panel kiri.\n2. Lepaskan tepat di atas papan Motherboard.\n3. Klik Selesai jika seluruh komponen terpasang.',
              style: TextStyle(
                fontFamily: 'Baloo',
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: _SimulasiPerakitanScreenState.almond,
                height: 1.35,
              ),
            ),
          ),
      ],
    );
  }
}