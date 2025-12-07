import 'package:flutter/material.dart';
import '../models/course_model.dart';

final List<Module> courseModules = [
  // MÓDULO 1: MENTALIDADE
  Module(
    id: 'm1',
    title: 'Mentalidade Financeira',
    description: 'Transforme sua relação com o dinheiro e entenda ativos.',
    icon: Icons.psychology,
    lessons: [
      Lesson(
        title: 'O que é Riqueza?',
        content:
            'Muitas pessoas confundem riqueza com ter coisas caras. Na verdade, riqueza é a liberdade de escolher o que fazer com seu tempo.\n\n'
            'Educação financeira é o processo de entender como o dinheiro funciona para que você não tenha que trabalhar por ele a vida toda.',
      ),
      Lesson(
        title: 'Ativos vs Passivos',
        content:
            'Conceito fundamental:\n\n'
            '✅ ATIVOS: Colocam dinheiro no seu bolso (Ações, imóveis alugados, negócios).\n\n'
            '❌ PASSIVOS: Tiram dinheiro do seu bolso (Carro, casa própria grande demais, assinaturas).\n\n'
            'O segredo é focar em adquirir ativos.',
      ),
    ],
    quiz: [
      Question(
        questionText: 'Qual a melhor definição de riqueza financeira?',
        options: [
          'Ter um carro do ano',
          'Liberdade de tempo e escolhas',
          'Ganhar na loteria',
          'Ter limite alto no cartão'
        ],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'Um imóvel alugado que gera renda mensal é um:',
        options: ['Passivo', 'Gasto', 'Ativo', 'Prejuízo'],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'O que um Passivo faz com seu dinheiro?',
        options: [
          'Multiplica ele',
          'Tira do seu bolso',
          'Protege da inflação',
          'Investe automaticamente'
        ],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'Qual deve ser o foco para enriquecer?',
        options: [
          'Acumular Ativos',
          'Acumular Passivos',
          'Aumentar as dívidas',
          'Trabalhar mais horas sem investir'
        ],
        correctOptionIndex: 0,
      ),
    ],
  ),

  // MÓDULO 2: ORÇAMENTO
  Module(
    id: 'm2',
    title: 'Organização e Orçamento',
    description: 'Aprenda a regra 50/30/20 e domine seus gastos.',
    icon: Icons.pie_chart,
    lessons: [
      Lesson(
        title: 'Diagnóstico Financeiro',
        content:
            'Você não pode gerenciar o que não mede. Anote todas as suas despesas por 30 dias.\n\n'
            'Separe em categorias: Moradia, Alimentação, Transporte e Lazer.',
      ),
      Lesson(
        title: 'A Regra 50/30/20',
        content:
            'Uma divisão ideal da renda:\n\n'
            '• 50% Necessidades (Aluguel, luz, comida)\n'
            '• 30% Desejos (Lazer, hobbies)\n'
            '• 20% Objetivos (Investimentos, Dívidas)',
      ),
    ],
    quiz: [
      Question(
        questionText: 'Na regra 50/30/20, o que representam os 50%?',
        options: [
          'Investimentos',
          'Desejos pessoais',
          'Necessidades básicas',
          'Doações'
        ],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'Qual a porcentagem recomendada para investir?',
        options: ['5%', '10%', '20%', '50%'],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'O primeiro passo para organizar as finanças é:',
        options: [
          'Pedir um empréstimo',
          'Mapear e anotar gastos',
          'Investir na bolsa',
          'Cortar o cafezinho'
        ],
        correctOptionIndex: 1,
      ),
    ],
  ),

  // MÓDULO 3: DÍVIDAS
  Module(
    id: 'm3',
    title: 'Saindo das Dívidas',
    description: 'Estratégias para eliminar juros e recuperar o controle.',
    icon: Icons.money_off,
    lessons: [
      Lesson(
        title: 'O Inimigo: Juros Compostos',
        content:
            'Juros de cartão de crédito podem triplicar uma dívida rapidamente. Pagar o mínimo da fatura é um erro grave.\n\n'
            'Priorize pagar dívidas com juros altos antes de começar a investir.',
      ),
      Lesson(
        title: 'Bola de Neve',
        content:
            'Liste suas dívidas da menor para a maior. Pague a menor primeiro com toda força. Ao terminar, use aquele dinheiro para pagar a próxima.\n\n'
            'Isso gera motivação psicológica.',
      ),
    ],
    quiz: [
      Question(
        questionText: 'Qual dívida deve ser eliminada primeiro?',
        options: [
          'A de maior juros ou menor valor',
          'A dívida com familiares',
          'O financiamento da casa (longo prazo)',
          'Nenhuma'
        ],
        correctOptionIndex: 0,
      ),
      Question(
        questionText: 'Pagar o mínimo do cartão de crédito é:',
        options: [
          'Uma ótima estratégia',
          'Indiferente',
          'Um erro grave devido aos juros',
          'Recomendado pelo banco'
        ],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'A estratégia "Bola de Neve" foca em:',
        options: [
          'Esfriar as dívidas',
          'Pagar da menor para a maior',
          'Pagar apenas a maior',
          'Ignorar as cobranças'
        ],
        correctOptionIndex: 1,
      ),
    ],
  ),

  // MÓDULO 4: INVESTIMENTOS
  Module(
    id: 'm4',
    title: 'Investindo com Segurança',
    description: 'Renda Fixa, Selic e CDB. Faça o dinheiro render.',
    icon: Icons.trending_up,
    lessons: [
      Lesson(
        title: 'Reserva de Emergência',
        content:
            'Dinheiro para imprevistos (3 a 6 meses do custo de vida). Deve estar em Tesouro Selic ou CDB com liquidez diária.',
      ),
      Lesson(
        title: 'Renda Fixa',
        content:
            'É quando você empresta dinheiro para o banco (CDB) ou governo (Tesouro). É mais seguro que a Bolsa de Valores e ideal para começar.',
      ),
    ],
    quiz: [
      Question(
        questionText: 'Onde guardar a Reserva de Emergência?',
        options: [
          'Poupança (baixo rendimento)',
          'Ações Voláteis',
          'Tesouro Selic ou CDB Liquidez Diária',
          'Em casa'
        ],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'Quantos meses de custo de vida a reserva deve cobrir?',
        options: ['1 mês', '3 a 6 meses', '10 anos', 'Não precisa'],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'O que é Renda Fixa?',
        options: [
          'Comprar imóveis',
          'Emprestar dinheiro ao banco/governo',
          'Ser sócio de empresas',
          'Jogos de azar'
        ],
        correctOptionIndex: 1,
      ),
    ],
  ),

  // MÓDULO 5: FUTURO
  Module(
    id: 'm5',
    title: 'Aposentadoria e Futuro',
    description: 'Não dependa do INSS. Crie sua liberdade.',
    icon: Icons.flag,
    lessons: [
      Lesson(
        title: 'Diversificação',
        content:
            'Não coloque todos os ovos na mesma cesta. Tenha Renda Fixa (segurança) e Renda Variável (potencial de ganho).',
      ),
      Lesson(
        title: 'Longo Prazo',
        content:
            'O tempo é o melhor amigo do investidor. Começar cedo com pouco dinheiro é melhor do que começar tarde com muito dinheiro, graças aos juros compostos.',
      ),
    ],
    quiz: [
      Question(
        questionText: 'Por que diversificar os investimentos?',
        options: [
          'Para confundir o banco',
          'Para reduzir riscos e aumentar ganhos',
          'Para pagar mais taxas',
          'Não é necessário'
        ],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'Qual o fator mais importante nos juros compostos?',
        options: ['A sorte', 'O tempo', 'A inflação', 'O gerente do banco'],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'Depender apenas do INSS é:',
        options: [
          'Seguro e garantido',
          'A melhor opção',
          'Arriscado, é ideal ter previdência própria',
          'Ilegal'
        ],
        correctOptionIndex: 2,
      ),
    ],
  ),

  // MÓDULO 6: HÁBITOS (NOVO)
  Module(
    id: 'm6',
    title: 'Hábitos de Sucesso',
    description: 'Pequenas ações diárias que mudam sua vida.',
    icon: Icons.checklist,
    lessons: [
      Lesson(
        title: 'Pague-se primeiro',
        content:
            'Ao receber seu salário, separe o dinheiro do investimento IMEDIATAMENTE. Se você esperar sobrar dinheiro no fim do mês para investir, nunca vai sobrar.',
      ),
      Lesson(
        title: 'Estudo Contínuo',
        content:
            'O melhor ativo é você mesmo. Leia livros, faça cursos e melhore suas habilidades profissionais para aumentar sua capacidade de ganhar dinheiro.',
      ),
    ],
    quiz: [
      Question(
        questionText: 'O conceito "Pague-se primeiro" significa:',
        options: [
          'Gastar tudo em diversão',
          'Pagar as contas e investir o que sobrar',
          'Separar o investimento assim que receber',
          'Não pagar ninguém'
        ],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'Qual é o melhor ativo para se investir?',
        options: [
          'Carros de luxo',
          'Você mesmo (conhecimento)',
          'Roupas caras',
          'Eletrônicos'
        ],
        correctOptionIndex: 1,
      ),
      Question(
        questionText: 'Se sobrar dinheiro no fim do mês, o que fazer?',
        options: [
          'Gastar tudo',
          'Investir para acelerar a liberdade',
          'Emprestar para amigos',
          'Guardar no cofre'
        ],
        correctOptionIndex: 1,
      ),
    ],
  ),
];