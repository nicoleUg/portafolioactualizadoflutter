
class GithubProject {
  final String name;
  final String description;
  final String htmlUrl;
  final String? language;

  GithubProject({
    required this.name,
    required this.description,
    required this.htmlUrl,
    this.language,
  });
}