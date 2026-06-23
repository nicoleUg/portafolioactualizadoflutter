
import '../entities/github_project.dart';

abstract class IGithubRepository {
  Future<List<GithubProject>> getProjects(String username);
}