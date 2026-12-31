class PopImage {
  bool isShow = true;
  double x, y, width, height;
  String path2Image;
  String teaType;
  String teaMethod;
  String teaName;
  String gramName;
  String description;
  String prompt;
  String reason;

  PopImage(
    this.x,
    this.y,
    this.width,
    this.height,
    this.path2Image,
    this.teaType,
    this.teaMethod,
    this.teaName,
    this.gramName,
    this.description,
    this.prompt,
    this.reason,
  );

  String get imageName => '$teaType - $teaMethod - $teaName - $gramName';
  String get imageText => '$description$reason';
}
