import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'app/app.dart';
import 'data/repositories/github_repository_impl.dart';
import 'presentation/bloc/github_bloc.dart';
import 'presentation/bloc/github_event.dart';

void main() {
  // Instanciamos nuestras dependencias
  final httpClient = http.Client();
  final githubRepository = GithubRepositoryImpl(client: httpClient);

  runApp(
    // Envolvemos la app en un BlocProvider para que el BLoC esté disponible globalmente
    BlocProvider(
      create: (context) => GithubBloc(repository: githubRepository)
        ..add(const FetchGithubProjects('nicoleUg')), // Disparamos el evento inicial
      child: const PortfolioApp(),
    ),
  );
}