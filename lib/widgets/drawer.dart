import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:module_d/modal/newsModel.dart';
import 'package:module_d/widgets/dialog.dart';
import 'package:module_d/widgets/result.dart';

class DrawerPage extends StatefulWidget {
  const DrawerPage({super.key});

  @override
  State<DrawerPage> createState() => _DrawerPageState();
}

class _DrawerPageState extends State<DrawerPage> {
  int? expandedIndex;

  final List<Map<String, dynamic>> countries = [
    {
      'name': 'Malaysia',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Singapore',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Thailand',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Vietnam',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Indonesia',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Philippines',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Brunei',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Cambodia',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Laos',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
    {
      'name': 'Myanmar',
      'pages': [
        'Trade and Economic Cooperation',
        'Climate Policy',
        'Digital Integration'
      ],
    },
  ];

  DateTime parseDate(String dateStr) {
    final parts = dateStr.split('/');
    final day = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final year = int.parse(parts[2]);
    return DateTime(year, month, day);
  }

  void _showSearchForm() {
    showDialog(
      context: context,
      builder: (context) {
        String titleKeyword = '';
        String countryKeyword = '';
        String startDate = '';
        String endDate = '';
        List<NewsItem> searchResults = [];
        bool hasSearched = false;
        bool isLoading = false;
        final formKey = GlobalKey<FormState>();
        final dateRegex =
            RegExp(r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/\d{4}$');

        return StatefulBuilder(
          builder: (context, setState) {
            Future<void> performSearch() async {
              if (!formKey.currentState!.validate()) return;
              setState(() {
                isLoading = true;
                hasSearched = false;
              });

              try {
                final String response =
                    await rootBundle.loadString('lib/assets/news.json');
                final data = json.decode(response);
                final allNews = (data['news'] as List)
                    .map((item) => NewsItem.fromJson(item))
                    .toList();

                final results = allNews.where((item) {
                  bool matchesTitle = item.title
                      .toLowerCase()
                      .contains(titleKeyword.toLowerCase());
                  bool matchesCountry = item.country
                      .toLowerCase()
                      .contains(countryKeyword.toLowerCase());
                  bool matchesDate = true;

                  if (startDate.isNotEmpty && endDate.isNotEmpty) {
                    try {
                      DateTime parseUserDate(String dateStr) {
                        final parts = dateStr.split('/');
                        final day = int.parse(parts[0]);
                        final month = int.parse(parts[1]);
                        final year = int.parse(parts[2]);
                        return DateTime(year, month, day);
                      }

                      final start = parseUserDate(startDate);
                      final end = parseUserDate(endDate);

                      DateTime parseNewsDate(String dateStr) {
                        final monthMap = {
                          'Jan': 1,
                          'Feb': 2,
                          'Mar': 3,
                          'Apr': 4,
                          'May': 5,
                          'Jun': 6,
                          'Jul': 7,
                          'Aug': 8,
                          'Sep': 9,
                          'Oct': 10,
                          'Nov': 11,
                          'Dec': 12,
                        };

                        final parts = dateStr.split(' ');
                        if (parts.length < 4)
                          throw FormatException("Invalid news date: $dateStr");

                        final month = monthMap[parts[1]] ?? 1;
                        final day = int.parse(parts[2].replaceAll(',', ''));
                        final year = int.parse(parts[3]);
                        return DateTime(year, month, day);
                      }

                      final articleDate = parseNewsDate(item.displayTime);
                      matchesDate = !articleDate.isBefore(start) &&
                          !articleDate.isAfter(end);
                    } catch (e) {
                      matchesDate = false;
                    }
                  }

                  return matchesTitle && matchesCountry && matchesDate;
                }).toList();

                setState(() {
                  searchResults = results;
                  isLoading = false;
                  hasSearched = true;
                });

                if (results.isNotEmpty) {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(
                        results: results,
                        resultCount: results.length,
                      ),
                    ),
                  );
                }
              } catch (e) {
                setState(() {
                  isLoading = false;
                  hasSearched = true;
                  searchResults = [];
                });
              }
            }

            return Dialog(
              child: Column(
                children: [
                  Container(
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 10, 121, 211),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Search News",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            color: Colors.white,
                            onPressed: () => Navigator.pop(context),
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: "Title Keyword",
                                  hintText: 'Enter keyword (1-10 characters)',
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (value) => titleKeyword = value,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please insert the title";
                                  }
                                  if (value.length > 10 || value.length < 1) {
                                    return "Please make sure the character only 1-10";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: "Country Keyword",
                                  hintText: 'Enter country (3-10 characters)',
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (value) => countryKeyword = value,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please insert the country";
                                  }
                                  if (value.length > 10 || value.length < 3) {
                                    return "Please make sure the character only 3-10";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: 'Start Date',
                                  hintText: "dd/MM/yyyy (e.g. 15/03/2025)",
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (value) => startDate = value,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Start date is required';
                                  }
                                  if (!dateRegex.hasMatch(value)) {
                                    return 'Invalid format. Use dd/MM/yyyy';
                                  }
                                  try {
                                    final parts = value.split('/');
                                    final day = int.parse(parts[0]);
                                    final month = int.parse(parts[1]);
                                    final year = int.parse(parts[2]);
                                    DateTime(year, month, day);
                                  } catch (e) {
                                    return 'Invalid date';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: 'End Date',
                                  hintText: "dd/MM/yyyy (e.g. 31/03/2025)",
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (value) => endDate = value,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'End date is required';
                                  }
                                  if (!dateRegex.hasMatch(value)) {
                                    return 'Invalid format. Use dd/MM/yyyy';
                                  }
                                  try {
                                    final parts = value.split('/');
                                    final day = int.parse(parts[0]);
                                    final month = int.parse(parts[1]);
                                    final year = int.parse(parts[2]);
                                    DateTime(year, month, day);
                                  } catch (e) {
                                    return 'Invalid date';
                                  }

                                  try {
                                    final startParts = startDate.split('/');
                                    final endParts = value.split('/');
                                    final start = DateTime(
                                      int.parse(startParts[2]),
                                      int.parse(startParts[1]),
                                      int.parse(startParts[0]),
                                    );
                                    final end = DateTime(
                                      int.parse(endParts[2]),
                                      int.parse(endParts[1]),
                                      int.parse(endParts[0]),
                                    );
                                    if (start.isAfter(end)) {
                                      return 'Start date must be earlier than end date';
                                    }
                                  } catch (_) {}
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              if (isLoading)
                                const CircularProgressIndicator()
                              else
                                ElevatedButton(
                                  onPressed: performSearch,
                                  child: const Text('Search'),
                                ),
                              if (hasSearched && searchResults.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.only(top: 16),
                                  child: Text(
                                    'No result found',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _navigateToPage(String country, String topic) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DialogPage(country: country, topic: topic),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          SizedBox(
            height: 90,
            child: DrawerHeader(
              decoration:
                  BoxDecoration(color: Color.fromARGB(255, 10, 121, 211)),
              child: Row(
                children: [
                  Image.asset(
                    "lib/assets/asean_logo.png",
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Text(
                    'ASEAN Summit 2025',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GestureDetector(
                onTap: () {
                  _showSearchForm();
                },
                child: Container(
                  child: TextField(
                    enabled: false,
                    decoration: InputDecoration(
                        hintText: "Search Now",
                        hintStyle: TextStyle(color: Colors.black),
                        prefixIcon: Icon(Icons.search),
                        prefixIconColor: Colors.black),
                  ),
                )),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: countries.length,
              itemBuilder: (context, index) {
                final country = countries[index];
                final isExpanded = expandedIndex == index;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: Text(country['name']),
                      trailing: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                      ),
                      onTap: () {
                        setState(() {
                          expandedIndex = isExpanded ? null : index;
                        });
                      },
                    ),
                    if (isExpanded)
                      ...country['pages'].map<Widget>((page) {
                        return ListTile(
                          title: Padding(
                            padding: const EdgeInsets.only(left: 32.0),
                            child: Text(
                              page,
                            ),
                          ),
                          onTap: () {
                            _navigateToPage(country['name'], page);
                          },
                        );
                      }).toList(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
