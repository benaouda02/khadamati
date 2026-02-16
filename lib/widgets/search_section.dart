import 'package:flutter/material.dart';
import '../core/algeria_data.dart';

class SearchSection extends StatefulWidget {
  const SearchSection({super.key});

  @override
  State<SearchSection> createState() => _SearchSectionState();
}

class _SearchSectionState extends State<SearchSection> {
  String? selectedWilaya;
  String? selectedCommune;

  final Map<String, List<String>> communes =
    AlgeriaData.wilayas;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "ابحث عن الخدمة",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedWilaya,
                  decoration: const InputDecoration(
                    labelText: "الولاية",
                    border: OutlineInputBorder(),
                  ),
                  items: communes.keys
                      .map(
                        (wilaya) => DropdownMenuItem(
                          value: wilaya,
                          child: Text(wilaya),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedWilaya = value;
                      selectedCommune = null;
                    });
                  },
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedCommune,
                  decoration: const InputDecoration(
                    labelText: "البلدية",
                    border: OutlineInputBorder(),
                  ),
                  items: selectedWilaya == null
                      ? const <DropdownMenuItem<String>>[]
                      : communes[selectedWilaya]!
                          .map(
                            (commune) => DropdownMenuItem(
                              value: commune,
                              child: Text(commune),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCommune = value;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // مثال: طباعة الاختيار
                debugPrint("ولاية: $selectedWilaya | بلدية: $selectedCommune");
              },
              child: const Text("بحث"),
            ),
          ),
        ],
      ),
    );
  }
}
