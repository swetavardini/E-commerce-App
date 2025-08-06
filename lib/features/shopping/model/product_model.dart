
// class ProductModel {
//   final String title;
//   final String imageUrl;
//   final double price;

//   ProductModel(this.title, this.imageUrl, this.price);

//   static fromJson(item) {}
// }


// class ProductModel {
//   final String title;
//   final String image;
//   final double price;

//   ProductModel(this.title, this.image, this.price);

//   factory ProductModel.fromJson(Map<String, dynamic> json) {
//     return ProductModel(
//       json['title'],
//       json['image'],
//       (json['price'] as num).toDouble(),
//     );
//   }
// }

class ProductModel {
  final int id;
  final String title;
  final String image;
  final double price;

  ProductModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }
}

