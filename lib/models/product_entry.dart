// To parse this JSON data, do
//
//     final productEntry = productEntryFromJson(jsonString);

import 'dart:convert';

List<ProductEntry> productEntryFromJson(String str) => List<ProductEntry>.from(json.decode(str).map((x) => ProductEntry.fromJson(x)));

String productEntryToJson(List<ProductEntry> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductEntry {
    int id;
    String name;
    int price;
    int discount;
    int finalPrice;
    String description;
    String? thumbnail;
    String category;
    bool isFeatured;
    bool isLimited;
    int stock;
    int userId;

    ProductEntry({
        required this.id,
        required this.name,
        required this.price,
        required this.discount,
        required this.finalPrice,
        required this.description,
        required this.thumbnail,
        required this.category,
        required this.isFeatured,
        required this.isLimited,
        required this.stock,
        required this.userId,
    });

    factory ProductEntry.fromJson(Map<String, dynamic> json) => ProductEntry(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        discount: json["discount"],
        finalPrice: json["final_price"],
        description: json["description"],
        thumbnail: json["thumbnail"],
        category: json["category"],
        isFeatured: json["is_featured"],
        isLimited: json["is_limited"],
        stock: json["stock"],
        userId: json["user_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "discount": discount,
        "final_price": finalPrice,
        "description": description,
        "thumbnail": thumbnail,
        "category": category,
        "is_featured": isFeatured,
        "is_limited": isLimited,
        "stock": stock,
        "user_id": userId,
    };
}
