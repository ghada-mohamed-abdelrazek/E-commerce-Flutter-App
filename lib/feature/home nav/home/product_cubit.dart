import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/dio_helper.dart';
import '../../../core/network/end_points.dart';
import '../../model/product_model.dart';
part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  getAllProduct()async {
  try {
    emit(ProductLoading());
    final Response response = await DioHelper.getRequest(
        endPoint: AppEndPoints.getAllProduct);
    if (response.statusCode == 200 || response.statusCode == 201) {
      final list =List <ProductModel>.from((
      response.data as List
      ).map((e)=>ProductModel.fromJson(e)));
      emit(ProductSuccess(list));
    }
  }

  on DioException catch(e){
    emit(ProductFailure(e.toString()));

  }

  catch(e){
  emit(ProductFailure(e.toString()));
  }
}


  Future<void> getCategoryProduct(nameOfCategory)async{
    try{
      emit(ProductLoading());
      final Response response = await DioHelper.getRequest(endPoint:
      "${AppEndPoints.getCategoryProduct}$nameOfCategory");
      if (response.statusCode == 200 || response.statusCode == 201) {
        final list =List <ProductModel>.from((
            response.data as List
        ).map((e)=>ProductModel.fromJson(e)));
        emit(ProductSuccess(list));

      }else {
        emit(ProductFailure(response.data));
      }
      }on DioException catch(e){
      emit(ProductFailure(e.toString()));

    }
    catch(e){
      emit(ProductFailure(e.toString()));
    }



  }

}

