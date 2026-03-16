import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cocktail_provider.dart';
import '../screens/cocktail_detail_screen.dart';
import 'add_cocktail_screen.dart';

class CocktailListScreen extends StatefulWidget {
  @override
  _CocktailListScreenState createState() => _CocktailListScreenState();
}

class _CocktailListScreenState extends State<CocktailListScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch cocktails when the screen initializes
    Future.microtask(() =>
        Provider.of<CocktailProvider>(context, listen: false).fetchCocktails());
    Future.microtask(() =>
        Provider.of<CocktailProvider>(context, listen: false).fetchIngredients());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CocktailProvider>(context);
    print(provider.ingredients);
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: provider.cocktails.isEmpty
          ? Center(
        child: Text(
          'No cocktails found. Add some!',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(8.0),
        itemCount: provider.cocktails.length,
        itemBuilder: (context, index) {
          final cocktail = provider.cocktails[index];
          return Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(vertical: 8.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CocktailDetailScreen(cocktail: cocktail),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cocktail.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4.0),
                          Text(
                            '${cocktail.flavors.join(', ')}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        cocktail.image,
                        height: 70,
                        width: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddCocktailScreen(),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
