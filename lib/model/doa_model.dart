class DoaModel {
  final String doa;
  final String ayat;
  final String artinya;

  DoaModel({required this.doa, required this.ayat, required this.artinya});

  factory DoaModel.fromJson(Map<String, dynamic> json) => DoaModel(
        // API ini menggunakan nama field: doa, ayat, dan artinya
        doa: json['doa']?.toString() ?? 'Tanpa Judul',
        ayat: json['ayat']?.toString() ?? '',
        artinya: json['artinya']?.toString() ?? '',
      );
}