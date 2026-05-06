class Product {
  final String name;
  final String category;
  final String price;
  final double rating;
  final String image;

  Product({
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.image,
  });
}

// Global list of products
// "category" name-ஐ கவனிக்கவும், இதை வைத்துதான் நாம் filter செய்யப்போகிறோம்.
final List<Product> sampleProducts = [
  Product(
    name: "Sony a7 III", 
    category: "Camera", // Changed for easier filtering
    price: "1,800", 
    rating: 4.5, 
    image: "assets/sony.png"
  ),
  Product(
    name: "Canon 5D Mk IV", 
    category: "Camera", 
    price: "1,900", 
    rating: 4.9, 
    image: "assets/canon.png"
  ),
  Product(
    name: "Sigma 600mm", 
    category: "Lens", 
    price: "1,800", 
    rating: 4.5, 
    image: "assets/sigma.png"
  ),
  Product(
    name: "Sony 50mm", 
    category: "Lens", 
    price: "900", 
    rating: 4.7, 
    image: "assets/sigma.png"
  ),
  Product(
    name: "Arri-300-plus", 
    category: "Light", 
    price: "1,800", 
    rating: 4.9, 
    image: "assets/arri.png"
  ),
  Product(
    name: "Godox SL60", 
    category: "Light", 
    price: "1,200", 
    rating: 4.8, 
    image: "assets/godox.png"
  ),
];