import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  final List<Map<String, String>> _faqs = const [
    {
      'question': 'Como começar a investir com pouco dinheiro?',
      'answer':
          'Você não precisa ser rico para investir. O Tesouro Direto permite aplicações a partir de aproximadamente R\$ 30,00. Bancos digitais também oferecem CDBs de liquidez diária com investimento mínimo de R\$ 1,00.',
    },
    {
      'question': 'O que é o Fundo Garantidor de Créditos (FGC)?',
      'answer':
          'O FGC é uma entidade que protege seu dinheiro em caso de falência do banco. Ele garante até R\$ 250.000 por CPF e por instituição financeira em investimentos como Poupança, CDB, LCI e LCA.',
    },
    {
      'question': 'Qual a diferença entre LCI/LCA e CDB?',
      'answer':
          'A principal diferença é o Imposto de Renda. LCI e LCA são isentos de IR para pessoas físicas, pois financiam setores imobiliários e agrícolas. Já o CDB tem desconto de IR (tabela regressiva) sobre o lucro.',
    },
    {
      'question': 'Devo pagar dívidas ou investir?',
      'answer':
          'Matematicamente, quase sempre vale a pena pagar as dívidas primeiro. Os juros cobrados em dívidas (especialmente cartão de crédito e cheque especial) são muito maiores do que os juros que você ganharia investindo.',
    },
    {
      'question': 'Criptomoedas são seguras?',
      'answer':
          'Criptomoedas (como Bitcoin) são ativos de Renda Variável e possuem altíssima volatilidade. São consideradas de alto risco. Especialistas recomendam ter apenas uma pequena parte do patrimônio (ex: 1% a 5%) nelas.',
    },
    {
      'question': 'Como limpar meu nome no Serasa?',
      'answer':
          'O único jeito é renegociar a dívida. Entre em contato com a empresa credora ou use feirões "Limpa Nome" do Serasa. Após o pagamento da primeira parcela do acordo, a empresa tem até 5 dias úteis para retirar seu nome da negativação.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dúvidas Frequentes'),
        backgroundColor: Colors.green.shade50,
      ),
      backgroundColor: Colors.grey.shade50,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              // Icono que cambia de color al expandir
              iconColor: Colors.green,
              collapsedIconColor: Colors.grey,
              tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              
              // La Pregunta
              title: Text(
                _faqs[index]['question']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              
              // La Respuesta (Oculta hasta hacer clic)
              children: [
                Text(
                  _faqs[index]['answer']!,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}