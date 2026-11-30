# Lógica de Programação em VisuAlg

Exercícios da disciplina de **Linguagem e Lógica de Programação** (Ciência da Computação, UniAteneu), feitos entre março e novembro de 2026. A ideia aqui é registrar a evolução: do primeiro código até um sistema de controle acadêmico com menu.

## Como executar
Abra qualquer arquivo `.alg` no [VisuAlg 3.0.7](https://visualg3.com.br/) e execute.

> Os arquivos desta pasta estão em UTF-8 para ficarem legíveis no GitHub. Se os acentos aparecerem estranhos dentro do VisuAlg, a lógica continua a mesma; só os textos exibidos mudam.

## Conteúdo
| Arquivo | Conceitos | Nível (1-5) |
|---|---|---|
| `01-basico/meu-primeiro-codigo.alg` | entrada e saída, variáveis, média | 1 |
| `02-funcoes/funcao-soma.alg` | função com retorno | 1 |
| `02-funcoes/fatorial.alg` | função, laço Para, validação | 2 |
| `02-funcoes/fibonacci.alg` | função, passagem por referência | 2 |
| `02-funcoes/procedimento-passagem-por-referencia.alg` | procedimento, parâmetro Var | 2 |
| `03-vetores-e-matrizes/vetores-alunos.alg` | vetores paralelos, média da turma | 2 |
| `03-vetores-e-matrizes/ordenacao-de-valores.alg` | ordenação por trocas, O(n²) | 3 |
| `03-vetores-e-matrizes/matriz-3x3.alg` | matriz, laços aninhados | 3 |
| `03-vetores-e-matrizes/matriz-identidade.alg` | matriz 4x4, condição i = j | 3 |
| `04-aplicacoes/aproveitamento-do-aluno.alg` | decisões aninhadas (A a F) | 2 |
| `04-aplicacoes/emprestimo.alg` | juros, validação | 2 |
| `04-aplicacoes/seletor-de-pessoas.alg` | laço Repita, contadores | 3 |
| `05-projeto-final/sistema-controle-academico.alg` | menu, vetores, funções, validação | 4 |

## Projeto de destaque
O [Sistema de Controle Acadêmico](05-projeto-final/) reúne vetores, funções, procedimentos e validação de dados.

## Correções feitas antes de publicar
- `aproveitamento-do-aluno`: as faixas de nota tinham lacunas (média 8,95 resultava em F). Agora só o limite inferior é testado.
- `fatorial`: passou a tratar número negativo.
- `emprestimo`: validação de parcelas maiores que zero e variável `Juros` renomeada para `ValorComJuros`.
- `vetores-alunos`: contadores inicializados e mensagem final reescrita.
- `seletor-de-pessoas`: textos corrigidos.

## Próximos passos
Refazer o controle acadêmico em Python com banco de dados.
