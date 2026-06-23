import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../domain/entities/github_project.dart';

class PdfGenerator {
  static Future<void> generateAndPrintPdf(List<GithubProject> githubProjects) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Cabecera
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('NICOLE UGARTE', style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
                  pw.Text('ESTUDIANTE DE INGENIERÍA DE SOFTWARE', style: const pw.TextStyle(fontSize: 14, color: PdfColors.grey700)),
                ]
              ),
            ),
            pw.SizedBox(height: 20),

            // Sobre Mí
            pw.Text('SOBRE MÍ', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900)),
            pw.Divider(),
            pw.Text(
              'Estudiante de Ingeniería de Software me gusta desarrollar soluciones tecnológicas funcionales y escalables. '
              'Me distingo por combinar una sólida lógica de programación con excelentes habilidades blandas y capacidad de liderazgo.\n'
              'Busco una oportunidad para aplicar mis conocimientos en desarrollo (Frontend) y aseguramiento de calidad, '
              'aportando no solo código limpio, sino también una comunicación fluida y una visión colaborativa para potenciar el trabajo en equipo.',
            ),
            pw.SizedBox(height: 20),

            // Proyectos Destacados (Estáticos)
            pw.Text('EXPERIENCIA Y PROYECTOS DESTACADOS', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900)),
            pw.Divider(),
            _buildPdfProjectItem(
              title: 'REGALE LENCERÍA | PASANTÍA ACTUAL', 
              description: 'Desarrollo de plataforma e-commerce. Creación y consumo de API REST en PHP para la gestión de productos y base de datos, junto con la construcción de la interfaz frontend moderna y gestión de entornos con Docker.'
            ),
            _buildPdfProjectItem(
              title: 'SALUD TOTAL BOLIVIA | DESARROLLO FRONTEND', 
              description: 'Desarrollé interfaces para una plataforma de salud, enfocándome en la experiencia de usuario, maquetación y correcta interacción entre vistas.'
            ),
            _buildPdfProjectItem(
              title: '"PETMATCH" | DESARROLLO DE SOFTWARE', 
              description: 'Desarrollé el módulo de búsqueda de mascotas, integrando la interfaz con la lógica de negocio, apliqué el patrón Presenter para mantener el código ordenado y colaboré en la corrección de errores junto al equipo.'
            ),
            pw.SizedBox(height: 20),

            // Repositorios de GitHub (Dinámicos)
            pw.Text('REPOSITORIOS DE GITHUB', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900)),
            pw.Divider(),
            if (githubProjects.isEmpty)
              pw.Text('No hay repositorios públicos disponibles en este momento.')
            else
              ...githubProjects.map((repo) => _buildPdfProjectItem(
                title: repo.name.toUpperCase(),
                description: repo.description.isEmpty ? 'Sin descripción' : repo.description,
                language: repo.language,
              )).toList(),
          ];
        },
      ),
    );

    // Esto abre la vista previa nativa de impresión/guardado del dispositivo
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Nicole_Ugarte_CV.pdf',
    );
  }

  static pw.Widget _buildPdfProjectItem({required String title, required String description, String? language}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              if (language != null)
                pw.Text(language, style: pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic, color: PdfColors.grey600)),
            ]
          ),
          pw.SizedBox(height: 4),
          pw.Text(description, style: const pw.TextStyle(fontSize: 11)),
        ]
      )
    );
  }
}