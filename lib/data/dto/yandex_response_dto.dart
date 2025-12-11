class YandexResponseDto {
  final Map<String, dynamic> result;

  YandexResponseDto({required this.result});

  factory YandexResponseDto.fromJson(Map<String, dynamic> json) {
    return YandexResponseDto(result: json['result'] ?? {});
  }
}