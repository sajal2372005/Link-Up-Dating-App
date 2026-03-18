import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:dattingapp/chatbox.dart';

class SearchScreen extends StatefulWidget {
  final String userId;

  SearchScreen({Key? key, required this.userId}) : super(key: key);
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<QueryDocumentSnapshot> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _performSearch(); // Call _performSearch() initially to fetch all users
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assests/datting app background 11.jpeg'), // Provide your background image path
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(color: Colors.black54),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                  ),


                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(padding: EdgeInsets.only(top: 50,left: 30),
                            child: IconButton( onPressed: () { Navigator.pop(context); }, icon: Icon(Icons.arrow_back,size: 30,color: Colors.white,),),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 50,left: 20),
                            child: Text(
                              'Search',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black,
                                    blurRadius: 3.0,
                                    offset: Offset(3.0, 3.0),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 35, left: 30, right: 30),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(30),
                              ),
                              borderSide: BorderSide(width: 100),
                            ),
                            hintStyle: TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.white,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                  _searchResults.clear();

                                });
                              },
                            ),
                          ),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                              _searchResults.clear(); // Clear previous search results
                              if (_searchQuery.isNotEmpty) {
                                _performSearch();
                              } else {
                                _performSearch(); // Perform search even if the query is empty to display all users
                              }
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: _buildSearchResults(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _performSearch() async {
    if (_searchQuery.isEmpty) {
      // Fetch all users when search query is empty
      User? currentUser = FirebaseAuth.instance.currentUser; // Initialize currentUser here
      QuerySnapshot<Map<String, dynamic>> docs = await FirebaseFirestore.instance
          .collection("users")
          .where("userId", isNotEqualTo: currentUser!.uid)
          .get();

      setState(() {
        _searchResults = docs.docs.toList();
      });
    } else {
      // Perform search based on the search query
      User? currentUser = FirebaseAuth.instance.currentUser; // Initialize currentUser here
      QuerySnapshot<Map<String, dynamic>> docs = await FirebaseFirestore.instance
          .collection("users")
          .where("userId", isNotEqualTo: currentUser!.uid)
          .get();

      setState(() {
        _searchResults = docs.docs.where((doc) =>
            doc['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase())).toList();
      });
    }
  }


  Widget _buildSearchResults() {
    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(top: 20),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(
                  _searchResults[index]['imageURL'] ?? '',
                ),
              ),
              title: Text(
                _searchResults[index]['name'] ?? "",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      blurRadius: 3.0,
                      offset: Offset(3.0, 3.0),
                    ),
                  ],
                ),
              ),
              trailing: Icon(Icons.chat, color: Colors.white, shadows: [
                Shadow(
                  color: Colors.black,
                  blurRadius: 3.0,
                  offset: Offset(3.0, 3.0),
                ),
              ]),
              onTap: () {
                String name = _searchResults[index]
                    .data()
                    .toString()
                    .contains("name")
                    ? _searchResults[index]["name"]
                    : "";
                String userId = _searchResults[index]
                    .data()
                    .toString()
                    .contains('userId')
                    ? _searchResults[index]['userId']
                    : '';


                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => chatbox(
                      userId: widget.userId,
                      username: name,
                      receiverUserId: userId,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
