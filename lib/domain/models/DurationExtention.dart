extension DurationExtention on Duration {
  String toReadableString(){
    if (inHours > 0){
      return '$inHours:${inMinutes.remainder(60)}:${inSeconds.remainder(60)}';
    }

    else if (inMinutes > 0) {
      return '$inMinutes:${inSeconds.remainder(60)}';
    }
    else {
      return '0:${inSeconds}';
    }
  }
}