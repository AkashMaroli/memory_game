class MemoryCardModel {
  final int id;                  // unique pair ID
  final String content;          // emoji/icon/text
  bool isFlipped;                // currently face-up?
  bool isMatched;                // permanently matched?

  MemoryCardModel({
    required this.id,
    required this.content,
    this.isFlipped = false,
    this.isMatched = false,
  });
}
