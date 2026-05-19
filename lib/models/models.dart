class WisataModel {
  final String id;
  final String nama;
  final String deskripsi;
  final String lokasi;
  final double rating;
  final double jarakKm;
  final List<String> aktivitasList;

  WisataModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.lokasi,
    required this.rating,
    required this.jarakKm,
    required this.aktivitasList,
  });
}

class KulinerModel {
  final String id;
  final String nama;
  final String deskripsi;
  final double rating;
  final double jarakKm;
  final bool isTopSale;
  final List<MenuKuliner> menuList;
  final String image;
  final bool isKulinerBogor;

  KulinerModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.rating,
    required this.jarakKm,
    this.isTopSale = false,
    required this.menuList,
    required this.image,
    this.isKulinerBogor = false,
  });
}

class AktivitasModel {
  final String id;
  final String nama;
  final String deskripsi;
  final String jadwal;
  final StatusAktivitas status;

  AktivitasModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.jadwal,
    required this.status,
  });
}

enum StatusAktivitas { berlangsung, belumDimulai, selesai }

class ReviewModel {
  final String username;
  final String komentar;
  final SentimentReview sentiment;

  ReviewModel({
    required this.username,
    required this.komentar,
    required this.sentiment,
  });
}

enum SentimentReview { puas, biasa, kurang }

class MateriSeksi {
  final String judul;
  final String isi;

  const MateriSeksi({required this.judul, required this.isi});
}

class MateriModel {
  final String id;
  final String judul;
  final String subjudul;
  final String deskripsiSingkat;
  final String deskripsiLengkap;
  final List<String> poinList;
  final List<MateriSeksi> seksiList;
  final List<String> infoChips;
  final int warnaHex;
  final int iconCodePoint;
  final String iconFontFamily;
  final String image;

  const MateriModel({
    required this.id,
    required this.judul,
    required this.subjudul,
    required this.deskripsiSingkat,
    required this.deskripsiLengkap,
    required this.poinList,
    required this.seksiList,
    required this.infoChips,
    required this.warnaHex,
    required this.iconCodePoint,
    this.iconFontFamily = 'MaterialIcons',
    required this.image,
  });
}

class MenuKuliner {
  final String nama;
  final String image;
  final int harga;

  MenuKuliner({required this.nama, required this.image, required this.harga});
}
