enum BackgroundType { transparent, color, image }

class BackgroundOption {
  final String id;
  final String name;
  final BackgroundType type;
  final String value;
  final String thumbnail;

  const BackgroundOption({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.thumbnail,
  });
}