import 'package:flutter/material.dart';

void main() {
  // Inicializa o aplicativo rodando o widget Home dentro de um MaterialApp.
  runApp(const MaterialApp(
    home: Home(),
  ));
}

// Home é um StatefulWidget pois o estado da tela (texto e resultado) será alterado.
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

// HomeState armazena e gerencia o estado da nossa tela.
class HomeState extends State<Home> {
  // Controladores para capturar o texto digitado nos campos (página 10/11).
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  // Variável de estado para exibir o resultado (página 13).
  String _infoText = "Informe seus dados!";

  // Função para resetar os campos e o texto de informação (página 12/14).
  void _resetFields() {
    weightController.text = "";
    heightController.text = "";
    // O setState é usado para que a tela seja reconstruída com o novo valor de _infoText.
    setState(() {
      _infoText = "Informe seus dados!";
    });
  }

  // Função para realizar o cálculo do IMC (página 15/16).
  void _calculate() {
    // Usamos setState para que o resultado do cálculo seja exibido na tela.
    setState(() {
      // Converte os textos dos controllers para double.
      // A altura é dividida por 100 para converter cm para metros (fórmula do IMC).
      double weight = double.tryParse(weightController.text) ?? 0.0;
      double height = (double.tryParse(heightController.text) ?? 0.0) / 100.0;
      
      if (height == 0.0 || weight == 0.0) {
        _infoText = "Preencha Peso e Altura!";
        return;
      }

      double imc = weight / (height * height);

      // Lógica para determinar a classificação do IMC.
      if (imc < 18.6) {
        _infoText = "Abaixo do Peso (${imc.toStringAsPrecision(3)})";
      } else if (imc >= 18.6 && imc < 24.9) {
        _infoText = "Peso Ideal (${imc.toStringAsPrecision(3)})";
      } else if (imc >= 24.9 && imc < 29.9) {
        _infoText = "Levemente Acima do Peso (${imc.toStringAsPrecision(3)})";
      } else if (imc >= 29.9 && imc < 34.9) {
        _infoText = "Obesidade Grau I (${imc.toStringAsPrecision(3)})";
      } else if (imc >= 34.9 && imc < 39.9) {
        _infoText = "Obesidade Grau II (${imc.toStringAsPrecision(3)})";
      } else { // imc >= 40.0
        _infoText = "Obesidade Grau III (${imc.toStringAsPrecision(3)})";
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior do aplicativo (AppBar) - (página 5)
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 136, 243),
        // Botão para resetar os campos (página 5/14).
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetFields,
          ),
        ],
      ),
      // Corpo do aplicativo (body) - (página 8)
      body: SingleChildScrollView(
        // Adiciona padding nas laterais (página 8).
        padding: const EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
        child: Column(
          // Estende os elementos horizontalmente (página 8).
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Ícone de pessoa (página 6).
            const Icon(
              Icons.person_outline_sharp,
              size: 140.0,
              color: Colors.blue,
            ),
            // Campo de Texto para o Peso (página 6/11).
            TextField(
              controller: weightController, // Conecta o controller
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Peso (kg)",
                labelStyle: TextStyle(color: Colors.blue),
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blue, fontSize: 25.0),
            ),
            // Campo de Texto para a Altura (página 6/11).
            TextField(
              controller: heightController, // Conecta o controller
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Altura (cm)",
                labelStyle: TextStyle(color: Colors.blue),
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blue, fontSize: 25.0),
            ),
            // Padding para dar espaçamento ao botão (página 9).
            Padding(
              padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
              child: SizedBox(
                height: 40.0,
                child: ElevatedButton(
                  // Chama a função de cálculo ao pressionar (página 7/16).
                  onPressed: _calculate, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    'Calcular',
                    style: TextStyle(color: Colors.white, fontSize: 25.0),
                  ),
                ),
              ),
            ),
            // Texto para exibir a informação/resultado (página 7/13).
            Text(
              _infoText, // Exibe a variável de estado
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blue, fontSize: 22.0),
            ),
          ],
        ),
      ),
    );
  }
}