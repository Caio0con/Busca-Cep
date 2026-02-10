import 'package:flutter/material.dart';
import 'package:cadastro_com_api_cep/service/api_services.dart';

class CadastroCep extends StatefulWidget {
  const CadastroCep({super.key});

  @override
  State<CadastroCep> createState() => _CadastroCep();
}

class _CadastroCep extends State<CadastroCep> {
  var _cepController = TextEditingController();
  var _logradouroController = TextEditingController();
  var _bairroController = TextEditingController();
  var _cidadeController = TextEditingController();
  var _estadoController = TextEditingController();

  var _carregando = false;

  Future _buscarCep() async {
    setState(() {
      _carregando = true;
    });
    final cep = _cepController.text;
    final resultadoCep = await ApiServices.getCepInfo(cep: cep);

    _logradouroController.text = resultadoCep.logradouro;
    _cidadeController.text = resultadoCep.localidade;
    _bairroController.text = resultadoCep.bairro;
    _estadoController.text = resultadoCep.uf;

    setState(() {
      _carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 200,
                child: TextField(
                  controller: _cepController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "CEP",
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),

              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  _buscarCep();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 231, 4, 4),
                  padding: EdgeInsets.all(10),
                ),
                child:
                    _carregando
                        ? Container(
                          width: 15,
                          height: 15,
                          child: CircularProgressIndicator(),
                        )
                        : Text("Buscar",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),

              ),
            ],
          ),
          SizedBox(height: 20),
          TextField(
            controller: _logradouroController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Logradouro",
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: _bairroController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Bairro",
            ),
          ),

          SizedBox(height: 20),
          TextField(
            controller: _cidadeController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Cidade",
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: _estadoController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Estado",
            ),
          ),
        ],
      ),
    );
  }
}
