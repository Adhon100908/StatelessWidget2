abstract class KendaraanListrik {
  String nama;
  int tahun;
  String warna;
  double baterai;

  KendaraanListrik(
    this.nama,
    this.tahun,
    this.warna,
    this.baterai,
  );

  String info();
}

class MobilListrik extends KendaraanListrik {
  MobilListrik(
    String nama,
    int tahun,
    String warna,
    double baterai,
  ) : super(nama, tahun, warna, baterai);

  @override
  String info() {
    return 'Mobil $nama - $tahun - $warna - $baterai kWh';
  }
}

class MotorListrik extends KendaraanListrik {
  MotorListrik(
    String nama,
    int tahun,
    String warna,
    double baterai,
  ) : super(nama, tahun, warna, baterai);

  @override
  String info() {
    return 'Motor $nama - $tahun - $warna - $baterai kWh';
  }
}

class SepedaListrik extends KendaraanListrik {
  SepedaListrik(
    String nama,
    int tahun,
    String warna,
    double baterai,
  ) : super(nama, tahun, warna, baterai);

  @override
  String info() {
    return 'Sepeda $nama - $tahun - $warna - $baterai kWh';
  }
}