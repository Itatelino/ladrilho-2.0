import 'package:flutter/material.dart';
import 'package:ladrilhos_da_roca/providers/tile_providers.dart';
import 'package:provider/provider.dart'; // Importa o pacote provider
import 'package:url_launcher/url_launcher.dart'; // Importa o pacote para lançar URLs (WhatsApp)

class TileCustomizationScreen extends StatefulWidget {
  const TileCustomizationScreen({super.key});

  @override
  State<TileCustomizationScreen> createState() =>
      _TileCustomizationScreenState();
}

class _TileCustomizationScreenState extends State<TileCustomizationScreen> {
  // Controladores para os campos de texto de largura, altura e área
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  String _message = ''; // Mensagem para exibir status ou erros

  @override
  void initState() {
    super.initState();
    // Adiciona um callback para ser executado após a renderização inicial do widget
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Acessa o provider e preenche os controladores com os valores iniciais
      final provider = Provider.of<TileOrderProvider>(context, listen: false);
      _widthController.text = provider.tileWidth.toStringAsFixed(2);
      _heightController.text = provider.tileHeight.toStringAsFixed(2);
      _areaController.text = provider.totalAreaSqMeters.toStringAsFixed(2);
    });
  }

  @override
  void dispose() {
    // Descarta os controladores para evitar vazamentos de memória
    _widthController.dispose();
    _heightController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  // Função assíncrona para abrir o WhatsApp com uma mensagem predefinida
  Future<void> _launchWhatsApp(String message) async {
    // Substitua '5547912345678' pelo número de telefone real do seu negócio,
    // incluindo o código do país e o DDD, sem o sinal de '+'.
    const String phoneNumber = '5547912345678';
    // Constrói a URL do WhatsApp com o número e a mensagem codificada
    final String url =
        'whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent(message)}';

    try {
      // Verifica se a URL pode ser lançada (ou seja, se o WhatsApp está instalado)
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url)); // Lança a URL
      } else {
        setState(() {
          _message =
              'Não foi possível abrir o WhatsApp. Verifique se o aplicativo está instalado.';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Erro ao tentar abrir o WhatsApp: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalizar Ladrilho'), // Título da AppBar
        centerTitle: true, // Centraliza o título
      ),
      body: Consumer<TileOrderProvider>(
        // O Consumer reconstrói apenas esta parte da árvore de widgets
        // quando o TileOrderProvider notifica mudanças.
        builder: (context, tileProvider, child) {
          // Exibe uma mensagem se nenhum ladrilho for selecionado (caso raro, mas bom para segurança)
          if (tileProvider.selectedTile == null) {
            return const Center(child: Text('Nenhum ladrilho selecionado.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0), // Preenchimento da tela
            child: Column(
              crossAxisAlignment: CrossAxisAlignment
                  .stretch, // Estica os filhos horizontalmente
              children: [
                // Cartão de Exibição do Ladrilho Selecionado
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          'Ladrilho Selecionado: ${tileProvider.selectedTile!.name}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            color: tileProvider
                                .currentColor, // Cor atual do ladrilho
                            borderRadius: BorderRadius.circular(
                              10,
                            ), // Borda arredondada
                            border: Border.all(
                              color: Colors.black26,
                            ), // Borda sutil
                          ),
                          child: Center(
                            child: Text(
                              'Cor Personalizada',
                              style: TextStyle(
                                // Garante que o texto tenha contraste com a cor de fundo
                                color:
                                    tileProvider.currentColor
                                            .computeLuminance() >
                                        0.5
                                    ? Colors.black
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Seleção de Cores
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Manipular Cores:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Wrap permite que os chips de cor se quebrem para a próxima linha
                        Wrap(
                          spacing: 8.0, // Espaçamento horizontal entre os chips
                          runSpacing:
                              8.0, // Espaçamento vertical entre as linhas de chips
                          children: [
                            _buildColorOption(context, Colors.red),
                            _buildColorOption(context, Colors.green),
                            _buildColorOption(context, Colors.blue),
                            _buildColorOption(context, Colors.yellow),
                            _buildColorOption(context, Colors.purple),
                            _buildColorOption(context, Colors.black),
                            _buildColorOption(context, Colors.white),
                            _buildColorOption(context, Colors.grey),
                            _buildColorOption(context, Colors.brown),
                            _buildColorOption(context, Colors.teal),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Entrada de Dimensões
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Definir Dimensões do Ladrilho (em metros):',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _widthController,
                          keyboardType:
                              TextInputType.number, // Teclado numérico
                          decoration: const InputDecoration(
                            labelText: 'Largura (m)',
                            border:
                                OutlineInputBorder(), // Borda do campo de texto
                            prefixIcon: Icon(Icons.line_weight),
                          ),
                          onChanged: (value) {
                            try {
                              double width = double.parse(value);
                              // Atualiza as dimensões no provider
                              tileProvider.updateDimensions(
                                width,
                                tileProvider.tileHeight,
                              );
                            } catch (e) {
                              // Ignora entradas inválidas para evitar travamentos
                            }
                          },
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _heightController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Altura (m)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.height),
                          ),
                          onChanged: (value) {
                            try {
                              double height = double.parse(value);
                              // Atualiza as dimensões no provider
                              tileProvider.updateDimensions(
                                tileProvider.tileWidth,
                                height,
                              );
                            } catch (e) {
                              // Ignora entradas inválidas
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Área e Quantidade
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Definir Área Total (m²):',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _areaController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Área Total (m²)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.square_foot),
                          ),
                          onChanged: (value) {
                            try {
                              double area = double.parse(value);
                              // Atualiza a área total no provider
                              tileProvider.updateTotalArea(area);
                            } catch (e) {
                              // Ignora entradas inválidas
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        // Exibe a quantidade calculada
                        Text(
                          'Quantidade Estimada de Ladrilhos: ${tileProvider.calculatedQuantity}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Botão de Enviar Pedido por WhatsApp
                ElevatedButton.icon(
                  onPressed: () {
                    // Validação básica antes de enviar o pedido
                    if (tileProvider.selectedTile == null ||
                        tileProvider.calculatedQuantity == 0) {
                      setState(() {
                        _message =
                            'Por favor, selecione um ladrilho e defina as dimensões/área para calcular a quantidade.';
                      });
                      return;
                    }

                    // Constrói a mensagem do pedido
                    final String orderMessage =
                        """
                      Olá, gostaria de fazer um pedido de ladrilhos com as seguintes especificações:

                      *Tipo de Ladrilho:* ${tileProvider.selectedTile!.name}
                      *Cor Personalizada (HEX):* #${tileProvider.currentColor.value.toRadixString(16).substring(2).toUpperCase()}
                      *Dimensões do Ladrilho:* ${tileProvider.tileWidth.toStringAsFixed(2)}m x ${tileProvider.tileHeight.toStringAsFixed(2)}m
                      *Área Total Desejada:* ${tileProvider.totalAreaSqMeters.toStringAsFixed(2)}m²
                      *Quantidade Estimada:* ${tileProvider.calculatedQuantity} ladrilhos

                      Favor entrar em contato para confirmar os detalhes e o orçamento.
                    """;
                    _launchWhatsApp(
                      orderMessage,
                    ); // Chama a função para lançar o WhatsApp
                  },
                  //icon: const Icon(Icons.whatsapp), // Ícone do WhatsApp
                  label: const Text(
                    'Enviar Pedido por WhatsApp',
                  ), // Texto do botão
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors
                        .green, // Cor de fundo verde para o botão do WhatsApp
                    foregroundColor:
                        Colors.white, // Cor do texto e ícone brancos
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ), // Preenchimento
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ), // Estilo do texto
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ), // Borda arredondada
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Exibe mensagens de status ou erro
                if (_message.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _message,
                      style: const TextStyle(color: Colors.red, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Widget auxiliar para construir as opções de cores
  Widget _buildColorOption(BuildContext context, Color color) {
    final tileProvider = Provider.of<TileOrderProvider>(context, listen: false);
    return GestureDetector(
      onTap: () => tileProvider.updateColor(
        color,
      ), // Atualiza a cor no provider ao tocar
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color, // Cor de fundo do círculo
          shape: BoxShape.circle, // Forma circular
          border: Border.all(
            // Borda destacada se for a cor atualmente selecionada
            color: tileProvider.currentColor == color
                ? Colors.blueAccent
                : Colors.transparent,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}
