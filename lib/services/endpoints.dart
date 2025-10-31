class Endpoints {
  static String everything({
    String query = 'apple',
    String from = '2025-10-27',
    String to = '2025-10-27',
    String sortBy = 'popularity',
  }) {
    return 'everything?q=$query&from=$from&to=$to&sortBy=$sortBy';
  }

  static const String source = 'sources';
}
