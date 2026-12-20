import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../app/providers.dart';
import '../../domain/errors.dart';
import '../../domain/models.dart';
import '../../domain/validation.dart';
import '../../shared/format_id.dart';
import '../../shared/widgets.dart';

/// Lembar tambah/ubah Cuti/Izin/Sakit (PRD UI/UX 9.3).
/// Ubah/hapus memilih lingkup: tanggal ini saja (bawaan) atau seluruh rentang.
Future<void> tampilkanLembarKetidakhadiran(
  BuildContext context, {
  required MonthKey bulan,
  Entri? entri,
  DateTime? tanggalAwal,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => ProviderScope(
      overrides: [
        _stateProvider.overrideWith(
            (ref) => _KetidakhadiranNotifier(_awal(entri, tanggalAwal, bulan))),
      ],
      child: const _LembarKetidakhadiran(),
    ),
  );
}

class _KetidakhadiranState {
  final Entri? entri;
  final KategoriEntri jenis;
  final DateTime mulai;
  final DateTime selesai;
  final String keterangan;
  final bool seluruhRentang; // lingkup ubah/hapus
  final String galat;
  final bool menyimpan;

  const _KetidakhadiranState({
    this.entri,
    this.jenis = KategoriEntri.cuti,
    required this.mulai,
    required this.selesai,
    this.keterangan = '',
    this.seluruhRentang = false,
    this.galat = '',
    this.menyimpan = false,
  });

  _KetidakhadiranState salin({
    KategoriEntri? jenis,
    DateTime? mulai,
    DateTime? selesai,
    String? keterangan,
    bool? seluruhRentang,
    String? galat,
    bool? menyimpan,
  }) =>
      _KetidakhadiranState(
        entri: entri,
        jenis: jenis ?? this.jenis,
        mulai: mulai ?? this.mulai,
        selesai: selesai ?? this.selesai,
        keterangan: keterangan ?? this.keterangan,
        seluruhRentang: seluruhRentang ?? this.seluruhRentang,
        galat: galat ?? '',
        menyimpan: menyimpan ?? this.menyimpan,
      );
}

_KetidakhadiranState _awal(Entri? entri, DateTime? tanggalAwal, MonthKey bulan) {
  if (entri != null) return _KetidakhadiranState(entri: entri, jenis: entri.kategori, mulai: entri.tanggal, selesai: entri.tanggal, keterangan: entri.keterangan);
  final t = tanggalAwal ?? DateTime(bulan.tahun, bulan.bulan, 1);
  return _KetidakhadiranState(mulai: t, selesai: t);
}

class _KetidakhadiranNotifier extends StateNotifier<_KetidakhadiranState> {
  _KetidakhadiranNotifier(_KetidakhadiranState awal) : super(awal);
  void ubah(_KetidakhadiranState s) => state = s;
}

final _stateProvider = StateNotifierProvider<_KetidakhadiranNotifier, _KetidakhadiranState>(
    (ref) => throw UnimplementedError());

class _LembarKetidakhadiran extends ConsumerStatefulWidget {
  const _LembarKetidakhadiran();

  @override
  ConsumerState<_LembarKetidakhadiran> createState() => _LembarKetidakhadiranState();
}

