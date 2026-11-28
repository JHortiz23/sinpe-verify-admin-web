class Assets {
  // ** Asset Paths ** //
  static const String _svgPath = 'assets/svgs';
  static const String _pngPath = 'assets/pngs';
  static const String _iconPath = 'assets/icons';
  static const String _imagePath = 'assets/images';
  static const String _lottiePath = 'assets/lotties';

  // ** Get asset paths ** //
  static String getSvgPath(String fileName) => '$_svgPath/$fileName.svg';
  static String getPngPath(String fileName) => '$_pngPath/$fileName.png';
  static String getIconPath(String fileName) => '$_iconPath/$fileName.png';
  static String getImagePath(String fileName) => '$_imagePath/$fileName.png';
  static String getLottiePath(String fileName) => '$_lottiePath/$fileName.json';

  // ** SVGs ** //
  // Ejemplo: static String logo = getSvgPath('logo');

  // ** Icons ** //

  // ** Logos ** //

  // ** Images ** //

  // ** Lotties ** //
}
