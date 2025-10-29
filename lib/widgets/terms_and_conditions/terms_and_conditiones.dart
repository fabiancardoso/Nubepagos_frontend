import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsView extends StatefulWidget {
  const TermsAndConditionsView({super.key,

  });

  @override
  State<TermsAndConditionsView> createState() => _TermsAndConditionsViewState();
}

class _TermsAndConditionsViewState extends State<TermsAndConditionsView> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:  [
            Text(
              'Términos y Condiciones de Uso',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              '1. Propósito del software\n'
              'Esta aplicación es un proyecto demostrativo desarrollado por Fabián Cardoso con el único objetivo de mostrar sus habilidades técnicas en desarrollo de software. '
              'No se trata de una billetera virtual real, ni ofrece servicios financieros, bancarios, de custodia de fondos, ni permite realizar operaciones con dinero, criptomonedas o cualquier otro activo de valor.\n',
            ),
            Text(
              '2. Carácter ficticio de los datos\n'
              'Todos los datos, saldos, transacciones, usuarios y movimientos mostrados en esta aplicación son ficticios o simulados. '
              'Cualquier coincidencia con nombres reales, números de cuenta, direcciones o montos es pura coincidencia y no representa información real o verificable.\n',
            ),
            Text(
              '3. Ausencia de responsabilidad\n'
              'El autor no asume ningún tipo de responsabilidad por el uso que se le dé al software, ni por posibles interpretaciones erróneas sobre su propósito o funcionamiento. '
              'El uso de esta aplicación implica el entendimiento y aceptación de que no existe relación comercial, contractual o financiera entre el usuario y el desarrollador.\n',
            ),
            Text(
              '4. Prohibición de uso indebido\n'
              'Queda estrictamente prohibido utilizar, modificar o distribuir esta aplicación con el fin de:\n'
              '- Realizar operaciones financieras reales.\n'
              '- Solicitar o manejar dinero de terceros.\n'
              '- Engañar a usuarios simulando un servicio financiero auténtico.\n'
              'Cualquier uso distinto al demostrativo será responsabilidad exclusiva de quien lo realice.\n',
            ),
            Text(
              '5. Propiedad intelectual\n'
              'El código fuente, diseño y elementos visuales del proyecto son propiedad intelectual del autor y están protegidos por las leyes de derechos de autor. '
              'Se permite su visualización con fines educativos o de evaluación profesional, pero no su uso comercial sin autorización expresa.\n',
            ),
            Text(
              '6. Exención de garantía\n'
              'El software se proporciona “tal cual”, sin garantía de ningún tipo, expresa o implícita. '
              'El autor no garantiza la exactitud, fiabilidad ni disponibilidad del sistema, y no será responsable de daños directos o indirectos que surjan del uso o imposibilidad de uso del mismo.\n',
            ),
            Text(
              '7. Aceptación\n'
              'Al acceder o interactuar con esta aplicación, el usuario declara haber leído, comprendido y aceptado los presentes términos y condiciones.\n',
            ),
            SizedBox(height: 20),
            Text(
              '© 2025 Fabián Cardoso — Proyecto demostrativo sin fines comerciales.',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(onPressed: (){
                  Navigator.pop(context);
                }, child: Text("Cerrar",
                 style: GoogleFonts.montserrat(
                  color: Colors.white
                 ),
                ))
              ],
            )
          ],
        ),
      );
  }
}