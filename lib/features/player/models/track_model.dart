class TrackModel {
  TrackModel({
    required this.title,
    required this.audioUrl,
  });

  final String title;
  final String audioUrl;

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    return TrackModel(
      title: (json['name'] ?? json['surah_name_ar'] ?? json['surah_name'] ?? 'Track').toString(),
      audioUrl: (json['url'] ?? json['audio_url'] ?? '').toString(),
    );
  }
}
