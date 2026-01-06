import 'package:dio/dio.dart';
import 'package:ecommerce_project/core/network/dio_helper.dart';
import 'package:ecommerce_project/core/network/end_points.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());





  getCategories()async {
    try {
      emit(CategoriesLoading());
      final Response response =await DioHelper.getRequest(endPoint: AppEndPoints.getCategories);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final list = List<String>.from(response.data as List);
         list.insert(0, 'All');
        emit(CategoriesScusses(list));
      }else{
        emit(CategoriesFailure(response.data));
      }

    }on DioException catch(e){
      emit(CategoriesFailure(e.response?.data??e.toString()));
  }catch(e){
      emit(CategoriesFailure(e.toString()));
    }
  }
}
