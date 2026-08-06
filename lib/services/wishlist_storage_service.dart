import 'package:hive_flutter/hive_flutter.dart';
import '../models/product_model.dart';


class WishlistStorageService {


  static const boxName = "wishlistBox";


  static Future<void> saveWishlist(
      List<ProductModel> products
      ) async {


    final box = await Hive.openBox(boxName);


    await box.put(
        "wishlist",
        products.map((e)=>{

          "id":e.id,
          "title":e.title,
          "price":e.price,
          "description":e.description,
          "category":e.category,
          "image":e.image,
          "rating":e.rating,

        }).toList()
    );


  }



  static Future<List<ProductModel>> getWishlist() async {


    final box = await Hive.openBox(boxName);


    final data = box.get("wishlist",defaultValue:[]);


    return (data as List).map((e){

      return ProductModel(

          id:e["id"],
          title:e["title"],
          price:e["price"],
          description:e["description"],
          category:e["category"],
          image:e["image"],
          rating:e["rating"]

      );


    }).toList();


  }



}