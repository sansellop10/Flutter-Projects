import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:educhat/viewmodels/chat_view_model.dart';
import 'package:educhat/widgets/boton_personalizado.dart';

class PantallaChat extends StatefulWidget {
  const PantallaChat({super.key});

  @override
  State<PantallaChat> createState() => _PantallaChatState();
}

class _PantallaChatState extends State<PantallaChat> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // RA1: Separación de preocupaciones - la lógica de la UI es mínima
    final viewModel = Provider.of<ChatViewModel>(context);

    // Sincronización de resultados de voz al controlador de texto
    if (viewModel.ultimasPalabrasReconocidas != null &&
        viewModel.ultimasPalabrasReconocidas != _controller.text &&
        viewModel.escuchando) {
      _controller.text = viewModel.ultimasPalabrasReconocidas!;
      // Mover el cursor al final
      _controller.selection = TextSelection.fromPosition(
          TextPosition(offset: _controller.text.length));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alicia (En línea)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.pushNamed(context, '/informes'),
            tooltip: 'Informes',
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => Navigator.pushNamed(context, '/ayuda'),
            tooltip: 'Ayuda',
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<ChatViewModel>(
              builder: (context, vm, child) {
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: vm.mensajes.length,
                  itemBuilder: (ctx, i) {
                    final msg = vm.mensajes[i];
                    return Align(
                      alignment: msg.soyYo
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            color: msg.soyYo
                                ? const Color(0xFFE7FFDB)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 2)
                            ]),
                        child: Text(msg.texto),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          _buildInputArea(viewModel),
        ],
      ),
    );
  }

  Widget _buildInputArea(ChatViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: viewModel.escuchando
                    ? 'Escuchando...'
                    : 'Escribe un mensaje',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              ),
            ),
          ),
          const SizedBox(width: 8),
          BotonPersonalizado(
            icono: viewModel.escuchando ? Icons.mic_off : Icons.mic,
            backgroundColor: viewModel.escuchando ? Colors.red : Colors.teal,
            onPressed: () => viewModel.toggleListening(),
          ),
          const SizedBox(width: 8),
          BotonPersonalizado(
            icono: Icons.send,
            onPressed: () {
              viewModel.enviarMensaje(_controller.text);
              _controller.clear();
            },
          ),
        ],
      ),
    );
  }
}
