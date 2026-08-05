import 'package:dio/dio.dart';

import '../models/product_model.dart';



class ApiService {


  final Dio dio = Dio();



  Future<List<ProductModel>> getProducts() async {


    try{


      Response response = await dio.get(

          "https://fakestoreapi.com/products"

      );



      List data = response.data;



      return data.map(

              (item)=>ProductModel.fromJson(item)

      ).toList();



    }

    catch(e){

      throw Exception(
          "Failed to load products"
      );

    }



  }



}
