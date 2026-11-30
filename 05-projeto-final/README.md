# Sistema de Controle Acadêmico (VisuAlg)

Projeto final dos exercícios de lógica: um programa de menu que controla notas e frequência de uma turma.

## Funcionalidades
1. Cadastrar estudante (matrícula única, nome, duas notas e frequência)
2. Listar estudantes
3. Pesquisar por matrícula
4. Atualizar notas e frequência
5. Emitir boletim individual
6. Relatório geral da turma (média das médias e quantidade por situação)

## Regras de negócio
| Condição | Situação |
|---|---|
| Frequência abaixo de 75% | Reprovado por frequência (tem prioridade sobre a nota) |
| Média ≥ 7 | Aprovado |
| Média ≥ 4 e < 7 | Recuperação |
| Média < 4 | Reprovado por nota |

A média é a média aritmética das duas notas. Notas aceitam de 0 a 10 e a frequência de 0 a 100, com nova pergunta enquanto o valor for inválido.

## Estrutura do código
- Vetores paralelos (tamanho 30) para matrícula, nome, notas e frequência
- Capacidade da turma: 15 estudantes
- Funções com retorno: `pesquisarMatricula`, `calcularMedia`, `determinarSituacao`
- Procedimentos: menu, cadastro, listagem, pesquisa, atualização, boletim e relatório

## Limitações
- Os dados ficam só na memória e se perdem ao fechar o programa
- A matrícula e o menu não validam entrada que não seja número (o VisuAlg interrompe a execução)
- Evolução natural: o mesmo domínio foi modelado depois em banco de dados (MySQL)
