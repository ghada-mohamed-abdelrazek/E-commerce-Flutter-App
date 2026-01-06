part of 'categories_cubit.dart';

abstract class CategoriesState {}

final class CategoriesInitial extends CategoriesState {}
final class CategoriesLoading extends CategoriesState {}
final class CategoriesScusses extends CategoriesState {
  List<String>categorymodel;
  CategoriesScusses(this.categorymodel);
}
final class CategoriesFailure extends CategoriesState {
  final String msg;
  CategoriesFailure(this.msg);
}
