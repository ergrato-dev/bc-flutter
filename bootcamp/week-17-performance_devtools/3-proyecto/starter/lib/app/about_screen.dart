import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

// ============================================
// SCREEN: AboutScreen (tab "Acerca de")
// Vive en app/ (no en features/) — no pertenece a ningún dominio de datos,
// es información estática de la app.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// El texto es `aboutBody`, en lib/l10n/*.arb: describe ahí tu dominio.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(AppLocalizations.of(context).aboutBody, textAlign: TextAlign.center),
      ),
    );
  }
}
