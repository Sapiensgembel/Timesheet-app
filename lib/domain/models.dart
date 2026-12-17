/// Definisi awal MonthKey; Task 4 melengkapinya tanpa mengganti nama.
class MonthKey {
  final int tahun;
  final int bulan;
  const MonthKey(this.tahun, this.bulan);

  /// Geser beberapa bulan; Desember ke Januari menaikkan tahun.
  MonthKey geser(int delta) {
    var total = tahun * 12 + (bulan - 1) + delta;
    return MonthKey(total ~/ 12, total % 12 + 1);
  }

  DateTime get tanggalAwal => DateTime(tahun, bulan);
  int get jumlahHari => DateTime(tahun, bulan + 1, 0).day;
  bool contains(DateTime t) => t.year == tahun && t.month == bulan;

  @override
  bool operator ==(Object other) =>
      other is MonthKey && other.tahun == tahun && other.bulan == bulan;

  @override
  int get hashCode => Object.hash(tahun, bulan);
}
