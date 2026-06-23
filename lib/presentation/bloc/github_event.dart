import 'package:equatable/equatable.dart';

abstract class GithubEvent extends Equatable {
  const GithubEvent();

  @override
  List<Object> get props => [];
}

class FetchGithubProjects extends GithubEvent {
  final String username;

  const FetchGithubProjects(this.username);

  @override
  List<Object> get props => [username];
}