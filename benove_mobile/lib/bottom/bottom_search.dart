import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BottomSearchPage extends StatefulWidget {
  const BottomSearchPage({super.key});

  @override
  State<BottomSearchPage> createState() => _BottomSearchPageState();
}

class _BottomSearchPageState extends State<BottomSearchPage> {
  TextEditingController searchController = TextEditingController();
  Widget tileProduct(BuildContext content, dynamic docs) {
    return ListTile(
      leading: Image.network(docs['image']),
      title: Text(docs['name']),
      subtitle: Text(docs['description']),
      trailing: Text('${docs['price']}₽'.toString()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Поиск товаров"),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(65),
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: TextField(
              onChanged: (value) {
                setState(() {
                  
                });
              },
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelStyle: const TextStyle(color: Colors.black),
                // prefixIcon: const Icon(Icons.search),
                labelText: 'Поиск товаров, услуг, недвижимости',
                hintText: 'Что найти?',
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.blue),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.black26),
                ),
              ),
            ),
          ),
        ),
      ),
      body: StreamBuilder(
        stream: Supabase.instance.client
            .from('product')
            .stream(primaryKey: ['id']),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(color: Colors.orange),
            );
          }

          var prod = snapshot.data;
          if (searchController.text.isNotEmpty) {
            prod = prod!
                .where(
                  (element) => element['name'].toLowerCase().contains(
                    searchController.text.toLowerCase(),
                  ),
                )
                .toList();
          }

          return ListView.builder(
            itemCount: prod!.length,
            itemBuilder: (context, index) {
              return tileProduct(context, prod![index]);
            },
          );
        },
      ),
    );
  }
}
