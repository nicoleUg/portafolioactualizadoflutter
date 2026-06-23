import 'package:equatable/equatable.dart';
import '../../domain/entities/github_project.dart';

abstract class GithubState extends Equatable {
  const GithubState();
  
  @override
  List<Object> get props => [];
}

class GithubInitial extends GithubState {}

class GithubLoading extends GithubState {}

class GithubLoaded extends GithubState {
  final List<GithubProject> projects;

  const GithubLoaded(this.projects);

  @override
  List<Object> get props => [projects];
}

class GithubError extends GithubState {
  final String message;

  const GithubError(this.message);

  @override
  List<Object> get props => [message];
}