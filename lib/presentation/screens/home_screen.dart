import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bloc/github_bloc.dart';
import '../bloc/github_state.dart';
import '../../utils/pdf_generator.dart';
import '../../domain/entities/github_project.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Lista con las dos vistas que creamos abajo
  final List<Widget> _screens = [
    const ProfileView(),
    const GithubProjectsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nicole Ugarte',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Generar CV en PDF',
            onPressed: () async {
              // Obtenemos el estado actual del BLoC
              final state = context.read<GithubBloc>().state;
              List<GithubProject> currentProjects = [];
              
              // Si ya cargaron los repositorios, los pasamos al PDF
              if (state is GithubLoaded) {
                currentProjects = state.projects;
              }

              // Llamamos a nuestro servicio de PDF
              await PdfGenerator.generateAndPrintPdf(currentProjects);
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Sobre mí',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.code),
            label: 'Proyectos',
          ),
        ],
      ),
    );
  }
}

class GithubProjectsView extends StatelessWidget {
  const GithubProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GithubBloc, GithubState>(
      builder: (context, state) {
        if (state is GithubLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is GithubLoaded) {
          final projects = state.projects;
          if (projects.isEmpty) {
            return const Center(child: Text('No hay repositorios públicos disponibles.'));
          }
          return ListView.builder(
            itemCount: projects.length,
            itemBuilder: (context, index) {
              final project = projects[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 2,
                child: ListTile(
                  leading: const Icon(Icons.folder_special, color: Color(0xFF1A237E)),
                  title: Text(
                    project.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    project.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: project.language != null
                      ? Chip(
                          label: Text(
                            project.language!,
                            style: const TextStyle(fontSize: 11),
                          ),
                        )
                      : const SizedBox.shrink(),
                  onTap: () async {
                    final url = Uri.parse(project.htmlUrl);
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url);
                    }
                  },
                ),
              );
            },
          );
        } else if (state is GithubError) {
          return Center(
            child: Text(
              'Error al cargar: ${state.message}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }
        return const Center(child: Text('Preparando repositorios...'));
      },
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Cabecera
        const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFF1A237E),
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'NICOLE UGARTE',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        const Text(
          'ESTUDIANTE DE INGENIERÍA DE SOFTWARE',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 24),

        // Sobre mí
        _buildSectionTitle('SOBRE MÍ'),
        const Text(
          'Estudiante de Ingeniería de Software me gusta desarrollar soluciones tecnológicas funcionales y escalables. '
          'Me distingo por combinar una sólida lógica de programación con excelentes habilidades blandas y capacidad de liderazgo.\n\n'
          'Busco una oportunidad para aplicar mis conocimientos en desarrollo (Frontend) y aseguramiento de calidad, '
          'aportando no solo código limpio, sino también una comunicación fluida y una visión colaborativa para potenciar el trabajo en equipo.',
          style: TextStyle(fontSize: 15, height: 1.5),
          textAlign: TextAlign.justify,
        ),
        const SizedBox(height: 24),

        // Habilidades
        _buildSectionTitle('HABILIDADES TÉCNICAS'),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: const [
            Chip(label: Text('Flutter & Dart')),
            Chip(label: Text('JavaScript')),
            Chip(label: Text('TypeScript')),
            Chip(label: Text('Angular')),
            Chip(label: Text('C#')),
            Chip(label: Text('C++')),
            Chip(label: Text('Java')),
            Chip(label: Text('Python')),
            Chip(label: Text('Kotlin')),
            Chip(label: Text('MySQL')),
            Chip(label: Text('Azure DB')),
            Chip(label: Text('Firebase')),
          ],
        ),
        const SizedBox(height: 24),

        // Proyectos Estáticos actualizados
        _buildSectionTitle('EXPERIENCIA Y PROYECTOS DESTACADOS'),
        _buildProjectItem(
          title: 'REGALE LENCERÍA | PASANTÍA ACTUAL',
          description: 'Desarrollo de plataforma e-commerce. Creación y consumo de API REST en PHP para la gestión de productos y base de datos, junto con la construcción de la interfaz frontend moderna y gestión de entornos con Docker.',
        ),
        _buildProjectItem(
          title: 'SALUD TOTAL BOLIVIA | DESARROLLO FRONTEND',
          description: 'Desarrollé interfaces para una plataforma de salud, enfocándome en la experiencia de usuario, maquetación y correcta interacción entre vistas.',
        ),
        _buildProjectItem(
          title: '"PETMATCH" | DESARROLLO DE SOFTWARE',
          description: 'Desarrollé el módulo de búsqueda de mascotas, integrando la interfaz con la lógica de negocio, apliqué el patrón Presenter para mantener el código ordenado y colaboré en la corrección de errores junto al equipo.',
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE91E63)),
        ),
        const Divider(color: Color(0xFFE91E63), thickness: 1.5),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildProjectItem({required String title, required String description}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(fontSize: 14, height: 1.4)),
        ],
      ),
    );
  }
}