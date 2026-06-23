import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/github_project.dart';
import '../../domain/repositories/github_repository_interface.dart';
import '../models/github_project_model.dart';

class GithubRepositoryImpl implements IGithubRepository {
  final http.Client client;

  GithubRepositoryImpl({required this.client});

  @override
  Future<List<GithubProject>> getProjects(String username) async {
    final url = Uri.parse('https://api.github.com/users/$username/repos?sort=updated');
    
    final response = await client.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      // Filtramos los repositorios que sean 'forks' para mostrar solo los tuyos
      final filteredList = jsonList.where((repo) => repo['fork'] == false).toList();
      
      return filteredList.map((json) => GithubProjectModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar los repositorios de GitHub');
    }
  }
}