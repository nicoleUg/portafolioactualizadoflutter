import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/github_repository_interface.dart';
import 'github_event.dart';
import 'github_state.dart';

class GithubBloc extends Bloc<GithubEvent, GithubState> {
  final IGithubRepository repository;

  GithubBloc({required this.repository}) : super(GithubInitial()) {
    on<FetchGithubProjects>((event, emit) async {
      emit(GithubLoading());
      try {
        final projects = await repository.getProjects(event.username);
        emit(GithubLoaded(projects));
      } catch (e) {
        emit(GithubError(e.toString()));
      }
    });
  }
}