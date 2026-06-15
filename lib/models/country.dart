class Country {
  final String name;
  final String capital;
  final String flag;
  final String language;
  final String currency;
  final String region;

  Country({
    required this.name,
    required this.capital,
    required this.flag,
    required this.language,
    required this.currency,
    required this.region,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name']['common'] ?? '-',

      capital: (json['capital'] != null && json['capital'].isNotEmpty)
          ? json['capital'][0]
          : '-',

      // mledoze/countries tidak punya field 'flags', gunakan cca2 untuk flagcdn
      flag: json['cca2'] != null
          ? 'https://flagcdn.com/w320/${json['cca2'].toString().toLowerCase()}.png'
          : '',

      language: (json['languages'] != null && json['languages'].isNotEmpty)
          ? json['languages'].values.first.toString()
          : '-',

      currency: (json['currencies'] != null && json['currencies'].isNotEmpty)
          ? json['currencies'].keys.first
          : '-',

      region: json['region'] ?? '-',
    );
  }
}