import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:module_d/modal/newsModel.dart';
import 'package:module_d/widgets/drawer.dart';

class DialogPage extends StatefulWidget {
  const DialogPage({super.key, required this.country, required this.topic});
  final String country;
  final String topic;

  @override
  State<DialogPage> createState() => _DialogPageState();
}

class _DialogPageState extends State<DialogPage> {
  List<NewsItem> newsList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNewsData();
  }

  Future<void> loadNewsData() async {
    final String response = await rootBundle.loadString('lib/assets/news.json');
    final data = json.decode(response);

    final allNews =
        (data['news'] as List).map((item) => NewsItem.fromJson(item)).toList();

    setState(() {
      newsList = allNews
          .where((item) =>
              item.country == widget.country && item.topic == widget.topic)
          .toList();
      isLoading = false;
    });
  }

  void showNewsDialog(NewsItem item) {
    double fontSize = 16; // default article text size

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => Dialog(
            insetPadding: const EdgeInsets.all(20),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                          "News Article",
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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.date_range, size: 18),
                            const SizedBox(width: 5),
                            Text(item.displayTime),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_city, size: 18),
                            const SizedBox(width: 5),
                            Text(item.country),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.article, size: 18),
                            const SizedBox(width: 5),
                            Text("Article ID: ${item.id}"),
                          ],
                        ),
                        const Divider(),
                        Text(
                          item.article,
                          style: TextStyle(fontSize: fontSize, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  decoration: const BoxDecoration(
                    color: Colors.yellow,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(12)),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Text Size",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.remove_circle,
                              color: Color.fromARGB(255, 10, 121, 211),
                              size: 30,
                            ),
                            onPressed: () {
                              if (fontSize > 12) {
                                setState(() {
                                  fontSize -= 2;
                                });
                              }
                            },
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.add_circle,
                              color: Color.fromARGB(255, 10, 121, 211),
                              size: 30,
                            ),
                            onPressed: () {
                              if (fontSize < 30) {
                                setState(() {
                                  fontSize += 2;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerPage(),
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: const Color.fromARGB(255, 10, 121, 211),
        title: Row(
          children: [
            Image.asset(
              "lib/assets/asean_logo.png",
              width: 50,
              height: 60,
            ),
            const SizedBox(width: 4),
            const Text(
              "ASEAN Summit Digital Hub",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Image.asset(
                  "lib/assets/main_banner.png",
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black),
                      color: Colors.yellow[600],
                    ),
                    child: Text(
                      "${widget.country} - ${widget.topic}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Expanded(
                  child: newsList.isEmpty
                      ? const Center(
                          child: Text(
                            "No news available",
                            style: TextStyle(fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: newsList.length,
                          itemBuilder: (context, index) {
                            final item = newsList[index];
                            return Card(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(16),
                                title: Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Icon(Icons.date_range),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          item.displayTime,
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 8,
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.location_city),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          item.country,
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Icon(Icons.article),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          "Article ID: " + item.id,
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                onTap: () => showNewsDialog(item),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
