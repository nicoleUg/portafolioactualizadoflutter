import '../../domain/entities/github_project.dart';

class GithubProjectModel extends GithubProject {
  GithubProjectModel({
    required super.name,
    required super.description,
    required super.htmlUrl,
    super.language,
  });

  factory GithubProjectModel.fromJson(Map<String, dynamic> json) {
    return GithubProjectModel(
      name: json['name'] ?? 'Sin nombre',
      description: json['description'] ?? 'Sin descripción',
      htmlUrl: json['html_url'] ?? '',
      language: json['language'],
    );
  }
}