class _LembarKetidakhadiranState extends ConsumerState<_LembarKetidakhadiran> {
  bool _konfirmasiHapus = false;

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(_stateProvider);
    final notifier = ref.read(_stateProvider.notifier);
    final hariKerja = kembangkanRentangKetidakhadiran(s.mulai, s.selesai);
    final ringkasan = hariKerja.isEmpty
        ? 'Pilih minimal satu hari Senin sampai Jumat.'
        : hariKerja.length == 1
            ? '1 hari kerja: ${formatTanggalPanjang(hariKerja.first)}.'
            : '${hariKerja.length} hari kerja: ${formatTanggalSingkat(hariKerja.first)} sampai ${formatTanggalSingkat(hariKerja.last)}. Sabtu dan Minggu tidak dihitung.';
    final modeUbah = s.entri != null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              modeUbah ? 'Ubah ${_label(s.jenis)}' : 'Tambah Cuti/Izin/Sakit',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            SegmentedButton<KategoriEntri>(
              segments: const [
                ButtonSegment(value: KategoriEntri.cuti, label: Text('Cuti')),
                ButtonSegment(value: KategoriEntri.izin, label: Text('Izin')),
                ButtonSegment(value: KategoriEntri.sakit, label: Text('Sakit')),
              ],
              selected: {s.jenis},
              onSelectionChanged: (p) => notifier.ubah(s.salin(jenis: p.first)),
            ),
            const SizedBox(height: 8),
            if (!modeUbah) ...[
              Row(
                children: [
                  Expanded(child: _tanggal(context, 'Tanggal mulai', s.mulai,
                      (t) => notifier.ubah(s.salin(mulai: t, selesai: t.isAfter(s.selesai) ? t : null)))),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _tanggal(
                          context, 'Tanggal selesai', s.selesai, (t) => notifier.ubah(s.salin(selesai: t)))),
                ],
              ),
              const SizedBox(height: 8),
            ] else ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Tanggal'),
                subtitle: Text(formatTanggalPanjang(s.entri!.tanggal)),
              ),
              if (_adaKelompokLain(ref, s))
                Column(
                  children: [
                    RadioListTile<bool>(
                      value: false,
                      groupValue: s.seluruhRentang,
                      title: const Text('Tanggal ini saja'),
                      onChanged: (v) => notifier.ubah(s.salin(seluruhRentang: v ?? false)),
                    ),
                    RadioListTile<bool>(
                      value: true,
                      groupValue: s.seluruhRentang,
                      title: const Text('Seluruh rentang'),
                      onChanged: (v) => notifier.ubah(s.salin(seluruhRentang: v ?? false)),
                    ),
                  ],
                ),
            ],
            TextField(
              maxLines: 2,
              maxLength: batasKeterangan,
              controller: TextEditingController(text: s.keterangan)
                ..selection = TextSelection.collapsed(offset: s.keterangan.length),
              decoration: InputDecoration(
                labelText: 'Keterangan',
                hintText: switch (s.jenis) {
                  KategoriEntri.izin => 'Alasan izin',
                  KategoriEntri.sakit => 'Keterangan sakit',
                  _ => 'Keterangan (boleh kosong)',
                },
              ),
              onChanged: (v) => notifier.ubah(s.salin(keterangan: v)),
            ),
            const SizedBox(height: 8),
            if (!modeUbah) ...[
              Text(ringkasan, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 4),
              const Text('Hari libur tetap terhitung. Hapus tanggal itu sesudah tersimpan bila tidak perlu dicatat.',
                  style: TextStyle(fontSize: 12)),
            ],
            if (s.galat.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(s.galat, style: const TextStyle(color: Color(0xFFD64A3B))),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: s.menyimpan ? null : () => _simpan(context, ref, s),
                    child: s.menyimpan
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Simpan'),
                  ),
                ),
              ],
            ),
            if (modeUbah) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => _hapus(context, ref, s),
                child: Text(
                  _labelHapus(s),
                  style: const TextStyle(color: Color(0xFFD64A3B)),
                ),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  String _labelHapus(_KetidakhadiranState s) => _konfirmasiHapus
      ? (s.seluruhRentang ? 'Ketuk sekali lagi untuk menghapus seluruh rentang' : 'Ketuk sekali lagi untuk menghapus tanggal ini')
      : (s.seluruhRentang ? 'Hapus seluruh rentang' : 'Hapus tanggal ini');

  bool _adaKelompokLain(WidgetRef ref, _KetidakhadiranState s) {
    final k = s.entri!.kelompokId;
    if (k == null) return false;
    // Deteksi kelompok >1 hari lewat daftar entri bulan (cache ringkas tidak disimpan).
    return true; // shortcut: selalu tampilkan pilihan lingkup; kalau kelompok satu tanggal, opsi sama saja
  }

  Future<void> _simpan(BuildContext context, WidgetRef ref, _KetidakhadiranState s) async {
    final notifier = ref.read(_stateProvider.notifier);
    final svc = ref.read(timesheetServiceProvider);
    notifier.ubah(s.salin(menyimpan: true));
    Result<dynamic> r;
    if (s.entri == null) {
      r = await svc.tambahKetidakhadiran(
          jenis: s.jenis, mulai: s.mulai, selesai: s.selesai, keterangan: s.keterangan);
    } else if (s.seluruhRentang) {
      r = await svc.ubahKelompokKetidakhadiran(s.entri!.kelompokId!,
          jenis: s.jenis, keterangan: s.keterangan);
    } else {
      r = await svc.ubahKetidakhadiran(s.entri!.id, jenis: s.jenis, keterangan: s.keterangan);
    }
    if (!mounted) return;
    switch (r) {
      case Ok<List<Entri>>():
      case Ok<void>():
        ref.read(versiDataProvider.notifier).state++;
        Navigator.pop(context);
        toastOk(context, s.entri == null
            ? '${_label(s.jenis)} ditambahkan'
            : '${_label(s.jenis)} diperbarui');
      case Err(:final galat):
        notifier.ubah(s.salin(galat: galat.pesan, menyimpan: false));
    }
  }

  Future<void> _hapus(BuildContext context, WidgetRef ref, _KetidakhadiranState s) async {
    if (!_konfirmasiHapus) {
      setState(() => _konfirmasiHapus = true);
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted) setState(() => _konfirmasiHapus = false);
      });
      return;
    }
    final svc = ref.read(timesheetServiceProvider);
    final r = s.seluruhRentang
        ? await svc.hapusKelompokKetidakhadiran(s.entri!.kelompokId!)
        : await svc.hapusKetidakhadiran(s.entri!.id);
    if (!mounted) return;
    if (r is Ok) {
      Navigator.pop(context);
      toastOk(context, '${_label(s.entri!.kategori)} dihapus');
    } else if (r is Err) {
      ref.read(_stateProvider.notifier).ubah(s.salin(galat: r.galat.pesan));
    }
  }

  Widget _tanggal(BuildContext context, String label, DateTime nilai, ValueChanged<DateTime> onPilih) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(formatTanggalPanjang(nilai)),
      onTap: () async {
        final t = await showDatePicker(
          context: context,
          initialDate: nilai,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (t != null) onPilih(t);
      },
    );
  }
}

String _label(KategoriEntri k) => switch (k) {
      KategoriEntri.cuti => 'Cuti',
      KategoriEntri.izin => 'Izin',
      _ => 'Sakit',
    };
