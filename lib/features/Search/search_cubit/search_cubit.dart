import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/features/Search/Services/search_service.dart';
import 'package:news_app/features/Search/models/search_model.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());
  final searchServices = SearchService();


Future <void>search(String keyword)async{
  emit(SearchLoading());
  final body = SearchModel(
    q: keyword ,
    
  );
  try{
    final result = await searchServices.search(body);
    emit(SearchLoaded(articles: result.articles! ));
  }catch(e){
    emit(SearchError(message: e.toString()));
  }
}

}
