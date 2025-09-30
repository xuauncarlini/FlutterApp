import 'package:flutter_test/flutter_test.dart';

abstract class Pessoa {
  late int _id;
  String nome;

  Pessoa(this.nome);

  int get id => _id;

  set id(int id) {
    if (id > 0) {
      _id = id;
    } else {
      throw ArgumentError('Identificador deve ser não negativo.');
    }
  }
}

mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int ano) {
    if (ano > 0) {
      _ano = ano;
    } else {
      throw ArgumentError('Ano deve ser não negativo.');
    }
  }
}

class Aluno extends Pessoa with Ano {
  Aluno(super.nome, int ano) {
    this.ano = ano;
  }
}

class Disciplina {
  String nome;
  Disciplina(this.nome);
}

class Turma with Ano {
  Disciplina disciplina;
  late Professor professor;
  final List<Aluno> _alunos = [];

  Turma(this.disciplina, this.professor, int ano) {
    this.ano = ano;
  }

  List<Aluno> get alunos => _alunos;
  int get quantidadeAlunos => _alunos.length;
  bool isMatriculado(Aluno aluno) => _alunos.contains(aluno);
  void remover(Aluno aluno) => _alunos.remove(aluno);
  void removerPorId(int id) {
    _alunos.removeWhere((aluno) => aluno.id == id);
  }
  void limpar() => _alunos.clear();
  void imprimirAlunos() {
    for (Aluno aluno in _alunos) {
      print(aluno.nome);
    }
  }

  void matricular(Aluno aluno) {
    if (aluno.ano == ano) {
      _alunos.add(aluno);
    } else {
      throw ArgumentError('Ano deve ser mesmo.');
    }
  }
}

class Historico extends Turma {
  Map<Aluno, List<double>> notas = {};

  Historico(Disciplina disciplina, Professor professor, int ano)
      : super(disciplina, professor, ano);

  @override
  void matricular(Aluno aluno) {
    super.matricular(aluno);
    notas[aluno] = [];
  }

  double media(Aluno aluno) {
    double media = 0;
    for (double nota in notas[aluno]!) {
      media += nota;
    }
    media /= notas[aluno]!.length;
    return media;
  }

  bool isAprovado(Aluno aluno) {
    return media(aluno) >= 7;
  }
}

class Professor extends Pessoa {
  Professor(super.nome);
}

void main() {
  test('Testar matrícula de alunos', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor professor1 = Professor('Carlos');

    Historico historico1 = Historico(disciplina1, professor1, 2023);

    // Cadastrar primeiro aluno sem erros
    Aluno aluno1 = Aluno('Maria', 2023);
    aluno1.id = 1;
    historico1.matricular(aluno1);
    expect(historico1.media(aluno1), 0.0);

    // Cadastrar segundo aluno com erros
    Aluno aluno2 = Aluno('Paula', 2022);

    expect(() => aluno2.id = 0, throwsA(isA<ArgumentError>()));
    expect(() => historico1.matricular(aluno2), throwsA(isA<ArgumentError>()));
  });
}
