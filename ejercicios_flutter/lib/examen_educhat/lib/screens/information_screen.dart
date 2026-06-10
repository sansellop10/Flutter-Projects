import 'package:flutter/material.dart';
import 'package:examen_educhat/viewmodels/chat_view_model.dart';
import 'package:examen_educhat/models/contact.dart';
import 'package:fl_chart/fl_chart.dart';

///Pantalla [InformationScreen] que muestra estadísticas de uso de la aplicación.

class InformationScreen extends StatelessWidget {
  final ChatViewModel viewModel;
  final Contact contact;

  const InformationScreen({
    super.key,
    required this.viewModel,
    required this.contact,
  });
  ///Construye el widget de la pantalla de información.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///Barra de navegación superior.
      appBar: AppBar(
        title: Row(
          children: [
            Text("Estadísticas de uso"),
            SizedBox(width: 10),
            Icon(Icons.bar_chart),
          ],
        ),
      ),
      ///Cuerpo de la pantalla que muestra las estadísticas de uso.
      body: Padding(
        padding: EdgeInsets.only(top: 50),
        child: Column(
          children: [
            Text("Total de mensajes enviados: ${viewModel.totalMessageSend}"),
            Text("Total de mensajes por chat: ${contact.totalOwnMessages}"),
            Text("Grafico de estadistica:"),
            Center(
              child: SizedBox(
                height: 400,
                child: Padding(
                  padding: const EdgeInsets.all(0),
                  ///Muestra un gráfico de barras con las estadísticas de mensajes enviados.
                  child: AspectRatio(
                    aspectRatio: 1.5,
                    child: BarChart(
                      BarChartData(
                        barGroups: [
                          BarChartGroupData(
                            x: 1,
                            barRods: [
                              BarChartRodData(
                                toY: viewModel.totalMessageSend.toDouble(),
                                color: Colors.teal,
                              ),
                            ],
                          ),
                          BarChartGroupData(
                            x: 2,
                            barRods: [
                              BarChartRodData(
                                toY: contact.totalOwnMessages.toDouble(),
                                color: Colors.teal,
                              ),
                            ],
                          ),
                        ],
                        titlesData: FlTitlesData(show: true),
                        borderData: FlBorderData(show: false),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
