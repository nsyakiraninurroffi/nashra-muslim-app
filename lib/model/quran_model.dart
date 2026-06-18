class SuratModel {
  final int nomor;
  final String namaLatin;
  final String nama;
  final int jumlahAyat;

  SuratModel({required this.nomor, required this.namaLatin, required this.nama, required this.jumlahAyat});

  factory SuratModel.fromJson(Map<String, dynamic> json) => SuratModel(
    nomor: json['nomor'],
    namaLatin: json['namaLatin'],
    nama: json['nama'],
    jumlahAyat: json['jumlahAyat'],
  );
}